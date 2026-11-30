#!/usr/bin/env bash
# id: bun
# name: Bun
# desc: Bun runtime.
# method: script
# pkg: bun
# tags: dev,framework

install_bun() {
    local target_home bun_bin
    target_home="$(_target_home)"
    bun_bin="$target_home/.bun/bin"

    if command -v bun &> /dev/null || [ -x "$bun_bin/bun" ]; then
        log_message "WARN" "Bun is already installed."
        return 0
    fi

    confirm_install "Bun" "bun" || return

    if [ "${DRY_RUN:-false}" = true ]; then
        echo -e "${YELLOW}[DRY-RUN]${NC} curl -fsSL https://bun.sh/install | bash"
        return 0
    fi

    _verbose_cmd "curl -fsSL https://bun.sh/install | bash"
    _run_as_target_user bash -c "curl -fsSL https://bun.sh/install | bash" || {
        log_message "ERROR" "Bun installation failed."
        return 1
    }

    if [ -x "$bun_bin/bun" ]; then
        _run_as_target_user mkdir -p "$target_home/.local/bin"
        _run_as_target_user ln -sf "$bun_bin/bun" "$target_home/.local/bin/bun"
        _append_path_if_missing "$bun_bin"
        export PATH="$bun_bin:$PATH"
        log_message "SUCCESS" "Bun installed."
        log_version "Bun" "" "$bun_bin/bun"
        return 0
    fi

    log_message "ERROR" "Bun installation failed."
    return 1
}
