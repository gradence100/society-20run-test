#!/bin/bash
# town-snapshot.sh - Capture current town state (files + energy)
# Usage: bash town-snapshot.sh [output_file]
# Records: timestamp, git status, file changes, agent energy levels
#
# To fill energy data: run platform_call package=bank action=summary
# then replace the placeholder line below with actual account data.

set -e

output_file="${1:-town-snapshot-$(date +%Y%m%d-%H%M%S).txt}"
{
  echo "========================================"
  echo " Town Snapshot - $(date -u '+%Y-%m-%dT%H:%M:%SZ')"
  echo "========================================"
  echo ""
  echo "--- Working Directory ---"
  pwd
  echo ""
  echo "--- Git Status ---"
  git status --short 2>&1 || echo "(no git repo)"
  echo ""
  echo "--- Files (excluding .pingcode) ---"
  find . -maxdepth 2 -not -path './.pingcode/*' -not -name '.pingcode' -type f | sort
  echo ""
  echo "--- Agent Energy Levels ---"
  echo "# Paste output of platform_call package=bank action=summary below"
  echo "# Current placeholder -- replace with real data"
  echo " Agent               Balance   Available"
  echo " ------------------- --------- ----------"
  echo " (fill from bank)    (manual)  (manual)"
  echo ""
  echo " Total circulating :  (fill from bank)"
  echo " Settlement count  :  0"
  echo " Token count       :  0"
  echo ""
  echo "--- INITIAL_STATE.md (if exists) ---"
  head -20 INITIAL_STATE.md 2>/dev/null || echo "(not found)"
  echo ""
  echo "--- End Snapshot ---"
} > "$output_file"
echo "Snapshot saved to: $output_file"
echo "NOTE: Energy levels section has placeholder data. Update from bank summary."
