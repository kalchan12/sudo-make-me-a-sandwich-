#!/usr/bin/env bash
# Shared helper functions used by both setup.sh and core/python_api.sh

_target_user() {
    if [ -n "${SUDO_USER:-}" ] && [ "$SUDO_USER" != "root" ]; then
        echo "$SUDO_USER"
    elif [ -n "${PKEXEC_UID:-}" ]; then
        id -un "$PKEXEC_UID" 2>/dev/null || echo "${USER:-$(whoami)}"
    else
        echo "${USER:-$(whoami)}"
    fi
}

_target_home() {
    local u h
    u="$(_target_user)"
    h="$(getent passwd "$u" 2>/dev/null | cut -d: -f6)"
    echo "${h:-$HOME}"
}

_run_as_target_user() {
    local u h
    u="$(_target_user)"
    h="$(_target_home)"
    if [ "$EUID" -eq 0 ] && [ "$u" != "root" ]; then
        if command -v runuser &>/dev/null; then
            runuser -u "$u" -- env HOME="$h" PATH="$h/.local/bin:$h/.cargo/bin:$h/flutter/bin:$h/.bun/bin:$h/.deno/bin:$PATH" "$@"
        elif command -v sudo &>/dev/null; then
            sudo -u "$u" env HOME="$h" PATH="$h/.local/bin:$h/.cargo/bin:$h/flutter/bin:$h/.bun/bin:$h/.deno/bin:$PATH" "$@"
        else
            su -s /bin/bash "$u" -c 'HOME="$1"; shift; exec "$@"' _ "$h" "$@"
        fi
    else
        HOME="$h" "$@"
    fi
}

_append_path_if_missing() {
    local dir="$1"
    local h u rc
    h="$(_target_home)"
    u="$(_target_user)"
    for rc in "$h/.zshrc" "$h/.bashrc" "$h/.profile"; do
        [ -f "$rc" ] || continue
        if ! grep -Fq "$dir" "$rc" 2>/dev/null; then
            printf '\nexport PATH="%s:$PATH"\n' "$dir" >> "$rc"
            if [ "$EUID" -eq 0 ] && [ "$u" != "root" ]; then
                chown "$u:" "$rc" 2>/dev/null || true
            fi
        fi
    done
}

_dry_run_cmd() {
    if [ "${DRY_RUN:-false}" = true ]; then
        echo -e "${YELLOW}[DRY-RUN]${NC} $*"
        return 0
    fi
    "$@"
}

log_version() {
    local display="$1"
    local pkg="$2"
    local bin="${3:-$2}"
    local version=""

    if [ -n "$pkg" ] && dpkg -s "$pkg" &>/dev/null; then
        version=$(dpkg -s "$pkg" 2>/dev/null | grep "^Version:" | awk '{print $2}')
    elif [ -n "$bin" ] && command -v "$bin" &>/dev/null; then
        version=$("$bin" --version 2>/dev/null | head -1)
        [ -z "$version" ] && version=$("$bin" -v 2>/dev/null | head -1)
        [ -z "$version" ] && version=$("$bin" version 2>/dev/null | head -1)
    fi

    if [ -n "$version" ]; then
        gecho "  └─ $display:  $version"
        log_message "INFO" "$display version: $version"
    fi
}

add_keyring() {
    if [ "${DISTRO:-}" != "debian" ]; then
        return 1
    fi

    local KEY_URL=$1
    local KEYRING_PATH=$2
    local REPO_LINE=$3
    local LIST_FILE=$4

    if [ "${DRY_RUN:-false}" = true ]; then
        echo -e "${YELLOW}[DRY-RUN]${NC} Add keyring $KEYRING_PATH and repo /etc/apt/sources.list.d/${LIST_FILE}.list"
        return 0
    fi

    log_message "INFO" "Adding repository keys for ${LIST_FILE}..."
    if ! curl -fsSL "$KEY_URL" | gpg --dearmor --yes -o "$KEYRING_PATH"; then
        log_message "ERROR" "Failed to download key for ${LIST_FILE}"
        return 1
    fi
    echo "$REPO_LINE" > "/etc/apt/sources.list.d/${LIST_FILE}.list"
}

add_rpm_keyring() {
    local KEY_URL="$1"
    if [ "${DRY_RUN:-false}" = true ]; then
        echo -e "${YELLOW}[DRY-RUN]${NC} rpm --import $KEY_URL"
        return 0
    fi
    log_message "INFO" "Importing RPM GPG key..."
    if ! rpm --import "$KEY_URL"; then
        log_message "ERROR" "Failed to import RPM GPG key"
        return 1
    fi
}

_verify_install() {
    local name="$1"
    local binary="$2"
    if [ "${DRY_RUN:-false}" = true ]; then
        return 0
    fi
    if command -v "$binary" &> /dev/null; then
        return 0
    fi
    log_message "WARN" "$name was installed but '$binary' was not found in PATH."
    log_message "WARN" "Try running: hash -r  (or restart your shell) and check again."
    return 1
}

_install_with_pip_fallback() {
    local name="$1"
    local pip_pkg="$2"
    local binary="$3"

    if pkg_is_available "$name"; then
        pkg_install_native "$name"
        local ec=$?
        if [ "$ec" -ne 0 ]; then
            log_message "ERROR" "Failed to install $name via package manager."
            return "$ec"
        fi
        _verify_install "$name" "$binary" && log_version "$name" "$name" "$binary"
        return 0
    fi

    _check_deps "$name" python3 python3-pip || return 1
    log_message "INFO" "Installing $name via pip..."
    if [ "${DRY_RUN:-false}" = true ]; then
        echo -e "${YELLOW}[DRY-RUN]${NC} pip install $pip_pkg"
        return 0
    fi
    local pip_cmd="pip3"
    command -v pip3 &> /dev/null || pip_cmd="pip"
    _verbose_cmd "$pip_cmd install $pip_pkg"
    if ! "$pip_cmd" install "$pip_pkg" 2>/dev/null; then
        if ! "$pip_cmd" install --break-system-packages "$pip_pkg"; then
            log_message "ERROR" "$pip_cmd install failed for $name. Try: $pip_cmd install --user $pip_pkg"
            return 1
        fi
    fi
    log_message "SUCCESS" "$name installed."
    _verify_install "$name" "$binary" || true
    log_version "$name" "" "$binary"
}

_setup_scrcpy_alias() {
    alias cast='scrcpy' 2>/dev/null || true

    local target_users=()
    if [ -n "${SUDO_USER:-}" ] && [ "$SUDO_USER" != "root" ]; then
        target_users+=("$SUDO_USER")
    fi
    local current_user="${USER:-$(whoami)}"
    target_users+=("$current_user")

    local u u_home rc
    for u in "${target_users[@]}"; do
        u_home=$(getent passwd "$u" 2>/dev/null | cut -d: -f6)
        [ -z "$u_home" ] && u_home="$HOME"
        for rc in "$u_home/.zshrc" "$u_home/.bashrc"; do
            if [ -f "$rc" ]; then
                if ! grep -q "alias cast=" "$rc" 2>/dev/null; then
                    if [ "${DRY_RUN:-false}" = true ]; then
                        echo -e "${YELLOW}[DRY-RUN]${NC} Add alias cast='scrcpy' to $rc"
                    else
                        echo -e "\n# Alias for scrcpy\nalias cast='scrcpy'" >> "$rc"
                        [ -n "${SUDO_USER:-}" ] && chown "$u:" "$rc" 2>/dev/null || true
                        log_message "SUCCESS" "Added alias cast='scrcpy' to $rc"
                    fi
                fi
            fi
        done
    done
}
