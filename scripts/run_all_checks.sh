#!/bin/bash
# Bonus helper script to run quick non-interactive checks.

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Running Script 1..."
bash "$SCRIPT_DIR/1_system_identity_report.sh"
echo ""

echo "Running Script 2 (git)..."
bash "$SCRIPT_DIR/2_foss_package_inspector.sh" git
echo ""

echo "Running Script 3..."
bash "$SCRIPT_DIR/3_disk_permission_auditor.sh"
echo ""

echo "Quick checks completed."

