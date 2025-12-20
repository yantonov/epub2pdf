#!/usr/bin/env bash
set -e

# Check arguments
if [[ $# -ne 1 ]]; then
    echo "Usage: $0 <directory>"
    exit 1
fi

INPUT_DIR="$1"
OUTPUT_DIR="$INPUT_DIR/output"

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

for epub in "$INPUT_DIR"/*.epub; do
    filename="$(basename "$epub" .epub)"
    output_pdf="$OUTPUT_DIR/$filename.pdf"

    echo "→ Converting: $filename.epub"
    ebook-convert "$epub" "$output_pdf"
done

echo
echo "✔ Conversion complete"
