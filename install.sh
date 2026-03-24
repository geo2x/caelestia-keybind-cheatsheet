#!/bin/bash
# Installation script for Caelestia Keybind Cheatsheet
# Installs the cheatsheet and adds keybind to Caelestia config

set -euo pipefail

# Security: Ensure we have a secure umask
umask 0022

# Colors for output
readonly RED='\033[0;31m'
readonly GREEN='\033[0;32m'
readonly YELLOW='\033[1;33m'
readonly BLUE='\033[0;34m'
readonly NC='\033[0m' # No Color

# Paths - validated and secured
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)" || {
    echo -e "${RED}Error: Cannot determine script directory${NC}" >&2
    exit 1
}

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

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${RED}   ◉  Caelestia Keybind Cheatsheet${NC}"
echo -e "${YELLOW}      Installation Script${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

# Check dependencies
echo -e "${YELLOW}[1/5]${NC} Checking dependencies..."
missing_deps=()

for dep in rofi jq; do
    if ! command -v "$dep" &> /dev/null; then
        missing_deps+=("$dep")
    fi
done

if [ ${#missing_deps[@]} -ne 0 ]; then
    echo -e "${RED}✗ Missing dependencies:${NC} ${missing_deps[*]}"
    echo -e "${YELLOW}Install with:${NC} sudo pacman -S ${missing_deps[*]}"
    exit 1
fi
echo -e "${GREEN}✓ All dependencies found${NC}"

# Check if Caelestia is installed
echo -e "${YELLOW}[2/5]${NC} Checking Caelestia installation..."
if [[ ! -d "$HOME/.local/share/caelestia" ]]; then
    echo -e "${RED}✗ Caelestia not found!${NC}"
    echo -e "  Please install Caelestia first: https://github.com/danth/caelestia"
    exit 1
fi
echo -e "${GREEN}✓ Caelestia found${NC}"

# Create config directory if needed
mkdir -p "$HOME/.config/caelestia"

# Copy files
echo -e "${YELLOW}[3/5]${NC} Installing cheatsheet files..."
if [[ -d "${INSTALL_DIR}" ]]; then
    echo -e "${YELLOW}  Existing installation found. Backing up...${NC}"
    backup_dir="${INSTALL_DIR}.backup.$(date +%s)"
    if ! mv "${INSTALL_DIR}" "${backup_dir}"; then
        echo -e "${RED}Error: Failed to backup existing installation${NC}" >&2
        exit 1
    fi
fi

# Securely copy files
if ! cp -r "${SCRIPT_DIR}" "${INSTALL_DIR}"; then
    echo -e "${RED}Error: Failed to copy files${NC}" >&2
    exit 1
fi

# Set secure permissions
chmod 755 "${INSTALL_DIR}/keybind-cheatsheet.sh" || {
    echo -e "${RED}Error: Failed to set permissions on main script${NC}" >&2
    exit 1
}

if [[ -f "${INSTALL_DIR}/scripts/parse-keybinds.sh" ]]; then
    chmod 755 "${INSTALL_DIR}/scripts/parse-keybinds.sh"
fi

# Remove executable bit from non-script files for security
find "${INSTALL_DIR}" -type f \( -name "*.md" -o -name "*.txt" -o -name "*.rasi" -o -name "LICENSE" \) -exec chmod 644 {} \; 2>/dev/null || true

echo -e "${GREEN}✓ Files installed to ${INSTALL_DIR}${NC}"

# Add keybind to user config
echo -e "${YELLOW}[4/5]${NC} Adding keybind to Caelestia config..."
readonly KEYBIND_LINE="bind = Super, slash, exec, ${INSTALL_DIR}/keybind-cheatsheet.sh"

if [[ -f "${USER_CONF}" ]]; then
    # Validate config file is writable
    if [[ ! -w "${USER_CONF}" ]]; then
        echo -e "${RED}Error: Config file not writable: ${USER_CONF}${NC}" >&2
        exit 1
    fi
    
    # Check if keybind already exists
    if grep -qF "keybind-cheatsheet.sh" "${USER_CONF}"; then
        echo -e "${YELLOW}  Keybind already exists in config${NC}"
    else
        # Add keybind safely
        {
            echo ""
            echo "# Keybind Cheatsheet"
            echo "${KEYBIND_LINE}"
        } >> "${USER_CONF}" || {
            echo -e "${RED}Error: Failed to write to config file${NC}" >&2
            exit 1
        }
        echo -e "${GREEN}✓ Keybind added to ${USER_CONF}${NC}"
    fi
else
    # Create new user config with secure permissions
    mkdir -p "$(dirname "${USER_CONF}")"
    
    cat > "${USER_CONF}" <<EOF
# Caelestia User Configuration
# Add your custom Hyprland settings here

# Keybind Cheatsheet
${KEYBIND_LINE}
EOF
    
    if [[ ! -f "${USER_CONF}" ]]; then
        echo -e "${RED}Error: Failed to create config file${NC}" >&2
        exit 1
    fi
    
    chmod 644 "${USER_CONF}"
    echo -e "${GREEN}✓ Created ${USER_CONF} with keybind${NC}"
fi

# Reload Hyprland config
echo -e "${YELLOW}[5/5]${NC} Reloading Hyprland configuration..."
if command -v hyprctl &> /dev/null; then
    if hyprctl reload 2>/dev/null; then
        echo -e "${GREEN}✓ Configuration reloaded${NC}"
    else
        echo -e "${YELLOW}  Failed to reload - please restart Hyprland manually${NC}"
    fi
else
    echo -e "${YELLOW}  hyprctl not found - please reload manually or restart Hyprland${NC}"
fi

echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}✓ Installation complete!${NC}"
echo ""
echo -e "${YELLOW}Usage:${NC}"
echo -e "  • Press ${RED}Super + /${NC} to show the keybind cheatsheet"
echo -e "  • Press ${RED}Escape${NC} or ${RED}Super + /${NC} again to dismiss"
echo ""
echo -e "${YELLOW}Files installed:${NC}"
echo -e "  • Main script: ${INSTALL_DIR}/keybind-cheatsheet.sh"
echo -e "  • Config: ${USER_CONF}"
echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
