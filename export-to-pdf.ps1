# Export wiki to PDF using pandoc
# This script combines all markdown files in the wiki and exports them to a single PDF

$ErrorActionPreference = "Stop"

# Output file
$outputFile = "wiki-export.pdf"

# Get all markdown files (excluding README.md if it exists)
$markdownFiles = Get-ChildItem -Path . -Filter "*.md" | Where-Object { $_.Name -ne "README.md" } | Sort-Object Name

if ($markdownFiles.Count -eq 0) {
    Write-Error "No markdown files found in the current directory"
    exit 1
}

Write-Host "Found $($markdownFiles.Count) markdown files to export:"
$markdownFiles | ForEach-Object { Write-Host "  - $($_.Name)" }

# Check if pandoc is installed
try {
    $pandocVersion = pandoc --version 2>&1 | Select-Object -First 1
    Write-Host "`nUsing: $pandocVersion"
} catch {
    Write-Error "Pandoc is not installed or not in PATH. Please install pandoc first: https://pandoc.org/installing.html"
    exit 1
}

# Build the pandoc command
$fileList = $markdownFiles | ForEach-Object { $_.FullName }

Write-Host "`nGenerating PDF: $outputFile"

# Execute pandoc with options for better PDF output
pandoc @fileList `
    --output=$outputFile `
    --from=markdown `
    --to=pdf `
    --pdf-engine=xelatex `
    --toc `
    --toc-depth=2 `
    --metadata title="FMS Companion Wiki" `
    --metadata date="$(Get-Date -Format 'MMMM dd, yyyy')" `
    --variable geometry:margin=1in `
    --variable fontsize=11pt

if ($LASTEXITCODE -eq 0) {
    Write-Host "`nSuccess! PDF generated: $outputFile" -ForegroundColor Green
    Write-Host "File size: $([math]::Round((Get-Item $outputFile).Length / 1KB, 2)) KB"
} else {
    Write-Error "Failed to generate PDF. Exit code: $LASTEXITCODE"
    exit $LASTEXITCODE
}
