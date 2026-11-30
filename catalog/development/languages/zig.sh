#!/usr/bin/env bash
# id: zig
# name: Zig
# desc: Zig runtime.
# method: tarball
# pkg: zig
# tags: lang

install_zig() {
    local target_home
    target_home="$(_target_home)"
    if command -v zig &> /dev/null || [ -x "$target_home/.local/zig/zig" ]; then
        log_message "WARN" "Zig is already installed."
        return 0
    fi
    confirm_install "Zig" "zig" || return

    if [ "${DRY_RUN:-false}" = true ]; then
        echo -e "${YELLOW}[DRY-RUN]${NC} Install Zig (native package or official tarball to $target_home/.local/zig)"
        return 0
    fi

    if pkg_is_available "zig"; then
        install_with_fallback "Zig" "zig" "zig" "" "zig"
        return $?
    fi

    local arch zig_arch="x86_64"
    arch=$(uname -m)
    case "$arch" in
        x86_64) zig_arch="x86_64" ;;
        aarch64|arm64) zig_arch="aarch64" ;;
    esac

    local zig_url=""
    local tmp_json="/tmp/zig_index_$$.json"
    if curl -fsSL -o "$tmp_json" "https://ziglang.org/download/index.json" && command -v python3 &>/dev/null; then
        zig_url=$(python3 -c "
import json, sys
with open(sys.argv[1]) as f:
    data = json.load(f)
for ver, info in data.items():
    if ver == 'master':
        continue
    key = '${zig_arch}-linux'
    if key in info and 'tarball' in info[key]:
        print(info[key]['tarball'])
        break
" "$tmp_json" 2>/dev/null)
    fi
    rm -f "$tmp_json"

    if [ -z "$zig_url" ]; then
        log_message "ERROR" "Failed to resolve Zig download URL."
        return 1
    fi

    local tmp_tar="/tmp/zig_$$.tar.xz"
    log_message "INFO" "Downloading Zig from $zig_url ..."
    if ! curl -fL -o "$tmp_tar" "$zig_url"; then
        log_message "ERROR" "Failed to download Zig."
        rm -f "$tmp_tar"
        return 1
    fi

    _run_as_target_user mkdir -p "$target_home/.local/zig" "$target_home/.local/bin"
    _run_as_target_user tar -xf "$tmp_tar" -C "$target_home/.local/zig" --strip-components=1
    rm -f "$tmp_tar"
    _run_as_target_user ln -sf "$target_home/.local/zig/zig" "$target_home/.local/bin/zig"
    if [ -w "/usr/local/bin" ]; then
        ln -sf "$target_home/.local/zig/zig" /usr/local/bin/zig 2>/dev/null || true
    fi
    _append_path_if_missing "$target_home/.local/zig"
    export PATH="$target_home/.local/zig:$PATH"
    log_message "SUCCESS" "Zig installed."
    log_version "Zig" "" "$target_home/.local/zig/zig"
}
