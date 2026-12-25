# epub2pdf

Convert EPUB files to PDF with Calibre's `ebook-convert` command.

## Commands

- `make install` installs Calibre and `ebook-convert`.
- `make convert` converts EPUB files in `~/Downloads` to `~/Downloads/output` and normalizes PDF filenames.
- `make convert INPUT_DIR=/path/to/epubs OUTPUT_DIR=/path/to/pdfs` converts files to a chosen directory.
- `make rename` normalizes PDF and EPUB filenames in `OUTPUT_DIR` (default: `~/Downloads/output`). Set `RENAME_DIR=/path/to/files` to choose another directory.
- `make check` validates shell and Python syntax.
