#!/usr/bin/env bash
set -euo pipefail
umask 077

usage() {
    echo "Usage: bash install-linux.sh desktop [--stage | --with-tuning] | headless"
}

fail() {
    printf 'RellikRig installer: %s\n' "$*" >&2
    exit 1
}

if [[ $# == 0 ]]; then
    if [[ -f /etc/systemd/system/rellikrig-headless.service && ! -f $HOME/.config/systemd/user/rellikrig-local.service ]]; then
        set -- headless
    elif [[ -f $HOME/.config/systemd/user/rellikrig-local.service || -n ${DISPLAY:-}${WAYLAND_DISPLAY:-} ]]; then
        set -- desktop
    else
        set -- headless
    fi
fi
edition=$1
if [[ $edition == --help || $edition == -h ]]; then
    usage
    exit 0
fi
[[ $# -ge 1 ]] || { usage >&2; exit 2; }
shift
case "$edition" in
    desktop)
        asset='RellikRig-Desktop-Linux-1.54-r1-x86_64.tar.gz'
        expected='d472f8afceef668ac5145a83cccca35f0eea8b1b3249ae1c8bdccd71034f9834'
        [[ $# == 0 || ( $# == 1 && ( $1 == --stage || $1 == --with-tuning ) ) ]] || { usage >&2; exit 2; }
        [[ $EUID != 0 ]] || fail 'Run the desktop installer as your normal desktop account.'
        if [[ ${1:-} == --with-tuning ]]; then
            command -v sudo >/dev/null || fail 'Install sudo to set up the GPU tuning helper.'
        fi
        ;;
    headless)
        asset='rellikrig-headless-lan_1.54-11_amd64.deb'
        expected='a48abde045d6a026ac6a813c5142976dd329fb343ac781f42802e387c29a6b24'
        [[ $# == 0 ]] || { usage >&2; exit 2; }
        command -v apt-get >/dev/null || fail 'Headless LAN needs a Debian-family system with apt.'
        if [[ $EUID != 0 ]]; then
            command -v sudo >/dev/null || fail 'Install sudo or run apt as your system administrator.'
        fi
        ;;
    *) usage >&2; exit 2 ;;
esac

[[ $(uname -s) == Linux && $(uname -m) == x86_64 ]] || fail 'This package requires x86-64 Linux.'
read -r libc version <<< "$(getconf GNU_LIBC_VERSION 2>/dev/null || true)"
if [[ $libc != glibc || ! $version =~ ^([0-9]+)\.([0-9]+)$ ]]; then
    fail 'This package requires glibc 2.38 or newer.'
fi
major=$((10#${BASH_REMATCH[1]}))
minor=$((10#${BASH_REMATCH[2]}))
(( major > 2 || (major == 2 && minor >= 38) )) || fail "Installed glibc is $version. Use glibc 2.38 or newer."
for program in sha256sum systemctl python3; do
    command -v "$program" >/dev/null || fail "Install $program before running this installer."
done

work=$(mktemp -d "${TMPDIR:-/tmp}/rellikrig-install.XXXXXXXX")
trap 'rm -r -- "$work"' EXIT
package="$work/$asset"
repo='RellikRig/RellikRig'
tag='v1.54-r1'
origin="https://github.com/$repo/releases/download/$tag"
printf 'Downloading %s\n' "$asset"
downloaded=false
if [[ $repo != RellikRig/RellikRig ]] && command -v gh >/dev/null; then
    if gh release download "$tag" --repo "$repo" --pattern "$asset" --dir "$work" >/dev/null 2>&1; then
        [[ -f $package ]] && downloaded=true
    fi
fi
if [[ $downloaded == false ]] && command -v curl >/dev/null; then
    rm -f -- "$package"
    if curl --fail --show-error --silent --location --proto '=https' --proto-redir '=https' \
        --connect-timeout 15 --max-time 600 --retry 2 --output "$package" "$origin/$asset"; then
        downloaded=true
    fi
fi
[[ $downloaded == true ]] || fail 'Download failed. Check curl, your connection and access to the selected release.'
printf '%s  %s\n' "$expected" "$package" | sha256sum --check --status \
    || fail 'The download did not match its expected checksum. Installation stopped.'

if [[ $edition == desktop ]]; then
    if [[ $package == *.AppImage ]]; then
        chmod 0700 "$package"
        (cd "$work" && "$package" --appimage-extract >/dev/null)
        target="$work/squashfs-root/usr/share/RellikRig"
    else
        tar -xzf "$package" -C "$work"
        target="$work/RellikRig-Desktop-Linux-1.54-x86_64"
    fi
else
    chmod 0711 "$work"
    chmod 0644 "$package"
    target="$package"
fi

# Keep stdin available to sudo and the package manager.
cat > "$work/upgrade.py" <<'RR_UPGRADE'
"""Resolve per-user launchers without sourcing the user's shell configuration."""
import os
from pathlib import Path
import shlex


def desktop_shortcut(home, prefix):
    config = Path(os.environ.get('XDG_CONFIG_HOME', ''))
    if not config.is_absolute():
        config = home / '.config'
    desktop = home / 'Desktop'
    try:
        lines = (config / 'user-dirs.dirs').read_text(encoding='utf-8').splitlines()
    except FileNotFoundError:
        lines = []
    for line in lines:
        key, _, raw = line.partition('=')
        if key.strip() != 'XDG_DESKTOP_DIR':
            continue
        try:
            value, = shlex.split(raw, comments=True)
        except ValueError:
            continue
        if value == '$HOME' or value.startswith('$HOME/'):
            value = str(home) + value[5:]
        if Path(value).is_absolute():
            desktop = Path(value)
    # XDG uses the home directory itself to mark the desktop as disabled.
    if desktop.resolve() == home.resolve():
        return None
    return desktop / f'{prefix}.desktop'

"""Embedded by repack-linux.py in the standalone Linux installer."""
import hashlib
import json
import os
from pathlib import Path
import pwd
import shlex
import shutil
import subprocess
import sys
import time


def installed_release(unit):
    if not unit.is_file():
        return None
    for line in unit.read_text().splitlines():
        if line.startswith('ExecStart='):
            args = shlex.split(line.split('=', 1)[1])
            if '--miner' in args:
                miner = Path(args[args.index('--miner') + 1].replace('%%', '%'))
                if miner.parts[-2:] == ('runtime', 'rellikrig'):
                    return miner.parent.parent
    return None


def version(root):
    metadata = json.loads((root/'RELEASE.json').read_text())
    return tuple(map(int, metadata['version'].split('.'))), int(metadata['packaging_revision'])


def remove_previous(old, current, edition, home):
    """Only retire a superseded, intact bundle in this account's managed store."""
    store = home/'.local/share/rellikrig/releases'
    if not old or not current or old == current or old.parent != store or current.parent != store:
        return
    if not current.joinpath('runtime/rellikrig').is_file() or old.resolve() != old or current.resolve() != current:
        return
    if not old.is_dir() or old.stat().st_uid != os.getuid():
        return
    meta = json.loads((old/'RELEASE.json').read_text())
    manifest = (old/'SHA256SUMS').read_bytes()
    identity = hashlib.sha256(manifest).hexdigest()[:12]
    if (meta.get('name') != 'RellikRig' or meta.get('edition', '').lower() != edition
            or meta.get('state_included') is not False
            or old.name != f"{meta['version']}-{edition}-{identity}" or version(old) > version(current)):
        return
    # A second installation may still be pointed at the same binaries.
    for units in (home/'.config/systemd/user', Path('/etc/systemd/system')):
        for unit in units.glob('rellikrig*.service'):
            if unit.is_file() and str(old).encode() in unit.read_bytes():
                return
    for proc in Path('/proc').glob('[0-9]*/exe'):
        try:
            if os.readlink(proc).startswith(str(old) + '/'):
                return
        except OSError:
            pass
    expected = {}
    for line in manifest.decode().splitlines():
        digest, name = line.split('  ', 1)
        expected[name] = digest
    if not {'RELEASE.json', 'runtime/rellikrig'} <= expected.keys():
        return
    for path in old.rglob('*'):
        if path.is_symlink():
            return
        if path.is_dir() or path == old/'SHA256SUMS':
            continue
        if not path.is_file() or expected.pop(str(path.relative_to(old)), None) != hashlib.sha256(path.read_bytes()).hexdigest():
            return
    if not expected:
        shutil.rmtree(old)
        print('Removed the previous RellikRig ' + edition + ' runtime.')


def desktop_install(bundle, home, option, unit):
    old = installed_release(unit)
    if old and (old/'RELEASE.json').is_file() and version(old) > version(bundle):
        sys.exit('A newer RellikRig Desktop is installed. Refusing to downgrade.')
    installer = str(bundle/'install.sh')
    if option == '--stage':
        subprocess.run([installer, option], check=True)
        return
    manager = ['/usr/bin/systemctl', '--user']
    units = ['rellikrig-tray.service', 'rellikrig-local.service']
    active = [name for name in units if subprocess.run(manager+['is-active','--quiet',name]).returncode == 0]
    if active and (not old or old.parent != home/'.local/share/rellikrig/releases'):
        sys.exit('Cannot identify the active desktop installation. Left it running.')
    paths = [unit.parent/name for name in units]
    paths += [p.with_suffix('.service.previous') for p in paths]
    paths += [home/rel for rel in ('.local/bin/rellikrig', '.local/share/applications/rellikrig.desktop',
                                    '.config/autostart/rellikrig.desktop', '.config/rellikrig-local/tray.json')]
    shortcut = desktop_shortcut(home, 'rellikrig')
    if shortcut and shortcut not in paths:
        paths.append(shortcut)
    if any(p.is_symlink() for p in paths):
        sys.exit('Unexpected symlink in RellikRig launcher files. Installation stopped.')
    saved = {p: (p.read_bytes(), p.stat().st_mode & 0o777) if p.exists() else None for p in paths}
    try:
        if active:
            subprocess.run(manager+['stop', *active], check=True)
        if option == '--with-tuning' and not os.path.lexists('/usr/local/lib/rellikrig/gpu-helper'):
            subprocess.run([installer, '--stage'], check=True)
            subprocess.run(['sudo', '--', str(bundle/'install-gpu-helper.sh'), '--user', pwd.getpwuid(os.getuid()).pw_name], check=True)
        subprocess.run([installer], check=True)
        for _ in range(30):
            if all(subprocess.run(manager+['is-active','--quiet',name]).returncode == 0 for name in units):
                break
            time.sleep(1)
        else:
            raise RuntimeError('The new desktop services failed to start')
    except (Exception, KeyboardInterrupt):
        subprocess.run(manager+['stop', *units])
        for path, previous in saved.items():
            if previous is None:
                path.unlink(missing_ok=True)
            else:
                path.write_bytes(previous[0])
                path.chmod(previous[1])
        subprocess.run(manager+['daemon-reload'])
        if active:
            subprocess.run(manager+['start', *active])
        raise


def main(edition, package, option):
    home = Path.home()
    if edition == 'desktop':
        unit = home/'.config/systemd/user/rellikrig-local.service'
        old = installed_release(unit)
        desktop_install(Path(package), home, option, unit)
        if option == '--stage':
            return
    else:
        unit = Path('/etc/systemd/system/rellikrig-headless.service')
        old = installed_release(unit)
        if shutil.which('dpkg-query') and shutil.which('dpkg-deb'):
            installed = subprocess.run(['dpkg-query', '-W', '-f=${Version}', 'rellikrig-headless-lan'],
                                       capture_output=True, text=True)
            if installed.returncode == 0 and installed.stdout:
                candidate = subprocess.check_output(['dpkg-deb', '-f', package, 'Version'], text=True).strip()
                if subprocess.run(['dpkg', '--compare-versions', installed.stdout, 'gt', candidate]).returncode == 0:
                    sys.exit('A newer RellikRig Headless LAN is installed. Refusing to downgrade.')
        apt = shutil.which('apt-get')
        if not apt:
            sys.exit('Automatic package installation requires Debian/Ubuntu apt-get. Install the package with your distribution package manager.')
        cmd = [apt, 'install', '-y', package]
        subprocess.run((['sudo', '--'] if os.geteuid() else []) + cmd, check=True)
        if not old or not unit.is_file() or installed_release(unit) == old:
            return
        # Do not remove user files as root or operate on a different account.
        if os.geteuid() == 0:
            name = next((line[5:] for line in unit.read_text().splitlines() if line.startswith('User=')), None)
            if not name:
                return
            account = pwd.getpwnam(name)
            if account.pw_uid < 1000:
                return
            os.setgroups([])
            os.setgid(account.pw_gid)
            os.setuid(account.pw_uid)
            home = Path(account.pw_dir)
    try:
        remove_previous(old, installed_release(unit), edition, home)
    except (OSError, ValueError, KeyError) as exc:
        print('Kept the old runtime for review:', exc, file=sys.stderr)


if __name__ == '__main__':
    try:
        main(*sys.argv[1:])
    except (OSError, subprocess.CalledProcessError, RuntimeError, ValueError, KeyError) as exc:
        sys.exit(f'RellikRig installation failed: {exc}')

RR_UPGRADE
python3 -I "$work/upgrade.py" "$edition" "$target" "${1:-}"
