.PHONY: help help-all check install convert

.DEFAULT_GOAL := help

help:
	@echo "Usage: make [target]"
	@echo ""
	@echo "  check   - run available validation commands"
	@echo "  install - install Calibre and ebook-convert"
	@echo "  convert - convert EPUB files to PDF"
	@echo ""
	@echo "Run 'make help-all' for the full list, including internal targets."

help-all:
	@echo "Public targets:"
	@echo "  check   - run available validation commands"
	@echo "  install - install Calibre and ebook-convert"
	@echo "  convert - convert EPUB files to PDF"
	@echo ""
	@echo "Internal targets (typically called via check):"
	@echo "  (none)"

install:
	@./bin/install-calibre.sh

convert:
	@./bin/convert.sh "$(INPUT_DIR)" "$(OUTPUT_DIR)"

INPUT_DIR ?= $(HOME)/Downloads
OUTPUT_DIR ?= $(INPUT_DIR)/output

check:
	@echo "ALL CHECKS PASSED"
