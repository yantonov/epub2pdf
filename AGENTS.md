# AGENTS.md

## Project
This project converts EPUB files to PDF with Calibre's `ebook-convert` command.
Stack: Bash scripts and Calibre.

## Commands
- Setup: `make install`
- Convert EPUB files in `~/Downloads`: `make convert`
- Convert EPUB files in a directory: `make convert INPUT_DIR=/path/to/epubs`
- Validation: `make check` (the repository has no test, lint, or type check commands)
- **Full verification: `make check`**

## Validation
- **Full verification: `make check`** runs the available validation commands. There are no separate validation commands in this repository.
- Run `make check` after changes.

## Hard constraints (MUST / MUST NOT)
No project-specific hard constraints are documented.
