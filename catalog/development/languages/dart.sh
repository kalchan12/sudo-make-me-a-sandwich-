#!/usr/bin/env bash
# id: dart
# name: Dart
# desc: Dart runtime.
# method: apt
# pkg: dart
# tags: lang

install_dart() {
    local target_home
    target_home="$(_target_home)"
    if command -v dart &> /dev/null || [ -x "$target_home/flutter/bin/dart" ]; then
        log_message "WARN" "Dart is already installed."
        return 0
    fi
    confirm_install "Dart" "dart" || return

    if [ "${DRY_RUN:-false}" = true ]; then
        echo -e "${YELLOW}[DRY-RUN]${NC} Install Dart SDK (apt or Google Dart repository)"
        return 0
    fi

    if pkg_is_available dart; then
        pkg_install_native dart
    else
        add_keyring "https://dl-ssl.google.com/linux/linux_signing_key.pub" \
                    "/usr/share/keyrings/dart-archive-keyring.gpg" \
                    "deb [signed-by=/usr/share/keyrings/dart-archive-keyring.gpg arch=amd64] https://storage.googleapis.com/download.dartlang.org/linux/debian stable main" \
                    "dart_stable" || return 1
        _verbose_cmd "apt update && apt install -y -V dart"
        apt update && apt install -y -V dart
    fi
    log_message "SUCCESS" "Dart installed."
    log_version "Dart" dart dart
}
