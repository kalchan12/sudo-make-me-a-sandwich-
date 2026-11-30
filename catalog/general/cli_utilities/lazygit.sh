#!/usr/bin/env bash
# id: lazygit
# name: lazygit
# desc: Lazy git.
# method: apt
# pkg: lazygit
# tags: cli,git

install_lazygit() {
    local target_home
    target_home="$(_target_home)"
    if command -v lazygit &> /dev/null || [ -x "$target_home/.local/bin/lazygit" ]; then
        log_message "WARN" "lazygit is already installed."
        return 0
    fi
    confirm_install "lazygit" "lazygit" || return

    if [ "${DRY_RUN:-false}" = true ]; then
        echo -e "${YELLOW}[DRY-RUN]${NC} Install lazygit (package manager or GitHub release binary)"
        return 0
    fi

    if pkg_is_available "lazygit"; then
        install_with_fallback "lazygit" "lazygit" "lazygit" "io.github.jesseduffield.lazygit" "lazygit"
        return $?
    fi

    local arch lg_arch="x86_64"
    arch=$(uname -m)
    case "$arch" in
        x86_64) lg_arch="x86_64" ;;
        aarch64|arm64) lg_arch="arm64" ;;
    esac

    local lg_ver
    lg_ver=$(curl -fsSL "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" | sed -n 's/.*"tag_name": "v\([^"]*\)".*/\1/p' | head -1)
    if [ -n "$lg_ver" ]; then
        local lg_url="https://github.com/jesseduffield/lazygit/releases/download/v${lg_ver}/lazygit_${lg_ver}_Linux_${lg_arch}.tar.gz"
        local tmp_dir
        tmp_dir=$(mktemp -d /tmp/lazygit.XXXXXX)
        if curl -fL -o "$tmp_dir/lazygit.tar.gz" "$lg_url"; then
            tar -xf "$tmp_dir/lazygit.tar.gz" -C "$tmp_dir" lazygit
            if [ -w "/usr/local/bin" ]; then
                install -m 0755 "$tmp_dir/lazygit" /usr/local/bin/lazygit
            else
                _run_as_target_user mkdir -p "$target_home/.local/bin"
                install -m 0755 "$tmp_dir/lazygit" "$target_home/.local/bin/lazygit"
            fi
            rm -rf "$tmp_dir"
            log_message "SUCCESS" "lazygit v${lg_ver} installed."
            log_version "lazygit" "" lazygit
            return 0
        fi
        rm -rf "$tmp_dir"
    fi

    install_with_fallback "lazygit" "lazygit" "lazygit" "io.github.jesseduffield.lazygit" "lazygit"
}
