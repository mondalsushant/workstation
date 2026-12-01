#!/usr/bin/env bash

# SPDX-FileCopyrightText: (C) 2026 Sushant Mondal <contact@sushantmondal.com>

set -euo pipefail
cd "$(dirname "$(realpath "$0")")"

# Only one tool should manage CPU frequency.
systemctl mask --now tuned-ppd.service tuned.service
cp ../.config/auto-cpufreq.conf /etc/auto-cpufreq.conf
snap restart auto-cpufreq
sensors-detect --auto
# /var/lib/snapd/snap/bin/auto-cpufreq --stats
