#!/usr/bin/env bash
# id: tauri
# name: Tauri
# desc: Tauri framework.
# method: cargo
# pkg: tauri
# tags: dev,framework

install_tauri() {
    local target_home cargo_bin
    target_home="$(_target_home)"
    cargo_bin="$target_home/.cargo/bin"
    local cargo_cmd="cargo"
    [ -x "$cargo_bin/cargo" ] && cargo_cmd="$cargo_bin/cargo"

    if command -v "$cargo_cmd" &> /dev/null && _run_as_target_user "$cargo_cmd" install --list | grep -q tauri-cli; then
        log_message "WARN" "Tauri CLI is already installed."
        return 0
    fi

    confirm_install "Tauri" "" "Requires Rust (cargo)" || return

    if [ "${DRY_RUN:-false}" = true ]; then
        echo -e "${YELLOW}[DRY-RUN]${NC} cargo install tauri-cli"
        return 0
    fi

    if ! command -v "$cargo_cmd" &> /dev/null; then
        log_message "ERROR" "Rust/cargo is required. Install Rust first."
        return 1
    fi

    if [ "$DISTRO" = "debian" ] && { [ "$EUID" -eq 0 ] || sudo -n true 2>/dev/null; }; then
        _check_deps "Tauri" libwebkit2gtk-4.1-dev build-essential curl wget file libxdo-dev libssl-dev libayatana-appindicator3-dev librsvg2-dev || true
    fi

    log_message "INFO" "Installing Tauri CLI..."
    _verbose_cmd "cargo install tauri-cli"
    if _run_as_target_user "$cargo_cmd" install tauri-cli; then
        [ -x "$cargo_bin/cargo-tauri" ] && _run_as_target_user ln -sf "$cargo_bin/cargo-tauri" "$target_home/.local/bin/cargo-tauri"
        log_message "SUCCESS" "Tauri CLI installed."
        log_version "Tauri" "" "$cargo_bin/cargo-tauri"
    else
        log_message "ERROR" "Failed to install Tauri CLI."
        return 1
    fi
}
