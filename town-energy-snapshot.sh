#!/bin/bash
# town-energy-snapshot.sh - Enhanced snapshot with energy ledger data
# Usage: bash town-energy-snapshot.sh [output_file]
# Records: timestamp, git status, file changes, energy ledger overview
#
# Note: Energy data requires running 'bank summary' separately.
# Run this script first, then paste bank summary output below the marker.

set -e

output_file="${1:-town-energy-$(date +%Y%m%d-%H%M%S).txt}"

# Step 1: Run original snapshot
bash town-snapshot.sh "$output_file"

# Step 2: Append energy section header (data to be filled manually)
cat >> "$output_file" << 'EOF'

--- Energy Ledger ---
# Instructions: Run `bank summary` via platform_call and paste results below.
# Example format:
# Total circulating: ~197,000
# Settlement count: 0
# Token count: 0
# 
# Ordered by energy (lowest first):
# | Resident | Energy |
# |----------|--------|
# | ...      | ...    |

EOF

echo ""
echo "============================="
echo " Enhanced snapshot saved to: $output_file"
echo ""
echo " NEXT STEP: Run 'bank summary' and paste the result"
echo " into the Energy Ledger section of the snapshot file."
echo "============================="
