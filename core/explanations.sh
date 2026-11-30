#!/usr/bin/env bash
# ==============================================================================
# Tool Explanations — used by --explain flag and 'eN' menu prefix
# ==============================================================================

_explain_tool() {
    local tool_name="$1"
    local tool_key
    tool_key=$(echo "$tool_name" | tr '[:upper:]' '[:lower:]')
    case "$tool_key" in
        brave) tool_name="Brave" ;;
        chrome|google-chrome|"google chrome") tool_name="Google Chrome" ;;
        firefox) tool_name="Firefox" ;;
        vivaldi) tool_name="Vivaldi" ;;
        chromium) tool_name="Chromium" ;;
        firefox_dev|firefox-dev|"firefox developer edition") tool_name="Firefox Developer Edition" ;;
        ungoogled_chromium|ungoogled-chromium|"ungoogled chromium") tool_name="Ungoogled Chromium" ;;
        librewolf) tool_name="LibreWolf" ;;
        obsidian) tool_name="Obsidian" ;;
        telegram) tool_name="Telegram" ;;
        proton_pass|proton-pass|"proton pass") tool_name="Proton Pass" ;;
        proton_vpn|proton-vpn|"proton vpn") tool_name="Proton VPN" ;;
        wps|"wps office") tool_name="WPS Office" ;;
        obs_studio|obs-studio|obs|"obs studio") tool_name="OBS Studio" ;;
        ffmpeg) tool_name="ffmpeg" ;;
        yt_dlp|yt-dlp) tool_name="yt-dlp" ;;
        redshift) tool_name="Redshift" ;;
        vscode|code|"vs code") tool_name="VS Code" ;;
        sublime|subl|"sublime text") tool_name="Sublime Text" ;;
        jetbrains_toolbox|jetbrains-toolbox|"jetbrains toolbox") tool_name="JetBrains Toolbox" ;;
        kitty) tool_name="Kitty" ;;
        alacritty) tool_name="Alacritty" ;;
        tilix) tool_name="Tilix" ;;
        gnome_terminal|gnome-terminal|"gnome terminal") tool_name="GNOME Terminal" ;;
        zsh) tool_name="Zsh" ;;
        fish) tool_name="Fish" ;;
        dash) tool_name="Dash" ;;
        ksh) tool_name="Ksh" ;;
        tcsh) tool_name="Tcsh" ;;
        nushell|nu) tool_name="Nushell" ;;
        elvish) tool_name="Elvish" ;;
        xonsh) tool_name="Xonsh" ;;
        opencode) tool_name="OpenCode" ;;
        zcode) tool_name="ZCode" ;;
        antigravity|agy|"antigravity cli") tool_name="Antigravity CLI" ;;
        kiro) tool_name="Kiro" ;;
        tmux) tool_name="tmux" ;;
        neovim|nvim) tool_name="Neovim" ;;
        docker) tool_name="Docker" ;;
        jq) tool_name="jq" ;;
        ripgrep|rg) tool_name="ripgrep" ;;
        fzf) tool_name="fzf" ;;
        bat) tool_name="bat" ;;
        fd|fd-find) tool_name="fd" ;;
        btop) tool_name="btop" ;;
        lazygit) tool_name="lazygit" ;;
        zoxide) tool_name="zoxide" ;;
        delta|git-delta) tool_name="delta" ;;
        tldr) tool_name="tldr" ;;
        httpie) tool_name="httpie" ;;
        glances) tool_name="glances" ;;
        thefuck) tool_name="thefuck" ;;
        eza) tool_name="eza" ;;
        dust) tool_name="dust" ;;
        flameshot) tool_name="Flameshot" ;;
        keepassxc) tool_name="KeePassXC" ;;
        mpv) tool_name="mpv" ;;
        syncthing) tool_name="Syncthing" ;;
        vlc) tool_name="VLC" ;;
        scrcpy) tool_name="scrcpy" ;;
        zellij) tool_name="Zellij" ;;
        python|python3) tool_name="Python" ;;
        nodejs|node|node.js) tool_name="Node.js" ;;
        nodejs_latest|"node.js (latest)") tool_name="Node.js (Latest)" ;;
        typescript|tsc) tool_name="TypeScript" ;;
        go|golang) tool_name="Go" ;;
        rust|rustc|cargo) tool_name="Rust" ;;
        java|openjdk|"java (openjdk)") tool_name="Java (OpenJDK)" ;;
        gcc|g++|"c/c++ (gcc)") tool_name="C/C++ (GCC)" ;;
        dotnet|csharp|"c# (.net)") tool_name="C# (.NET)" ;;
        ruby) tool_name="Ruby" ;;
        php) tool_name="PHP" ;;
        lua) tool_name="Lua" ;;
        r) tool_name="R" ;;
        zig) tool_name="Zig" ;;
        dart) tool_name="Dart" ;;
        kotlin) tool_name="Kotlin" ;;
        flutter) tool_name="Flutter" ;;
        bun) tool_name="Bun" ;;
        deno) tool_name="Deno" ;;
        electron) tool_name="Electron" ;;
        nextjs|next.js) tool_name="Next.js" ;;
        react_native|react-native|"react native") tool_name="React Native" ;;
        tauri) tool_name="Tauri" ;;
        burpsuite|"burp suite") tool_name="Burp Suite" ;;
        theharvester) tool_name="theHarvester" ;;
        reconng|recon-ng) tool_name="recon-ng" ;;
        aircrack|aircrack-ng) tool_name="aircrack-ng" ;;
        proxychains|proxychains4) tool_name="proxychains" ;;
        netcat|nc|netcat-openbsd) tool_name="netcat-openbsd" ;;
    esac

    gecho ""
    echo -e "${GREEN}═══════════════════════════════════════════════════════════════${NC}"

    case $tool_name in

        # ──────────────────────────────────────────────────────────────
        # BROWSERS
        # ──────────────────────────────────────────────────────────────
        Brave)
            echo -e "${YELLOW}Brave Browser${NC}"
            gecho ""
            gecho "Privacy-focused Chromium-based browser with built-in ad/tracker blocking."
            gecho ""
            gecho "Tips:"
            gecho "  • Built-in Brave Shields block ads, trackers, and fingerprinting"
            gecho "  • Brave Rewards lets you earn BAT for viewing privacy-respecting ads"
            gecho "  • Supports all Chrome extensions via the Chrome Web Store"
            gecho "  • Has built-in Tor browsing in private windows"
            gecho "  • Syncs bookmarks/passwords across devices without an account"
            ;;
        "Google Chrome")
            echo -e "${YELLOW}Google Chrome${NC}"
            gecho ""
            gecho "Most widely-used web browser, built on Chromium."
            gecho ""
            gecho "Tips:"
            gecho "  • Best-in-class DevTools for web development"
            gecho "  • Chrome Remote Desktop for accessing other machines"
            gecho "  • Cast tab/desktop to Chromecast devices"
            gecho "  • Profile system for separating work/personal browsing"
            gecho "  • Memory Saver frees RAM from inactive tabs"
            ;;
        Firefox)
            echo -e "${YELLOW}Firefox${NC}"
            gecho ""
            gecho "Open-source browser from Mozilla, focused on privacy and standards."
            gecho ""
            gecho "Tips:"
            gecho "  • about:config — advanced settings (use with care)"
            gecho "  • Enhanced Tracking Protection blocks trackers by default"
            gecho "  • Firefox Multi-Account Containers isolate sites (work/personal)"
            gecho "  • Pocket integration for saving articles offline"
            gecho "  • Developer Edition available alongside this install"
            ;;
        Vivaldi)
            echo -e "${YELLOW}Vivaldi${NC}"
            gecho ""
            gecho "Feature-rich browser built for power users, by former Opera devs."
            gecho ""
            gecho "Tips:"
            gecho "  • Highly customizable UI — move tabs, change themes, keyboard shortcuts"
            gecho "  • Built-in notes, screenshot tool, and calendar"
            gecho "  • Tab stacking and tiling for organizing many tabs"
            gecho "  • Command Chain — run multiple actions from one keyboard shortcut"
            gecho "  • Workspaces let you switch between sets of tabs for different contexts"
            ;;
        Chromium)
            echo -e "${YELLOW}Chromium${NC}"
            gecho ""
            gecho "Open-source base of Chrome, without Google branding or services."
            gecho ""
            gecho "Tips:"
            gecho "  • No built-in sync, DRM (Widevine), or auto-updater"
            gecho "  • Can install Widevine manually for Netflix/Spotify"
            gecho "  • Lightweight alternative to Chrome for developers"
            gecho "  • Flags at chrome://flags — experimental features"
            ;;
        "Firefox Developer Edition")
            echo -e "${YELLOW}Firefox Developer Edition${NC}"
            gecho ""
            gecho "Firefox build tailored for web developers."
            gecho ""
            gecho "Tips:"
            gecho "  • Separate profile from regular Firefox — run both side-by-side"
            gecho "  • Includes Firefox DevTools with advanced grid/flexbox inspectors"
            gecho "  • Enabled by default: console.log styling, source maps, WebIDE"
            gecho "  • Gets feature updates before standard Firefox"
            gecho "  • Has a dark theme designed for developers"
            ;;
        "Ungoogled Chromium")
            echo -e "${YELLOW}Ungoogled Chromium${NC}"
            gecho ""
            gecho "Chromium with Google services, web dependencies, and blobs removed."
            gecho ""
            gecho "Tips:"
            gecho "  • Maximum privacy — no Google API calls, safe browsing, or crash reporting"
            gecho "  • Some sites may break (reCAPTCHA, Google services, etc.)"
            gecho "  • Add Widevine manually for DRM content"
            gecho "  • Install via Flatpak for sandboxed updates"
            gecho "  • Good choice if you want Chromium without any Google telemetry"
            ;;
        LibreWolf)
            echo -e "${YELLOW}LibreWolf${NC}"
            gecho ""
            gecho "Privacy-hardened Firefox fork with telemetry disabled and enhanced tracking protection."
            gecho ""
            gecho "Tips:"
            gecho "  • uBlock Origin pre-installed and configured"
            gecho "  • Can't use Mozilla sync (intentionally disabled)"
            gecho "  • Uses its own profile, can run alongside Firefox"
            gecho "  • Auto-updates via package manager (not built-in)"
            gecho "  • Good out-of-the-box privacy without configuring about:config"
            ;;

        # ──────────────────────────────────────────────────────────────
        # UTILITIES
        # ──────────────────────────────────────────────────────────────
        Obsidian)
            echo -e "${YELLOW}Obsidian${NC}"
            gecho ""
            gecho "Local-first knowledge base and Markdown note-taking app."
            gecho ""
            gecho "Tips:"
            gecho "  • All notes are plain Markdown files on your filesystem"
            gecho "  • Graph View shows connections between linked notes"
            gecho "  • Community plugins extend functionality (Kanban, Calendar, Excalidraw)"
            gecho "  • Use [[wikilinks]] to connect notes together"
            gecho "  • Sync across devices via Obsidian Sync (paid) or a cloud folder (free)"
            ;;
        Telegram)
            echo -e "${YELLOW}Telegram${NC}"
            gecho ""
            gecho "Fast and secure cloud-based instant messaging application with end-to-end encryption support."
            gecho ""
            gecho "Tips:"
            gecho "  • Supports large group chats, channels, and automated bot integrations"
            gecho "  • Cloud-synced chats across mobile and desktop clients"
            gecho "  • Secret Chats feature provides client-to-client end-to-end encryption"
            ;;
        "Proton Pass")
            echo -e "${YELLOW}Proton Pass${NC}"
            gecho ""
            gecho "Open-source, end-to-end encrypted password and identity manager by Proton."
            gecho ""
            gecho "Tips:"
            gecho "  • End-to-end encryption for logins, notes, cards, and 2FA secrets"
            gecho "  • Built-in email alias generation (Hide-my-email via SimpleLogin integration)"
            gecho "  • Integrated 2FA authenticator with auto-fill support"
            gecho "  • Cross-platform syncing with Android, iOS, Windows, macOS, and Linux"
            ;;
        "Proton VPN")
            echo -e "${YELLOW}Proton VPN${NC}"
            gecho ""
            gecho "High-speed, open-source Swiss VPN service with strong privacy protections and no-logs policy."
            gecho ""
            gecho "Tips:"
            gecho "  • Secure Core architecture routes traffic through privacy-friendly countries"
            gecho "  • NetShield Ad-blocker protects against malware, ads, and online trackers"
            gecho "  • Built-in Kill Switch prevents accidental IP leaks on disconnect"
            gecho "  • Supports WireGuard, OpenVPN, and Stealth VPN protocols"
            ;;
        "WPS Office")
            echo -e "${YELLOW}WPS Office${NC}"
            gecho ""
            gecho "Full-featured office suite (Writer, Spreadsheets, Presentation), Microsoft Office-compatible."
            gecho ""
            gecho "Tips:"
            gecho "  • Free version includes ads, which can be removed in settings"
            gecho "  • Better Microsoft Office file compatibility than LibreOffice in many cases"
            gecho "  • Supports PDF editing and conversion"
            gecho "  • Cloud storage integration with multiple providers"
            gecho "  • Tabbed document interface by default"
            ;;
        "OBS Studio")
            echo -e "${YELLOW}OBS Studio${NC}"
            gecho ""
            gecho "Open-source software for video recording and live streaming."
            gecho ""
            gecho "Tips:"
            gecho "  • Scene system: combine sources (window, screen, camera, audio) into scenes"
            gecho "  • Hotkey setup: Settings → Hotkeys for start/stop recording/streaming"
            gecho "  • Browser overlay sources for stream alerts and widgets"
            gecho "  • Use 'Replay Buffer' to save last N seconds of gameplay"
            ;;
        ffmpeg)
            echo -e "${YELLOW}ffmpeg${NC}"
            gecho ""
            gecho "Universal multimedia converter — the swiss army knife of audio/video."
            gecho ""
            gecho "Common flags:"
            gecho "  ffmpeg -i input.mp4 output.mp3          Convert video to audio"
            gecho "  ffmpeg -i input.mp4 -vf scale=1280:720 output.mp4   Resize video"
            gecho "  ffmpeg -i input.mp4 -ss 00:01:30 -t 10 clip.mp4     Cut 10s clip at 1m30s"
            gecho "  ffmpeg -i input.mp4 -c:v libx265 output.mp4         Encode in H.265/HEVC"
            gecho "  ffmpeg -i input.mp4 -an output.mp4                  Remove audio track"
            gecho "  ffprobe input.mp4                      Show media metadata"
            gecho ""
            gecho "Codecs: -c:v libx264 (H.264), libx265 (HEVC), libvpx-vp9 (VP9)"
            gecho "Flags:  -crf 23 (quality 0-51, lower=better), -preset medium (speed)"
            ;;
        yt-dlp)
            echo -e "${YELLOW}yt-dlp${NC}"
            gecho ""
            gecho "Feature-rich YouTube/website video downloader (fork of youtube-dl)."
            gecho ""
            gecho "Common flags:"
            gecho "  yt-dlp 'URL'                           Download best quality"
            gecho "  yt-dlp -f 'bestvideo+bestaudio' 'URL'  Best video+audio separately"
            gecho "  yt-dlp -x --audio-format mp3 'URL'     Extract audio only"
            gecho "  yt-dlp -o '%(title)s.%(ext)s' 'URL'    Custom output filename"
            gecho "  yt-dlp --playlist-start 1 --playlist-end 5 'URL'  Download playlist range"
            gecho "  yt-dlp -S 'res:1080' 'URL'             Filter by resolution"
            gecho "  yt-dlp --cookies-from-browser firefox 'URL'  Use browser cookies"
            ;;
        Redshift)
            echo -e "${YELLOW}Redshift Screen Temperature Adjuster${NC}"
            gecho ""
            gecho "Adjusts the color temperature of your display according to your surroundings to prevent eye strain."
            gecho ""
            gecho "Tips & Syntax:"
            gecho "  • redshift -O 4500         One-shot transition to warm 4500K color"
            gecho "  • redshift -x              Reset color temperature to normal"
            gecho "  • redshift -l LAT:LON      Auto-adjust day/night based on GPS coordinates"
            gecho "  • redshift-gtk             Launch system tray icon for quick toggling"
            ;;
        "VS Code")
            echo -e "${YELLOW}Visual Studio Code${NC}"
            gecho ""
            gecho "Lightweight but powerful source code editor from Microsoft."
            gecho ""
            gecho "Tips:"
            gecho "  • Ctrl+Shift+X — extensions marketplace"
            gecho "  • Ctrl+Shift+P — command palette (access any action)"
            gecho "  • Ctrl+P — quick file open (fuzzy search)"
            gecho "  • Integrated terminal: Ctrl+\` "
            gecho "  • Settings Sync via GitHub account"
            gecho "  • Multi-cursor: Alt+click (or Ctrl+Alt+Up/Down)"
            gecho "  • Built-in Git integration with diff editor"
            ;;
        "Sublime Text")
            echo -e "${YELLOW}Sublime Text${NC}"
            gecho ""
            gecho "Fast, minimalist text editor with powerful editing features."
            gecho ""
            gecho "Tips:"
            gecho "  • Ctrl+P — Goto Anything (files, symbols, lines)"
            gecho "  • Ctrl+D — select next occurrence of current word"
            gecho "  • Ctrl+Shift+L — split selection into lines"
            gecho "  • Package Control (install via Ctrl+Shift+P → Install Package Control)"
            gecho "  • Multiple cursors: Ctrl+click, Ctrl+D, or Alt+F3"
            gecho "  • Vintage mode for Vim keybindings"
            ;;
        "JetBrains Toolbox")
            echo -e "${YELLOW}JetBrains Toolbox${NC}"
            gecho ""
            gecho "Centralized manager for all JetBrains IDEs (IntelliJ, PyCharm, GoLand, etc.)."
            gecho ""
            gecho "Tips:"
            gecho "  • Install and update all JetBrains tools from one place"
            gecho "  • Each IDE stays in its own versioned directory — safe to rollback"
            gecho "  • Project quick-launch from the Toolbox widget"
            gecho "  • Shell scripts for each IDE are added to PATH automatically"
            ;;

        # ──────────────────────────────────────────────────────────────
        # TERMINALS
        # ──────────────────────────────────────────────────────────────
        Kitty|"Kitty (Hacker Suite)")
            echo -e "${YELLOW}Kitty${NC}"
            gecho ""
            gecho "GPU-accelerated terminal emulator with great performance and features."
            gecho ""
            gecho "Tips:"
            gecho "  • Config file: ~/.config/kitty/kitty.conf"
            gecho "  • Ctrl+Shift+T — new tab; Ctrl+Shift+N — new window"
            gecho "  • Images displayed inline via icat (kitty +kitten icat image.png)"
            gecho "  • Built-in Unicode/Ligature support"
            gecho "  • Remote file editing: kitty +kitten ssh user@host"
            gecho "  • Extremely configurable keyboard shortcuts"
            ;;
        Alacritty)
            echo -e "${YELLOW}Alacritty${NC}"
            gecho ""
            gecho "GPU-accelerated terminal emulator focused on simplicity and performance."
            gecho ""
            gecho "Tips:"
            gecho "  • Config file: ~/.config/alacritty/alacritty.toml"
            gecho "  • No tabs or splits — pair with tmux for that"
            gecho "  • Vi mode: Ctrl+Shift+Space → navigate with h/j/k/l, yank with y"
            gecho "  • True color and ligatures supported"
            gecho "  • Extremely fast rendering"
            ;;
        Tilix)
            echo -e "${YELLOW}Tilix${NC}"
            gecho ""
            gecho "Feature-rich GTK3 terminal emulator with tiling layout."
            gecho ""
            gecho "Tips:"
            gecho "  • Built-in split panes (horizontal and vertical)"
            gecho "  • Save/restore session layouts"
            gecho "  • Drag-and-drop terminal groups into splits"
            gecho "  • Customizable notifications for process completion"
            gecho "  • Supports transparent backgrounds and image backgrounds"
            gecho "  • Integrated with GNOME desktop theming"
            ;;
        "GNOME Terminal")
            echo -e "${YELLOW}GNOME Terminal${NC}"
            gecho ""
            gecho "Default terminal for GNOME desktop — simple and reliable."
            gecho ""
            gecho "Tips:"
            gecho "  • Profiles: Edit → Preferences to customize appearance"
            gecho "  • Tabs: Ctrl+Shift+T (new), Ctrl+PageUp/PageDown (switch)"
            gecho "  • Custom shortcuts for launching with specific profiles"
            gecho "  • Links are clickable: Ctrl+click or just hover"
            gecho "  • Supports hyperlinks (OSC 8 escape sequences)"
            ;;

        # ──────────────────────────────────────────────────────────────
        # SHELLS
        # ──────────────────────────────────────────────────────────────
        Zsh)
            echo -e "${YELLOW}Zsh${NC}"
            gecho ""
            gecho "Powerful shell with advanced completion, theming, and plugin support."
            gecho ""
            gecho "Tips:"
            gecho "  • Config: ~/.zshrc"
            gecho "  • Install Oh My Zsh (or zplug/antigen) for themes and plugins"
            gecho "  • Powerful tab completion out of the box"
            gecho "  • Globbing: **/*.txt matches recursively"
            gecho "  • Prompt customization via PS1 or theme frameworks"
            ;;
        Fish)
            echo -e "${YELLOW}Fish${NC}"
            gecho ""
            gecho "User-friendly shell with auto-suggestions and web-based config."
            gecho ""
            gecho "Tips:"
            gecho "  • Auto-suggestions: press → or Ctrl+F to accept"
            gecho "  • Web-based config: fish_config"
            gecho "  • Syntax highlighting out of the box"
            gecho "  • Tab completion shows descriptions"
            gecho "  • Functions defined with 'function' keyword, not Bash syntax"
            gecho "  • Compatible with POSIX but uses own scripting syntax"
            ;;
        Dash)
            echo -e "${YELLOW}Dash${NC}"
            gecho ""
            gecho "POSIX-compliant /bin/sh — fast and minimal, ideal for scripting."
            gecho ""
            gecho "Tips:"
            gecho "  • Used as /bin/sh on Debian/Ubuntu (faster than Bash)"
            gecho "  • No interactive features — only for scripting"
            gecho "  • Strict POSIX — Bash-isms will fail"
            gecho "  • Great for testing script portability"
            ;;
        Ksh)
            echo -e "${YELLOW}Ksh (KornShell)${NC}"
            gecho ""
            gecho "Unix shell by David Korn — combines features of sh, csh, and scripting."
            gecho ""
            gecho "Tips:"
            gecho "  • Floating-point arithmetic built-in (unlike Bash)"
            gecho "  • Associative arrays before Bash had them"
            gecho "  • Co-process facilities for inter-process communication"
            gecho "  • Used in many legacy enterprise environments"
            ;;
        Tcsh)
            echo -e "${YELLOW}Tcsh${NC}"
            gecho ""
            gecho "Enhanced C shell with command-line editing and completion."
            gecho ""
            gecho "Tips:"
            gecho "  • Scripting syntax is C-like (if, while, foreach)"
            gecho "  • Used as default on some BSD systems"
            gecho "  • Config: ~/.tcshrc or ~/.cshrc"
            gecho "  • History substitution: !! (last), !$ (last arg)"
            ;;
        Nushell)
            echo -e "${YELLOW}Nushell${NC}"
            gecho ""
            gecho "Modern shell that treats everything as structured data (tables, lists)."
            gecho ""
            gecho "Tips:"
            gecho "  • 'ls | where size > 1mb' — filter by metadata"
            gecho "  • 'open file.json | select field' — query JSON natively"
            gecho "  • Pipes pass structured data, not plain text"
            gecho "  • Config: ~/.config/nu/config.nu"
            gecho "  • Built-in data formats: JSON, CSV, TOML, YAML"
            ;;
        Elvish)
            echo -e "${YELLOW}Elvish${NC}"
            gecho ""
            gecho "Expressive shell with pipelines-as-functions and live reload."
            gecho ""
            gecho "Tips:"
            gecho "  • Config: ~/.config/elvish/rc.elv"
            gecho "  • Pipelines can return functions (first-class pipelines)"
            gecho "  • Built-in file manager: Ctrl+N in prompt"
            gecho "  • Syntax is friendly to non-POSIX backgrounds"
            gecho "  • Command history navigation with Ctrl+R/Ctrl+S"
            ;;
        Xonsh)
            echo -e "${YELLOW}Xonsh${NC}"
            gecho ""
            gecho "Python-powered shell — mix Python and shell commands freely."
            gecho ""
            gecho "Tips:"
            gecho "  • Python expressions evaluate directly: '2 + 2' works"
            gecho "  • Capture command output: out = $(ls)"
            gecho "  • Conditionals: if 'foo' in $(ls):"
            gecho "  • Python virtualenv-aware out of the box"
            gecho "  • Config: ~/.xonshrc (Python syntax)"
            ;;

        # ──────────────────────────────────────────────────────────────
        # AGENTIC IDEs
        # ──────────────────────────────────────────────────────────────
        OpenCode)
            echo -e "${YELLOW}OpenCode${NC}"
            gecho ""
            gecho "AI-native CLI coding agent that works in your terminal."
            gecho ""
            gecho "Tips:"
            gecho "  • Operates directly on your filesystem with sudo permissions"
            gecho "  • Can run terminal commands, edit files, and manage git"
            gecho "  • Supports multiple AI model providers (OpenAI, Anthropic, etc.)"
            gecho "  • Ideal for automated refactoring, testing, and code generation"
            ;;
        ZCode)
            echo -e "${YELLOW}ZCode${NC}"
            gecho ""
            gecho "AI coding assistant IDE from Z AI."
            gecho ""
            gecho "Tips:"
            gecho "  • AI-powered code completion and chat"
            gecho "  • Integrated development environment with editor"
            gecho "  • Supports multiple programming languages"
            ;;
        "Antigravity CLI"|Antigravity)
            echo -e "${YELLOW}Antigravity CLI (agy)${NC}"
            gecho ""
            gecho "Google Antigravity terminal-based AI coding assistant and agent CLI."
            gecho ""
            gecho "Tips:"
            gecho "  • Run 'agy' in any project directory to start the interactive agent"
            gecho "  • Automates terminal execution, codebase analysis, and diff editing"
            gecho "  • Built-in slash commands: /plan, /goal, /teamwork, /browser, /help"
            gecho "  • Background self-updating binary with official checksum verification"
            ;;
        Kiro)
            echo -e "${YELLOW}Kiro${NC}"
            gecho ""
            gecho "AI coding assistant from kiro.dev."
            gecho ""
            gecho "Tips:"
            gecho "  • Code generation and explanation"
            gecho "  • Available as desktop application"
            gecho "  • Supports multiple programming languages and frameworks"
            ;;

        # ──────────────────────────────────────────────────────────────
        # DEV TOOLS (CLI)
        # ──────────────────────────────────────────────────────────────
        tmux)
            echo -e "${YELLOW}tmux — Terminal Multiplexer${NC}"
            gecho ""
            gecho "Lets you manage multiple terminal sessions, split panes, and detach/re-attach."
            gecho ""
            gecho "Key flags:"
            gecho "  tmux new -s <name>      Start named session"
            gecho "  tmux attach -t <name>   Attach to session"
            gecho "  tmux ls                 List sessions"
            gecho "  tmux kill-session -t <name>  Kill session"
            gecho ""
            gecho "Prefix: Ctrl+b, then:"
            gecho "  %   Split pane vertically"
            gecho '  "   Split pane horizontally'
            gecho "  arrows   Navigate panes"
            gecho "  c   New window"
            gecho "  ,   Rename window"
            gecho "  d   Detach session"
            gecho "  [   Enter scroll/copy mode"
            gecho "  :   Enter command mode"
            gecho ""
            gecho "Config: ~/.tmux.conf"
            ;;
        Neovim)
            echo -e "${YELLOW}Neovim — Modern Vim${NC}"
            gecho ""
            gecho "Extensible, modal text editor — a modern Vim fork with Lua API and async support."
            gecho ""
            gecho "Key modes:"
            gecho "  Normal (Esc) — navigate, yank, delete"
            gecho "  Insert (i/I/a/A/o/O) — type text"
            gecho "  Visual (v/V/Ctrl+v) — select text"
            gecho "  Command (:) — run commands (:w, :q, :!cmd)"
            gecho ""
            gecho "Essential keys:"
            gecho "  h/j/k/l  — move cursor"
            gecho "  w/b      — word forward/back"
            gecho "  x        — delete character"
            gecho "  dd       — delete line"
            gecho "  yy       — yank (copy) line"
            gecho "  p/P      — paste after/before"
            gecho "  /<text>  — search"
            gecho "  :%s/a/b/g — find & replace"
            gecho "  :help    — built-in docs"
            gecho ""
            gecho "Config: ~/.config/nvim/init.lua"
            gecho "Plugins: lazy.nvim, vim-plug"
            ;;
        Docker)
            echo -e "${YELLOW}Docker${NC}"
            gecho ""
            gecho "Container platform — package and run apps in isolated environments."
            gecho ""
            gecho "Common commands:"
            gecho "  docker run -it ubuntu bash          Run interactive container"
            gecho "  docker ps                           List running containers"
            gecho "  docker ps -a                        List all containers"
            gecho "  docker images                       List images"
            gecho "  docker build -t myapp .             Build image from Dockerfile"
            gecho "  docker compose up                   Start services from compose.yml"
            gecho "  docker exec -it <id> bash           Shell into running container"
            gecho "  docker logs -f <id>                 Follow container logs"
            gecho "  docker stop <id>                    Stop container"
            gecho "  docker system prune                 Clean unused data"
            ;;
        jq)
            echo -e "${YELLOW}jq — JSON Processor${NC}"
            gecho ""
            gecho "Command-line JSON processor — slice, filter, map, and transform JSON data."
            gecho ""
            gecho "Common flags:"
            gecho "  jq '.key' file.json                 Extract a key"
            gecho "  jq '.[] | .name' file.json          Extract from array"
            gecho "  jq 'select(.age > 30)' file.json    Filter objects"
            gecho "  jq -r '.key' file.json              Raw output (no quotes)"
            gecho "  curl api.example.com | jq '.'       Pipe API response"
            gecho "  jq '.items[] | {id, name}' file.json  Project fields"
            gecho "  jq -s '.[0] * .[1]' a.json b.json   Merge files"
            ;;
        ripgrep)
            echo -e "${YELLOW}ripgrep (rg) — Fast Code Search${NC}"
            gecho ""
            gecho "Recursively searches directories for regex patterns — much faster than grep."
            gecho ""
            gecho "Key flags:"
            gecho "  rg 'pattern'                        Search recursively"
            gecho "  rg -i 'pattern'                     Case-insensitive"
            gecho "  rg -w 'pattern'                     Whole word"
            gecho "  rg -l 'pattern'                     Only list filenames"
            gecho "  rg -C 3 'pattern'                   Context (3 lines before/after)"
            gecho "  rg -t py 'pattern'                  File type (py, rs, js, etc.)"
            gecho "  rg -g '!*.min.js' 'pattern'         Glob exclude"
            gecho "  rg --no-ignore 'pattern'             Search ignored files too"
            gecho "  rg 'pattern' --type-list             List known file types"
            ;;
        fzf)
            echo -e "${YELLOW}fzf — Fuzzy Finder${NC}"
            gecho ""
            gecho "General-purpose fuzzy finder for the command line — pipe anything in, pick one."
            gecho ""
            gecho "Usage patterns:"
            gecho "  Ctrl+T     — search files in current dir"
            gecho "  Ctrl+R     — fuzzy-search command history"
            gecho "  Alt+C      — fuzzy cd into subdirectory"
            gecho "  ls | fzf   — pick a file from ls output"
            gecho "  ps aux | fzf — pick a process"
            gecho "  vim **<Tab>  — fuzzy-find and open file (zsh/bash integration)"
            gecho ""
            gecho "Key bindings inside fzf:"
            gecho "  Ctrl+J/K or Up/Down  — navigate"
            gecho "  Enter  — select"
            gecho "  Esc    — cancel"
            gecho "  Tab    — multi-select"
            gecho "  Ctrl+? — toggle preview"
            ;;
        bat)
            echo -e "${YELLOW}bat — Cat with Syntax Highlighting${NC}"
            gecho ""
            gecho "File viewer with syntax highlighting, Git integration, and line numbers."
            gecho ""
            gecho "Key flags:"
            gecho "  bat file.txt                        View with syntax highlighting"
            gecho "  bat -A file.txt                     Show non-printable chars (like cat -A)"
            gecho "  bat -n file.txt                     Show line numbers only"
            gecho "  bat --style=plain file.txt           Plain (no line numbers/git)"
            gecho "  bat -l python file.md               Force language highlighting"
            gecho "  bat --list-themes                   List color themes"
            gecho "  bat --theme=ansi file.txt            Use specific theme"
            gecho ""
            gecho "Integrations:"
            gecho "  export BAT_THEME='Dracula'          Set theme via env"
            gecho "  alias cat='bat --paging=never'      Replace cat with bat"
            ;;
        fd)
            echo -e "${YELLOW}fd — Fast File Find${NC}"
            gecho ""
            gecho "User-friendly, fast alternative to the 'find' command."
            gecho ""
            gecho "Key flags:"
            gecho "  fd 'pattern'                        Recursive find"
            gecho "  fd -e py 'pattern'                  Filter by extension"
            gecho "  fd -H 'pattern'                     Include hidden files"
            gecho "  fd -t d 'pattern'                   Only directories"
            gecho "  fd -t f 'pattern'                   Only files"
            gecho "  fd -x chmod +x '{}'                 Execute command on results"
            gecho "  fd -E node_modules 'pattern'         Exclude directory"
            gecho "  fd --type executable                 Find executables in PATH"
            ;;
        btop)
            echo -e "${YELLOW}btop — Resource Monitor${NC}"
            gecho ""
            gecho "Modern, colorful system resource monitor with mouse support."
            gecho ""
            gecho "Key features:"
            gecho "  CPU, RAM, disk, network graphs"
            gecho "  Process manager — search, filter, kill"
            gecho "  GPU monitoring (NVIDIA/AMD)"
            gecho "  Config: ~/.config/btop/btop.conf"
            gecho ""
            gecho "Key bindings:"
            gecho "  ?   — Show help"
            gecho "  1-4 — Toggle CPU/Net/Proc/Disk panels"
            gecho "  Up/Down — Navigate process list"
            gecho "  Del/F9 — Kill process"
            gecho "  t   — Tree view"
            gecho "  Esc — Close panel"
            ;;
        lazygit)
            echo -e "${YELLOW}lazygit — Git TUI${NC}"
            gecho ""
            gecho "Terminal UI for Git — manage branches, commits, stashes, and conflicts."
            gecho ""
            gecho "Key bindings:"
            gecho "  arrow keys  — navigate"
            gecho "  Space       — stage/unstage file"
            gecho "  c           — commit (opens editor)"
            gecho "  p           — push"
            gecho "  P           — pull"
            gecho "  d           — diff file"
            gecho "  s           — stash"
            gecho "  b           — branches"
            gecho "  m           — merge"
            gecho "  M           — remote management"
            gecho "  +           — open in VS Code"
            gecho "  :           — execute custom command"
            ;;
        zoxide)
            echo -e "${YELLOW}zoxide — Smarter cd${NC}"
            gecho ""
            gecho "Learning directory jumper — remembers where you go and jumps there."
            gecho ""
            gecho "Usage:"
            gecho "  z foo     — cd to best match 'foo'"
            gecho "  zi foo    — interactive selection (like fzf)"
            gecho "  z foo bar — cd to 'foo/bar'"
            gecho "  z ~/proj  — literal path also works"
            gecho ""
            gecho "Install: add 'eval \"\$(zoxide init bash)\"' to ~/.bashrc"
            gecho "For zsh: eval \"\$(zoxide init zsh)\""
            gecho "For fish: zoxide init fish | source"
            ;;
        delta)
            echo -e "${YELLOW}delta — Git Diff Viewer${NC}"
            gecho ""
            gecho "Syntax-highlighted git diff pager with side-by-side view and line numbers."
            gecho ""
            gecho "Setup: add to ~/.gitconfig"
            gecho "  [core]"
            gecho "      pager = delta"
            gecho "  [interactive]"
            gecho "      diffFilter = delta --color-only"
            gecho "  [delta]"
            gecho "      side-by-side = true"
            gecho "      line-numbers = true"
            gecho "      navigate = true"
            ;;
        tldr)
            echo -e "${YELLOW}tldr — Simplified Man Pages${NC}"
            gecho ""
            gecho "Community-maintained help pages with practical examples."
            gecho ""
            gecho "Usage:"
            gecho "  tldr tar       — common tar examples"
            gecho "  tldr ffmpeg    — ffmpeg usage examples"
            gecho "  tldr --update  — update local cache"
            gecho "  tldr --list    — list all pages"
            gecho ""
            gecho "Great for: quick reminders of common flags without reading full man page."
            ;;
        httpie)
            echo -e "${YELLOW}httpie — HTTP Client${NC}"
            gecho ""
            gecho "Human-friendly curl alternative with JSON support and syntax highlighting."
            gecho ""
            gecho "Common examples:"
            gecho "  http GET https://api.example.com/users"
            gecho "  http POST https://api.example.com/users name=John age:=30"
            gecho "  http PUT https://api.example.com/users/1 name=Jane"
            gecho "  http DELETE https://api.example.com/users/1"
            gecho "  http -a user:pass https://api.example.com/protected"
            gecho "  https httpbin.org/post hello=world      # shorthand"
            gecho "  http --print=HBtb https://example.com    # control output"
            ;;
        glances)
            echo -e "${YELLOW}glances — System Monitoring${NC}"
            gecho ""
            gecho "Cross-platform system monitor with web UI, client/server mode."
            gecho ""
            gecho "Usage:"
            gecho "  glances              — full-screen monitor"
            gecho "  glances -w           — start web UI (http://localhost:61208)"
            gecho "  glances -s           — server mode"
            gecho "  glances -c <host>    — connect to remote server"
            gecho "  glances -t 5         — refresh every 5 seconds"
            gecho "  glances --export csv — export to CSV"
            ;;
        thefuck)
            echo -e "${YELLOW}thefuck — Command Correction${NC}"
            gecho ""
            gecho "Corrects mistyped console commands by suggesting fixes."
            gecho ""
            gecho "Usage:"
            gecho "  $ apt-get install vim"
            gecho "  E: Could not open lock file"
            gecho "  $ fuck"
            gecho "  sudo apt-get install vim  [enter/up/ctrl-c]"
            gecho ""
            gecho "Alias: add 'eval \"\$(thefuck --alias)\"' to shell config"
            gecho "Rarely needed, but indispensable when you do."
            ;;
        eza)
            echo -e "${YELLOW}eza — Modern ls${NC}"
            gecho ""
            gecho "Modern replacement for ls with icons, colors, and tree view."
            gecho ""
            gecho "Key flags:"
            gecho "  eza -l                     — long format (permissions, size, date)"
            gecho "  eza -la                    — include hidden files"
            gecho "  eza --tree                 — tree view"
            gecho "  eza --icons                — file type icons"
            gecho "  eza --group-directories-first"
            gecho "  eza --sort=size            — sort by size"
            gecho "  eza --git                  — show git status per file"
            gecho "  eza -l --header            — show column headers"
            ;;
        dust)
            echo -e "${YELLOW}dust — Disk Usage Visualizer${NC}"
            gecho ""
            gecho "More intuitive du — shows disk usage with bar charts."
            gecho ""
            gecho "Key flags:"
            gecho "  dust                      — current dir"
            gecho "  dust /path                — specific path"
            gecho "  dust -d 3                 — depth 3"
            gecho "  dust -s                   — only files (apparent size)"
            gecho "  dust -X '*.pyc'           — exclude patterns"
            gecho "  dust -b                   — bytes (not human-readable)"
            gecho "  dust -r                   — reverse sort"
            ;;

        # ──────────────────────────────────────────────────────────────
        # DEV TOOLS (GUI)
        # ──────────────────────────────────────────────────────────────
        Flameshot)
            echo -e "${YELLOW}Flameshot${NC}"
            gecho ""
            gecho "Feature-rich screenshot tool with built-in editor and annotations."
            gecho ""
            gecho "Tips:"
            gecho "  • Launch: flameshot gui to take a screenshot"
            gecho "  • Editor: arrows, boxes, circles, blur, text annotations"
            gecho "  • Upload to Imgur directly from the editor"
            gecho "  • Configurable keyboard shortcuts"
            gecho "  • Can run as daemon for quick screenshots: flameshot &"
            ;;
        KeePassXC)
            echo -e "${YELLOW}KeePassXC${NC}"
            gecho ""
            gecho "Cross-platform password manager with local database storage."
            gecho ""
            gecho "Tips:"
            gecho "  • Database stays on your machine — no cloud dependency"
            gecho "  • Browser integration via KeePassXC-Browser extension"
            gecho "  • Built-in password generator with strength meter"
            gecho "  • Supports TOTP (2FA codes) in-app"
            gecho "  • Auto-type: fill credentials into any app/window"
            gecho "  • Export/import from other password managers"
            ;;
        mpv)
            echo -e "${YELLOW}mpv — Minimalist Video Player${NC}"
            gecho ""
            gecho "Lightweight, powerful video player with minimal GUI and scriptable controls."
            gecho ""
            gecho "Key flags:"
            gecho "  mpv video.mp4              Play video"
            gecho "  mpv --shuffle *.mp4        Playlist, shuffled"
            gecho "  mpv --loop video.mp4       Loop"
            gecho "  mpv --speed=1.5 video.mp4  Play at 1.5x"
            gecho "  mpv --vo=gpu --hwdec=vaapi video.mp4  GPU-accelerated"
            gecho "  mpv --screenshot-format=png video.mp4  Screenshot format"
            gecho ""
            gecho "Keybindings:"
            gecho "  9/0   — volume"
            gecho "  [/]   — speed -/+ 0.1x"
            gecho "  f     — fullscreen"
            gecho "  s/S   — screenshot (video/window)"
            gecho "  q     — quit"
            ;;
        Syncthing)
            echo -e "${YELLOW}Syncthing${NC}"
            gecho ""
            gecho "Peer-to-peer continuous file synchronization between devices."
            gecho ""
            gecho "Tips:"
            gecho "  • No cloud server — your data stays between your devices"
            gecho "  • Web UI: http://localhost:8384"
            gecho "  • Encrypted transfer (TLS) and relay fallback if devices can't connect"
            gecho "  • Versioning: keep deleted/changed files in trash"
            gecho "  • Selective sync: choose which folders to sync per device"
            gecho "  • Runs as a service: systemctl --user start syncthing"
            ;;
        VLC)
            echo -e "${YELLOW}VLC Media Player${NC}"
            gecho ""
            gecho "Versatile media player that plays almost anything (files, discs, streams)."
            gecho ""
            gecho "Tips:"
            gecho "  • Plays almost any format without codec packs"
            gecho "  • Network stream: Media → Open Network Stream (or Ctrl+N)"
            gecho "  • Convert media: Media → Convert/Save"
            gecho "  • Take snapshots: Video → Take Snapshot (or Shift+S)"
            gecho "  • Speed control: [ and ] keys"
            gecho "  • Equalizer: Tools → Effects and Filters → Equalizer"
            gecho "  • Loop A→B: View → Advanced Controls, then use A/B buttons"
            ;;
        scrcpy)
            echo -e "${YELLOW}scrcpy — Android Screen Mirroring & Control${NC}"
            gecho ""
            gecho "Display and control Android devices connected via USB or TCP/IP with high performance and low latency."
            gecho ""
            gecho "Tips:"
            gecho "  • Quick launch alias: cast (or scrcpy)"
            gecho "  • Requires USB debugging enabled on your Android device"
            gecho "  • Connect wirelessly: scrcpy --tcpip=<device_ip>:5555"
            gecho "  • Screen recording: cast --record file.mp4"
            gecho "  • Turn screen off while mirroring: cast --turn-screen-off"
            gecho "  • Audio forwarding supported natively (Android 11+)"
            ;;
        Zellij|zellij)
            echo -e "${YELLOW}Zellij — Terminal Workspace & Multiplexer${NC}"
            gecho ""
            gecho "Modern terminal workspace and multiplexer written in Rust with built-in tabs, panes, and plugins."
            gecho ""
            gecho "Tips:"
            gecho "  • Launch: zellij"
            gecho "  • Status bar & keybindings guide is displayed along the bottom"
            gecho "  • Panes mode: Ctrl+p (n: new pane, x: close pane, arrows: move)"
            gecho "  • Tabs mode: Ctrl+t (n: new tab, x: close tab, 1-9: switch)"
            gecho "  • Resize mode: Ctrl+n (use arrows to resize active pane)"
            gecho "  • Detach session: Ctrl+o d (re-attach via 'zellij attach')"
            gecho "  • Scrollback / Search: Ctrl+s"
            gecho "  • Fallback build: Compiles from source via 'cargo install --locked zellij'"
            ;;

        # ──────────────────────────────────────────────────────────────
        # LANGUAGES
        # ──────────────────────────────────────────────────────────────
        Python)
            echo -e "${YELLOW}Python${NC}"
            gecho ""
            gecho "High-level, interpreted language — great for scripting, data science, web, AI."
            gecho ""
            gecho "Usage:"
            gecho "  python3 script.py      Run script"
            gecho "  python3 -m venv venv   Create virtual environment"
            gecho "  python3 -m pip install <pkg>  Install package"
            gecho "  python3 -c 'print(1+1)'  One-liner"
            gecho "  python3 -m http.server  Simple HTTP server"
            gecho "  python3 -m pdb script.py  Debug with pdb"
            ;;
        "Node.js")
            echo -e "${YELLOW}Node.js${NC}"
            gecho ""
            gecho "JavaScript runtime built on V8 — for server-side JS and tooling."
            gecho ""
            gecho "Usage:"
            gecho "  node script.js         Run script"
            gecho "  node -e 'console.log(1+1)'  One-liner"
            gecho "  node --inspect script.js    Debug with Chrome DevTools"
            gecho "  node -r dotenv/config script.js  Pre-load modules"
            gecho ""
            gecho "npm commands:"
            gecho "  npm init -y            Init project"
            gecho "  npm install <pkg>      Install package"
            gecho "  npm run <script>       Run package.json script"
            gecho "  npx <pkg>              Run without installing"
            ;;
        TypeScript)
            echo -e "${YELLOW}TypeScript${NC}"
            gecho ""
            gecho "JavaScript with types — compiles to plain JS, catches errors at compile time."
            gecho ""
            gecho "Usage:"
            gecho "  tsc script.ts          Compile to JS"
            gecho "  tsc --init             Create tsconfig.json"
            gecho "  tsc --watch            Watch mode (recompile on change)"
            gecho "  npx ts-node script.ts  Run directly (without compile step)"
            gecho "  npx tsc --noEmit       Type-check without output"
            ;;
        Go)
            echo -e "${YELLOW}Go (Golang)${NC}"
            gecho ""
            gecho "Compiled, concurrent language by Google — fast builds, great for CLIs/servers."
            gecho ""
            gecho "Usage:"
            gecho "  go run main.go         Run directly"
            gecho "  go build .             Build binary"
            gecho "  go install .           Build and install to \$GOPATH/bin"
            gecho "  go test ./...          Run all tests"
            gecho "  go fmt ./...           Format all code"
            gecho "  go mod init <module>   Init new module"
            gecho "  go get <pkg>           Add dependency"
            gecho "  go vet ./...           Static analysis"
            ;;
        Rust)
            echo -e "${YELLOW}Rust${NC}"
            gecho ""
            gecho "Systems language focused on safety, speed, and concurrency — no garbage collector."
            gecho ""
            gecho "Usage:"
            gecho "  cargo new myproject    Init new project"
            gecho "  cargo build            Build (debug)"
            gecho "  cargo build --release  Build (optimized)"
            gecho "  cargo run              Build and run"
            gecho "  cargo test             Run tests"
            gecho "  cargo check            Type-check (fast)"
            gecho "  cargo fmt              Format code"
            gecho "  cargo clippy           Lint"
            gecho "  cargo add <dep>        Add dependency"
            gecho "  rustc main.rs          Compile directly"
            ;;
        "Java (OpenJDK)")
            echo -e "${YELLOW}Java (OpenJDK)${NC}"
            gecho ""
            gecho "Mature, JVM-based language — enterprise, Android, big data."
            gecho ""
            gecho "Usage:"
            gecho "  javac Main.java        Compile"
            gecho "  java Main              Run"
            gecho "  java -jar app.jar      Run JAR"
            gecho "  java --version         Check version"
            gecho "  jshell                 Interactive REPL"
            ;;
        "C/C++ (GCC)")
            echo -e "${YELLOW}C/C++ (GCC)${NC}"
            gecho ""
            gecho "Foundational compiled languages — systems programming, embedded, performance-critical."
            gecho ""
            gecho "Usage:"
            gecho "  gcc program.c -o prog      Compile C"
            gecho "  g++ program.cpp -o prog    Compile C++"
            gecho "  gcc -Wall -Wextra -o prog prog.c  With warnings"
            gecho "  gcc -O2 -o prog prog.c     Optimized build"
            gecho "  gcc -g -o prog prog.c      Debug build"
            gecho "  make                       Use Makefile"
            gecho "  gcc -I./include -L./lib -lmylib prog.c -o prog  Link library"
            ;;
        "C# (.NET)")
            echo -e "${YELLOW}C# (.NET)${NC}"
            gecho ""
            gecho "Microsoft's language — modern, cross-platform via .NET Core."
            gecho ""
            gecho "Usage:"
            gecho "  dotnet new console -n myapp    Create console app"
            gecho "  dotnet new webapi -n myapi     Create web API"
            gecho "  dotnet build                   Build"
            gecho "  dotnet run                     Run"
            gecho "  dotnet test                    Run tests"
            gecho "  dotnet add package <pkg>       Add NuGet package"
            gecho "  dotnet publish -c Release      Publish for deployment"
            ;;
        Ruby)
            echo -e "${YELLOW}Ruby${NC}"
            gecho ""
            gecho "Elegant, dynamic language — great for web apps (Rails), scripting, and automation."
            gecho ""
            gecho "Usage:"
            gecho "  ruby script.rb           Run script"
            gecho "  ruby -e 'puts 1+1'      One-liner"
            gecho "  irb                      Interactive REPL"
            gecho "  gem install <gem>        Install Ruby gem"
            gecho "  bundle init              Init Bundler project"
            gecho "  bundle exec ruby app.rb  Run with Gemfile deps"
            ;;
        PHP)
            echo -e "${YELLOW}PHP${NC}"
            gecho ""
            gecho "Server-side scripting language — powers most of the web (WordPress, Laravel)."
            gecho ""
            gecho "Usage:"
            gecho "  php script.php          Run script"
            gecho "  php -a                  Interactive shell"
            gecho "  php -S localhost:8000   Built-in dev server"
            gecho "  php -m                  List loaded modules"
            gecho "  composer install        Install PHP dependencies"
            ;;
        Lua)
            echo -e "${YELLOW}Lua${NC}"
            gecho ""
            gecho "Lightweight, embeddable scripting language — used in games, Neovim, Redis."
            gecho ""
            gecho "Usage:"
            gecho "  lua script.lua          Run script"
            gecho "  lua -i script.lua       Run then enter interactive mode"
            gecho "  luac -o out.luac script.lua  Compile to bytecode"
            gecho "  lua -e 'print(1+1)'     One-liner"
            ;;
        R)
            echo -e "${YELLOW}R${NC}"
            gecho ""
            gecho "Language for statistical computing, data analysis, and visualization."
            gecho ""
            gecho "Usage:"
            gecho "  R                       Start REPL"
            gecho "  Rscript script.R        Run script"
            gecho "  R -e 'summary(data)'    One-liner"
            gecho "  install.packages('ggplot2')  Install package"
            ;;
        Zig)
            echo -e "${YELLOW}Zig${NC}"
            gecho ""
            gecho "Modern systems language — aims to be a better C with cross-compilation baked in."
            gecho ""
            gecho "Usage:"
            gecho "  zig run main.zig        Run directly"
            gecho "  zig build-exe main.zig  Build executable"
            gecho "  zig build               Build project (build.zig)"
            gecho "  zig test src/main.zig   Run tests"
            gecho "  zig fmt .               Format code"
            gecho "  zig translate-c foo.h   Generate Zig bindings from C headers"
            ;;
        Dart)
            echo -e "${YELLOW}Dart${NC}"
            gecho ""
            gecho "Language by Google — used for Flutter mobile/web/desktop apps."
            gecho ""
            gecho "Usage:"
            gecho "  dart run main.dart      Run script"
            gecho "  dart compile exe main.dart  Build standalone binary"
            gecho "  dart analyze            Static analysis"
            gecho "  dart format .           Format code"
            gecho "  dart test               Run tests"
            gecho "  flutter create myapp    Create Flutter project"
            ;;
        Kotlin)
            echo -e "${YELLOW}Kotlin${NC}"
            gecho ""
            gecho "Modern JVM language by JetBrains — official Android language, also server-side."
            gecho ""
            gecho "Usage:"
            gecho "  kotlinc main.kt -include-runtime -d main.jar  Compile to JAR"
            gecho "  java -jar main.jar       Run JAR"
            gecho "  kotlin -e 'println(1+1)'  One-liner"
            gecho "  kotlinc-jvm              REPL"
            ;;

        subfinder)
            echo -e "${YELLOW}subfinder — Passive Subdomain Discovery${NC}"
            gecho ""
            gecho "Fast and modular passive subdomain enumeration tool for mapping attack surfaces."
            gecho ""
            gecho "Usage:"
            gecho "  subfinder -d target.com              — enumerate subdomains"
            gecho "  subfinder -d target.com -recursive   — recursive discovery"
            gecho "  subfinder -d target.com -o subs.txt  — output results to file"
            gecho "  subfinder -d target.com -silent | httpx -title  — pipe to HTTP prober"
            ;;
        httpx)
            echo -e "${YELLOW}httpx — HTTP Toolkit & Prober${NC}"
            gecho ""
            gecho "Multi-purpose, high-performance HTTP probing and web fingerprinting toolkit."
            gecho ""
            gecho "Usage:"
            gecho "  httpx -l hosts.txt                   — probe live HTTP services"
            gecho "  httpx -l hosts.txt -title -tech-detect -status-code  — extract tech & titles"
            gecho "  httpx -l hosts.txt -mc 200,302 -follow-redirects     — filter response codes"
            gecho "  httpx -threads 100 -rl 50             — tuned concurrency & rate limits"
            ;;
        nuclei)
            echo -e "${YELLOW}nuclei — Template-Based Vulnerability Scanner${NC}"
            gecho ""
            gecho "Fast and customizable vulnerability scanner driven by community YAML templates."
            gecho ""
            gecho "Usage:"
            gecho "  nuclei -u https://target.com         — scan single target"
            gecho "  nuclei -l targets.txt -severity critical,high  — scan list with severity filter"
            gecho "  nuclei -u <target> -tags cve,exposure,misconfig — scan targeted tags"
            gecho "  nuclei -update-templates             — update community template repo"
            ;;
        katana)
            echo -e "${YELLOW}katana — Next-Gen Web Crawler${NC}"
            gecho ""
            gecho "Next-generation web crawler and spider supporting headless browser mode and JS parsing."
            gecho ""
            gecho "Usage:"
            gecho "  katana -u https://target.com         — standard spidering"
            gecho "  katana -u <url> -headless            — headless browser mode for dynamic SPAs"
            gecho "  katana -u <url> -aff -kf all         — automatic form fill and form discovery"
            gecho "  katana -u <url> -crawl-scope '*.target.com' -depth 3 — restrict scope"
            ;;
        ghidra)
            echo -e "${YELLOW}Ghidra — Software Reverse Engineering Framework${NC}"
            gecho ""
            gecho "NSA's flagship software reverse engineering suite with multi-architecture decompiler."
            gecho ""
            gecho "Usage:"
            gecho "  ghidra                               — launch interactive GUI"
            gecho "  analyzeHeadless <dir> <proj> -import <file> — headless batch analysis"
            gecho "  Includes C/C++ decompiler, dissassembler, and scripting support"
            ;;
        caido)
            echo -e "${YELLOW}caido — Web Security Auditing Toolkit${NC}"
            gecho ""
            gecho "Modern, lightweight security auditing proxy built in Rust as a fast Burp Suite alternative."
            gecho ""
            gecho "Usage:"
            gecho "  caido                                — launch Caido proxy (web UI on 127.0.0.1:8080)"
            gecho "  Intercept, inspect, and replay HTTP/WebSocket traffic with minimal resource footprint"
            ;;
        Flutter)
            echo -e "${YELLOW}Flutter${NC}"
            gecho ""
            gecho "Google's UI toolkit for building natively compiled mobile, web, and desktop apps from a single codebase."
            gecho ""
            gecho "Usage:"
            gecho "  flutter doctor                       — check environment and missing dependencies"
            gecho "  flutter create myapp                 — create a new Flutter project"
            gecho "  flutter run                          — run app on connected device or desktop"
            gecho "  flutter build linux / apk / web      — build release target"
            ;;
        Bun)
            echo -e "${YELLOW}Bun${NC}"
            gecho ""
            gecho "All-in-one fast JavaScript/TypeScript runtime, bundler, test runner, and package manager."
            gecho ""
            gecho "Usage:"
            gecho "  bun init                             — initialize a project"
            gecho "  bun install                          — install npm dependencies"
            gecho "  bun run index.ts                     — execute JS/TS directly"
            ;;
        Deno)
            echo -e "${YELLOW}Deno${NC}"
            gecho ""
            gecho "Secure-by-default runtime for JavaScript and TypeScript with built-in tooling."
            gecho ""
            gecho "Usage:"
            gecho "  deno run main.ts                     — run TypeScript/JavaScript"
            gecho "  deno test                            — run tests"
            gecho "  deno fmt / deno lint                 — format and lint code"
            ;;
        Electron)
            echo -e "${YELLOW}Electron${NC}"
            gecho ""
            gecho "Framework for building cross-platform desktop apps with JavaScript, HTML, and CSS."
            ;;
        "Next.js")
            echo -e "${YELLOW}Next.js${NC}"
            gecho ""
            gecho "React framework for full-stack web applications with SSR, static export, and App Router."
            gecho ""
            gecho "Usage:"
            gecho "  npx create-next-app@latest my-app    — create a new Next.js app"
            ;;
        "Node.js (Latest)")
            echo -e "${YELLOW}Node.js (Latest LTS)${NC}"
            gecho ""
            gecho "Latest LTS release of Node.js via NodeSource."
            ;;
        "React Native")
            echo -e "${YELLOW}React Native${NC}"
            gecho ""
            gecho "Build native Android and iOS apps using React."
            ;;
        Tauri)
            echo -e "${YELLOW}Tauri${NC}"
            gecho ""
            gecho "Lightweight desktop app framework using Rust for the backend and web tech for the UI."
            gecho ""
            gecho "Usage:"
            gecho "  cargo tauri init                     — initialize Tauri in a project"
            gecho "  cargo tauri dev                      — run in development mode"
            ;;

        *)
            gecho "No explanation available for '$tool_name'."
            ;;
    esac

    echo -e "${GREEN}═══════════════════════════════════════════════════════════════${NC}"
    gecho ""
}

_explain_by_index() {
    local -n list="$1"
    local idx="$2"
    local i=1
    for info in "${list[@]}"; do
        if [ "$i" -eq "$idx" ]; then
            local name="${info%%|*}"
            _explain_tool "$name"
            return
        fi
        ((i++))
    done
    log_message "WARN" "Invalid tool index: $idx"
}
