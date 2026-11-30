#!/usr/bin/env bash
# id: deno
# name: Deno
# desc: Deno runtime.
# method: script
# pkg: deno
# tags: dev,framework

install_deno() {
    local target_home deno_bin
    target_home="$(_target_home)"
    deno_bin="$target_home/.deno/bin"

    if command -v deno &> /dev/null || [ -x "$deno_bin/deno" ]; then
        log_message "WARN" "Deno is already installed."
        return 0
    fi

    confirm_install "Deno" "deno" || return

    if [ "${DRY_RUN:-false}" = true ]; then
        echo -e "${YELLOW}[DRY-RUN]${NC} curl -fsSL https://deno.land/install.sh | sh -s -- -y"
        return 0
    fi

    case $DISTRO in
        debian|fedora)
            _verbose_cmd "curl -fsSL https://deno.land/install.sh | sh -s -- -y"
            _run_as_target_user bash -c "curl -fsSL https://deno.land/install.sh | sh -s -- -y" || {
                log_message "ERROR" "Deno installation failed."
                return 1
            }
            if [ -x "$deno_bin/deno" ]; then
                _run_as_target_user mkdir -p "$target_home/.local/bin"
                _run_as_target_user ln -sf "$deno_bin/deno" "$target_home/.local/bin/deno"
                _append_path_if_missing "$deno_bin"
                export PATH="$deno_bin:$PATH"
            fi
            ;;
        arch)
            pkg_install_native deno
            ;;
    esac

    if command -v deno &> /dev/null || [ -x "$deno_bin/deno" ]; then
        log_message "SUCCESS" "Deno installed."
        log_version "Deno" deno "$deno_bin/deno"
    else
        log_message "ERROR" "Deno installation failed."
        return 1
    fi
}
