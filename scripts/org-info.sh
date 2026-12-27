#!/usr/bin/env bash
set -euo pipefail

TARGET_ORG="${1:-bridge-org}"
sf org display --target-org "${TARGET_ORG}"
