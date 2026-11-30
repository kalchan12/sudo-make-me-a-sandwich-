#!/usr/bin/env bash
# id: flutter
# name: Flutter
# desc: Flutter SDK.
# method: tarball
# pkg: flutter
# tags: dev,framework

install_flutter() {
    local target_home target_user flutter_dir
    target_user="$(_target_user)"
    target_home="$(_target_home)"
    flutter_dir="$target_home/flutter"

    if command -v flutter &> /dev/null || [ -x "$flutter_dir/bin/flutter" ] || [ -x "/opt/flutter/bin/flutter" ]; then
        log_message "WARN" "Flutter is already installed."
        return 0
    fi

    confirm_install "Flutter" "" "Official Flutter SDK + Linux/Android tooling" || return

    if [ "${DRY_RUN:-false}" = true ]; then
        echo -e "${YELLOW}[DRY-RUN]${NC} Install Flutter prerequisites (curl, git, unzip, xz-utils, zip, libglu1-mesa, clang, cmake, ninja-build, pkg-config, libgtk-3-dev, liblzma-dev)"
        echo -e "${YELLOW}[DRY-RUN]${NC} Download latest stable Flutter SDK tarball and extract to $flutter_dir"
        echo -e "${YELLOW}[DRY-RUN]${NC} Symlink flutter/dart into $target_home/.local/bin and update PATH"
        return 0
    fi

    case $DISTRO in
        debian)
            local -a flutter_deps=(curl git unzip xz-utils zip libglu1-mesa clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev)
            if [ "$EUID" -eq 0 ] || sudo -n true 2>/dev/null; then
                _check_deps "Flutter" "${flutter_deps[@]}" || return 1
            else
                local -a missing_sys=()
                local dep
                for dep in "${flutter_deps[@]}"; do
                    if ! command -v "$dep" &>/dev/null && ! pkg_is_installed "$dep" &>/dev/null 2>&1; then
                        missing_sys+=("$dep")
                    fi
                done
                if [ ${#missing_sys[@]} -gt 0 ]; then
                    log_message "WARN" "Missing system packages for Flutter Linux desktop builds: ${missing_sys[*]}"
                    log_message "WARN" "Install them later with: sudo apt install -y ${missing_sys[*]}"
                fi
            fi
            ;;
        arch)
            if command -v yay &> /dev/null; then
                _verbose_cmd "yay -S --noconfirm flutter"
                yay -S --noconfirm flutter
                log_version "Flutter" flutter flutter
                return $?
            elif command -v paru &> /dev/null; then
                _verbose_cmd "paru -S --noconfirm flutter"
                paru -S --noconfirm flutter
                log_version "Flutter" flutter flutter
                return $?
            fi
            ;;
        fedora)
            _check_deps "Flutter" curl git unzip xz zip mesa-libGLU clang cmake ninja-build gtk3-devel || return 1
            ;;
    esac

    local releases_json="https://storage.googleapis.com/flutter_infra_release/releases/releases_linux.json"
    local archive_url=""
    local tmp_json="/tmp/flutter_releases_$$.json"
    if curl -fsSL -o "$tmp_json" "$releases_json"; then
        if command -v python3 &>/dev/null; then
            archive_url=$(python3 -c '
import json, sys
with open(sys.argv[1]) as f:
    data = json.load(f)
base = data.get("base_url", "https://storage.googleapis.com/flutter_infra_release/releases")
h = data.get("current_release", {}).get("stable")
for rel in data.get("releases", []):
    if rel.get("hash") == h:
        print(base + "/" + rel["archive"])
        break
' "$tmp_json" 2>/dev/null)
        elif command -v jq &>/dev/null; then
            archive_url=$(jq -r '
                .base_url as $b | .current_release.stable as $h |
                (.releases[] | select(.hash == $h) | "\($b)/\(.archive)")
            ' "$tmp_json" | head -1)
        fi
    fi
    rm -f "$tmp_json"

    if [ -z "$archive_url" ]; then
        log_message "ERROR" "Failed to resolve latest Flutter SDK release URL."
        return 1
    fi

    local tmp_tar="/tmp/flutter_sdk_$$.tar.xz"
    log_message "INFO" "Downloading Flutter SDK from $archive_url ..."
    _verbose_cmd "curl -fL --progress-bar -o $tmp_tar $archive_url"
    if ! curl -fL -o "$tmp_tar" "$archive_url"; then
        log_message "ERROR" "Failed to download Flutter SDK."
        rm -f "$tmp_tar"
        return 1
    fi

    log_message "INFO" "Extracting Flutter SDK to $flutter_dir ..."
    _run_as_target_user mkdir -p "$target_home/.local/bin"
    _run_as_target_user tar -xf "$tmp_tar" -C "$target_home"
    rm -f "$tmp_tar"

    if [ -x "$flutter_dir/bin/flutter" ]; then
        _run_as_target_user ln -sf "$flutter_dir/bin/flutter" "$target_home/.local/bin/flutter"
        [ -x "$flutter_dir/bin/dart" ] && _run_as_target_user ln -sf "$flutter_dir/bin/dart" "$target_home/.local/bin/dart"
        if [ -w "/usr/local/bin" ]; then
            ln -sf "$flutter_dir/bin/flutter" /usr/local/bin/flutter 2>/dev/null || true
            [ -x "$flutter_dir/bin/dart" ] && ln -sf "$flutter_dir/bin/dart" /usr/local/bin/dart 2>/dev/null || true
        fi
        _append_path_if_missing "$flutter_dir/bin"
        _run_as_target_user git config --global --add safe.directory "$flutter_dir" 2>/dev/null || true
        export PATH="$flutter_dir/bin:$target_home/.local/bin:$PATH"
        log_message "SUCCESS" "Flutter SDK installed to $flutter_dir."
        log_version "Flutter" "" "$flutter_dir/bin/flutter"
        log_message "INFO" "Running flutter doctor summary..."
        _run_as_target_user "$flutter_dir/bin/flutter" --disable-analytics >/dev/null 2>&1 || true
        _run_as_target_user "$flutter_dir/bin/flutter" doctor || true
        return 0
    fi

    log_message "ERROR" "Flutter installation failed."
    return 1
}
