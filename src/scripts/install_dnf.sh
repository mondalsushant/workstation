#!/usr/bin/env bash

# SPDX-FileCopyrightText: (C) 2026 Sushant Mondal <contact@sushantmondal.com>

set -euo pipefail
cd "$(dirname "$(realpath "$0")")"
xargs dnf -y install < ../pkgs/dnf.txt

# The repository comes from `fedora-workstation-repositories`, installed above.
dnf config-manager setopt google-chrome.enabled=1
dnf install -y google-chrome-stable
