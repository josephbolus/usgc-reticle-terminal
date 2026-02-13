# USGC-RETICLE TERMINAL THEME

```
┌──────────────────────────────────────────────────────────────┐
│  U.S. GRAPHICS COMPANY                                       │
│  TERMINAL COLOR THEME                                        │
├──────────────┬───────────────────────────────────────────────┤
│  PART NUMBER │  5201-010                                     │
│  THEME NAME  │  RETICLE                                      │
│  DESCRIPTION │  Photomask for lithography                    │
│  PORTED FROM │  USGC-RETICLE-ST.sublime-color-scheme         │
│  LICENSE     │  BSD 3-Clause (U.S. Graphics Company)         │
└──────────────┴───────────────────────────────────────────────┘
```

A terminal port of the **RETICLE** color scheme from [U.S. Graphics Company](https://github.com/usgraphics/usgc-themes). Dark theme with fluorescent green text on black — named after the photomask used in semiconductor lithography.

---

## Color Palette

```
 STANDARD                          FLUORESCENT / BRIGHT
 ─────────────────────────────     ─────────────────────────────
 black       #000000   ████        br black    #666600   ████  (olive)
 red         #660000   ████        br red      #FF6600   ████  (orange)
 green       #00A645   ████        br green    #00FF00   ████  (fl_green)
 yellow      #FFBF00   ████        br yellow   #FFFF00   ████  (fl_yellow)
 blue        #000066   ████        br blue     #0000FF   ████  (fl_blue)
 magenta     #660066   ████        br magenta  #FF00FF   ████  (fl_magenta)
 cyan        #006666   ████        br cyan     #00FFFF   ████  (fl_cyan)
 white       #999999   ████        br white    #FFFFFF   ████  (white)

 GLOBALS
 ─────────────────────────────
 background  #000000   black
 foreground  #00FF00   fluorescent green
 cursor      #FFFFFF   white
 selection   #0000FF   fluorescent blue
```

---

## Requirements

- **Bash** 4.0+ (ships with macOS via Homebrew, standard on Linux)
- A terminal emulator with truecolor (24-bit) support for full palette override:
  - iTerm2, kitty, WezTerm, Alacritty, Windows Terminal, GNOME Terminal
  - Falls back to standard 16-color ANSI if truecolor is unavailable

---

## Installation

### 1. Place the theme file

```bash
mkdir -p ~/.config
cp usgc-reticle.bash ~/.config/usgc-reticle.bash
```

### 2. Source from your shell startup

**macOS** (login shells use `.bash_profile`):

```bash
echo '# USGC-RETICLE Terminal Theme (5201-010)' >> ~/.bash_profile
echo 'source ~/.config/usgc-reticle.bash' >> ~/.bash_profile
```

**Linux** (interactive shells use `.bashrc`):

```bash
echo '# USGC-RETICLE Terminal Theme (5201-010)' >> ~/.bashrc
echo 'source ~/.config/usgc-reticle.bash' >> ~/.bashrc
```

### 3. Reload

```bash
source ~/.bash_profile   # or: exec bash
```

---

## What It Does

```
┌──────────────────────┬───────────────────────────────────────────────┐
│  Component           │  Description                                  │
├──────────────────────┼───────────────────────────────────────────────┤
│  OSC Palette (4)     │  Remaps terminal's 16 ANSI colors to RETICLE │
│  OSC FG/BG (10/11)   │  Sets default foreground/background/cursor   │
│  PS1 Prompt          │  ⟨host⟩ dir [branch] ● — industrial style    │
│  LS_COLORS           │  GNU coreutils file type colors               │
│  LSCOLORS            │  BSD/macOS ls file type colors                │
│  LESS_TERMCAP_*      │  man page and less pager colors               │
│  GREP_COLORS         │  grep match highlighting                      │
│  GCC_COLORS          │  Compiler warning/error colors                │
│  usgc-theme-info     │  Prints palette and part number info          │
└──────────────────────┴───────────────────────────────────────────────┘
```

---

## Prompt Format

```
⟨hostname⟩ directory [git-branch] ● command
   amber      green      gray     red
```

- **Amber** `#FFBF00` — hostname in angle brackets
- **Green** `#00FF00` — current directory (basename)
- **Gray** `#999999` — git branch (when inside a repository)
- **Red dot** `●` — command separator (shows `✖ exit_code` on failure)

---

## Customization

### Disable the terminal palette override

If you prefer to keep your terminal emulator's native color palette and only use the prompt, `LS_COLORS`, and pager colors, comment out the OSC block:

```bash
# In ~/.config/usgc-reticle.bash, comment out lines ~95-115:
# printf '\e]4;0;rgb:00/00/00\e\\'
# ...
# printf '\e]12;rgb:ff/ff/ff\e\\'
```

### Use with iTerm2 profiles

For a more permanent setup, you can set the RETICLE colors directly in your iTerm2 profile (Preferences → Profiles → Colors) and comment out the OSC palette override section. The prompt and `LS_COLORS` will still work.

### Pair with USGC Machine Report

This theme pairs well with [usgc-machine-report](https://github.com/usgraphics/usgc-machine-report) for a complete USGC terminal experience.

---

## Theme Info

Run `usgc-theme-info` in your terminal after sourcing the theme to display the palette and part number:

```
  ┌──────────────────────────────────────────────┐
  │  U.S. GRAPHICS COMPANY                       │
  │  USGC-RETICLE TERMINAL THEME                 │
  │  Part Number: 5201-010                       │
  ├──────────────────────────────────────────────┤
  │  Foreground:  #00FF00  (fluorescent green)   │
  │  Background:  #000000  (black)               │
  │  Cursor:      #FFFFFF  (white)               │
  │  Accent:      #FF0000  (fluorescent red)     │
  │  Selection:   #0000FF  (fluorescent blue)    │
  └──────────────────────────────────────────────┘
```

---

## Original Source

Ported from the Sublime Text color scheme by [U.S. Graphics Company](https://github.com/usgraphics/usgc-themes), licensed under **BSD 3-Clause**.

The RETICLE theme is one of five USGC themes, all named after semiconductor fabrication processes:

```
┌─────────────┬─────────────┬────────────────────────────────────┐
│  Part No.   │  Theme      │  Description                       │
├─────────────┼─────────────┼────────────────────────────────────┤
│  5201-010   │  RETICLE    │  Dark / green — Photomask          │
│  5201-020   │  EPITAXY    │  Dark / magenta — Crystal growth   │
│  5201-030   │  METALGATE  │  Dark / cyan — Metal gate          │
│  5201-040   │  POLYIMIDE  │  Dark / amber — Heat-resistant     │
│  5201-050   │  HIGHK      │  Light / black — High dielectric   │
└─────────────┴─────────────┴────────────────────────────────────┘
```
