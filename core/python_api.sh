#!/bin/bash
# Python API — thin bridge for Python to call bash install functions
# Usage: bash core/python_api.sh <function_name> [args...]
#
# This file is executed standalone by Python (functions dispatched via "$@")
# and sourced by catalog tool files, so ShellCheck cannot see all usages:
# - SC2034  colors/vars consumed by sourced catalog files
# - SC2329  gecho/log_message/show_package_info called via "$@" dispatch
# - SC2317  DISTRO case branches resolved at runtime by detect_distro
# shellcheck disable=SC2034,SC2329,SC2317

SCRIPT_DIR="$(cd "$(dirname "$0")/.." && pwd)"

DRY_RUN="${DRY_RUN:-false}"
VERBOSE_MODE="${VERBOSE_MODE:-false}"
YES_MODE="${YES_MODE:-true}"
UNINSTALL_MODE="${UNINSTALL_MODE:-false}"
USER_MODE="${USER_MODE:-false}"

# Source core modules
source "$SCRIPT_DIR/core/distro_detect.sh"
source "$SCRIPT_DIR/core/helpers.sh"
source "$SCRIPT_DIR/core/confirm.sh"
source "$SCRIPT_DIR/core/explanations.sh"
source "$SCRIPT_DIR/core/catalog.sh"

# Source module bash files (for Python modules that call bash install functions)
while IFS= read -r -d '' m; do
    source "$m"
done < <(find "$SCRIPT_DIR/catalog" -type f -name '*.sh' -print0 | sort -z)

# Source config from setup.sh
LOG_FILE="$SCRIPT_DIR/install.log"
if ! { exec 3>>"$LOG_FILE"; } 2>/dev/null; then
    LOG_FILE="/tmp/sandwich-install.log"
    { exec 3>>"$LOG_FILE"; } 2>/dev/null || exec 3>/dev/null
fi

# Colors and log_message matching setup.sh
RED='\033[0;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[1;35m'
CYAN='\033[1;36m'
NC='\033[0m'
gecho() { echo -e "${GREEN}$*${NC}"; }
log_message() {
    local TYPE=$1 MSG=$2
    local TIMESTAMP
    TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
    case $TYPE in
        "INFO")    echo -e "${BLUE}[INFO]${NC} $MSG" ;;
        "SUCCESS") echo -e "${GREEN}[SUCCESS]${NC} $MSG" ;;
        "WARN")    echo -e "${YELLOW}[WARN]${NC} $MSG" ;;
        "ERROR")   echo -e "${RED}[ERROR]${NC} $MSG" ;;
    esac
    echo "[$TIMESTAMP] [$TYPE] $MSG" >&3
}

# Run detect_distro at least once to set DISTRO, PKG_MANAGER, etc.
detect_distro > /dev/null 2>&1

# --- API Functions ---

# Show package info without prompting (for Python confirm_install)
# DISTRO is set at runtime by detect_distro, so branch reachability is dynamic.
show_package_info() {
    local pkg="$1"
    case $DISTRO in
        debian) apt-cache show "$pkg" 2>/dev/null | grep -E "^(Package|Version|Description-en|Description|Size|Installed-Size)\b" | head -10 ;;
        arch)   pacman -Si "$pkg" 2>/dev/null | grep -E "^(Name|Version|Description|Download Size|Installed Size)" | head -10 ;;
        fedora) dnf info "$pkg" 2>/dev/null | grep -E "^(Name|Version|Summary|Download size|Installed size)" | head -10 ;;
    esac
}

# Call the requested function
"$@"
exit $?
