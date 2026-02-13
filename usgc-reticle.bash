#!/usr/bin/env bash
# ┌──────────────────────────────────────────────────────────────────┐
# │  U.S. GRAPHICS COMPANY                                          │
# │  USGC-RETICLE TERMINAL THEME                                    │
# │  Part Number: 5201-010                                          │
# │  Description: Reticle scheme — Photomask for lithography         │
# │                                                                  │
# │  Ported from: USGC-RETICLE-ST.sublime-color-scheme               │
# │  Source:      https://github.com/usgraphics/usgc-themes          │
# │  License:     BSD 3-Clause (U.S. Graphics Company)               │
# │                                                                  │
# │  Usage:       source ~/.config/usgc-reticle.bash                  │
# │               (add to ~/.bash_profile or ~/.bashrc)               │
# └──────────────────────────────────────────────────────────────────┘

# ── Guard: only run in interactive shells ───────────────────────────
[[ $- != *i* ]] && return

# ── USGC RETICLE Color Palette ─────────────────────────────────────
#
#  Variable        Hex        Role (from Sublime scheme)
#  ─────────────── ────────── ──────────────────────────
#  black           #000000    background, gutter
#  white           #FFFFFF    caret, selection, gutter_foreground_highlight
#  fl_red          #FF0000    gutter_foreground (line numbers)
#  fl_green        #00FF00    foreground (main text)
#  fl_blue         #0000FF    selection_foreground, line_highlight
#  fl_cyan         #00FFFF    (palette)
#  fl_magenta      #FF00FF    (palette)
#  fl_yellow       #FFFF00    (palette)
#  fl_orange       #FF6600    (palette)
#  maroon          #660000    (palette)
#  green           #00A645    (muted green)
#  blue            #000066    (dark blue)
#  cyan            #006666    (dark cyan)
#  magenta         #660066    (dark magenta)
#  yellow          #FFBF00    (amber)
#  olive           #666600    (olive)
#  gray            #999999    inactive_selection

# ── Truecolor Detection ────────────────────────────────────────────
__usgc_has_truecolor() {
    case "${COLORTERM:-}" in
        truecolor|24bit) return 0 ;;
    esac
    # iTerm2, kitty, WezTerm, etc.
    [[ "${TERM_PROGRAM:-}" =~ ^(iTerm|WezTerm|kitty)  ]] && return 0
    [[ "${TERM:-}" == *-direct ]] && return 0
    return 1
}

# ── Color Escape Helpers ────────────────────────────────────────────
# Truecolor: \e[38;2;R;G;Bm (fg)  \e[48;2;R;G;Bm (bg)

if __usgc_has_truecolor; then
    # Foreground (text) colors
    __USGC_BLACK='\[\e[38;2;0;0;0m\]'
    __USGC_WHITE='\[\e[38;2;255;255;255m\]'
    __USGC_RED='\[\e[38;2;255;0;0m\]'
    __USGC_GREEN='\[\e[38;2;0;255;0m\]'
    __USGC_BLUE='\[\e[38;2;0;0;255m\]'
    __USGC_CYAN='\[\e[38;2;0;255;255m\]'
    __USGC_MAGENTA='\[\e[38;2;255;0;255m\]'
    __USGC_YELLOW='\[\e[38;2;255;255;0m\]'
    __USGC_ORANGE='\[\e[38;2;255;102;0m\]'
    __USGC_AMBER='\[\e[38;2;255;191;0m\]'
    __USGC_MUTED_GREEN='\[\e[38;2;0;166;69m\]'
    __USGC_GRAY='\[\e[38;2;153;153;153m\]'
    __USGC_OLIVE='\[\e[38;2;102;102;0m\]'

    # Background highlight (for selection-like effects)
    __USGC_BG_BLUE='\[\e[48;2;0;0;255m\]'
    __USGC_BG_BLACK='\[\e[48;2;0;0;0m\]'
else
    # Fallback: standard ANSI 16-color
    __USGC_BLACK='\[\e[0;30m\]'
    __USGC_WHITE='\[\e[1;37m\]'
    __USGC_RED='\[\e[1;31m\]'
    __USGC_GREEN='\[\e[1;32m\]'
    __USGC_BLUE='\[\e[0;34m\]'
    __USGC_CYAN='\[\e[1;36m\]'
    __USGC_MAGENTA='\[\e[1;35m\]'
    __USGC_YELLOW='\[\e[1;33m\]'
    __USGC_ORANGE='\[\e[0;33m\]'
    __USGC_AMBER='\[\e[1;33m\]'
    __USGC_MUTED_GREEN='\[\e[0;32m\]'
    __USGC_GRAY='\[\e[0;37m\]'
    __USGC_OLIVE='\[\e[0;33m\]'

    __USGC_BG_BLUE='\[\e[44m\]'
    __USGC_BG_BLACK='\[\e[40m\]'
fi

__USGC_RESET='\[\e[0m\]'
__USGC_BOLD='\[\e[1m\]'

# ── Terminal Palette Override (OSC 4) ──────────────────────────────
# This remaps your terminal's 16 ANSI colors to the RETICLE palette.
# Works in iTerm2, Terminal.app, kitty, WezTerm, etc.
# Comment out this section if you prefer your terminal's native palette.
if __usgc_has_truecolor; then
    printf '\e]4;0;rgb:00/00/00\e\\'   # color0  (black)    → #000000
    printf '\e]4;1;rgb:ff/00/00\e\\'   # color1  (red)      → #FF0000
    printf '\e]4;2;rgb:00/a6/45\e\\'   # color2  (green)    → #00A645 (muted)
    printf '\e]4;3;rgb:ff/bf/00\e\\'   # color3  (yellow)   → #FFBF00 (amber)
    printf '\e]4;4;rgb:00/00/66\e\\'   # color4  (blue)     → #000066 (dark)
    printf '\e]4;5;rgb:66/00/66\e\\'   # color5  (magenta)  → #660066 (dark)
    printf '\e]4;6;rgb:00/66/66\e\\'   # color6  (cyan)     → #006666 (dark)
    printf '\e]4;7;rgb:99/99/99\e\\'   # color7  (white)    → #999999 (gray)
    printf '\e]4;8;rgb:66/66/00\e\\'   # color8  (br black) → #666600 (olive)
    printf '\e]4;9;rgb:ff/66/00\e\\'   # color9  (br red)   → #FF6600 (orange)
    printf '\e]4;10;rgb:00/ff/00\e\\'  # color10 (br green) → #00FF00 (fl_green)
    printf '\e]4;11;rgb:ff/ff/00\e\\'  # color11 (br yellow)→ #FFFF00 (fl_yellow)
    printf '\e]4;12;rgb:00/00/ff\e\\'  # color12 (br blue)  → #0000FF (fl_blue)
    printf '\e]4;13;rgb:ff/00/ff\e\\'  # color13 (br magenta)→#FF00FF (fl_magenta)
    printf '\e]4;14;rgb:00/ff/ff\e\\'  # color14 (br cyan)  → #00FFFF (fl_cyan)
    printf '\e]4;15;rgb:ff/ff/ff\e\\'  # color15 (br white) → #FFFFFF

    # Background and foreground (OSC 10/11)
    printf '\e]10;rgb:00/ff/00\e\\'    # default foreground → fl_green
    printf '\e]11;rgb:00/00/00\e\\'    # default background → black
    printf '\e]12;rgb:ff/ff/ff\e\\'    # cursor color       → white
fi

# ── LS_COLORS (GNU/Linux coreutils) ───────────────────────────────
# Maps file types to RETICLE palette colors
# di=directories(fl_green), ln=symlinks(fl_cyan), ex=executables(fl_red)
# *.tar etc=archives(fl_magenta), *.jpg etc=images(fl_yellow)
export LS_COLORS="\
di=1;32:\
ln=1;36:\
so=1;35:\
pi=0;33:\
ex=1;31:\
bd=1;33;40:\
cd=1;33;40:\
su=37;41:\
sg=30;43:\
tw=30;42:\
ow=34;42:\
*.tar=1;35:\
*.tgz=1;35:\
*.gz=1;35:\
*.bz2=1;35:\
*.xz=1;35:\
*.zip=1;35:\
*.7z=1;35:\
*.rar=1;35:\
*.jpg=1;33:\
*.jpeg=1;33:\
*.png=1;33:\
*.gif=1;33:\
*.svg=1;33:\
*.mp3=0;36:\
*.wav=0;36:\
*.mp4=0;36:\
*.mkv=0;36:\
*.pdf=0;35:\
*.md=0;37:\
*.sql=1;32:\
*.sh=1;31:\
*.py=1;33:\
*.js=1;33:\
*.json=0;33:\
*.yml=0;33:\
*.yaml=0;33:\
*.toml=0;33:\
*.log=0;37:\
*.bak=0;37:\
"

# ── LSCOLORS (BSD/macOS ls) ───────────────────────────────────────
# Format: 11 pairs of (foreground,background) for:
# directory, symlink, socket, pipe, exec, block-special,
# char-special, setuid-exec, setgid-exec, dir-sticky-writable,
# dir-no-sticky-writable
#
# Color codes: a=black b=red c=green d=brown/yellow e=blue
#              f=magenta g=cyan h=grey
#              A-H = bold versions, x=default
#
# RETICLE mapping:
#   dir=bold-green  symlink=bold-cyan  socket=bold-magenta
#   pipe=yellow     exec=bold-red
export LSCOLORS="CxGxFxDxBxegedabagaced"
export CLICOLOR=1

# ── Prompt (PS1) ──────────────────────────────────────────────────
# Style: USGC industrial — angle brackets, part-number aesthetic
# Format: ⟨host⟩ path ● command
#
# Colors: host=amber, path=fl_green, separator=red, input=green

__usgc_prompt() {
    local exit_code=$?
    local host_short="${HOSTNAME%%.*}"

    # Exit code indicator: green dot = success, red dot = failure
    local indicator
    if [[ $exit_code -eq 0 ]]; then
        indicator="${__USGC_RED}● ${__USGC_RESET}"
    else
        indicator="${__USGC_RED}✖ ${exit_code}${__USGC_RESET}"
    fi

    # Git branch (if available)
    local git_branch=""
    if command -v git &>/dev/null; then
        git_branch=$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null)
        if [[ -n "$git_branch" ]]; then
            git_branch=" ${__USGC_GRAY}[${git_branch}]${__USGC_RESET}"
        fi
    fi

    PS1="${__USGC_AMBER}⟨${host_short}⟩${__USGC_RESET} "
    PS1+="${__USGC_BOLD}${__USGC_GREEN}\W${__USGC_RESET}"
    PS1+="${git_branch} "
    PS1+="${indicator} "
}

PROMPT_COMMAND='__usgc_prompt'

# ── grep / less colors ────────────────────────────────────────────
export GREP_OPTIONS='--color=auto' 2>/dev/null
export GREP_COLORS='ms=01;32:mc=01;32:sl=:cx=:fn=35:ln=31:bn=33:se=36'
export LESS='-R'
export LESS_TERMCAP_mb=$'\e[1;31m'       # begin blink      → red
export LESS_TERMCAP_md=$'\e[1;32m'       # begin bold        → fl_green
export LESS_TERMCAP_me=$'\e[0m'          # end mode
export LESS_TERMCAP_so=$'\e[01;44;37m'   # begin standout    → white on blue
export LESS_TERMCAP_se=$'\e[0m'          # end standout
export LESS_TERMCAP_us=$'\e[1;36m'       # begin underline   → fl_cyan
export LESS_TERMCAP_ue=$'\e[0m'          # end underline

# ── GCC colors ────────────────────────────────────────────────────
export GCC_COLORS='error=01;31:warning=01;33:note=01;36:caret=01;32:locus=01:quote=01'

# ── man page colors ───────────────────────────────────────────────
export MANPAGER="less -R --use-color -Dd+g -Du+c"

# ── Aliases (optional — color-aware) ──────────────────────────────
alias ls='ls --color=auto' 2>/dev/null || alias ls='ls -G'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias diff='diff --color=auto' 2>/dev/null

# ── Theme info command ────────────────────────────────────────────
usgc-theme-info() {
    echo ""
    echo "  ┌──────────────────────────────────────────────┐"
    echo "  │  U.S. GRAPHICS COMPANY                       │"
    echo "  │  USGC-RETICLE TERMINAL THEME                 │"
    echo "  │  Part Number: 5201-010                       │"
    echo "  ├──────────────────────────────────────────────┤"
    echo "  │  Foreground:  #00FF00  (fluorescent green)   │"
    echo "  │  Background:  #000000  (black)               │"
    echo "  │  Cursor:      #FFFFFF  (white)               │"
    echo "  │  Accent:      #FF0000  (fluorescent red)     │"
    echo "  │  Selection:   #0000FF  (fluorescent blue)    │"
    echo "  └──────────────────────────────────────────────┘"

    local __has_tc=false
    case "${COLORTERM:-}" in truecolor|24bit) __has_tc=true ;; esac
    [[ "${TERM_PROGRAM:-}" =~ ^(iTerm|WezTerm|kitty) ]] && __has_tc=true
    [[ "${TERM:-}" == *-direct ]] && __has_tc=true

    if [[ "$__has_tc" == true ]]; then
        echo ""
        echo "  Palette:"
        printf '  '
        for hex in "0;0;0" "255;0;0" "0;166;69" "255;191;0" "0;0;102" "102;0;102" "0;102;102" "153;153;153"; do
            printf '\e[48;2;%sm    \e[0m' "$hex"
        done
        echo ""
        printf '  '
        for hex in "102;102;0" "255;102;0" "0;255;0" "255;255;0" "0;0;255" "255;0;255" "0;255;255" "255;255;255"; do
            printf '\e[48;2;%sm    \e[0m' "$hex"
        done
        echo ""
    fi
    echo ""
}

# ── Cleanup internal functions from global scope ──────────────────
# (keep __usgc_prompt since PROMPT_COMMAND references it)
unset -f __usgc_has_truecolor 2>/dev/null
