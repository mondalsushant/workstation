#!/usr/bin/env bash

# SPDX-FileCopyrightText: (C) 2026 Sushant Mondal <contact@sushantmondal.com>
#
# Source this file; do not run it. It provides `as_user`, which runs a command as the regular user
# who invoked `sudo`.

TARGET_USER="${SUDO_USER:-$(id -un)}"
if [[ "$TARGET_USER" == "root" ]]; then
  echo "$(basename "$0"): run with sudo from a regular user account, not as root." >&2
  exit 1
fi

as_user() {
  sudo -u "$TARGET_USER" -H "$@"
}
