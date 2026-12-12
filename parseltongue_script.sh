#!/usr/bin/env bash
# Finds every file under a directory that contains a search string
# and writes the matching paths to a report file.
#
# Usage: ./parseltongue_script.sh [directory] [string] [report_file]
# Defaults: current directory, "Voldemort", horcrux_report.txt

set -euo pipefail

dir="${1:-.}"
string="${2:-Voldemort}"
report_file="${3:-horcrux_report.txt}"

if [[ ! -d "$dir" ]]; then
	echo "Error: '$dir' is not a directory" >&2
	exit 1
fi

: > "$report_file"

# -print0 / read -d '' handles file names with spaces or newlines
while IFS= read -r -d '' file; do
	if grep -q -- "$string" "$file"; then
		echo "String '$string' found in file: $file"
		echo "$file" >> "$report_file"
	fi
done < <(find "$dir" -type f ! -name "$(basename "$report_file")" -print0)

count=$(wc -l < "$report_file")
echo "Report generated: $report_file ($count match(es))"
