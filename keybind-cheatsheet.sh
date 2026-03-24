#!/bin/bash
# Caelestia Keybind Cheatsheet
# Shows keybinds in a selectable list with dynamic color integration

set -euo pipefail

# Cleanup trap for security
cleanup() {
    if [[ -n "${THEME_FILE:-}" && -f "${THEME_FILE}" ]]; then
        rm -f "${THEME_FILE}"
    fi
}
trap cleanup EXIT INT TERM

# Validate dependencies
for cmd in rofi jq; do
    if ! command -v "$cmd" &>/dev/null; then
        echo "Error: Required command '$cmd' not found" >&2
        exit 1
    fi
done

# Load colors from Caelestia with path validation
SCHEME_FILE="${HOME}/.local/state/caelestia/scheme.json"

# Validate and canonicalize path to prevent traversal
if [[ ! "${SCHEME_FILE}" =~ ^"${HOME}/" ]]; then
    echo "Error: Invalid scheme file path" >&2
    exit 1
fi

if [[ -f "${SCHEME_FILE}" ]]; then
    # Validate JSON file is readable and well-formed
    if ! jq empty "${SCHEME_FILE}" 2>/dev/null; then
        echo "Warning: Invalid JSON in scheme file, using defaults" >&2
        SCHEME_FILE=""
    fi
fi

if [[ -n "${SCHEME_FILE}" && -f "${SCHEME_FILE}" ]]; then
    BG=$(jq -r '.colours.base // .colours.surface // "141414"' "${SCHEME_FILE}" 2>/dev/null || echo "141414")
    BG_ALT=$(jq -r '.colours.surfaceContainer // "202020"' "${SCHEME_FILE}" 2>/dev/null || echo "202020")
    FG=$(jq -r '.colours.onSurface // .colours.text // "e3e3e3"' "${SCHEME_FILE}" 2>/dev/null || echo "e3e3e3")
    PRIMARY=$(jq -r '.colours.primary // .colours.blue // .colours.lavender // "c6c6c6"' "${SCHEME_FILE}" 2>/dev/null || echo "c6c6c6")
    ACCENT=$(jq -r '.colours.secondary // .colours.mauve // .colours.pink // "c6c6c6"' "${SCHEME_FILE}" 2>/dev/null || echo "c6c6c6")
    GOLD=$(jq -r '.colours.tertiary // .colours.yellow // .colours.peach // "cbc6c5"' "${SCHEME_FILE}" 2>/dev/null || echo "cbc6c5")
else
    BG="141414"; BG_ALT="202020"; FG="e3e3e3"
    PRIMARY="c6c6c6"; ACCENT="c6c6c6"; GOLD="cbc6c5"
fi

# Validate color values (must be valid hex colors)
validate_hex() {
    local color="$1"
    if [[ ! "$color" =~ ^[0-9a-fA-F]{6}$ ]]; then
        echo "141414"  # Safe default
    else
        echo "$color"
    fi
}

BG=$(validate_hex "$BG")
BG_ALT=$(validate_hex "$BG_ALT")
FG=$(validate_hex "$FG")
PRIMARY=$(validate_hex "$PRIMARY")
ACCENT=$(validate_hex "$ACCENT")
GOLD=$(validate_hex "$GOLD")

readonly BLOOD="4a0000"

# Create secure temporary theme file
THEME_FILE=$(mktemp --suffix=.rasi) || {
    echo "Error: Failed to create temporary file" >&2
    exit 1
}
chmod 600 "${THEME_FILE}"
cat > "$THEME_FILE" <<RASI
* {
    bg: #${BG};
    bg-alt: #${BG_ALT};
    fg: #${FG};
    primary: #${PRIMARY};
    accent: #${ACCENT};
    gold: #${GOLD};
    blood: #${BLOOD};
    
    background-color: transparent;
    text-color: @fg;
    font: "JetBrainsMono Nerd Font 10";
}

window {
    transparency: "real";
    background-color: @bg;
    border: 2px solid;
    border-color: @primary;
    border-radius: 12px;
    width: 900px;
    padding: 20px;
}

mainbox {
    children: [inputbar, listview];
    spacing: 15px;
}

inputbar {
    children: [prompt, entry];
    background-color: @bg-alt;
    border: 1px solid;
    border-color: @blood;
    border-radius: 8px;
    padding: 10px 15px;
}

prompt {
    text-color: @primary;
    font: "JetBrainsMono Nerd Font Bold 11";
}

entry {
    text-color: @fg;
    placeholder: "Search keybinds...";
    placeholder-color: @accent;
}

listview {
    lines: 15;
    scrollbar: true;
    background-color: transparent;
}

scrollbar {
    handle-color: @primary;
    handle-width: 4px;
    border-radius: 4px;
}

element {
    padding: 8px 12px;
    border-radius: 6px;
    background-color: transparent;
}

element selected {
    background-color: @bg-alt;
    border: 1px solid;
    border-color: @primary;
}

element-text {
    text-color: @fg;
    markup: true;
}

element-text selected {
    text-color: @primary;
}
RASI

# Generate keybind list
KEYBINDS=(
    "    <span color='#${PRIMARY}' size='large'>◉</span>  <span alpha='70%'>made by AIPTO</span>"
    ""
    "<b><span color='#${GOLD}'>━━━ APPS ━━━</span></b>"
    "<span color='#${ACCENT}'>Super + T</span>              Terminal"
    "<span color='#${ACCENT}'>Super + W</span>              Browser"
    "<span color='#${ACCENT}'>Super + C</span>              Editor (VSCodium)"
    "<span color='#${ACCENT}'>Super + E</span>              File Explorer"
    "<span color='#${ACCENT}'>Super + G</span>              GitHub Desktop"
    "<span color='#${ACCENT}'>Super</span>                  Launcher"
    ""
    "<b><span color='#${GOLD}'>━━━ WINDOWS ━━━</span></b>"
    "<span color='#${ACCENT}'>Super + Q</span>              Close window"
    "<span color='#${ACCENT}'>Super + F</span>              Fullscreen"
    "<span color='#${ACCENT}'>Super + Shift + F</span>      Fullscreen (bordered)"
    "<span color='#${ACCENT}'>Super + P</span>              Pin window"
    "<span color='#${ACCENT}'>Super + Shift + P</span>      Picture-in-picture"
    "<span color='#${ACCENT}'>Super + Z</span>              Move window"
    "<span color='#${ACCENT}'>Super + X</span>              Resize window"
    "<span color='#${ACCENT}'>Super + Shift + Space</span>  Toggle floating"
    "<span color='#${ACCENT}'>Alt + Tab</span>              Cycle windows"
    "<span color='#${ACCENT}'>Super + Arrows</span>         Move focus"
    ""
    "<b><span color='#${GOLD}'>━━━ WORKSPACES ━━━</span></b>"
    "<span color='#${ACCENT}'>Super + [1-9]</span>          Switch workspace"
    "<span color='#${ACCENT}'>Super + Alt + [1-9]</span>    Move window to workspace"
    "<span color='#${ACCENT}'>Super + S</span>              Toggle special workspace"
    "<span color='#${ACCENT}'>Ctrl + Super + ←/→</span>     Prev/Next workspace"
    "<span color='#${ACCENT}'>Super + Scroll</span>         Scroll workspaces"
    ""
    "<b><span color='#${GOLD}'>━━━ MEDIA ━━━</span></b>"
    "<span color='#${ACCENT}'>Ctrl + Super + Space</span>   Play/Pause"
    "<span color='#${ACCENT}'>Ctrl + Super + +/−</span>     Next/Prev track"
    "<span color='#${ACCENT}'>XF86 Audio Keys</span>        Volume/Brightness/Media"
    ""
    "<b><span color='#${GOLD}'>━━━ UTILITIES ━━━</span></b>"
    "<span color='#${ACCENT}'>Print</span>                  Screenshot (full)"
    "<span color='#${ACCENT}'>Super + Shift + S</span>      Screenshot (region, frozen)"
    "<span color='#${ACCENT}'>Super + Shift + C</span>      Color picker"
    "<span color='#${ACCENT}'>Super + Alt + R</span>        Screen record (with audio)"
    "<span color='#${ACCENT}'>Super + V</span>              Clipboard manager"
    "<span color='#${ACCENT}'>Super + Period</span>         Emoji picker"
    ""
    "<b><span color='#${GOLD}'>━━━ SYSTEM ━━━</span></b>"
    "<span color='#${ACCENT}'>Super + L</span>              Lock screen"
    "<span color='#${ACCENT}'>Super + K</span>              Show panels"
    "<span color='#${ACCENT}'>Ctrl + Alt + Delete</span>    Session menu"
    "<span color='#${ACCENT}'>Ctrl + Shift + Esc</span>     System monitor (qps)"
    "<span color='#${ACCENT}'>Super + M/D/N</span>          Toggle music/communication/todo"
)

# Display with rofi (cleanup handled by trap)
printf '%s\n' "${KEYBINDS[@]}" | rofi -dmenu \
    -theme "${THEME_FILE}" \
    -markup-rows \
    -i \
    -p "  Keybinds" \
    -mesg "<span alpha='60%'>Press Escape or Super+/ to dismiss</span>" \
    -kb-cancel "Escape,Super+slash" \
    -no-custom
