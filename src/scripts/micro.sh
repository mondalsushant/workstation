#!/usr/bin/env bash

# SPDX-FileCopyrightText: (C) 2026 Sushant Mondal <contact@sushantmondal.com>
#
# Refs: https://github.com/micro-editor/micro#building-from-source

set -euo pipefail
BUILD_DIR="$(mktemp -d)"
trap 'rm -rf "$BUILD_DIR"' EXIT
cd "$BUILD_DIR"
git clone https://github.com/micro-editor/micro
cd micro
make build
mv micro /usr/local/bin # optional
