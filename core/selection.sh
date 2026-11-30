#!/usr/bin/env bash
SELECTION_MODE=false

_get_item_size() {
    local pkg="$1"
    [ -z "$pkg" ] && { echo "?"; return; }
    case $DISTRO in
        debian)
            local size
            size=$(apt-cache show "$pkg" 2>/dev/null | grep "^Size:" | awk '{print $2}')
            if [ -n "$size" ]; then
                show_size "$size"
            else
                echo "?"
            fi
            ;;
        arch)
            local size
            size=$(pacman -Si "$pkg" 2>/dev/null | grep "^Download Size" | awk -F': ' '{print $2}')
            echo "${size:-?}"
            ;;
        fedora)
            local size
            size=$(dnf repoquery --queryformat="%{size}" "$pkg" 2>/dev/null)
            if [ -n "$size" ] && [ "$size" -gt 0 ] 2>/dev/null; then
                show_size "$size"
            else
                echo "?"
            fi
            ;;
    esac
}

_parse_item() {
    local item="$1"
    _ITEM_NAME="${item%%|*}"
    local rest="${item#*|}"
    _ITEM_CALL="${rest%%|*}"
    _ITEM_PKG="${rest#*|}"
}

_show_selection_menu() {
    local mode="$1"
    local -n _items_ref="$2"
    local -a all_items=()
    local -a available=()
    local has_unknown=false

    echo ""
    echo -e "${PURPLE}═══════════════════════════════════════${NC}"
    echo -e "${PURPLE}      Select Items to Install${NC}"
    echo ""

    if [ "$mode" = "full" ] || [ "$mode" = "minimal" ]; then
        if [ "$mode" = "minimal" ]; then
            catalog_tools "general/browsers"
            local -a min_entries=("${CATALOG_TOOLS[@]}")
            local m
            for m in "${min_entries[@]}"; do
                all_items+=("$m")
            done
            catalog_tools "general/terminal_shells/terminals"
            for m in "${CATALOG_TOOLS[@]}"; do
                all_items+=("$m")
            done
        else
            catalog_group_list
            local g2
            for g2 in "${CATALOG_GROUPS[@]}"; do
                local gp2
                gp2="$(catalog_group_path "$g2")"
                catalog_categories "$gp2"
                local c2
                for c2 in "${CATALOG_CAT_LIST[@]}"; do
                    catalog_tools "$c2"
                    local t2
                    for t2 in "${CATALOG_TOOLS[@]}"; do
                        all_items+=("$t2")
                    done
                done
            done
        fi
    fi
    local total_bytes=0
    local display_num=0

    for info in "${all_items[@]}"; do
        _parse_item "$info"
        local name="$_ITEM_NAME"
        local call="$_ITEM_CALL"
        local pkg="$_ITEM_PKG"

        local already=false
        case $call in
            install_kitty) command -v kitty &>/dev/null && already=true ;;
            install_alacritty) command -v alacritty &>/dev/null && already=true ;;
            install_tilix) command -v tilix &>/dev/null && already=true ;;
            install_gnome_terminal) command -v gnome-terminal &>/dev/null && already=true ;;
            install_flutter) (command -v flutter &>/dev/null || [ -x "$HOME/flutter/bin/flutter" ] || [ -x "/opt/flutter/bin/flutter" ]) && already=true ;;
            install_bun) (command -v bun &>/dev/null || [ -x "$HOME/.bun/bin/bun" ]) && already=true ;;
            install_deno) (command -v deno &>/dev/null || [ -x "$HOME/.deno/bin/deno" ]) && already=true ;;
            install_electron) command -v electron &>/dev/null && already=true ;;
            install_nextjs) command -v npx &>/dev/null && already=true ;;
            install_nodejs_latest) command -v node &>/dev/null && already=true ;;
            install_react_native) command -v react-native &>/dev/null && already=true ;;
            install_tauri) (command -v cargo-tauri &>/dev/null || [ -x "$HOME/.cargo/bin/cargo-tauri" ]) && already=true ;;
            install_brave) command -v brave-browser &>/dev/null && already=true ;;
            install_chrome) command -v google-chrome-stable &>/dev/null && already=true ;;
            install_firefox) command -v firefox &>/dev/null && already=true ;;
            install_vivaldi) command -v vivaldi-stable &>/dev/null && already=true ;;
            install_chromium) command -v chromium &>/dev/null || command -v chromium-browser &>/dev/null && already=true ;;
            install_firefox_dev) [ -f /opt/firefox-developer/firefox ] || command -v firefox-dev &>/dev/null && already=true ;;
            install_ungoogled_chromium) command -v ungoogled-chromium &>/dev/null && already=true ;;
            install_librewolf) command -v librewolf &>/dev/null && already=true ;;
            install_obsidian) command -v obsidian &>/dev/null && already=true ;;
            install_telegram) command -v telegram-desktop &>/dev/null && already=true ;;
            install_proton_pass) command -v proton-pass &>/dev/null || command -v protonpass &>/dev/null && already=true ;;
            install_proton_vpn) command -v protonvpn-app &>/dev/null || command -v protonvpn &>/dev/null || command -v proton-vpn-gnome-desktop &>/dev/null && already=true ;;
            install_wps) command -v wps &>/dev/null && already=true ;;
            install_obs_studio) command -v obs &>/dev/null && already=true ;;
            install_ffmpeg) command -v ffmpeg &>/dev/null && already=true ;;
            install_yt_dlp) command -v yt-dlp &>/dev/null && already=true ;;
            install_vscode) command -v code &>/dev/null && already=true ;;
            install_sublime) command -v subl &>/dev/null && already=true ;;
            install_jetbrains_toolbox) [ -d /opt/jetbrains-toolbox ] || command -v jetbrains-toolbox &>/dev/null && already=true ;;
            install_opencode) command -v opencode &>/dev/null && already=true ;;
            install_zcode) command -v zcode &>/dev/null || [ -d /opt/zcode ] && already=true ;;
            install_antigravity) (command -v agy &>/dev/null || [ -f "$HOME/.local/bin/agy" ] || command -v antigravity &>/dev/null || [ -d /opt/antigravity ]) && already=true ;;
            install_kiro) command -v kiro &>/dev/null || [ -d /opt/kiro ] && already=true ;;
            install_zsh) command -v zsh &>/dev/null && already=true ;;
            install_fish) command -v fish &>/dev/null && already=true ;;
            install_dash) command -v dash &>/dev/null && already=true ;;
            install_ksh) command -v ksh &>/dev/null && already=true ;;
            install_tcsh) command -v tcsh &>/dev/null && already=true ;;
            install_nushell) command -v nu &>/dev/null && already=true ;;
            install_elvish) command -v elvish &>/dev/null && already=true ;;
            install_xonsh) command -v xonsh &>/dev/null && already=true ;;
            install_tmux) command -v tmux &>/dev/null && already=true ;;
            install_neovim) command -v nvim &>/dev/null && already=true ;;
            install_docker) command -v docker &>/dev/null && already=true ;;
            install_jq) command -v jq &>/dev/null && already=true ;;
            install_ripgrep) command -v rg &>/dev/null && already=true ;;
            install_fzf) command -v fzf &>/dev/null && already=true ;;
            install_bat) command -v bat &>/dev/null || command -v batcat &>/dev/null && already=true ;;
            install_fd) command -v fd &>/dev/null || command -v fdfind &>/dev/null && already=true ;;
            install_btop) command -v btop &>/dev/null && already=true ;;
            install_lazygit) command -v lazygit &>/dev/null && already=true ;;
            install_zoxide) command -v zoxide &>/dev/null && already=true ;;
            install_delta) command -v delta &>/dev/null && already=true ;;
            install_tldr) command -v tldr &>/dev/null && already=true ;;
            install_httpie) command -v http &>/dev/null && already=true ;;
            install_glances) command -v glances &>/dev/null && already=true ;;
            install_thefuck) command -v thefuck &>/dev/null && already=true ;;
            install_eza) command -v eza &>/dev/null && already=true ;;
            install_dust) command -v dust &>/dev/null && already=true ;;
            install_flameshot) command -v flameshot &>/dev/null && already=true ;;
            install_keepassxc) command -v keepassxc &>/dev/null && already=true ;;
            install_mpv) command -v mpv &>/dev/null && already=true ;;
            install_syncthing) command -v syncthing &>/dev/null && already=true ;;
            install_vlc) command -v vlc &>/dev/null && already=true ;;
            install_scrcpy) command -v scrcpy &>/dev/null && already=true ;;
            install_zellij) command -v zellij &>/dev/null && already=true ;;
            install_python) command -v python3 &>/dev/null && already=true ;;
            install_nodejs) command -v node &>/dev/null && already=true ;;
            install_typescript) command -v tsc &>/dev/null && already=true ;;
            install_go) command -v go &>/dev/null && already=true ;;
            install_rust) (command -v rustc &>/dev/null || [ -x "$HOME/.cargo/bin/rustc" ]) && already=true ;;
            install_java) command -v java &>/dev/null && already=true ;;
            install_gcc) command -v gcc &>/dev/null && already=true ;;
            install_dotnet) command -v dotnet &>/dev/null && already=true ;;
            install_ruby) command -v ruby &>/dev/null && already=true ;;
            install_php) command -v php &>/dev/null && already=true ;;
            install_lua) command -v lua &>/dev/null && already=true ;;
            install_r) command -v R &>/dev/null && already=true ;;
            install_zig) command -v zig &>/dev/null && already=true ;;
            install_dart) command -v dart &>/dev/null && already=true ;;
            install_kotlin) command -v kotlin &>/dev/null && already=true ;;
            install_nmap) command -v nmap &>/dev/null && already=true ;;
            install_masscan) command -v masscan &>/dev/null && already=true ;;
            install_netcat) command -v nc &>/dev/null && already=true ;;
            install_rustscan) command -v rustscan &>/dev/null && already=true ;;
            install_gobuster) command -v gobuster &>/dev/null && already=true ;;
            install_ffuf) command -v ffuf &>/dev/null && already=true ;;
            install_nikto) command -v nikto &>/dev/null && already=true ;;
            install_sqlmap) command -v sqlmap &>/dev/null && already=true ;;
            install_whatweb) command -v whatweb &>/dev/null && already=true ;;
            install_wfuzz) command -v wfuzz &>/dev/null && already=true ;;
            install_dirsearch) command -v dirsearch &>/dev/null && already=true ;;
            install_burpsuite) command -v burpsuite &>/dev/null && already=true ;;
            install_hydra) command -v hydra &>/dev/null && already=true ;;
            install_john) command -v john &>/dev/null && already=true ;;
            install_hashcat) command -v hashcat &>/dev/null && already=true ;;
            install_searchsploit) command -v searchsploit &>/dev/null && already=true ;;
            install_theharvester) command -v theHarvester &>/dev/null && already=true ;;
            install_reconng) command -v recon-ng &>/dev/null && already=true ;;
            install_sherlock) command -v sherlock &>/dev/null && already=true ;;
            install_exiftool) command -v exiftool &>/dev/null && already=true ;;
            install_steghide) command -v steghide &>/dev/null && already=true ;;
            install_binwalk) command -v binwalk &>/dev/null && already=true ;;
            install_aircrack) command -v aircrack-ng &>/dev/null && already=true ;;
            install_bettercap) command -v bettercap &>/dev/null && already=true ;;
            install_reaver) command -v reaver &>/dev/null && already=true ;;
            install_proxychains) command -v proxychains4 &>/dev/null && already=true ;;
            install_tor) command -v tor &>/dev/null && already=true ;;
            install_wireshark) command -v tshark &>/dev/null && already=true ;;
            install_tcpdump) command -v tcpdump &>/dev/null && already=true ;;
            install_subfinder) command -v subfinder &>/dev/null && already=true ;;
            install_httpx) (command -v httpx &>/dev/null || command -v httpx-toolkit &>/dev/null) && already=true ;;
            install_nuclei) command -v nuclei &>/dev/null && already=true ;;
            install_katana) command -v katana &>/dev/null && already=true ;;
            install_ghidra) (command -v ghidra &>/dev/null || command -v ghidraRun &>/dev/null || [ -d /opt/ghidra ]) && already=true ;;
            install_caido) (command -v caido &>/dev/null || command -v caido-cli &>/dev/null || [ -f /opt/caido/caido ]) && already=true ;;
        esac

        if [ "$already" = true ]; then
            echo -e "  ${GREEN}✓${NC} $name ${GREEN}(already installed)${NC}"
            continue
        fi

        available+=("$info")

        local size_str
        size_str="$(_get_item_size "$pkg")"
        local num_val
        if [ "$size_str" != "?" ]; then
            num_val=$(echo "$size_str" | grep -oP '^[\d.]+')
            case "$size_str" in
                *GiB) total_bytes=$(awk "BEGIN { print $total_bytes + ($num_val * 1073741824) }") ;;
                *MiB) total_bytes=$(awk "BEGIN { print $total_bytes + ($num_val * 1048576) }") ;;
                *KiB) total_bytes=$(awk "BEGIN { print $total_bytes + ($num_val * 1024) }") ;;
            esac
        else
            has_unknown=true
        fi

        echo -e "  ${GREEN}$((display_num + 1))) $name${NC}  ${GREEN}(${size_str})${NC}"
        ((display_num++))
    done

    if [ "$display_num" -eq 0 ]; then
        gecho "  (all items already installed)"
        echo -e "${PURPLE}═══════════════════════════════════════${NC}"
        _items_ref=()
        return 1
    fi

    echo ""
    local total_size_str
    total_size_str=$(show_size "$total_bytes")
    if [ "$has_unknown" = true ]; then
        total_size_str="${total_size_str}+ (some sizes unknown)"
    fi
    echo -e "${GREEN}Total download size: ${GREEN}${total_size_str}${NC}"
    echo -e "${PURPLE}═══════════════════════════════════════${NC}"

    if [ "$YES_MODE" = true ]; then
        _items_ref=("${available[@]}")
        return 0
    fi

    echo ""
    gecho "Enter numbers to install (space-separated, ranges like 1-5, or 'all'): "
    echo -n -e "${GREEN}Selection: ${NC}"
    read -r raw_input

    if [ "$raw_input" = "all" ]; then
        _items_ref=("${available[@]}")
        return 0
    fi

    local -a selections=()
    local chosen
    for token in $raw_input; do
        if [[ "$token" =~ ^([0-9]+)-([0-9]+)$ ]]; then
            for ((n = BASH_REMATCH[1]; n <= BASH_REMATCH[2]; n++)); do
                chosen=$((n - 1))
                if [ "$chosen" -ge 0 ] && [ "$chosen" -lt "$display_num" ]; then
                    selections+=("${available[$chosen]}")
                fi
            done
        elif [[ "$token" =~ ^[0-9]+$ ]]; then
            chosen=$((token - 1))
            if [ "$chosen" -ge 0 ] && [ "$chosen" -lt "$display_num" ]; then
                selections+=("${available[$chosen]}")
            fi
        fi
    done

    _items_ref=("${selections[@]}")
    return 0
}

show_selection_and_install() {
    local mode="$1"
    local -a selected=()

    log_message "INFO" "Preparing installation selection..."
    pkg_ensure_prerequisites
    if [ "$UPDATE_MODE" = true ]; then
        pkg_update_system
    elif [ "$DRY_RUN" = false ] && [ "$YES_MODE" = false ]; then
        echo -ne "${YELLOW}Update system packages first? [y/N] ${NC}"
        read -r upd
        if [[ "$upd" =~ ^[yY] ]]; then
            pkg_update_system
        fi
    fi

    _show_selection_menu "$mode" selected || {
        log_message "INFO" "Nothing to install."
        return
    }

    if [ ${#selected[@]} -eq 0 ]; then
        log_message "WARN" "No items selected."
        return
    fi

    log_message "INFO" "Installing ${#selected[@]} selected item(s)..."
    # SELECTION_MODE is read by core/confirm.sh and exported for src/tui/confirm.py
    # SELECTION_MODE is read by core/confirm.sh and exported for src/tui/confirm.py
    # shellcheck disable=SC2034
    SELECTION_MODE=true

    for item in "${selected[@]}"; do
        _parse_item "$item"
        local call="$_ITEM_CALL"

        log_message "INFO" "Installing $_ITEM_NAME ..."
        eval "$call"
    done

    # shellcheck disable=SC2034
    SELECTION_MODE=false
    log_message "SUCCESS" "Installation tasks complete! Check $LOG_FILE for details."
}
