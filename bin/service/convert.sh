#!/usr/bin/env bash
set -e

# Default input directory
DEFAULT_DIR="$HOME/Downloads"

# Use provided directory or default
INPUT_DIR="${1:-$DEFAULT_DIR}"
OUTPUT_DIR="${2:-$INPUT_DIR/output}"

# Validate directory
if [[ ! -d "$INPUT_DIR" ]]; then
    echo "Error: '$INPUT_DIR' is not a directory"
    exit 1
fi

# Check for ebook-convert
if ! command -v ebook-convert >/dev/null 2>&1; then
    echo "Error: ebook-convert not found. Install Calibre first."
    exit 1
fi

# Create output directory
mkdir -p "$OUTPUT_DIR"

echo "Converting EPUB files in: $INPUT_DIR"
echo "Output directory: $OUTPUT_DIR"
echo

shopt -s nullglob

FOUND=0
for epub in "$INPUT_DIR"/*.epub; do
    FOUND=1
    filename="$(basename "$epub" .epub)"
    output_pdf="$OUTPUT_DIR/$filename.pdf"

    echo "→ Converting: $filename.epub"
    if ebook-convert "$epub" "$output_pdf" && [[ -f "$output_pdf" ]]; then
        rm "$epub"
        echo "  Converted to: $output_pdf"
        echo "  Deleted: $epub"
    else
        echo "  Failed to convert: $epub"
    fi
done

if [[ $FOUND -eq 0 ]]; then
    echo "No EPUB files found in $INPUT_DIR"
else
    echo
    echo "✔ Conversion complete"
fi
