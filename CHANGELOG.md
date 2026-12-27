## RellikRig v1.54 r1 hotfix · live NEB pool payouts

[Windows x64 Setup](https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/RellikRig-Windows-1.54-r1-x64-Setup.exe) · [Linux Desktop tarball](https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/RellikRig-Desktop-Linux-1.54-r1-x86_64.tar.gz) · [Linux Headless tarball](https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/RellikRig-Headless-Linux-1.54-r1-x86_64.tar.gz) · [Headless LAN DEB](https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/rellikrig-headless-lan_1.54-11_amd64.deb) · [HiveOS 1.54.4 r1](https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/rellikrig-1.54.4-r1.tar.gz) · [Linux installer](https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/install-linux-1.54-r1.sh) · [SHA-256 checksums](https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/SHA256SUMS.txt)

This hotfix is based on the published v1.54 packages. It only changes NEB payout handling.

- NEB mining on Rellik Pool can now be paid in NEB, PEARL, SOL, LTC, ETH, or USDT on Solana. These payout currencies are enabled by default.
- BTC payouts are not live on Rellik Pool yet. A BTC payout is rejected with a message that says so.
- Alternate payouts use the `ASSET:address.worker` login and need the Rellik Pool TLS ports 3443 or 3445. Native NEB addresses work as before.
- Linux desktop and headless dashboard: USDT (Solana) is available for the main payout and for the second pool in pool rotation. A saved USDT rotation route keeps its currency when the form loads.
- HiveOS: NEB flight sheets, including combined NEB + CAMO, accept the live payout wallet formats. Prefix the address with the payout currency, for example `USDT:YOUR_SOLANA_ADDRESS.WORKER`. A bare Solana address needs `--neb-payout-asset SOL` or `--neb-payout-asset USDT` in extra config. An empty `--neb-payout-asset` is rejected.
- The controller and dashboard include this fix. GPU engines, kernels, CUDA libraries, RandomX, and the desktop tray are the published v1.54 files.

This hotfix was checked offline.

### Install or update

**Windows** · Close RellikRig from the tray, then run `RellikRig-Windows-1.54-r1-x64-Setup.exe`. Setup replaces managed files and preserves your wallets and settings. The installer is unsigned; verify the SHA-256 checksum before running it.

**Linux** · Run this block as your normal rig user on x86-64 Linux with systemd, glibc 2.38 or newer (Ubuntu 24.04 or newer), libstdc++ providing `GLIBCXX_3.4.31`, and a working NVIDIA driver. The DEB package requires a Debian-based system with apt. The installer verifies the package hash before installing.

```bash
(
  set -eu
  script=$(mktemp)
  trap 'rm -f -- "$script"' EXIT
  curl -fsSL https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/install-linux-1.54-r1.sh -o "$script"
  echo "11d256ec4eb9809915a6ac13dd030598ce5dd60f992a779648a577480b389e99  $script" | sha256sum -c -
  bash "$script"
)
```

To pick an edition explicitly, pass `desktop` or `headless` on the last line (`bash "$script" desktop` or `bash "$script" headless`).

**Headless LAN with apt** · Run the following as your normal rig user on a Debian-based system with apt. It downloads [`rellikrig-headless-lan_1.54-11_amd64.deb`](https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/rellikrig-headless-lan_1.54-11_amd64.deb) from this release, verifies its SHA-256, and only then installs it with `sudo apt install`. The Debian version 1.54-11 upgrades over the published 1.54-10. The block stops if the download or the checksum check fails.

```bash
(
  set -eu
  deb=rellikrig-headless-lan_1.54-11_amd64.deb
  curl -fL --proto '=https' --proto-redir '=https' -o "$deb" "https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/$deb"
  echo "a48abde045d6a026ac6a813c5142976dd329fb343ac781f42802e387c29a6b24  $deb" | sha256sum -c -
  sudo apt install "./$deb"
)
```

**HiveOS** · Download [`rellikrig-1.54.4-r1.tar.gz`](https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/rellikrig-1.54.4-r1.tar.gz) and check it with `echo "91f9581d3c872eeaf288e7668641953646ede1897ad0b31a323b834fbc223ab2  rellikrig-1.54.4-r1.tar.gz" | sha256sum -c -`. The checksum file bundled beside the archive is `rellikrig-1.54.4-r1.tar.gz.sha256`. The README inside the HiveOS package still names the earlier checksum file `rellikrig-1.54.4.tar.gz.sha256`; use the command above, or `sha256sum -c rellikrig-1.54.4-r1.tar.gz.sha256` after downloading that sidecar.

### Checksums (SHA-256)

| File | Size | SHA-256 |
| --- | ---: | --- |
| `RellikRig-Windows-1.54-r1-x64-Setup.exe` | 28,321,780 B | `2b8d6b400cf1dc94fbd15df6a2959f5770428961c9a9bcae710cd927d49de4be` |
| `RellikRig-Desktop-Linux-1.54-r1-x86_64.tar.gz` | 230,011,011 B | `d472f8afceef668ac5145a83cccca35f0eea8b1b3249ae1c8bdccd71034f9834` |
| `RellikRig-Headless-Linux-1.54-r1-x86_64.tar.gz` | 163,524,376 B | `950c8b792084554da64915694fc56817371d58b314d5d5854127625b4fce94c2` |
| `rellikrig-headless-lan_1.54-11_amd64.deb` | 163,390,570 B | `a48abde045d6a026ac6a813c5142976dd329fb343ac781f42802e387c29a6b24` |
| `rellikrig-1.54.4-r1.tar.gz` | 104,516,853 B | `91f9581d3c872eeaf288e7668641953646ede1897ad0b31a323b834fbc223ab2` |
| `install-linux-1.54-r1.sh` | 13,100 B | `11d256ec4eb9809915a6ac13dd030598ce5dd60f992a779648a577480b389e99` |

### License

RellikRig is distributed as a closed-source application.

## RellikRig v1.54 · Windows and Linux r10

[Windows x64 Setup](https://github.com/RellikRig/RellikRig/releases/download/v1.54/RellikRig-Windows-1.54-r10-x64-Setup.exe) · [Linux Desktop tarball](https://github.com/RellikRig/RellikRig/releases/download/v1.54/RellikRig-Desktop-Linux-1.54-r10-x86_64.tar.gz) · [Linux Headless tarball](https://github.com/RellikRig/RellikRig/releases/download/v1.54/RellikRig-Headless-Linux-1.54-r10-x86_64.tar.gz) · [Headless LAN DEB](https://github.com/RellikRig/RellikRig/releases/download/v1.54/rellikrig-headless-lan_1.54-10_amd64.deb) · [HiveOS 1.54.4](https://github.com/RellikRig/RellikRig/releases/download/v1.54/rellikrig-1.54.4.tar.gz) · [Linux installer](https://github.com/RellikRig/RellikRig/releases/download/v1.54/install-linux.sh) · [SHA-256 checksums](https://github.com/RellikRig/RellikRig/releases/download/v1.54/SHA256SUMS.txt)

### What's new in v1.54

- **CAMO CPU mining:** Mine CAMO on Linux and Windows alongside GPU mining, with independent CPU coin and custom pool selection and TLS support for Rellik Pool.
- **HiveOS 1.54.4:** Added a custom miner package for HiveOS supporting NEB, Pearl, and CAMO.
- **HiveOS combined NEB and CAMO:** A NEB flight sheet can optionally start CAMO CPU mining by adding `--camo-wallet` to Extra config. NEB and CAMO use separate wallets and stats ports. The default combined CAMO pool is `stratum+ssl://camo.rellik.dev:4242`. Existing single-coin HiveOS flight sheets are unchanged. NEB stats stay in the primary HiveOS fields. CAMO hashrate and shares are reported in the secondary dual-mining fields.
- **Startup options:** Restore the last start, pause, or stop choice after a server restart, start mining automatically when RellikRig launches, or launch RellikRig when you sign in. The headless Linux edition also supports starting on boot.
- **Dashboard updates:** The dashboard refreshes every 5 seconds while visible and after control actions and settings saves. Linux and Windows dashboards are more consistent, including on narrow screens.
- **Desktop shortcuts:** The Windows and Linux desktop installers create a desktop shortcut.
- **Fixes:** Fixed Windows NEB state ownership when RellikRig runs with elevated permissions, and fixed AutoTune so a completed live test can finish and report its remaining time. Additional stability fixes are included across Linux and Windows.
- **QTC:** QTC is no longer supported.

### Install or update

**Windows** · Close RellikRig from the tray, then run `RellikRig-Windows-1.54-r10-x64-Setup.exe`. Setup replaces managed files and preserves your wallets and settings. The installer is unsigned; verify the SHA-256 checksum before running it.

**Linux** · Run this block as your normal rig user on x86-64 Linux with systemd, glibc 2.38 or newer (Ubuntu 24.04 or newer), libstdc++ providing `GLIBCXX_3.4.31`, and a working NVIDIA driver. The DEB package requires a Debian-based system with apt. The installer verifies the package hash before installing.

```bash
(
  set -eu
  script=$(mktemp)
  trap 'rm -f -- "$script"' EXIT
  curl -fsSL https://github.com/RellikRig/RellikRig/releases/download/v1.54/install-linux.sh -o "$script"
  echo "78958aaf14630cb8515bde85e9bbd5621612aad5f08f3f5d72a60fe27001a7a5  $script" | sha256sum -c -
  bash "$script"
)
```

To pick an edition explicitly, pass `desktop` or `headless` on the last line (`bash "$script" desktop` or `bash "$script" headless`).

**Headless LAN with apt** · Run the following as your normal rig user on a Debian-based system with apt. It downloads [`rellikrig-headless-lan_1.54-10_amd64.deb`](https://github.com/RellikRig/RellikRig/releases/download/v1.54/rellikrig-headless-lan_1.54-10_amd64.deb) from this release, verifies its SHA-256, and only then installs it with `sudo apt install`. The block stops if the download or the checksum check fails.

```bash
(
  set -eu
  deb=rellikrig-headless-lan_1.54-10_amd64.deb
  curl -fL --proto '=https' --proto-redir '=https' -o "$deb" "https://github.com/RellikRig/RellikRig/releases/download/v1.54/$deb"
  echo "2af0e5fa8c40f95a3775726f65d6cf2b36bd0b26b57f2f2a92682e77f34e6e05  $deb" | sha256sum -c -
  sudo apt install "./$deb"
)
```

**Headless LAN with the Linux installer** · This downloads and verifies `install-linux.sh`, then runs it with the `headless` argument, which downloads the same headless DEB, verifies it, and installs it with apt.

```bash
(
  set -eu
  script=$(mktemp)
  trap 'rm -f -- "$script"' EXIT
  curl -fsSL https://github.com/RellikRig/RellikRig/releases/download/v1.54/install-linux.sh -o "$script"
  echo "78958aaf14630cb8515bde85e9bbd5621612aad5f08f3f5d72a60fe27001a7a5  $script" | sha256sum -c -
  bash "$script" headless
)
```

### Checksums (SHA-256)

| File | Size | SHA-256 |
| --- | ---: | --- |
| `RellikRig-Windows-1.54-r10-x64-Setup.exe` | 28,251,532 B | `44f009bcdf42b43c6ba6f543b499c7fb5ed8ea5a114cda20e4d948690d8abc95` |
| `RellikRig-Desktop-Linux-1.54-r10-x86_64.tar.gz` | 229,757,160 B | `c7df9e1719b40b1ddc98f427c6291b9cb9c6e15517a9486b7d0fdf21f35deb52` |
| `RellikRig-Headless-Linux-1.54-r10-x86_64.tar.gz` | 163,365,740 B | `62b56565c37cc4fc357b0fc8e75be6e50bad8d1f10721dbe196fc41051be4ec6` |
| `rellikrig-headless-lan_1.54-10_amd64.deb` | 163,389,398 B | `2af0e5fa8c40f95a3775726f65d6cf2b36bd0b26b57f2f2a92682e77f34e6e05` |
| `rellikrig-1.54.4.tar.gz` | 105,337,970 B | `30e2668ebbf7173dc25a335400498738ca68265daab34be38fe2e5884012d56a` |
| `install-linux.sh` | 13,098 B | `78958aaf14630cb8515bde85e9bbd5621612aad5f08f3f5d72a60fe27001a7a5` |

### License

RellikRig is distributed as a closed-source application.

## RellikRig v1.52 · Linux Desktop and Headless LAN r38, Windows r38

[Windows x64 Setup](https://github.com/RellikRig/RellikRig/releases/download/v1.52/RellikRig-Windows-1.52-r38-x64-Setup.exe) · [Linux Desktop AppImage](https://github.com/RellikRig/RellikRig/releases/download/v1.52/RellikRig-Desktop-Linux-1.52-r38-x86_64.AppImage) · [Desktop Setup DEB](https://github.com/RellikRig/RellikRig/releases/download/v1.52/rellikrig-desktop-setup_1.52-38_amd64.deb) · [Headless LAN DEB](https://github.com/RellikRig/RellikRig/releases/download/v1.52/rellikrig-headless-lan_1.52-38_amd64.deb) · [SHA-256 checksums](https://github.com/RellikRig/RellikRig/releases/download/v1.52/SHA256SUMS.txt)

### Windows and Linux r38

- The dashboard service checks Pearl and QTC once a minute, even with the browser closed. It keeps up to 600 readings per metric in memory for up to 24 hours. Restarting the service clears this history. Pearl network hashrate and difficulty change with each new block.

- Select a saved benchmark to see hashrate, power, efficiency and temperature for that GPU. Choose a time window to return to rolling history.
- New benchmarks save measured samples even when continuous history is off. Older results without a timeline show recorded minimum, average and maximum values when available.
- NEB remembers the last profile selected for each GPU. AutoTune now distinguishes fixed-job screening from verification with live pool shares.
- Windows Setup includes the benchmark and per-GPU profile updates. Upgrading from Windows r33 keeps your settings and refreshes your desktop and Start menu shortcuts.

### What changed in v1.52

- New installs open the wallet settings for NEB on RellikPool. Configured rigs open the dashboard. The R logo toggles the sidebar.
- The dashboard uses live hashrate for NEB earnings estimates. Select a saved benchmark to compare its estimate. Stats shows pool workers, block maturity and recorded payouts.
- NEB adds fixed-job AutoTune replay, pool rotation improvements and configurable starting difficulty. Defaults are 500,000,000 for GPU and 1,000 for independent CPU workers. The pool can adjust difficulty.
- The CUDA packages cover RTX 20 through 50 series with tuned paths for selected cards and fallback paths for other supported models. Windows fixes cached pair selection, short CPU scan timing and GPU ownership reporting.
- On Windows, Setup refreshes Desktop and Start menu shortcuts. Linux Desktop creates application menu and desktop shortcuts where enabled.

### Install or update

**Windows** · Close RellikRig from the tray, then run the x64 Setup above. Setup replaces managed files and preserves settings. The installer is unsigned. Verify the download against the checksum list before running it.

**Managed Linux installations** — Choose **Install and restart** on a managed installation to download, verify and install the update. Expect a brief mining interruption during restart. Desktop supports a short tray startup delay and reloads the dashboard after a confirmed restart. Headless LAN includes the updated dashboard.

If a previous build only offers **Download update**, use the verified installer below once. For manual Desktop upgrades, exit the tray first and mark the AppImage executable. Reopening the same build from the AppImage or Desktop Setup opens the dashboard in its own Chrome or Chromium window when available.

**Linux** · Run this block as your normal rig user on x86-64 Linux with systemd, glibc 2.38 or newer and a working NVIDIA driver. Headless LAN requires a Debian-based system with apt. The installer selects the existing edition first and checks the package hash before installation.

```bash
(
  set -eu
  script=$(mktemp)
  trap 'rm -f -- "$script"' EXIT
  curl -fsSL https://github.com/RellikRig/RellikRig/releases/download/v1.52/install-linux.sh -o "$script"
  echo "10bf0b202b85ddbfdde7c5094a293b25a31a8317b203ab8afe484f835d5ab1c0  $script" | sha256sum -c -
  bash "$script"
)
```

On a fresh machine the script chooses Desktop in a graphical session and Headless LAN otherwise. To choose explicitly, use `bash "$script" desktop` or `bash "$script" headless` on the last command line. Follow the setup prompts for a new headless rig. Run `rellikrig-cli setup-code` as the rig account if the dashboard requests a code.

Managed upgrades keep your settings. Review the pool and wallet before starting. If saved NEB clocks are skipped after an engine change, rerun AutoTune on that GPU.

### Fees and verification

NEB has a 0% developer fee on RellikPool and a 2% time-based developer fee on other pools. Pool fees are separate. Earnings are estimates.

Linux Desktop r38 passed isolated tests for fresh installs, upgrades, repeated launches, rollback and downgrade protection. Headless LAN passed isolated installation and upgrade checks, including a direct upgrade from r35 that preserved settings and verified the benchmark chart API. Windows Setup, upgrade from r33, reinstall, shortcuts, telemetry and dashboard checks passed under Wine. Six NEB scanner pairs matched across 469 CUDA code sections. All 21 NEB CPU scanner exports matched. Dispatch checks used simulated devices. Native Windows GPU and sensor coverage, live pool stability on the final packages and external Pearl pool testing remain limited. Windows NOCK merge mining is unavailable.

---

# v1.41 Beta — Headless RC3

- Compiled headless backend and native Ubuntu installer, with proprietary application source excluded from the download.
- Fresh per-card AutoTune measurements, 10-second screening, 60-second finalist verification and stored 30-minute stability benchmarks.
- Improved thermal restoration, cooldown and intent-aware automatic recovery; fresh critical-temperature default of 85 °C.
- Optional 100% fan safety at 70 °C on supported NVIDIA cards.
- Desktop-style NOCK jobs, shared-work rates and confirmed receipts in the terminal.
- Improved GPU-priority handoff, cleanup visibility, versioned updates and checksum verification.
- Password-protected LAN dashboard, persistent server-side controls, updated SSH installation instructions and screenshots.

---

# v1.41 Beta — Linux

## AutoTune fixes

- Improved Fastest, Balanced, and Efficient profile selection to retain distinct winners when suitable candidates are available.
- Discover clock and memory combinations at each GPU's reported maximum power, then test lower power limits for efficiency.
- Screen settings with 10-second readings and verify finalists with 60-second readings before saving profiles.
- Monitor the selected profile during a 30-minute mining stability test and save the benchmark result for later review.
- Keep tuning progress for resumption, and limit confirmed instability exclusions to the affected combination of settings. A confirmed CUDA or driver failure or a non-stale rejected share can trigger recovery to a known good profile when available.

## Connection fix

- Improved recovery from pool connection failures.

---

# 1.10 — 2026-10-27

## 1.2 — 2026-11-03 — Windows/Linux; NOCK Beta

- Pearl and NOCK dashboards, local GPU telemetry, timestamped terminals and in-app wallet/pool/network pages.
- Updated RR icons and navigation, persistent user data and benchmark history, calculator improvements and Windows installer delivery.
- Pearl plus confirmed NOCK receipt benchmark exports; completed two-hour owner Windows RTX 5080 run recorded in README.
- Bounded endpoint/recovery behavior and strict secure receipt fallback; validated production kernel retained.
- NOCK merge mining remains Beta with intermittent source/binding pauses. No uninterrupted NOCK, block-win or payout guarantee.
- Hash-specific ClamAV scan report publishes standard zero detections and the Windows Nuitka PUA classification without hiding it.
- Mac v1.2 is not included; existing Mac v1.10 remains separate.

Full release with the redesigned RR interface across Windows, Linux, and Apple silicon Mac.

- Expandable RR sidebar; separate Session/Total dashboards; GPU sidebar page and flat settings.
- Live hashrate, one-minute accepted bars, per-share effort bars, one-minute luck line, and four bordered benchmark graph cards in one row.
- Profitability calculator with live/manual inputs, zero-default electricity, saved assumptions, and benchmark selection.
- Named measured benchmarks, coverage/gap/stability statistics, local history, and CSV/JSON exports.
- Celsius/Fahrenheit, hot/near-critical colors, wrapped/window-bounded tooltips, and readable control text.
- Output-only console open by default, compact hide behavior, and verified GitHub ZIP download controls.
- Native mining, GPU selection, pause/resume, idle controls, tray/startup options, local API, diagnostics, pool links retained.

The publisher's PRL address is intentionally prefilled. **Set your own payout address before mining for yourself.** Fresh packages do not automatically start mining.

Native Rellik fee: 0% on pearl.rellik.dev, 2% elsewhere. Pool fees remain separate. Implementation source is not bundled. Mac app is locally signed, not Developer ID notarized.

The repository README includes all current features, platform screenshots, and owner-supplied measured benchmarks: Linux RTX 5080 241.343 TH/s over 10 hours; Windows RTX 5080 240.946 TH/s over 1 hour; Apple M3 Pro 2.899 TH/s over 10 hours and 3.044 TH/s over 1 hour. These are observations, not guaranteed rates; Mac power is whole-system.

Download your platform ZIP and verify it with SHA256SUMS.txt. Extract the entire archive. Stop and exit an earlier miner before installing. The retained native engine may report 1.07 RC in telemetry; this application/download release is 1.10.

---

# Changelog

## 1.0.5 Beta · 2026-10-19

- Clear stale VRAM, efficiency and unavailable GPU readings on the dashboard.
- Show Reconnecting instead of a cached mining rate when the pool connection is lost.
- Recover invalid settings fields without discarding valid preferences and share totals.
- Match tray Start/Stop availability to the active miner and preserve maximized windows when restoring from the tray.

## 1.0.4 Beta · 2026-10-19

- Added an API tab for both engine ports and local summary page links. Running-session links retain the active port until Stop → Start applies saved changes.
- Added a GPU info tab with model, driver, VRAM, load, temperature, fan, power and clock readings, including while mining is stopped.
- Reset settings scroll position when switching tabs and clear unavailable GPU readings instead of retaining stale values.

## 1.0.3 Beta · 2026-10-19

- Added dashboard and tray Pause/Resume controls, preserving active session time, accumulated shares and fee clocks.
- Added optional idle-only mining with a configurable delay, pausing on activity and resuming after idle.
- Added an optional manual-pause resume timer in minutes; Stop cancels automatic resumes.
- Added Windows, X11 and Wayland idle detection; unavailable idle detection keeps automatic mining paused.
- Wait for owned miner cleanup before resuming, without blocking the interface on termination.

## 1.0.2 Beta · 2026-10-19

- Fixed pool website and wallet stats links on Linux by launching the system handler without bundled Qt library/plugin paths.
- Used the Windows system URL/file handler with its normal DLL search path, restoring the app's path afterward.
- Added visible link-launch errors to the console and dashboard status.
- Your pool stats opens the lookup page and copies the active wallet address for pasting there.

## 1.0.1 Beta · 2026-10-19

- Enabled settings editing and saving while mining; the active session keeps its existing engine, connection, monitoring and fee settings until the next manual start.
- Added the save confirmation explaining how to apply settings by stopping and restarting the miner.
- Added console input with Send command / Enter and Send key controls. Commands are passed to the selected miner; supported shortcuts depend on that miner.

## 1.0 Beta 2 · 2026-10-18

- Fixed a Windows startup check that falsely reported unused API ports as occupied.
- Let the native API server report actual bind failures with the operating system error.
- Added regression coverage for Windows socket timeouts, GUI start, real API binding and conflicts.
- Kept the default Rellik TLS pool, fee policy, native CUDA kernels, and layout unchanged.

## 1.0 Beta · 2026-10-18

- Redesigned the Pearl dashboard and dark settings to match pearl.rellik.dev.
- Removed CPU mining engines, controls and payloads from this release.
- Retained the fastest verified native RTX 5080 profile with automatic GPU selection.
- Set native miner allocation to 0% on the Rellik TLS endpoint and 2% elsewhere.
- Retained accumulated mining time and shares, current-session time, tray controls, startup preferences and diagnostics.
- Added screen-bounded console expansion with fixed-size metric cards.
- Published closed-source Windows and Linux binary packages with third-party notices.
