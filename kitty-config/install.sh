#!/usr/bin/env bash
# ==============================================================================
# KITTY-CONFIG & ZSH IMPORTER FOR ANY LINUX DISTRO
# ==============================================================================
# Usage:
#   cd sudo-make-me-a-sandwich-
#   ./kitty-config/install.sh
# ==============================================================================

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
KITTY_THEME="${KITTY_THEME:-cyberpunk-neon}"
while [[ $# -gt 0 ]]; do
    case "$1" in
        --theme)
            KITTY_THEME="$2"
            shift 2
            ;;
        --theme=*)
            KITTY_THEME="${1#*=}"
            shift
            ;;
        *)
            shift
            ;;
    esac
done

GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
BOLD='\033[1m'
NC='\033[0m'

echo -e "${CYAN}${BOLD}╔═══════════════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}${BOLD}║      IMPORTING KITTY & ZSH HACKER CONFIGURATION       ║${NC}"
echo -e "${CYAN}${BOLD}╚═══════════════════════════════════════════════════════╝${NC}"

# Detect sudo privileges & determine target desktop user
SUDO=""
if [ -n "$SUDO_USER" ]; then
    TARGET_USER="$SUDO_USER"
elif [ -n "$PKEXEC_UID" ]; then
    TARGET_USER=$(id -un "$PKEXEC_UID" 2>/dev/null)
else
    TARGET_USER="${USER:-$(whoami)}"
fi
TARGET_HOME=$(getent passwd "$TARGET_USER" 2>/dev/null | cut -d: -f6)
[ -z "$TARGET_HOME" ] && TARGET_HOME="$HOME"

if [ "$EUID" -ne 0 ]; then
    if command -v sudo &>/dev/null; then
        SUDO="sudo"
    fi
fi

# Detect package manager
detect_pkg_manager() {
    if command -v apt-get &>/dev/null; then PKG="apt";
    elif command -v pacman &>/dev/null; then PKG="pacman";
    elif command -v dnf &>/dev/null; then PKG="dnf";
    elif command -v zypper &>/dev/null; then PKG="zypper";
    elif command -v apk &>/dev/null; then PKG="apk";
    elif command -v xbps-install &>/dev/null; then PKG="xbps";
    else PKG="unknown"; fi
}
detect_pkg_manager

# Ensure zsh, kitty, git, curl are installed
install_dependencies() {
    if command -v zsh &>/dev/null && command -v kitty &>/dev/null && command -v git &>/dev/null && command -v curl &>/dev/null; then
        echo -e "${GREEN}[✔] Core dependencies already installed (zsh, kitty, git, curl).${NC}"
        return 0
    fi
    if [ "${DRY_RUN:-}" = "true" ]; then
        echo -e "${YELLOW}[DRY-RUN] Would install required packages (zsh, kitty, git, curl, fonts).${NC}"
        return 0
    fi
    if [ "$EUID" -ne 0 ] && [ "${USER_MODE:-false}" = "true" ] && ! sudo -n true 2>/dev/null; then
        echo -e "${YELLOW}[!] Skipping system package install in user mode (missing packages can be installed via: sudo apt install -y zsh fonts-firacode fonts-hack-ttf).${NC}"
        return 0
    fi
    echo -e "${CYAN}[*] Checking required dependencies (zsh, kitty, git, curl, fonts)...${NC}"
    case "$PKG" in
        apt)
            $SUDO apt-get update -y
            $SUDO apt-get install -y zsh kitty git curl fonts-firacode fonts-hack-ttf
            ;;
        pacman)
            $SUDO pacman -Sy --noconfirm zsh kitty git curl ttf-fira-code ttf-hack
            ;;
        dnf)
            $SUDO dnf install -y zsh kitty git curl fira-code-fonts
            ;;
        zypper)
            $SUDO zypper --non-interactive install zsh kitty git curl fira-code-fonts
            ;;
        apk)
            $SUDO apk add zsh kitty git curl font-fira-code
            ;;
        xbps)
            $SUDO xbps-install -Sy zsh kitty git curl font-fira-code
            ;;
        *)
            echo -e "${YELLOW}[!] Unknown package manager. Please ensure zsh, kitty, git, curl are installed.${NC}"
            ;;
    esac
}

install_dependencies

if [ "${DRY_RUN:-false}" = "true" ]; then
    echo -e "${YELLOW}[DRY-RUN]${NC} Would install Oh My Zsh, plugins, Kitty config, theme '${KITTY_THEME}', kitty-theme script, and ~/.zshrc to $TARGET_HOME"
    exit 0
fi

# Set default shell to zsh if not already
USER_SHELL=$(getent passwd "$TARGET_USER" 2>/dev/null | cut -d: -f7)
if [ "$(basename "$USER_SHELL")" != "zsh" ] && command -v zsh &>/dev/null; then
    if [ "$EUID" -eq 0 ]; then
        echo -e "${CYAN}[*] Setting default shell to zsh for $TARGET_USER...${NC}"
        chsh -s "$(command -v zsh)" "$TARGET_USER" 2>/dev/null || true
    else
        echo -e "${CYAN}[ℹ] Kitty is configured to launch zsh directly.${NC}"
        echo -e "${YELLOW}    To also make zsh your system login shell, run: chsh -s $(which zsh)${NC}"
    fi
fi

# Setup Oh My Zsh in TARGET_HOME
OMZ_DIR="$TARGET_HOME/.oh-my-zsh"
if [ ! -d "$OMZ_DIR" ]; then
    echo -e "${CYAN}[*] Installing Oh My Zsh for $TARGET_USER...${NC}"
    git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git "$OMZ_DIR"
fi

# Setup Oh My Zsh plugins (Autosuggestions & Syntax Highlighting)
PLUGINS_DIR="${OMZ_DIR}/custom/plugins"
mkdir -p "$PLUGINS_DIR"
if [ ! -d "$PLUGINS_DIR/zsh-autosuggestions" ]; then
    echo -e "${CYAN}[*] Installing zsh-autosuggestions...${NC}"
    git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions "$PLUGINS_DIR/zsh-autosuggestions"
fi
if [ ! -d "$PLUGINS_DIR/zsh-syntax-highlighting" ]; then
    echo -e "${CYAN}[*] Installing zsh-syntax-highlighting...${NC}"
    git clone --depth=1 https://github.com/zsh-users/zsh-syntax-highlighting.git "$PLUGINS_DIR/zsh-syntax-highlighting"
fi

# Install custom OMZ themes from this folder
THEMES_CUSTOM_DIR="${OMZ_DIR}/custom/themes"
mkdir -p "$THEMES_CUSTOM_DIR"
cp "$SCRIPT_DIR/zsh/themes/"*.zsh-theme "$THEMES_CUSTOM_DIR/"

# Deploy Kitty Config & Themes
echo -e "${CYAN}[*] Deploying Kitty terminal configuration & themes to $TARGET_HOME...${NC}"
mkdir -p "$TARGET_HOME/.config/kitty/themes"
cp "$SCRIPT_DIR/kitty.conf" "$TARGET_HOME/.config/kitty/kitty.conf"
cp -r "$SCRIPT_DIR/themes/"* "$TARGET_HOME/.config/kitty/themes/"
if [ ! -L "$TARGET_HOME/.config/kitty/themes/active-theme.conf" ]; then
    (cd "$TARGET_HOME/.config/kitty/themes" && ln -sfn "${KITTY_THEME}.conf" active-theme.conf)
fi

# Deploy kitty-theme switcher script
mkdir -p "$TARGET_HOME/.local/bin"
cp "$SCRIPT_DIR/scripts/kitty-theme" "$TARGET_HOME/.local/bin/kitty-theme"
chmod +x "$TARGET_HOME/.local/bin/kitty-theme"

# Deploy .zshrc
echo -e "${CYAN}[*] Deploying ~/.zshrc...${NC}"
if [ -f "$TARGET_HOME/.zshrc" ] && [ ! -f "$TARGET_HOME/.zshrc.pre-hacker.bak" ]; then
    cp "$TARGET_HOME/.zshrc" "$TARGET_HOME/.zshrc.pre-hacker.bak"
fi
cp "$SCRIPT_DIR/zsh/.zshrc" "$TARGET_HOME/.zshrc"

# Add kitty-theme to ~/.bashrc for easy access when running bash
if [ -f "$TARGET_HOME/.bashrc" ] && ! grep -q "kitty-theme" "$TARGET_HOME/.bashrc" 2>/dev/null; then
    # "$HOME" must stay literal so it expands later inside .bashrc
    # shellcheck disable=SC2016
    echo -e '\n# Kitty theme switcher\nexport PATH="$HOME/.local/bin:$PATH"\nalias kitty-theme="kitty-theme"\nalias kt="kitty-theme"' >> "$TARGET_HOME/.bashrc"
fi

# Fix ownership if running under root/sudo
if [ "$EUID" -eq 0 ] && [ "$TARGET_USER" != "root" ]; then
    TARGET_GROUP=$(id -gn "$TARGET_USER" 2>/dev/null || echo "$TARGET_USER")
    chown -R "$TARGET_USER:$TARGET_GROUP" "$TARGET_HOME/.config/kitty" "$TARGET_HOME/.local" "$TARGET_HOME/.oh-my-zsh" "$TARGET_HOME/.zshrc" "$TARGET_HOME/.bashrc" 2>/dev/null || true
fi

echo -e "\n${GREEN}${BOLD}✔ Successfully imported Kitty and Zsh Hacker Configuration!${NC}"
echo -e "Run ${YELLOW}kitty-theme${NC} to switch themes anytime."
