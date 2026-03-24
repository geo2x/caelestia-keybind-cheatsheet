#!/bin/bash
# Uninstallation script for Caelestia Keybind Cheatsheet

set -euo pipefail

# Security: Ensure we have a secure umask
umask 0022

# Colors
readonly RED='\033[0;31m'
readonly GREEN='\033[0;32m'
readonly YELLOW='\033[1;33m'
readonly NC='\033[0m'

# Validate HOME is set
if [[ -z "${HOME:-}" ]]; then
    echo -e "${RED}Error: HOME environment variable not set${NC}" >&2
    exit 1
fi

readonly INSTALL_DIR="${HOME}/.config/caelestia/keybind-cheatsheet"
readonly USER_CONF="${HOME}/.config/caelestia/hypr-user.conf"

# Validate paths are within HOME
for path in "${INSTALL_DIR}" "${USER_CONF}"; do
    if [[ ! "${path}" =~ ^"${HOME}/" ]]; then
        echo -e "${RED}Error: Invalid path detected: ${path}${NC}" >&2
        exit 1
    fi
done

echo -e "${YELLOW}Uninstalling Caelestia Keybind Cheatsheet...${NC}"

# Remove installed files
if [[ -d "${INSTALL_DIR}" ]]; then
    # Security check: verify it's actually our directory before deletion
    if [[ -f "${INSTALL_DIR}/keybind-cheatsheet.sh" ]]; then
        rm -rf "${INSTALL_DIR}"
        echo -e "${GREEN}✓ Removed installation directory${NC}"
    else
        echo -e "${RED}Error: Directory exists but doesn't appear to be our installation${NC}" >&2
        exit 1
    fi
else
    echo -e "${YELLOW}  Installation directory not found${NC}"
fi

# Remove keybind from config
if [[ -f "${USER_CONF}" ]]; then
    if grep -qF "keybind-cheatsheet" "${USER_CONF}"; then
        # Create a backup before modifying
        cp "${USER_CONF}" "${USER_CONF}.backup.$(date +%s)" || {
            echo -e "${RED}Error: Failed to backup config${NC}" >&2
            exit 1
        }
        
        # Remove the keybind line and comment safely using sed
        sed -i '/# Keybind Cheatsheet/d' "${USER_CONF}"
        sed -i '/keybind-cheatsheet\.sh/d' "${USER_CONF}"
        echo -e "${GREEN}✓ Removed keybind from config${NC}"
        
        # Reload Hyprland
        if command -v hyprctl &> /dev/null; then
            if hyprctl reload 2>/dev/null; then
                echo -e "${GREEN}✓ Reloaded Hyprland config${NC}"
            else
                echo -e "${YELLOW}  Failed to reload - please restart Hyprland manually${NC}"
            fi
        fi
    fi
fi

# Clean up temp files securely (only our temp files)
find /tmp -maxdepth 1 -name "*.rasi" -user "$(whoami)" -newer "${INSTALL_DIR}" 2>/dev/null -delete || true

echo -e "${GREEN}✓ Uninstallation complete${NC}"
