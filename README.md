<div align="center">

<a href="https://noorjahan.hamim2964.workers.dev/"><img src=".github/assets/banner.png" alt="Noorjahan, a theme for qBittorrent by chiefhamim" width="100%"></a>

<br>

**A calmer, evenly spaced theme for qBittorrent.**<br>
Light and Dark · Regular and Compact · a matching Web UI

<br>

[![Version](https://img.shields.io/badge/version-1.3.3-1D786B?style=flat-square)](CHANGELOG.md)
[![qBittorrent](https://img.shields.io/badge/qBittorrent-4.6%2B-55514C?style=flat-square)](https://www.qbittorrent.org)
[![Web UI](https://img.shields.io/badge/Web%20UI-5.2%2B-55514C?style=flat-square)](https://noorjahan.hamim2964.workers.dev/#webui)
[![License](https://img.shields.io/badge/license-GPL--2.0-55514C?style=flat-square)](LICENSE)

<b><a href="https://noorjahan.hamim2964.workers.dev/#download">Download</a></b>
&nbsp;&nbsp;·&nbsp;&nbsp;
<a href="https://noorjahan.hamim2964.workers.dev/#tour">Live demo</a>
&nbsp;&nbsp;·&nbsp;&nbsp;
<a href="https://noorjahan.hamim2964.workers.dev/#compare">Before &amp; after</a>
&nbsp;&nbsp;·&nbsp;&nbsp;
<a href="CHANGELOG.md">Changelog</a>

</div>

> [!IMPORTANT]
> **This is a macOS port of [Noorjahan for qBittorrent](https://github.com/chiefhamim/noorjahan-qbittorrent) by chiefhamim.** The original is made for Windows; this fork adds Mac versions of the four desktop themes and a Mac installer. The download links and the other pictures further down belong to the original. There is no ready-made Mac download yet: [build and install it](#install-on-a-mac) with the steps below.

<p align="center">
  <img src=".github/assets/mac/main-light.png" alt="Main window on macOS, Light" width="49%">
  <img src=".github/assets/mac/main-dark.png" alt="Main window on macOS, Dark" width="49%">
</p>
<p align="center">
  <img src=".github/assets/mac/preferences-light.png" alt="Preferences on macOS, Light" width="49%">
  <img src=".github/assets/mac/preferences-dark.png" alt="Preferences on macOS, Dark" width="49%">
</p>

<p align="center"><sub>qBittorrent 5.2.3 on macOS, Light and Dark.</sub></p>

## Install on a Mac

You need Python 3.12 or newer. Open qBittorrent once if you never have, then quit it (`Cmd+Q`) and run:

```bash
git clone https://github.com/acolombo11/noorjahan-qbittorrent
cd noorjahan-qbittorrent
python3 -m venv .venv && .venv/bin/pip install PySide6-Essentials
.venv/bin/python src/build.py --mac "$(find "$PWD/.venv" -name rcc -type f | head -1)"
cp setup/install-mac.sh dist/ && bash dist/install-mac.sh
```

The installer copies the themes, backs up `qBittorrent.ini` and asks which theme to turn on. For the exact look, install the free [Inter](https://rsms.me/inter/) font first; without it the theme uses the macOS system font.

<br>

<p align="center">
  <a href="https://ibb.co.com/album/y6b6dZ">
    <img src=".github/assets/hero/main.webp" alt="Noorjahan main window downloading, switching between Light and Dark" width="100%">
  </a>
</p>

<p align="center"><sub>Light and Dark, live from the <a href="https://noorjahan.hamim2964.workers.dev/#tour">website demo</a>.</sub></p>

<br>

## <picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/headings/what-it-changes-dark.svg"><img src=".github/assets/headings/what-it-changes-light.svg" alt="What it changes" height="31"></picture>

**Warm stone surfaces, one teal accent, and 8 px of breathing room everywhere.** Colour only appears when something is happening.

<table>
<tr>
<td width="33%" valign="top"><b>Card layout</b><br><sub>Sidebar, transfer list, details and status bar sit on one even 8 px grid with soft corners.</sub></td>
<td width="33%" valign="top"><b>88 outline icons</b><br><sub>Recoloured Fluent UI icons across the toolbar, menus, dialogs and all 14 torrent states.</sub></td>
<td width="33%" valign="top"><b>Colour with meaning</b><br><sub>Blue downloads, green seeds, amber waits, red errors. Everything else stays neutral.</sub></td>
</tr>
<tr>
<td valign="top"><b>Quiet progress</b><br><sub>Slim underline bars that can follow each row's state colour, plus a rocket / turtle speed switch.</sub></td>
<td valign="top"><b>Regular or Compact</b><br><sub>Same look with 35 px rows and 9 pt text, so more torrents fit on screen.</sub></td>
<td valign="top"><b>Everywhere you look</b><br><sub>Main window, Options, Add Torrent, Torrent Creator and a Web UI that follows your system theme.</sub></td>
</tr>
</table>

## <picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/headings/gallery-dark.svg"><img src=".github/assets/headings/gallery-light.svg" alt="Gallery" height="31"></picture>

<p align="center">
  <a href="https://ibb.co.com/VWftgSbG"><img src=".github/assets/gallery/01-pc-main-light.png" alt="Main window, Light" width="47%"></a>&nbsp;&nbsp;&nbsp;
  <a href="https://ibb.co.com/0pzzVD7R"><img src=".github/assets/gallery/02-pc-main-dark.png" alt="Main window, Dark" width="47%"></a>
</p>
<p align="center">
  <a href="https://ibb.co.com/svD50TPc"><img src=".github/assets/gallery/03-pc-options-light.png" alt="Options, Light" width="47%"></a>&nbsp;&nbsp;&nbsp;
  <a href="https://ibb.co.com/Mk2DrCx8"><img src=".github/assets/gallery/04-pc-options-dark.png" alt="Options, Dark" width="47%"></a>
</p>
<p align="center">
  <a href="https://ibb.co.com/Z6BHZCKp"><img src=".github/assets/gallery/05-webui-light.png" alt="Web UI, Light" width="47%"></a>&nbsp;&nbsp;&nbsp;
  <a href="https://ibb.co.com/RGVgLSKb"><img src=".github/assets/gallery/06-webui-dark.png" alt="Web UI, Dark" width="47%"></a>
</p>

<p align="center"><sub>Click any shot for full size · <a href="https://ibb.co.com/album/y6b6dZ">Full album</a> · <a href="https://noorjahan.hamim2964.workers.dev/#compare">Interactive before &amp; after</a></sub></p>

## <picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/headings/install-dark.svg"><img src=".github/assets/headings/install-light.svg" alt="Install" height="31"></picture>

Everything is free on the **[website](https://noorjahan.hamim2964.workers.dev/#download)** and attached to every **[GitHub release](https://github.com/chiefhamim/noorjahan-qbittorrent/releases/latest)** with a `SHA256SUMS.txt`.

### <picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/headings/desktop-dark.svg"><img src=".github/assets/headings/desktop-light.svg" alt="Desktop · Windows 10 &amp; 11" height="24"></picture>

**The easy way.** Download `Noorjahan-Setup.zip`, extract it and run **`Install Noorjahan.cmd`**. It installs all four themes and the [Inter](https://rsms.me/inter/) font for your user (no admin needed), backs up `qBittorrent.ini`, and can switch the theme on for you. Run it again for a new release: it offers to update the Noorjahan theme you already use and moves older theme files into an `Older Noorjahan versions` folder (nothing is deleted).

Every theme file carries its version, for example `Noorjahan Dark Compact-1.3.2.qbtheme`, so **Tools › Options › Behavior** always shows which build you are on.

<details>
<summary><b>By hand</b></summary>
<br>

1. Download one `.qbtheme` (Light, Dark, Light Compact or Dark Compact, for example `Noorjahan-Dark-Compact-1.3.2.qbtheme`) and keep it somewhere permanent, such as `%APPDATA%\qBittorrent\themes`.
2. In **Tools › Options › Behavior**, tick **Use custom UI theme** and pick the file.
3. On the same page, set **Style** to **`windows11`** (`windowsvista` on Windows 10), then restart qBittorrent. The Style option arrived in qBittorrent 5.0.1; on older versions skip this step.

The theme works without Inter and falls back to Segoe UI. Inter gives the exact spacing it was designed with.

</details>

<details>
<summary><b>macOS (experimental)</b></summary>
<br>

Build the Mac themes (see *Build from source*), put `setup/install-mac.sh` next to them, quit qBittorrent and run `bash install-mac.sh`. By hand: in **Preferences › Behavior** choose a `Mac` `.qbtheme`, set **Style** to **`Fusion`** and **Color scheme** to match, then restart.

Use the files with `Mac` in the name. Qt counts 72 points to the inch on macOS and 96 on Windows, so the Windows files show text about 25% too small there.

Checked on a Mac with qBittorrent 5.2.3 and 5.3.2. Some things are up to macOS, Qt or qBittorrent, not the theme: the title bar keeps its system grey, menus have no icons and underline their shortcut letters, and up to 5.2 the toolbar has gaps instead of separator lines.

</details>

> [!TIP]
> In **Behavior › Transfer List**, turn on **Make progress bars follow text colors** so every bar matches its torrent: blue while downloading, green while seeding.

### <picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/headings/web-ui-dark.svg"><img src=".github/assets/headings/web-ui-light.svg" alt="Web UI" height="24"></picture>

1. Download `Noorjahan-WebUI.zip` and extract it.
2. In **Tools › Options › Web UI**, tick **Use alternative WebUI** and pick the `Noorjahan-WebUI` folder.
3. Hard-refresh the page (`Ctrl+F5`).

To add torrents, drop `.torrent` files (one or many), magnet links or torrent URLs anywhere on the page. One file opens the Add Torrent dialog; several ask whether to add them all or review each one. Hold **Shift** while dropping to add them straight away with your default settings.

To work on several torrents at once, tick the checkboxes at the start of each row (Shift+click ticks a range, the header box ticks everything shown), or press on an empty part of a row and drag a box across the rows you want (hold **Ctrl** to add to what is already selected, `Esc` to cancel). A bar at the bottom of the list shows how many are selected, with **Start**, **Stop**, **Force start**, **Force recheck**, **Remove** and **⋯** for everything else in the right-click menu. Don't need the checkboxes? Right-click a column header and untick **Checkboxes**.

<details>
<summary><b>Updating the Web UI</b></summary>
<br>

From 1.2.4 the Web UI checks GitHub once a day and shows a small notice when a newer release is out. It never installs anything by itself, because qBittorrent can't let a web page write to its own folder. Turn the check off with **Stop checking** in the notice or **Help › Noorjahan update check**. The check is a plain request to `api.github.com`, so GitHub sees your IP address; no cookies or referrer are sent, and the setting stays in your browser.

To update, run the updater. It finds your `Noorjahan-WebUI` folder from qBittorrent's settings, checks the download's SHA-256, keeps the old folder as a backup and swaps in the new one. Reload the page; qBittorrent does not need a restart.

**Windows (PowerShell)**
```powershell
irm https://github.com/chiefhamim/noorjahan-qbittorrent/releases/latest/download/update-webui.ps1 -OutFile update-webui.ps1
powershell -ExecutionPolicy Bypass -File .\update-webui.ps1
```

**Linux / Raspberry Pi** (as the user that owns the folder)
```bash
curl -fsSLO https://github.com/chiefhamim/noorjahan-qbittorrent/releases/latest/download/update-webui.sh
bash update-webui.sh
```

Options: `-Path` / `--path` to name the folder, `-Check` / `--check` to only look, `-Yes` / `--yes` to skip the question, `-KeepBackups` / `--keep-backups` (default 3).

The desktop `.qbtheme` can't be swapped while qBittorrent runs, so it has no in-app notice: run the new `Noorjahan-Setup.zip` (or pick the new file in Options) and restart qBittorrent.

</details>

<details>
<summary><b>Direct download links</b></summary>
<br>

The setup, the Web UI and the updater scripts keep the same names every time, so the newest one is always at:

```
https://github.com/chiefhamim/noorjahan-qbittorrent/releases/latest/download/<file name>
```

`Noorjahan-Setup.zip` · `Noorjahan-WebUI.zip` · `update-webui.ps1` · `update-webui.sh` · `SHA256SUMS.txt`

From 1.3.2 the theme files carry their version (`Noorjahan-Light-1.3.2.qbtheme`, `Noorjahan-Dark-1.3.2.qbtheme`, `Noorjahan-Light-Compact-1.3.2.qbtheme`, `Noorjahan-Dark-Compact-1.3.2.qbtheme`), so take them from the [latest release](https://github.com/chiefhamim/noorjahan-qbittorrent/releases/latest) or the [website](https://noorjahan.hamim2964.workers.dev/#download).

</details>

## <picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/headings/compatibility-dark.svg"><img src=".github/assets/headings/compatibility-light.svg" alt="Compatibility" height="31"></picture>

| | Works on | Looks best on | Platform |
| :-- | :-- | :-- | :-- |
| **Desktop theme** | qBittorrent **4.6.0** and newer | 5.0.1 and newer | Windows 10 & 11, with or without Inter |
| **Web UI** | qBittorrent **5.2.0** and newer | 5.2.x and 5.3.0 | Windows & Linux, tested on qBittorrent-nox on a Raspberry Pi 4 |

<details>
<summary><b>How these were tested, and what older versions miss</b></summary>
<br>

Fourteen qBittorrent releases from 4.2.5 to 5.3.0 were run in a sandbox with every theme and compared against 5.3.0.

- **Desktop, 5.0.1 and newer:** identical to 5.3.0.
- **Desktop, 4.6.0 to 5.0.0:** the same look, but these versions have no Style option. 5.0.0 picks `windows11` by itself on Windows 11; 4.6 uses `windowsvista`, so menus and drop-downs keep square corners.
- **Desktop, 4.5.x and older:** not supported. Text turns bold and the sidebar loses its card, and 4.4 and older use different icon names, so about 75 icons stay stock.
- **Web UI, 5.0.x and 5.1.x:** it loads, but these versions lack parts of the Web UI API it uses. Saved Web UI settings, the Add Torrent dialog's torrent preview and piece availability fail, and the tracker error count reads NaN.
- **Web UI, 4.6.x:** Start and Stop do nothing (the API calls them pause and resume there).

</details>

<details>
<summary><b>Build from source</b></summary>
<br>

The repo holds the theme source (`src/`), the Windows installer (`setup/`) and the Web UI fonts (`fonts/`). Install `PySide6-Essentials` (it ships `rcc.exe`) and run:

```bash
python src/build.py <path-to-rcc.exe>
```

Add `--mac` for the macOS bundles (`Noorjahan Light Mac-1.3.2.qbtheme` and so on).

This writes `build/light`, `build/dark`, `build/light-compact`, `build/dark-compact` and the four bundles in `dist/`, named with the `VERSION` set in `src/build.py` (`Noorjahan Light-1.3.2.qbtheme` and so on).

</details>

## <picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/headings/credits-dark.svg"><img src=".github/assets/headings/credits-light.svg" alt="Credits &amp; License" height="31"></picture>

Noorjahan's architecture, visual design, Qt stylesheet, icon recolouring, Web UI restyle, and installer are by [chiefhamim](https://github.com/chiefhamim) and are licensed under [GPL-2.0-or-later](LICENSE). Not affiliated with the qBittorrent project.

| Component | Source | License |
| :--- | :--- | :--- |
| Base app & Web UI | [qBittorrent](https://www.qbittorrent.org) | GPL-2.0-or-later |
| Icons (86 of 88) | [Fluent UI System Icons](https://github.com/microsoft/fluentui-system-icons) by Microsoft | MIT |
| Magnet icons (2 of 88) | [Lucide](https://lucide.dev) | ISC |
| Typefaces | [Inter](https://rsms.me/inter/) · [Geist](https://vercel.com/font) | SIL OFL 1.1 |

<br>

---

<p align="center">
  <sub>In loving memory of my mother, <strong>Noorjahan</strong> (نور جهان — <em>light of the world</em>) · 9 July 2026</sub>
</p>
