#!/usr/bin/env bash

# SPDX-FileCopyrightText: (C) 2026 Sushant Mondal <contact@sushantmondal.com>

set -euo pipefail
cd "$(dirname "$(realpath "$0")")"
source ./target_user.sh

if [[ "$EUID" -ne 0 ]]; then
  echo "main.sh: run with sudo." >&2
  exit 1
fi

bash install_dnf.sh
bash cockpit.sh
bash snap.sh
bash install_snap.sh
bash perf.sh
bash vscode.sh
bash micro.sh
bash claude.sh
bash font.sh
reboot
