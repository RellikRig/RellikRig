# RellikRig

**Mine smarter. Game when you want. Manage every card from one dashboard.**

RellikRig is a desktop and remote mining application built for everyday PCs and dedicated multi-GPU rigs. Choose your coin, choose the devices you want to mine with, and let RellikRig help you manage performance, power and pool connections.

**Latest release: [RellikRig v1.52](https://github.com/RellikRig/RellikRig/releases/tag/v1.52) — Windows r38 and Linux Desktop / Headless LAN r38**

[Download](https://github.com/RellikRig/RellikRig/releases/tag/v1.52) · [Install or update](#download-and-quick-start) · [What's new](#whats-new-in-v152) · [Release notes](CHANGELOG.md) · [Rellik.dev](https://rellik.dev)

**0% developer fee for NEB and Pearl on the official Rellik Pool.** Pool fees are separate.

![RellikRig v1.52 dashboard showing NEB CPU and GPU mining, earnings estimates, device statistics and live console](docs/media/v1.52/Dashboard.webp)

*Example mining session. Hashrate, power and earnings shown in screenshots are observations or estimates, not guaranteed results.*

## What's new in v1.52

- **Better NEB mining:** Mine with supported NVIDIA GPUs, your CPU, or both. Updated mining paths cover RTX 20 through 50 series, with tuning for selected cards.
- **Pool Rotation:** Move between two compatible pools using a timer, job count, NEB model changes or supported Pearl matrix changes.
- **Smarter AutoTune:** Compare GPU settings using the same recorded NEB workload, then check the selected profiles against live pool work.
- **Live earnings and wallet stats:** See estimated NEB and USD earnings from your live hashrate, compare saved benchmarks, and view pool workers, block maturity and recorded payouts.
- **Cleaner dashboard:** More compact CPU and GPU cards, a resizable console, clearer device readings, refreshed network charts and a collapsible sidebar.
- **Improved first run and startup:** Fresh installs open the wallet settings with NEB and RellikPool selected. Configured rigs open directly on the dashboard. Desktop shortcuts and startup controls are available.
- **Improved connection handling:** Better recovery from changing or missing work, with pool switching coordinated around tuning, benchmarks and pending shares.
- **Linux app updates:** Install and restart from the dashboard, with a short tray startup delay and improved dashboard reopening.
- **Configurable NEB difficulty:** GPU and independent CPU workers have their own starting-difficulty settings; pools may adjust these after connecting.

See the [v1.52 release notes](https://github.com/RellikRig/RellikRig/releases/tag/v1.52) for the complete release details and current downloads.

## Supported coins

| Coin | Mining options |
|---|---|
| **NEB — Neural Engine Byte** | GPU only, CPU only, or GPU + CPU as independent workers. An experimental shared-ticket option is available on compatible configurations. |
| **Pearl (PRL)** | NVIDIA GPU mining on compatible pools. |
| **Pearl + NOCK** | Optional merge mining (beta) on supported Linux configurations and compatible pools. Windows NOCK merge mining is currently unavailable. |
| **Quantus (QTC)** | GPU mining through a supported pool or a configured private Quantus node. QTC uses the GPU's current clocks. |

The available devices, tuning controls and pool options depend on the selected coin, hardware and platform.

## Multi-GPU support

**Run several supported graphics cards together, or keep one free for gaming.** RellikRig detects your GPUs, remembers which cards you enable and gives each card its own controls and stats.

- Select which GPUs mine and view the speed, power, temperature, efficiency, clocks, memory use and shares for each card.
- Use one pool for the whole rig or assign compatible pools to individual GPUs.
- Configure independent NEB CPU mining, including the number of CPU threads to use.
- See CPU usage, clock speeds, RAM, power, temperature and share counts where supported readings are available.
- Keep mining in the background with desktop idle mining, pause/resume, system tray controls and optional startup preferences.

![RellikRig v1.52 pool settings with GPU and CPU mining, per-GPU pool assignments and backup pool options](docs/media/v1.52/PoolSettings.webp)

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

![RellikRig v1.52 Pool Rotation settings showing Off, Timer, Jobs and Model modes](docs/media/v1.52/PoolHopper.webp)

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

![RellikRig v1.52 GPU tuning settings with profile selection, saved results and Tune all GPUs](docs/media/v1.52/AutoTune.webp)

GPU tuning requires supported hardware and driver controls, plus administrator authorization for the tuning helper. Start at stock settings if your driver is unstable. Linux LACT suspension options apply to all GPUs, as labeled. Driver failures can require manual recovery or a reboot. Rerun AutoTune if the application skips saved NEB clocks after an engine update.

## Benchmarks, earnings and pool stats

**Windows and Linux r38**

The dashboard service checks Pearl and QTC once a minute, even with the browser closed. It keeps up to 600 readings per metric in memory for up to 24 hours. Restarting the service clears this history. Pearl network hashrate and difficulty change with each new block.

RellikRig remembers the selected NEB profile for each GPU. Select a saved benchmark to view that GPU’s charts. New benchmarks save measurements even when continuous history is off. Older results without a timeline show recorded minimum, average and maximum values when available. Choose a time window to return to rolling history.

Compare real mining measurements instead of guessing from a single hashrate reading.

- Record performance history and run benchmarks to compare hashrate, watts, efficiency, temperature, share results and stability.
- Compare estimated NEB earnings using a live rate or a saved benchmark.
- Review wallet stats, pool workers, pending block maturity and recorded payouts.
- View Pearl, NEB and QTC network charts and export saved benchmark results as CSV or JSON.

![RellikRig v1.52 benchmark history and NEB earnings estimator displaying previously saved test results](docs/media/v1.52/Benchmark.webp)

The earnings calculator estimates gross rewards before fees. Actual earnings depend on network difficulty, price, pool rules, accepted work and uptime. Saved results can include earlier RellikRig versions; the screenshot above includes a v1.51 result.

## Download and quick start

Download compiled packages from the [official v1.52 release](https://github.com/RellikRig/RellikRig/releases/tag/v1.52).

| Platform | Download |
|---|---|
| Windows x64 | [Windows Setup (.exe)](https://github.com/RellikRig/RellikRig/releases/download/v1.52/RellikRig-Windows-1.52-r38-x64-Setup.exe) |
| Linux Desktop x86-64 | [AppImage](https://github.com/RellikRig/RellikRig/releases/download/v1.52/RellikRig-Desktop-Linux-1.52-r38-x86_64.AppImage) |
| Ubuntu / compatible Debian desktop amd64 | [Desktop Setup (.deb)](https://github.com/RellikRig/RellikRig/releases/download/v1.52/rellikrig-desktop-setup_1.52-38_amd64.deb) |
| Ubuntu / compatible Debian server amd64 | [Headless LAN (.deb)](https://github.com/RellikRig/RellikRig/releases/download/v1.52/rellikrig-headless-lan_1.52-38_amd64.deb) |
| Verification | [SHA-256 checksums](https://github.com/RellikRig/RellikRig/releases/download/v1.52/SHA256SUMS.txt) |

Linux requires **glibc 2.38 or newer**, systemd and a working NVIDIA driver for GPU mining and tuning. Ubuntu 24.04 or newer is a suitable starting point for the headless package. Available tuning and telemetry vary by GPU and driver. No new macOS package is included in v1.52.

### Windows

Close RellikRig from the system tray before updating. Download Windows Setup, verify it against the checksum list, and run it. Setup refreshes managed files and shortcuts while preserving saved settings. The installer is unsigned.

To download, check and launch it using PowerShell:

```powershell
$file = 'RellikRig-Windows-1.52-r38-x64-Setup.exe'
Invoke-WebRequest -Uri 'https://github.com/RellikRig/RellikRig/releases/download/v1.52/RellikRig-Windows-1.52-r38-x64-Setup.exe' -OutFile $file -ErrorAction Stop
$hash = (Get-FileHash -Path $file -Algorithm SHA256 -ErrorAction Stop).Hash
if ($hash -ne 'af9f8175b5b8f03600dca539c25cbca9cdc2a3bd9ec75d284c714a542c95e94e') {
    throw 'RellikRig installer checksum mismatch'
}
Start-Process -FilePath (Join-Path $PWD.Path $file) -Wait
```

### Linux Desktop or Headless LAN

**Already installed?** On managed Linux installations with the built-in updater, select **Install and restart** in the dashboard. RellikRig downloads and verifies the update before installing it. Expect a brief mining interruption during restart. Desktop supports a short tray startup delay and reloads the dashboard after a confirmed restart. The headless edition includes the updated dashboard.

If an earlier build only offers **Download update**, run the verified installer below once. For a manual Desktop upgrade, exit RellikRig from the tray first and make the AppImage executable. Reopening the same build opens the dashboard in a dedicated Chrome or Chromium window when available.

Run the following as your normal rig user. The official installer detects an installed edition first, then selects Desktop in a graphical session or Headless LAN otherwise. It checks the downloaded package before installing and preserves settings during managed upgrades.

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

To choose an edition explicitly, replace the last command inside the block with `bash "$script" desktop` or `bash "$script" headless`. For the optional Linux desktop tuning helper, use `bash "$script" desktop --with-tuning`.

You can also download and verify the AppImage manually, make it executable and launch it as your desktop user. For the verified Desktop Setup DEB, use `sudo apt install ./rellikrig-desktop-setup_1.52-38_amd64.deb`, then open **RellikRig Setup** from the application menu.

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

3. For NVIDIA GPU mining, check that `nvidia-smi` lists your cards. Run the Linux installation block above in the SSH session with `bash "$script" headless` as its final command.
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
3. Enable the GPUs or CPU threads you want to use. Configure rotation or a backup pool if needed.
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
| NEB | **0%** | 2% of active mining time on external pools |
| Pearl | **0%** | 2% |

Pool fees are separate. NEB rotation preserves the external-pool fee allocation without charging developer time for mining on RellikPool. Check the selected QTC pool or node for its own terms.

## NOCK merge mining (beta)

On supported Linux configurations, select Pearl and enable NOCK in **Settings → Merge Mining**, enter your own NOCK receiving address and save.

NOCK availability depends on compatible pool work. Mining may fall back to Pearl only, and NOCK stats may lag. The dashboard distinguishes received jobs and local shared work from pool-confirmed NOCK receipts. Pool credit and wallet payouts are separate. **Windows NOCK merge mining is unavailable in v1.52.**

## Compatibility, testing and known limitations

- The public v1.52 CUDA packages cover RTX 20, 30, 40 and 50 series with optimized paths for selected cards and fallback paths for other supported models. This is architecture coverage; individual card and driver combinations still need qualification.
- Linux r38 fresh installs, upgrades, repeated launches, rollback and downgrade protection were checked in isolated environments. Headless LAN installation and upgrades passed isolated checks. Windows installer, upgrade, dashboard and runtime checks included Wine and simulated device tests. Native Windows GPU and sensor coverage, final-package live stability and external Pearl pool testing remain limited.
- CPU temperature and power readings depend on available sensors. Where supported, CPU thermal protection can pause work when the processor gets too hot. On Windows, a compatible local HWiNFO sensor feed can provide readings; confirm that temperature is displayed before relying on a cutoff.
- GPU tuning depends on the card and driver. Use stock settings if needed. QTC uses current GPU clocks. After an engine change, saved NEB profiles may require revalidation.
- Pool-side stale shares are possible during job changes or network delays. NOCK remains beta and is not available on Windows.
- Windows Setup is unsigned. Download only from the official release and verify the matching SHA-256 file.

<details>
<summary><strong>Earlier benchmarks and interface previews</strong></summary>

The following were measured or captured in earlier releases and are retained for reference. They are not v1.52 performance guarantees.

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

[All releases](https://github.com/RellikRig/RellikRig/releases) · [v1.51](https://github.com/RellikRig/RellikRig/releases/tag/v1.51) · [v1.41](https://github.com/RellikRig/RellikRig/releases/tag/v1.41)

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

