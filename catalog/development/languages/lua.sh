#!/usr/bin/env bash
# id: lua
# name: Lua
# desc: Lua runtime.
# method: apt
# pkg: lua5.4
# tags: lang

install_lua() {
    if command -v lua &> /dev/null || command -v lua5.4 &> /dev/null; then
        log_message "WARN" "Lua is already installed."
        return 0
    fi
    confirm_install "Lua" "lua5.4" || return
    case $DISTRO in
        debian) install_with_fallback "Lua" "lua5.4" "lua" "" "lua" ;;
        *)      install_with_fallback "Lua" "lua" "lua" "" "lua" ;;
    esac
}
