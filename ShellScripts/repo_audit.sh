#!/usr/bin/env bash
# repo_audit.sh — Verifies required DeveloperPortfolio folders, file counts, and script permissions.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REQUIRED_DIRS=("Linux" "ShellScripts" "API" "Portfolio" "Screenshots")

echo "=================================================="
echo "        DEVELOPER PORTFOLIO STRUCTURE AUDIT       "
echo "=================================================="
echo "Repository Path : $REPO_ROOT"
echo "Audit Timestamp : $(date '+%Y-%m-%d %H:%M:%S')"
echo "--------------------------------------------------"

missing_count=0
for dir in "${REQUIRED_DIRS[@]}"; do
    target="$REPO_ROOT/$dir"
    if [[ -d "$target" ]]; then
        file_count=$(find "$target" -maxdepth 1 -type f | wc -l)
        printf "[OK]      %-14s (%d file(s))\n" "$dir/" "$file_count"
    else
        printf "[MISSING] %-14s\n" "$dir/"
        missing_count=$((missing_count + 1))
    fi
done

echo "--------------------------------------------------"
echo "Executable Script Check:"
for script in "$REPO_ROOT"/ShellScripts/*.sh; do
    if [[ -x "$script" ]]; then
        echo "  [EXEC]     $(basename "$script")"
    else
        echo "  [NOT EXEC] $(basename "$script") — run: chmod +x $script"
    fi
done

echo "--------------------------------------------------"
if [[ $missing_count -eq 0 ]]; then
    echo "Result: All required directories are present."
else
    echo "Result: $missing_count required directory(s) missing."
    exit 1
fi
echo "=================================================="
