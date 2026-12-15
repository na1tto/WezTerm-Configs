<div align="center">

# ☕ Naitto's WezTerm Configs

**A cozy, blurred-glass terminal setup for Windows 11**
*WezTerm + PowerShell 7 + Starship, dressed in Catppuccin.*

[![WezTerm](https://img.shields.io/badge/WezTerm-4E49EE?style=for-the-badge&logo=wezterm&logoColor=white)](https://wezterm.org)
[![Lua](https://img.shields.io/badge/Lua-2C2D72?style=for-the-badge&logo=lua&logoColor=white)](https://www.lua.org)
[![PowerShell](https://img.shields.io/badge/PowerShell_7-5391FE?style=for-the-badge&logo=powershell&logoColor=white)](https://github.com/PowerShell/PowerShell)
[![Starship](https://img.shields.io/badge/Starship-DD0B78?style=for-the-badge&logo=starship&logoColor=white)](https://starship.rs)
[![Catppuccin](https://img.shields.io/badge/Catppuccin-cba6f7?style=for-the-badge&logoColor=1e1e2e)](https://catppuccin.com)

</div>

---

I got tired of using raw PowerShell, so I switched to **WezTerm** as my terminal emulator and put **Starship** on the prompt for better customization. This repo holds everything I use, so I can rebuild the setup on any machine (and you can borrow it too 😉).

<div align="center">

<img src="assets/preview.png" alt="WezTerm with the Catppuccin Espresso theme and Acrylic blur" width="800">

*Your desktop, seen through frosted glass. Your shell, finally dressed for the occasion.* ✨

</div>

## ✨ Features

- 🎨 **Two Catppuccin themes, one keypress apart**
  - **Catppuccin Espresso**: Mocha with a pitch-black `#000000` background and a matching dark tab bar.
  - **Catppuccin Latte Custom**: Latte with extra tweaks so [Claude Code](https://claude.com/claude-code) stays readable in light mode (peach accent for ANSI color 16, darker greys for secondary text).
  - Toggle between them on the fly with `Ctrl+a` then `t`.
- 🪟 **Windows 11 Acrylic blur** with 88% opacity for the frosted-glass look.
- 🔤 **Monaspace Krypton Nerd Font** at 11pt, so icons and glyphs just work.
- ⌨️ **tmux-style leader key** (`Ctrl+a`) for panes, tabs and windows.
- 🧹 **Clean UI**: the tab bar hides when there's only one tab, and the mouse cursor hides while you type.
- 🚀 **PowerShell 7** (`pwsh -NoLogo`) as the default shell, with syntax-highlighted input via PSReadLine.
- 🌙 **Starship prompt** with a Catppuccin Mocha palette and Nerd Font icons for Git, Go, Node and Rust.
- 🖼️ **fastfetch with an image logo**, drawn right in the terminal, plus a profile fix so the info never covers your prompt.

## 📁 What's inside

| File | What it is | Where it goes |
| --- | --- | --- |
| [`.wezterm.lua`](.wezterm.lua) | WezTerm config: font, themes, blur, keybindings | `%USERPROFILE%\.wezterm.lua` |
| [`pwshprofile.ps1`](pwshprofile.ps1) | PowerShell profile: PSReadLine colors + Starship init | `$PROFILE` |
| [`starship.toml`](starship.toml) | Starship prompt with the Catppuccin Mocha palette | `%USERPROFILE%\.config\starship.toml` |
| [`fastfetch/config.jsonc`](fastfetch/config.jsonc) | fastfetch layout: image logo, icons and colors | `%USERPROFILE%\.config\fastfetch\config.jsonc` |

## 📦 Requirements

- [WezTerm](https://wezterm.org/install/windows.html)
- [PowerShell 7+](https://github.com/PowerShell/PowerShell) (`pwsh.exe`)
- [Starship](https://starship.rs/guide/#%F0%9F%9A%80-installation)
- [fastfetch](https://github.com/fastfetch-cli/fastfetch) (optional, for the system info screen)
- [Monaspace Krypton NF](https://www.nerdfonts.com/font-downloads) (the Nerd Font build of [Monaspace](https://monaspace.githubnext.com))
- Windows 11, for the Acrylic backdrop

Quick install with `winget`:

```powershell
winget install wez.wezterm Microsoft.PowerShell Starship.Starship
scoop install fastfetch   # optional
```

## 🛠️ Installation

Run this in PowerShell 7:

```powershell
# 1. Clone the repo
git clone https://github.com/na1tto/WezTerm-Configs.git
cd WezTerm-Configs

# 2. WezTerm
Copy-Item .wezterm.lua "$env:USERPROFILE\.wezterm.lua"

# 3. Starship
New-Item -ItemType Directory -Force "$env:USERPROFILE\.config" | Out-Null
Copy-Item starship.toml "$env:USERPROFILE\.config\starship.toml"

# 4. PowerShell profile (appends to your existing profile)
New-Item -ItemType Directory -Force (Split-Path $PROFILE) | Out-Null
Get-Content pwshprofile.ps1 | Add-Content $PROFILE

# 5. fastfetch (optional)
New-Item -ItemType Directory -Force "$env:USERPROFILE\.config\fastfetch" | Out-Null
Copy-Item fastfetch\config.jsonc "$env:USERPROFILE\.config\fastfetch\config.jsonc"
```

Then restart WezTerm and you're done. 🎉

> [!TIP]
> WezTerm hot-reloads `.wezterm.lua` when you save it, so tweaks show up right away.

## ⌨️ Keybindings

The **leader key** is `Ctrl` + `a`. Press it, let go, then press the next key within 1 second.

| Keys | Action |
| --- | --- |
| `Leader` → `t` | 🌗 Toggle dark (Espresso) / light (Latte) theme |
| `Leader` → `-` | ➖ Split pane top/bottom |
| `Leader` → `\|` | ➗ Split pane side by side |
| `Leader` → `←` `→` `↑` `↓` | 🧭 Move between panes |
| `Leader` → `x` | ❌ Close current pane (asks to confirm) |
| `Leader` → `c` | ➕ New tab |
| `Leader` → `p` | ⬅️ Previous tab |
| `Leader` → `n` | ➡️ Next tab |
| `Ctrl` + `Shift` + `n` | 🪟 New window |

## 🖼️ fastfetch

<div align="center">

<img src="assets/fastfetch.png" alt="fastfetch with an image logo and Catppuccin colors in WezTerm" width="700">

*Specs on the right, a little company on the left.* 🐻

</div>

fastfetch draws a real picture in the terminal (WezTerm supports the iTerm2 image protocol), with Nerd Font icons and a Catppuccin color strip under the specs.

- **Use your own image:** the logo is read from `~/Pictures/lainfastfetch.png`. Point `logo.source` in `config.jsonc` at any picture you like, and adjust `width` and `height` (in terminal cells) to fit.
- **Prompt fix:** fastfetch draws the image and then moves the cursor back up to print the info. If the image makes the window scroll, the info lands too high and covers your prompt. The `fastfetch` function in `pwshprofile.ps1` scrolls first, so the output always starts below your prompt. If you add or remove lines in the config, change `$rows` to match.

## 🎛️ Customization

A few things you'll probably want to tweak in `.wezterm.lua`:

```lua
-- Default theme on startup: 'Catppuccin Latte Custom' or 'Catppuccin Espresso'
config.color_scheme = 'Catppuccin Latte Custom'

-- 0.0 = fully transparent, 1.0 = opaque
config.window_background_opacity = 0.88

-- Backdrop: 'Acrylic', 'Mica' or 'Tabbed'
config.win32_system_backdrop = 'Acrylic'

-- Font and size
config.font = wezterm.font 'Monaspace Krypton NF'
config.font_size = 11.0
```

## 🙏 Credits

- [WezTerm](https://github.com/wezterm/wezterm)
- [Catppuccin](https://github.com/catppuccin/catppuccin) 🐈
- [Starship](https://github.com/starship/starship)
- [Monaspace](https://github.com/githubnext/monaspace) by GitHub Next
- [fastfetch](https://github.com/fastfetch-cli/fastfetch)

<div align="center">

Made with ☕ and a lot of `Ctrl+a`.

</div>
