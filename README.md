# shellfetch

**A small Neofetch/Fastfetch-inspired system information tool for [a-Shell](https://apps.apple.com/app/a-shell/id1473805438).**

Shellfetch is a lightweight shell script designed mainly for a-Shell on iOS. It displays basic system information alongside a colorful ASCII Apple logo.

## Features

Shellfetch displays the following information:

- **User and Hostname:** Your current username and device hostname.
- **Operating System:** Your iOS version and build number.
- **Kernel:** Your Darwin kernel version.
- **CPU:** Your device architecture and available CPU core count.
- **Uptime:** How long your device has been running.
- **Load Average:** System load averages, when available.
- **Shell:** Your current shell.
- **Terminal:** Your terminal dimensions.
- **Disk:** Used and total disk space for the root filesystem.
- **IP Address:** Your local IP address from `en0`, when available.
- **Packages:** Number of installed a-Shell packages, when available.
- **Time:** Current date and time.

Information that isn't available on your device or through a-Shell may simply be left out.

## Installation

Shellfetch is designed to run in [a-Shell](https://apps.apple.com/app/a-shell/id1473805438).

### 1. Install a-Shell

Download a-Shell from the Apple App Store if you haven't already.

### 2. Open a-Shell

Launch the app and open a terminal session.

### 3. Install Shellfetch

Copy and paste the following command:

```sh
curl -fsSL https://raw.githubusercontent.com/prsevend/shellfetch/main/install.sh | sh
```

The installer will:

1. Create a `Documents/bin` directory if needed.
2. Download the Shellfetch script.
3. Make the script executable.
4. Check that the downloaded file looks like a valid shell script.
5. Tell you where it was installed.

### 4. Run Shellfetch

Once installation is complete, run:

```sh
shellfetch
```

That's it.

## Updating

To update Shellfetch, run the installation command again:

```sh
curl -fsSL https://raw.githubusercontent.com/prsevend/shellfetch/main/install.sh | sh
```

This downloads the latest version and replaces your existing installation.

## Uninstallation

To remove Shellfetch, run:

```sh
rm ~/Documents/bin/shellfetch
```

This removes the Shellfetch executable. It does not remove a-Shell or any of your installed packages.

## Requirements

- An iPhone or iPad running iOS/iPadOS.
- [a-Shell](https://apps.apple.com/app/a-shell/id1473805438).
- `curl` for installation.
- A working internet connection during installation.

No Python packages, additional dependencies, or configuration files are required. Python 3 is used opportunistically to retrieve the CPU core count, but Shellfetch still works if it isn't available.

## Layout

The system information is printed to the right of the Apple logo by default.

The layout adapts to the terminal width. a-Shell exports `COLUMNS` and `LINES` to
every command, so Shellfetch knows exactly how many columns it has and picks a
layout that fits:

- wide enough: the large Apple logo with the info beside it
- medium: the compact Apple logo with the info beside it
- narrow: the Apple logo with the info underneath it

Nothing is ever cut off: values that do not fit are wrapped onto the next line
inside the info column.

### Options

| Variable | Effect |
| --- | --- |
| `SHELLFETCH_SIDE=1` | Always print the info beside the logo |
| `SHELLFETCH_STACK=1` | Always print the info underneath the logo |
| `SHELLFETCH_BIG=1` | Use the large Apple logo |
| `SHELLFETCH_SMALL=1` | Use the compact Apple logo |
| `SHELLFETCH_WIDTH=N` | Pretend the terminal is `N` columns wide |
| `SHELLFETCH_COLOR=true\|256\|16\|none` | Force a color depth |

```sh
SHELLFETCH_STACK=1 shellfetch
```

## Colors

The Apple logo is drawn with a smooth rainbow gradient.

a-Shell sets `TERM_PROGRAM=a-Shell`, `TERM=xterm-256color` and
`COLORTERM=truecolor` for the commands it runs, and its terminal (SwiftTerm)
renders 24-bit color, so Shellfetch emits truecolor escape sequences. On other
terminals it falls back to 256-color, then to the 16 ANSI colors.

`NO_COLOR=1` turns the colors off.

## Notes

- Shellfetch is primarily intended for a-Shell.
- Some system information may not be available because of iOS restrictions.
- Colors are automatically disabled when output is redirected or `NO_COLOR` is set.


  (p.s. i made this project just for fun :) i just wanted a fastfetch for mobile devices (especially iOS and iPadOS for A-Shell))
