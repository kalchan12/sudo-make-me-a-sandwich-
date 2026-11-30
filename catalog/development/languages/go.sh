#!/usr/bin/env bash
# id: go
# name: Go
# desc: Go runtime.
# method: apt
# pkg: golang
# tags: lang

install_go() {
    local target_home
    target_home="$(_target_home)"

    if command -v go &> /dev/null || [ -x "$target_home/.local/go/bin/go" ]; then
        log_message "WARN" "Go is already installed."
        return 0
    fi
    confirm_install "Go" "golang" || return

    if [ "${DRY_RUN:-false}" = true ]; then
        if [ "$EUID" -eq 0 ] || [ "${USER_MODE:-false}" != true ]; then
            install_with_fallback "Go" "golang" "go" "" "go"
        else
            echo -e "${YELLOW}[DRY-RUN]${NC} Download official Go tarball to $target_home/.local/go"
        fi
        return 0
    fi

    if [ "$EUID" -eq 0 ] || sudo -n true 2>/dev/null; then
        install_with_fallback "Go" "golang" "go" "" "go"
        log_version "Go" golang go
        return $?
    fi

    # User-space tarball fallback when running without root
    local arch go_arch="amd64"
    arch=$(uname -m)
    case "$arch" in
        x86_64) go_arch="amd64" ;;
        aarch64|arm64) go_arch="arm64" ;;
    esac
    local go_tar
    go_tar=$(curl -fsSL "https://go.dev/VERSION?m=text" | head -1)
    if [ -z "$go_tar" ]; then
        log_message "ERROR" "Could not determine latest Go version."
        return 1
    fi
    local go_url="https://go.dev/dl/${go_tar}.linux-${go_arch}.tar.gz"
    local tmp_tar="/tmp/go_$$.tar.gz"
    log_message "INFO" "Downloading $go_tar ($go_arch) for user-space install..."
    if ! curl -fL -o "$tmp_tar" "$go_url"; then
        log_message "ERROR" "Failed to download Go from $go_url"
        rm -f "$tmp_tar"
        return 1
    fi
    _run_as_target_user mkdir -p "$target_home/.local" "$target_home/.local/bin"
    _run_as_target_user rm -rf "$target_home/.local/go"
    _run_as_target_user tar -C "$target_home/.local" -xzf "$tmp_tar"
    rm -f "$tmp_tar"
    _run_as_target_user ln -sf "$target_home/.local/go/bin/go" "$target_home/.local/bin/go"
    _run_as_target_user ln -sf "$target_home/.local/go/bin/gofmt" "$target_home/.local/bin/gofmt"
    _append_path_if_missing "$target_home/.local/go/bin"
    export PATH="$target_home/.local/go/bin:$PATH"
    log_message "SUCCESS" "Go installed to $target_home/.local/go."
    log_version "Go" "" "$target_home/.local/go/bin/go"
}
