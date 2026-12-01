#!/usr/bin/env bash

# SPDX-FileCopyrightText: (C) 2026 Sushant Mondal <contact@sushantmondal.com>
#
# Refs: https://code.claude.com/docs/en/quickstart

set -euo pipefail
source "$(dirname "$(realpath "$0")")/target_user.sh"

as_user bash -c 'set -o pipefail; curl -fsSL https://claude.ai/install.sh | bash'
