#!/bin/bash
# Keybind parser for Caelestia
# Parses keybinds from Caelestia configs and formats them for display

set -euo pipefail

# Validate HOME is set
if [[ -z "${HOME:-}" ]]; then
    echo "Error: HOME environment variable not set" >&2
    exit 1
fi

readonly CAELESTIA_KEYBINDS="${HOME}/.local/share/caelestia/hypr/hyprland/keybinds.conf"
readonly USER_KEYBINDS="${HOME}/.config/caelestia/hypr-user.conf"

# Validate paths are within HOME
for path in "${CAELESTIA_KEYBINDS}" "${USER_KEYBINDS}"; do
    if [[ ! "${path}" =~ ^"${HOME}/" ]]; then
        echo "Error: Invalid path detected: ${path}" >&2
        exit 1
    fi
done

# Define keyboard variable mappings from Caelestia
declare -A KB_VARS=(
    ['$kbSession']='Ctrl+Alt, Delete'
    ['$kbClearNotifs']='Super+Shift, N'
    ['$kbShowPanels']='Super, K'
    ['$kbLock']='Super, L'
    ['$kbRestoreLock']='Super+Shift, Escape'
    ['$kbGoToWs']='Super'
    ['$kbGoToWsGroup']='Super+Shift'
    ['$kbPrevWs']='Ctrl+Super, Left'
    ['$kbNextWs']='Ctrl+Super, Right'
    ['$kbToggleSpecialWs']='Super, S'
    ['$kbMoveWinToWs']='Super+Alt'
    ['$kbMoveWinToWsGroup']='Super+Shift+Alt'
    ['$kbWindowGroupCycleNext']='Alt, Tab'
    ['$kbWindowGroupCyclePrev']='Shift+Alt, Tab'
    ['$kbToggleGroup']='Super, Backslash'
    ['$kbUngroup']='Super+Shift, Backslash'
    ['$kbMoveWindow']='Super, Z'
    ['$kbResizeWindow']='Super, X'
    ['$kbWindowPip']='Super+Shift, P'
    ['$kbPinWindow']='Super, P'
    ['$kbWindowFullscreen']='Super, F'
    ['$kbWindowBorderedFullscreen']='Super+Shift, F'
    ['$kbToggleWindowFloating']='Super+Shift, Space'
    ['$kbCloseWindow']='Super, Q'
    ['$kbSystemMonitor']='Ctrl+Shift, Escape'
    ['$kbMusic']='Super, M'
    ['$kbCommunication']='Super, D'
    ['$kbTodo']='Super, N'
    ['$kbTerminal']='Super, T'
    ['$kbBrowser']='Super, W'
    ['$kbEditor']='Super, C'
    ['$kbFileExplorer']='Super, E'
)

# App variable mappings
declare -A APP_VARS=(
    ['$terminal']='Terminal'
    ['$browser']='Browser'
    ['$editor']='Editor'
    ['$fileExplorer']='File Explorer'
)

# Function to resolve variables
resolve_var() {
    local var="$1"
    if [[ -n "${KB_VARS[$var]}" ]]; then
        echo "${KB_VARS[$var]}"
    elif [[ -n "${APP_VARS[$var]}" ]]; then
        echo "${APP_VARS[$var]}"
    else
        echo "$var"
    fi
}

# Parse keybinds from config file
parse_keybinds() {
    local config_file="$1"
    
    if [[ ! -f "$config_file" ]]; then
        return
    fi
    
    while IFS= read -r line; do
        # Skip comments and empty lines
        [[ "$line" =~ ^[[:space:]]*# ]] && continue
        [[ -z "$line" ]] && continue
        
        # Match bind lines
        if [[ "$line" =~ ^bind[a-z]*[[:space:]]*=[[:space:]]*(.*) ]]; then
            local binding="${BASH_REMATCH[1]}"
            
            # Parse the binding (format: MODS, KEY, action, command)
            if [[ "$binding" =~ ^([^,]+),[[:space:]]*([^,]+),[[:space:]]*([^,]+)(,[[:space:]]*(.+))? ]]; then
                local mods="${BASH_REMATCH[1]}"
                local key="${BASH_REMATCH[2]}"
                local action="${BASH_REMATCH[3]}"
                local command="${BASH_REMATCH[5]}"
                
                # Resolve variables
                mods=$(resolve_var "$mods")
                key=$(resolve_var "$key")
                
                # Clean up action/command
                [[ "$action" == "exec" ]] && action="$command"
                [[ "$action" == "global" ]] && action="$command"
                
                # Format description
                local description=""
                case "$action" in
                    *launcher*) description="Launcher" ;;
                    *session*) description="Session menu" ;;
                    *clearNotifs*) description="Clear notifications" ;;
                    *showall*) description="Show panels" ;;
                    *lock*) description="Lock screen" ;;
                    *brightnessUp*) description="Brightness up" ;;
                    *brightnessDown*) description="Brightness down" ;;
                    *mediaToggle*) description="Play/Pause" ;;
                    *mediaNext*) description="Next track" ;;
                    *mediaPrev*) description="Previous track" ;;
                    *screenshot*) description="Screenshot" ;;
                    *record*) description="Screen record" ;;
                    *clipboard*) description="Clipboard manager" ;;
                    *emoji*) description="Emoji picker" ;;
                    killactive*) description="Close window" ;;
                    fullscreen*) description="Fullscreen" ;;
                    pin*) description="Pin window" ;;
                    togglefloating*) description="Toggle floating" ;;
                    movewindow*) description="Move window" ;;
                    resizewindow*) description="Resize window" ;;
                    workspace*) description="Switch workspace" ;;
                    movetoworkspace*) description="Move to workspace" ;;
                    *app2unit*) 
                        if [[ "$action" =~ \$terminal ]]; then
                            description="Terminal"
                        elif [[ "$action" =~ \$browser ]]; then
                            description="Browser"
                        elif [[ "$action" =~ \$editor ]]; then
                            description="Editor"
                        elif [[ "$action" =~ \$fileExplorer ]]; then
                            description="File Explorer"
                        fi
                        ;;
                esac
                
                # Output if we have a description
                if [[ -n "$description" ]]; then
                    echo "$mods|$key|$description"
                fi
            fi
        fi
    done < "$config_file"
}

# Main execution
{
    parse_keybinds "$CAELESTIA_KEYBINDS"
    parse_keybinds "$USER_KEYBINDS"
} | sort -u
