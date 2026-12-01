#!/usr/bin/env bash

# SPDX-FileCopyrightText: (C) 2026 Sushant Mondal <contact@sushantmondal.com>

set -euo pipefail
ln -sfn /var/lib/snapd/snap /snap
systemctl enable --now snapd.socket
systemctl enable --now snapd.apparmor || true
snap wait system seed.loaded
