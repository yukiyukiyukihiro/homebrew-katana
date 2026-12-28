<p align="center">
  <img src="https://github.com/yukiyukiyukihiro/KatanA/raw/master/assets/icon.iconset/icon_128x128.png" width="96" alt="KatanA">
</p>

<h1 align="center">homebrew-katana</h1>

<p align="center">
  Homebrew tap for <a href="https://github.com/yukiyukiyukihiro/KatanA">KatanA Desktop</a> and <a href="https://github.com/yukiyukiyukihiro/katana-markdown-linter">kml</a>.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/homebrew-tap-orange?logo=homebrew" alt="Homebrew Tap">
  <img src="https://img.shields.io/badge/platform-macOS%20%7C%20Linux-lightgrey" alt="Platform">
  <a href="https://github.com/yukiyukiyukihiro/KatanA/blob/master/LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License: MIT"></a>
</p>

## Tap

```sh
brew tap yukiyukiyukihiro/katana
```

---

## KatanA Desktop

A fast, lightweight Markdown workspace built with Rust.

### Install the desktop app

Use the full package name on first install. Homebrew 7.0.22 rejects the short
name on a fresh tap, and the cask and formula share the same name.

```sh
brew install --cask yukiyukiyukihiro/katana/katana-desktop
```

- **macOS 13 or later** — Open KatanA Desktop from Applications.
- **Linux x86-64** — Run `katana-desktop` in a graphical session. The cask links
  both the app and `kdv-office-worker`. It does not add a desktop launcher or icon.
  In 0.22.53 both executables require glibc 2.43 or later. Check with
  `getconf GNU_LIBC_VERSION`. The Linux tests use Ubuntu 26.04, X11 and Vulkan.

To install the tested 0.22.53 cask instead, append `@0.22.53` to the package
name. Older casks may only support macOS. Keep the same suffix when removing
a versioned installation.

### Linux formula

Existing formula users can keep using the formula. It installs the same GUI
and Office worker. Choose one installation method at a time. Uninstall the
previous package before switching because both methods link the same commands.

```sh
brew install --formula yukiyukiyukihiro/katana/katana-desktop
```

For a versioned formula, Homebrew also reads the unversioned formula.
Trust that specific formula before the first versioned install:

```sh
brew trust --formula yukiyukiyukihiro/katana/katana-desktop
brew install --formula yukiyukiyukihiro/katana/katana-desktop@0.22.53
```

### Manage the installation

| Method | Upgrade | Uninstall |
| --- | --- | --- |
| Cask | `brew upgrade --cask yukiyukiyukihiro/katana/katana-desktop` | `brew uninstall --cask yukiyukiyukihiro/katana/katana-desktop` |
| Linux formula | `brew upgrade --formula yukiyukiyukihiro/katana/katana-desktop` | `brew uninstall --formula yukiyukiyukihiro/katana/katana-desktop` |

The Office worker in 0.22.50 also requires glibc 2.43. It failed to load on
Ubuntu 24.04 and ran on Ubuntu 26.04.

---

## kml

Markdownlint-compatible Markdown linter CLI. Supports macOS (ARM64 & Intel) and Linux (Intel).

Install the latest version:

```sh
brew install kml
```

Update:

```sh
brew upgrade kml
```

Install a pinned version:

```sh
brew install kml@0.17.4
```

Versioned formulae are keg-only and available from `kml@0.17.1` onward.
`kml@0.17.2` is intentionally omitted as it was not published to npm or PyPI.

Uninstall:

```sh
brew uninstall kml
```
