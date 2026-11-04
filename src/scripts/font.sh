#!/usr/bin/env bash

# SPDX-FileCopyrightText: (C) 2026 Sushant Mondal <contact@sushantmondal.com>

set -euo pipefail
dnf install -y ibm-plex-mono-fonts
mkdir -p ~/.config/fontconfig/

cat <<EOF > ~/.config/fontconfig/fonts.conf
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "fonts.dtd">
<fontconfig>
  <match target="pattern">
    <test qual="any" name="family"><string>monospace</string></test>
    <edit name="family" mode="prepend" binding="strong"><string>IBM Plex Mono</string></edit>
  </match>
</fontconfig>
EOF

fc-cache -f
