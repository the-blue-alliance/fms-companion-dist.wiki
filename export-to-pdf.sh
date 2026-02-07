#!/bin/bash
# Export wiki to PDF using pandoc
# This script combines all markdown files in the wiki and exports them to a single PDF

set -e

# Output file
output_file="wiki-export.pdf"

# Get all markdown files (excluding README.md if it exists)
mapfile -t markdown_files < <(find . -maxdepth 1 -name "*.md" ! -name "README.md" | sort)

if [ ${#markdown_files[@]} -eq 0 ]; then
    echo "Error: No markdown files found in the current directory" >&2
    exit 1
fi

echo "Found ${#markdown_files[@]} markdown files to export:"
for file in "${markdown_files[@]}"; do
    echo "  - $(basename "$file")"
done

# Check if pandoc is installed
if ! command -v pandoc &> /dev/null; then
    echo "Error: Pandoc is not installed or not in PATH." >&2
    echo "Please install pandoc first: https://pandoc.org/installing.html" >&2
    exit 1
fi

pandoc_version=$(pandoc --version | head -n 1)
echo -e "\nUsing: $pandoc_version"

echo -e "\nGenerating PDF: $output_file"

# Execute pandoc with options for better PDF output
pandoc "${markdown_files[@]}" \
    --output="$output_file" \
    --from=markdown \
    --to=pdf \
    --pdf-engine=xelatex \
    --toc \
    --toc-depth=2 \
    --metadata title="FMS Companion Wiki" \
    --metadata date="$(date '+%B %d, %Y')" \
    --variable geometry:margin=1in \
    --variable fontsize=11pt

if [ $? -eq 0 ]; then
    echo -e "\033[0;32m\nSuccess! PDF generated: $output_file\033[0m"
    file_size=$(du -h "$output_file" | cut -f1)
    echo "File size: $file_size"
else
    echo "Error: Failed to generate PDF. Exit code: $?" >&2
    exit 1
fi
