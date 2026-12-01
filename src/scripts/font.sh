#!/usr/bin/env bash

# SPDX-FileCopyrightText: (C) 2026 Sushant Mondal <contact@sushantmondal.com>

set -euo pipefail
source "$(dirname "$(realpath "$0")")/target_user.sh"
dnf install -y ibm-plex-mono-fonts
as_user bash -c 'mkdir -p ~/.config/fontconfig && cat > ~/.config/fontconfig/fonts.conf' <<EOF
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "fonts.dtd">
<fontconfig>
  <match target="pattern">
    <test qual="any" name="family"><string>monospace</string></test>
    <edit name="family" mode="prepend" binding="strong"><string>IBM Plex Mono</string></edit>
  </match>
</fontconfig>
EOF

as_user fc-cache -f
