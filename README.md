# RellikRig

**Mine smarter. Game when you want. Manage every card from one dashboard.**

RellikRig is a desktop and remote mining application built for everyday PCs and dedicated multi-GPU rigs. Choose your coin, choose the devices you want to mine with, and let RellikRig help you manage performance, power and pool connections.

**Latest release: [RellikRig v1.54 r1](https://github.com/RellikRig/RellikRig/releases/tag/v1.54-r1) — NEB payout hotfix for Windows, Linux Desktop / Headless LAN and HiveOS**

[Download](https://github.com/RellikRig/RellikRig/releases/tag/v1.54-r1) · [Install or update](#download-and-quick-start) · [What's new](#whats-new-in-v154) · [Release notes](CHANGELOG.md) · [Rellik.dev](https://rellik.dev)

**0% developer fee for NEB and Pearl on the official Rellik Pool.** Pool fees are separate.

![RellikRig v1.54 dashboard on Linux mining NEB on an RTX 5080 and CAMO on the CPU](docs/media/v1.54/linux-desktop-dashboard-mining-r10.png)

## v1.54 r1 hotfix: live NEB pool payouts

The [v1.54 r1 hotfix](https://github.com/RellikRig/RellikRig/releases/tag/v1.54-r1) enables the live Rellik Pool payout currencies by default on Windows, Linux desktop, headless Linux and HiveOS.

- NEB mining on Rellik Pool can be paid in NEB, PEARL, SOL, LTC, ETH, or USDT on Solana.
- BTC payouts are not live on Rellik Pool yet. A BTC payout is rejected with a message that says so.
- Alternate payouts use the `ASSET:address.worker` login and need the Rellik Pool TLS ports 3443 or 3445. Native NEB addresses work as before.
- On the Linux desktop and headless dashboard, USDT (Solana) is available for the main payout and for the second pool in pool rotation.
- HiveOS payout usage is in [HiveOS](#hiveos).

This hotfix was checked offline.

## What's new in v1.54

- **CAMO CPU mining:** Mine CAMO with your CPU using RandomX (`rx/0`) on Windows and Linux. CAMO has its own CPU coin and pool selection, so it can run alongside a GPU coin such as NEB or on its own. The Rellik Pool CAMO preset uses TLS (`stratum+ssl://camo.rellik.dev:4242`), and CAMO hashrate, shares and console output appear on the CPU card.
- **HiveOS 1.54.4:** A HiveOS custom miner package, `rellikrig-1.54.4.tar.gz`, runs NEB, Pearl or CAMO flight sheets with per-device stats. A NEB flight sheet can [optionally mine CAMO on the CPU at the same time](#hiveos).
- **Startup options:** Separate Application settings control restoring your last Start, Pause or Stop choice, starting mining automatically when RellikRig launches, and launching RellikRig when you sign in. Headless Linux adds **Start RellikRig on boot**.
- **Desktop shortcuts:** The Windows installer and the Linux desktop installer create a desktop shortcut that launches the installed app.
- **5-second dashboard refresh:** The Windows, Linux desktop and headless dashboards refresh every 5 seconds. Start, stop, pause, resume and settings saves refresh the dashboard once the action completes.
- **Steadier NEB readings:** Brief telemetry gaps no longer drop NEB hashrate, share counts and earnings to dashes; real disconnects and control actions still clear live values.
- **AutoTune qualification fix:** Fixed NEB AutoTune final live qualification not finishing on Windows because of coarse timer resolution.
- **Linux packages:** Linux Desktop now ships as a `.tar.gz` archive installed by `install-linux.sh` or its bundled `install.sh`. Headless LAN installs with `sudo apt install ./rellikrig-headless-lan_1.54-10_amd64.deb`.

See the [v1.54 release notes](https://github.com/RellikRig/RellikRig/releases/tag/v1.54) for the complete release details and current downloads.

## Supported coins

| Coin | Mining options |
|---|---|
| **NEB — Neural Engine Byte** | GPU only, CPU only, or GPU + CPU as independent workers. An experimental shared-ticket option is available on compatible configurations. |
| **Pearl (PRL)** | NVIDIA GPU mining on compatible pools. |
| **Pearl + NOCK** | Optional merge mining (beta) on supported Linux configurations and compatible pools. Windows NOCK merge mining is currently unavailable. |
| **CAMO** | RandomX (`rx/0`) CPU mining on Windows, Linux and HiveOS. CAMO can be selected as the CPU coin independently of the GPU coin, so it can run alongside GPU mining or on its own. |

The available devices, tuning controls and pool options depend on the selected coin, hardware and platform.

## Multi-GPU support

**Run several supported graphics cards together, or keep one free for gaming.** RellikRig detects your GPUs, remembers which cards you enable and gives each card its own controls and stats.

- Select which GPUs mine and view the speed, power, temperature, efficiency, clocks, memory use and shares for each card.
- Use one pool for the whole rig or assign compatible pools to individual GPUs.
- Configure independent CPU mining, including the CPU coin (NEB or CAMO), its pool and the number of CPU threads to use.
- See CPU usage, clock speeds, RAM, power, temperature and share counts where supported readings are available.
- Keep mining in the background with desktop idle mining, pause/resume, system tray controls and optional startup preferences.

![RellikRig v1.54 pool settings with the primary pool, pool address and GPU share difficulty](docs/media/v1.54/linux-desktop-pool-settings-r10.png)

## Startup options

Open **Settings → Application** to choose how RellikRig starts. Each option is saved separately.

- **Restore the last Start, Pause, or Stop choice after a server restart** keeps the miner's previous state.
- **Start mining automatically when RellikRig launches** starts mining on launch and defaults to off. If both this and the restore option are checked, starting mining automatically wins.
- **Launch RellikRig when I sign in** starts the desktop app at sign-in. On Windows, this option is visible but disabled when the dashboard is opened over the LAN, and can only be changed on the local PC.
- **Start RellikRig on boot** is available on the headless Linux dashboard and uses a systemd service. Upgrades keep the existing enabled or disabled state.

![RellikRig v1.54 Application settings with restore, start mining automatically and launch at sign-in options](docs/media/v1.54/linux-desktop-application-start-settings-r10.png)

## Pool Rotation

Set your primary pool in **Settings → Pool**, then open **Pool Rotation** and configure a second compatible pool. Each pool can have its own wallet and worker name. Your rotation settings are remembered when switching coins or turning rotation off.

| Mode | What it does | Default |
|---|---|---:|
| **Off** | Use your normal pool setup. | — |
| **Timer** | Switch pools after the selected number of minutes. | 10 minutes |
| **Jobs** (NEB) | Switch after the selected number of mining jobs. | 5 jobs |
| **Model** (NEB) | Switch after the selected number of model changes. Recommended NEB rotation option. | 2 changes |
| **Matrix** (Pearl) | Switch after the selected number of matrix changes, where supported. | 2 changes |

Rotation options depend on the coin and controller. Rotation replaces automatic backup failover while enabled. Switches may briefly interrupt work or reconnect workers; NEB rotation coordinates the handoff with pending shares. Tuning and benchmarks are allowed to finish before rotation proceeds.

## Automatic GPU tuning

Choose the balance that works for your rig. AutoTune tests supported GPU clock, memory and power settings, records the results and lets you choose a saved profile for each physical card.

| Profile | Focus |
|---|---|
| **Rellik Fastest** | Highest measured mining speed among the settings tested. |
| **Rellik Balanced** | A balance between speed and energy use. |
| **Rellik Efficient** | Best measured work per unit of energy among the settings tested. |

- Tune supported GPUs individually or queue eligible cards with **Tune all GPUs**.
- NEB compares settings against the same recorded mining work for a fairer comparison. Selected profiles are checked on the live pool.
- Save performance and stability benchmarks and compare results before applying a profile.
- Confirmed unstable settings can be excluded from later tuning trials. Recovery can return to a known working profile when available.
- RellikRig normally releases its own clock overrides when mining pauses or stops, allowing your existing GPU settings to take over again.

![RellikRig v1.54 GPU tuning settings with profile selection, saved results and AutoTune controls](docs/media/v1.54/linux-desktop-autotune-settings-r10.png)

GPU tuning requires supported hardware and driver controls, plus administrator authorization for the tuning helper. Start at stock settings if your driver is unstable. Linux LACT suspension options apply to all GPUs, as labeled. Driver failures can require manual recovery or a reboot. Rerun AutoTune if the application skips saved NEB clocks after an engine update.

## Benchmarks, earnings and pool stats

The dashboard refreshes every 5 seconds while it is visible.

The dashboard service checks Pearl once a minute, even with the browser closed. It keeps up to 600 readings per metric in memory for up to 24 hours. Restarting the service clears this history. Pearl network hashrate and difficulty change with each new block.

RellikRig remembers the selected NEB profile for each GPU. Select a saved benchmark to view that GPU’s charts. New benchmarks save measurements even when continuous history is off. Older results without a timeline show recorded minimum, average and maximum values when available. Choose a time window to return to rolling history.

Compare real mining measurements instead of guessing from a single hashrate reading.

- Record performance history and run benchmarks to compare hashrate, watts, efficiency, temperature, share results and stability.
- Compare estimated NEB earnings using a live rate or a saved benchmark.
- Review wallet stats, pool workers, pending block maturity and recorded payouts.
- View Pearl and NEB network charts and export saved benchmark results as CSV or JSON.

The earnings calculator estimates gross rewards before fees. Actual earnings depend on network difficulty, price, pool rules, accepted work and uptime.

## Download and quick start

Download compiled packages from the [official v1.54 r1 hotfix release](https://github.com/RellikRig/RellikRig/releases/tag/v1.54-r1).

| Platform | Download | SHA-256 |
|---|---|---|
| Windows x64 | [Windows Setup (.exe)](https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/RellikRig-Windows-1.54-r1-x64-Setup.exe) | `2b8d6b400cf1dc94fbd15df6a2959f5770428961c9a9bcae710cd927d49de4be` |
| Linux Desktop x86-64 | [Desktop archive (.tar.gz)](https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/RellikRig-Desktop-Linux-1.54-r1-x86_64.tar.gz) | `d472f8afceef668ac5145a83cccca35f0eea8b1b3249ae1c8bdccd71034f9834` |
| Ubuntu / compatible Debian server amd64 | [Headless LAN (.deb)](https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/rellikrig-headless-lan_1.54-11_amd64.deb) | `a48abde045d6a026ac6a813c5142976dd329fb343ac781f42802e387c29a6b24` |
| Linux server x86-64 | [Headless archive (.tar.gz)](https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/RellikRig-Headless-Linux-1.54-r1-x86_64.tar.gz) | `950c8b792084554da64915694fc56817371d58b314d5d5854127625b4fce94c2` |
| HiveOS x86-64 | [HiveOS custom miner 1.54.4 r1 (.tar.gz)](https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/rellikrig-1.54.4-r1.tar.gz) | `91f9581d3c872eeaf288e7668641953646ede1897ad0b31a323b834fbc223ab2` |
| Linux installer script | [install-linux-1.54-r1.sh](https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/install-linux-1.54-r1.sh) | `11d256ec4eb9809915a6ac13dd030598ce5dd60f992a779648a577480b389e99` |

Linux requires **glibc 2.38 or newer (Ubuntu 24.04 or newer)** and **libstdc++ providing GLIBCXX_3.4.31**, plus systemd and a working NVIDIA driver for GPU mining and tuning. Available tuning and telemetry vary by GPU and driver. No new macOS package is included in v1.54.

### Windows

Close RellikRig from the system tray before updating. Download Windows Setup, verify it against the checksum above, and run it. Setup refreshes managed files and shortcuts while preserving saved settings, and creates a **RellikRig** desktop shortcut. The installer is unsigned.

To download, check and launch it using PowerShell:

```powershell
$file = 'RellikRig-Windows-1.54-r1-x64-Setup.exe'
Invoke-WebRequest -Uri 'https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/RellikRig-Windows-1.54-r1-x64-Setup.exe' -OutFile $file -ErrorAction Stop
$hash = (Get-FileHash -Path $file -Algorithm SHA256 -ErrorAction Stop).Hash
if ($hash -ne '2b8d6b400cf1dc94fbd15df6a2959f5770428961c9a9bcae710cd927d49de4be') {
    throw 'RellikRig installer checksum mismatch'
}
Start-Process -FilePath (Join-Path $PWD.Path $file) -Wait
```

### Linux Desktop or Headless LAN

**Already installed?** On managed Linux installations with the built-in updater, select **Install and restart** in the dashboard. RellikRig downloads and verifies the update before installing it. Expect a brief mining interruption during restart.

Run the following as your normal rig user. The official installer detects an installed edition first, then selects Desktop in a graphical session or Headless LAN otherwise. It checks the downloaded package before installing and preserves settings during managed upgrades. The desktop installation creates a `rellikrig.desktop` shortcut on your desktop.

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

To choose an edition explicitly, replace the last command inside the block with `bash "$script" desktop` or `bash "$script" headless`. For the optional Linux desktop tuning helper, use `bash "$script" desktop --with-tuning`.

**Manual Linux Desktop install:** download and verify the Desktop archive, then extract it and run its installer as your desktop user:

```bash
echo "d472f8afceef668ac5145a83cccca35f0eea8b1b3249ae1c8bdccd71034f9834  RellikRig-Desktop-Linux-1.54-r1-x86_64.tar.gz" | sha256sum -c -
tar -xzf RellikRig-Desktop-Linux-1.54-r1-x86_64.tar.gz
cd RellikRig-Desktop-Linux-1.54-x86_64
./install.sh
```

**Install Headless LAN with apt:** run the following as your normal rig user on a Debian-based system with apt. It downloads the headless DEB from the official v1.54 r1 release, verifies its SHA-256, and only then installs it with `sudo apt install`. The Debian version 1.54-11 upgrades over 1.54-10. The block stops if the download or the checksum check fails.

```bash
(
  set -eu
  deb=rellikrig-headless-lan_1.54-11_amd64.deb
  curl -fL --proto '=https' --proto-redir '=https' -o "$deb" "https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/$deb"
  echo "a48abde045d6a026ac6a813c5142976dd329fb343ac781f42802e387c29a6b24  $deb" | sha256sum -c -
  sudo apt install "./$deb"
)
```

**Or install Headless LAN with the Linux installer:** this downloads and verifies `install-linux-1.54-r1.sh`, then runs it with the `headless` argument, which downloads the same headless DEB, verifies it, and installs it with apt. A copy of `install-linux.sh` is also in this repository at [`install/install-linux.sh`](install/install-linux.sh).

```bash
(
  set -eu
  script=$(mktemp)
  trap 'rm -f -- "$script"' EXIT
  curl -fsSL https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/install-linux-1.54-r1.sh -o "$script"
  echo "11d256ec4eb9809915a6ac13dd030598ce5dd60f992a779648a577480b389e99  $script" | sha256sum -c -
  bash "$script" headless
)
```

### HiveOS

1. Download [`rellikrig-1.54.4-r1.tar.gz`](https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/rellikrig-1.54.4-r1.tar.gz) and check it with `echo "91f9581d3c872eeaf288e7668641953646ede1897ad0b31a323b834fbc223ab2  rellikrig-1.54.4-r1.tar.gz" | sha256sum -c -`. The matching checksum sidecar is [`rellikrig-1.54.4-r1.tar.gz.sha256`](https://github.com/RellikRig/RellikRig/releases/download/v1.54-r1/rellikrig-1.54.4-r1.tar.gz.sha256). The README inside the HiveOS package still names the earlier file `rellikrig-1.54.4.tar.gz.sha256`; use the command above instead.
2. As the rig user, extract the archive into `/hive/miners/custom`.
3. Create a flight sheet with **Custom miner** named `rellikrig`, and leave **Installation URL** empty for a local install.
4. Set the wallet and worker template to `%WAL%.%WORKER_NAME%`, password `x`, and the pool URL for the coin:

| Coin | Pool URL | Optional extra config |
|---|---|---|
| NEB | `stratum+ssl://neb.rellik.dev:3445` | `--devices 0,2` |
| Pearl | `stratum+ssl://pearl.rellik.dev:3333` | `--devices 1` |
| CAMO | `stratum+ssl://camo.rellik.dev:4242` | `--threads 4` |

By default, each HiveOS installation runs one algorithm at a time, with the optional combined NEB and CAMO mode described below. HiveOS keeps control of clocks and fans. Allow at least 2.5 GiB of free RAM for CAMO.

NEB payout currency: a NEB flight sheet can be paid in NEB, PEARL, SOL, LTC, ETH or USDT on Solana. BTC payouts are not live on Rellik Pool yet and are rejected with a message. Put the payout address in the wallet template, with `.worker` if wanted, and prefix it with the payout currency:

```
PEARL:YOUR_PEARL_ADDRESS.WORKER
SOL:YOUR_SOLANA_ADDRESS.WORKER
USDT:YOUR_SOLANA_ADDRESS.WORKER
LTC:YOUR_LITECOIN_ADDRESS.WORKER
ETH:YOUR_ETHEREUM_ADDRESS.WORKER
```

A PEARL, LTC or ETH address without a prefix is detected from its format. A bare Solana address can be SOL or USDT, so select one in Extra config, for example `--neb-payout-asset USDT`. `--neb-payout-asset` accepts `NEB`, `PEARL`, `SOL`, `LTC`, `ETH` or `USDT`, and it must agree with a prefix in the template. An empty `--neb-payout-asset` is rejected. Alternate payouts need the Rellik Pool TLS endpoints `stratum+ssl://neb.rellik.dev:3445` or `stratum+ssl://neb.rellik.dev:3443`. Native NEB flight sheets are unchanged. The same wallet rules apply to the optional combined NEB and CAMO mode, which keeps its separate CAMO address.

Optional combined NEB and CAMO: on a NEB HiveOS flight sheet, put `--camo-wallet YOUR_CAMO_ADDRESS` in Extra config to mine NEB on the GPUs and CAMO on the CPU at the same time, each to its own wallet. Optional `--camo-threads`, `--camo-pool`, and `--camo-api-port` set the CAMO thread count, pool, and stats port. If `--camo-threads` is omitted, CAMO uses the available logical CPUs minus 2, or 1 CPU when 2 or fewer are available. The default combined CAMO pool is `stratum+ssl://camo.rellik.dev:4242`, matching CAMO-only mode. Existing single-coin NEB, Pearl, and CAMO flight sheets are unchanged.

NEB stats stay unchanged. CAMO hashrate and accepted/rejected shares are reported in the HiveOS dual-mining fields `algo2`, `hs2`, `hs_units2`, `total_khs2`, and `ar2`.

### Remote Ubuntu/Debian setup over SSH

The headless edition runs mining and the web dashboard on the rig. Manage it from a browser on your local network without installing a desktop environment or leaving an SSH session open.

1. On the rig's console, enable SSH if necessary:

   ```bash
   sudo apt update && sudo apt install openssh-server
   sudo systemctl enable --now ssh
   hostname -I
   ```

2. Connect from your PC, replacing the example with your rig's username and private LAN IP:

   ```bash
   ssh rig@192.168.1.50
   ```

3. For NVIDIA GPU mining, check that `nvidia-smi` lists your cards. Install the headless package in the SSH session with `sudo apt install ./rellikrig-headless-lan_1.54-11_amd64.deb`, or run the Linux installation block above with `bash "$script" headless` as its final command.
4. Follow the printed setup instructions. If a fresh install asks for a particular account and address, run the command below as the rig user. Skip this if the service is already configured and active.

   ```bash
   hostname -I
   printf 'Rig LAN IP: '
   IFS= read -r RIG_IP
   sudo rellikrig-headless-lan-setup --user "$(id -un)" --bind "$RIG_IP" --password-in-browser
   systemctl status rellikrig-headless.service --no-pager
   ```

5. Open the printed HTTPS dashboard address on a device on the same LAN. Verify the rig's certificate fingerprint. If requested, run `rellikrig-cli setup-code` as the rig account, enter the one-time code and set a dashboard password.

Keep the dashboard on your private network. No public tunnel or router port forwarding is required.

### Start mining

1. Open **Settings → Pool**.
2. Choose your coin and enter your own receiving address, worker and pool.
3. Enable the GPUs or CPU threads you want to use. Configure the independent CPU coin, rotation or a backup pool if needed.
4. Save settings and select **Start miner**.
5. Check the dashboard for fresh hashrate and accepted shares.

### Git repository

The public repository contains documentation, media and release downloads. RellikRig is supplied as a compiled application. Cloning is optional and does not install the miner.

```bash
git clone --depth 1 https://github.com/RellikRig/RellikRig.git
cd RellikRig
```

## Developer fees

| Mode | Official Rellik Pool | Other supported pools |
|---|---:|---:|
| NEB | **0%** | 2% |
| Pearl | **0%** | 2% |

Pool fees are separate. NEB rotation preserves the external-pool fee allocation without charging developer time for mining on RellikPool.

## NOCK merge mining (beta)

On supported Linux configurations, select Pearl and enable NOCK in **Settings → Merge Mining**, enter your own NOCK receiving address and save.

NOCK availability depends on compatible pool work. Mining may fall back to Pearl only, and NOCK stats may lag. The dashboard distinguishes received jobs and local shared work from pool-confirmed NOCK receipts. Pool credit and wallet payouts are separate. **Windows NOCK merge mining is unavailable in v1.54.**

## Compatibility, testing and known limitations

- The public v1.54 CUDA packages cover RTX 20, 30, 40 and 50 series with optimized paths for selected cards and fallback paths for other supported models. This is architecture coverage; individual card and driver combinations still need qualification.
- The v1.54 r1 NEB payout hotfix was checked offline.
- v1.54-r10 was checked with a Windows upgrade and live check, Linux desktop live mining, a headless apt upgrade with live mining, and offline HiveOS package checks. Settings, wallets and saved clock profiles were preserved in the upgrade checks. HiveOS was not installed on a live rig.
- Earlier Windows CUDA 716 / GPU reset faults seen under v1.53 and a v1.54 test build remain unresolved.
- CPU temperature and power readings depend on available sensors. Where supported, CPU thermal protection can pause work when the processor gets too hot. On Windows, a compatible local HWiNFO sensor feed can provide readings; confirm that temperature is displayed before relying on a cutoff.
- GPU tuning depends on the card and driver. Use stock settings if needed. After an engine change, saved NEB profiles may require revalidation.
- Pool-side stale shares are possible during job changes or network delays. NOCK remains beta and is not available on Windows.
- Windows Setup is unsigned. Download only from the official release and verify the matching SHA-256.

<details>
<summary><strong>Earlier benchmarks and interface previews</strong></summary>

The following were measured or captured in earlier releases and are retained for reference. They are not v1.54 performance guarantees.

**Windows v1.41 Beta — RTX 5080, 30-minute Pearl benchmark averages**

| Profile | Pearl hashrate | Board power | Efficiency | GPU temperature |
|---|---:|---:|---:|---:|
| Fastest | 253.50 TH/s | 386.29 W | 656.26 GH/J | 74.72 °C |
| Balanced | 241.10 TH/s | 305.98 W | 787.97 GH/J | 67.35 °C |
| Efficient | 232.32 TH/s | 270.00 W | 860.46 GH/J | 64.27 °C |

Earlier per-card mining profiles were exercised on the RTX 2070, RTX 3070 and RTX 5080. Older NVIDIA measurements include H100 SXM (221.98 TH/s), RTX PRO 4500 Blackwell (154.96 TH/s), and RTX A6000 (89.13 TH/s) for Pearl. Results depend on workload, driver, clocks and cooling.

[Multi-GPU dashboard](docs/media/Multipooldashboard.jpg) · [Per-GPU pool settings](docs/media/Multipool.jpg) · [GPU tuning](docs/media/Autotune5080.jpg)

[Fastest profile example](docs/media/profile-fastest-5080.png) · [Efficient profile example](docs/media/profile-efficient-5080.png) · [30-minute results](docs/media/benchmark-30-minute-results.png) · [Benchmark history](docs/media/benchmark-30-minute-history.png)

[Earlier headless dashboard](docs/media/headless-dashboard.jpg) · [Headless AutoTune](docs/media/headless-autotune.jpg) · [Headless benchmarks](docs/media/headless-benchmarks.jpg) · [v1.41 headless installation guide](headless-web/INSTALL-UBUNTU.md)

[Earlier v1.3 demonstration GIF](docs/media/RellikRig-v1.3-beta.gif) · [Video](docs/media/RellikRig-v1.3-beta.mp4)

</details>

<details>
<summary><strong>Earlier versions and legacy downloads</strong></summary>

[All releases](https://github.com/RellikRig/RellikRig/releases) · [v1.52](https://github.com/RellikRig/RellikRig/releases/tag/v1.52) · [v1.51](https://github.com/RellikRig/RellikRig/releases/tag/v1.51) · [v1.41](https://github.com/RellikRig/RellikRig/releases/tag/v1.41)

| Platform | Earlier download | Version |
|---|---|---|
| Windows x64 | [Portable EXE](https://github.com/RellikRig/RellikRig/releases/download/v1.23b-rc/RellikRig-Windows-1.23b-RC.exe) | v1.23b RC |
| Linux x86-64 | [AppImage](https://github.com/RellikRig/RellikRig/releases/download/v1.23b-rc/RellikRig-1.23b-x86_64.AppImage) | v1.23b |
| Ubuntu amd64 | [DEB package](https://github.com/RellikRig/RellikRig/releases/download/v1.23b-rc/rellikrig_1.23b_amd64.deb) | v1.23b |
| macOS Apple Silicon | [Earlier preview assets](https://github.com/RellikRig/RellikRig/releases/tag/v1.23a-rc1#assets) | v1.23a RC1 |

Use the exact release's checksums: [v1.23b SHA256SUMS](https://github.com/RellikRig/RellikRig/releases/download/v1.23b-rc/SHA256SUMS) or [v1.23a RC1 assets](https://github.com/RellikRig/RellikRig/releases/tag/v1.23a-rc1#assets). [v1.22 downloads](https://github.com/RellikRig/RellikRig/releases/tag/v1.22) remain available. Platform and hardware support varies by release.

</details>

## Support and community

- **Website:** [rellik.dev](https://rellik.dev)
- **Pools:** [Rellik Pool — NEB](https://neb.rellik.dev) · [Rellik Pool — Pearl](https://pearl.rellik.dev)
- **Email / bug reports:** [rellikdev@gmail.com](mailto:rellikdev@gmail.com)
- **Discord:** [RellikRig community channel](https://discord.com/channels/1583060408170848309/1583060466417278986)
- **X / Twitter:** [@rellikdev](https://x.com/rellikdev)
- **TikTok:** [@rellik.dev](https://www.tiktok.com/@rellik.dev)
- **Reddit:** [u/RellikDev](https://www.reddit.com/u/RellikDev)

For troubleshooting, include your RellikRig version, operating system, device and driver, selected coin and pool, and what happened. Use the diagnostics export in Settings when helpful. Review diagnostics before sharing them; never include private keys, seed phrases or credentials. See [SUPPORT.md](SUPPORT.md).

---

[Proprietary license and third-party notices](LICENSING.md)
