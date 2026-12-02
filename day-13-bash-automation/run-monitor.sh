#!/bin/bash

set -o pipefail

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)" || exit 1
LOG_DIR="$PROJECT_DIR/logs"
LOG_FILE="$LOG_DIR/health-$(date +%F).log"

mkdir -p "$LOG_DIR" || exit 1

bash "$PROJECT_DIR/health-monitor.sh" 2>&1 | tee -a "$LOG_FILE"
