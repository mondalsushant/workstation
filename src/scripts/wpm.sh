#!/usr/bin/env bash

# SPDX-FileCopyrightText: (C) 2026 Sushant Mondal <contact@sushantmondal.com>

set -euo pipefail
source "$(dirname "$(realpath "$0")")/target_user.sh"
dnf install -y pipx
as_user pipx ensurepath
as_user pipx install wpm
as_user pipx inject wpm "setuptools==81.0.0" --force
as_user bash -c '~/.local/bin/wpm -h'
