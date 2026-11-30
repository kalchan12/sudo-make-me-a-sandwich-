#!/usr/bin/env bash
# id: rust
# name: Rust
# desc: Rust runtime.
# method: script
# pkg: rust
# tags: lang

install_rust() {
    local target_home cargo_bin
    target_home="$(_target_home)"
    cargo_bin="$target_home/.cargo/bin"

    if command -v rustc &> /dev/null || [ -x "$cargo_bin/rustc" ]; then
        log_message "WARN" "Rust is already installed."
        return 0
    fi
    confirm_install "Rust" "" "Official rustup toolchain installer" || return

    if [ "${DRY_RUN:-false}" = true ]; then
        echo -e "${YELLOW}[DRY-RUN]${NC} curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y"
        return 0
    fi

    if command -v rustup &> /dev/null || [ -x "$cargo_bin/rustup" ]; then
        _run_as_target_user "${cargo_bin}/rustup" install stable
    else
        _verbose_cmd "curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y"
        _run_as_target_user bash -c "curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y" || {
            log_message "ERROR" "Failed to install Rust via rustup."
            return 1
        }
    fi

    if [ -x "$cargo_bin/rustc" ]; then
        _run_as_target_user mkdir -p "$target_home/.local/bin"
        local bin
        for bin in rustc cargo rustup; do
            [ -x "$cargo_bin/$bin" ] && _run_as_target_user ln -sf "$cargo_bin/$bin" "$target_home/.local/bin/$bin"
            if [ -w "/usr/local/bin" ] && [ -x "$cargo_bin/$bin" ]; then
                ln -sf "$cargo_bin/$bin" "/usr/local/bin/$bin" 2>/dev/null || true
            fi
        done
        _append_path_if_missing "$cargo_bin"
        export PATH="$cargo_bin:$PATH"
    fi

    log_message "SUCCESS" "Rust installed."
    log_version "Rust" "" "$cargo_bin/rustc"
}
