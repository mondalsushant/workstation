#!/usr/bin/env bash

# SPDX-FileCopyrightText: (C) 2026 Sushant Mondal <contact@sushantmondal.com>

bash cockpit.sh
bash install_dnf.sh
bash snap.sh
bash install_snap.sh
bash perf.sh
bash vscode.sh
bash micro.sh
bash font.sh
dnf config-manager setopt google-chrome.enabled=1
reboot
