#!/usr/bin/env sh
set -o errexit -o nounset

echo "Installing Calibre (ebook-convert)..."

OS="$(uname -s)"

if [[ "$OS" == "Darwin" ]]; then
    echo "Detected macOS"

    if ! command -v brew >/dev/null 2>&1; then
        echo "Homebrew not found."
        echo "Install it from https://brew.sh and re-run this script."
        exit 1
    fi

    brew update
    brew install calibre

    echo "macOS install complete."

elif [[ "$OS" == "Linux" ]]; then
    echo "Detected Linux"

    if command -v apt >/dev/null 2>&1; then
        sudo apt update
        sudo apt install -y calibre

    elif command -v dnf >/dev/null 2>&1; then
        sudo dnf install -y calibre

    elif command -v pacman >/dev/null 2>&1; then
        sudo pacman -S --noconfirm calibre

    else
        echo "Unsupported Linux distribution."
        exit 1
    fi

    echo "Linux install complete."

else
    echo "Unsupported operating system: $OS"
    exit 1
fi

# Verify installation
if command -v ebook-convert >/dev/null 2>&1; then
    echo
    echo "✔ Calibre installed successfully"
    echo "ebook-convert location:"
    which ebook-convert
else
    echo
    echo "⚠ Installation finished but ebook-convert not found in PATH"
    exit 1
fi

echo
echo "Test with:"
echo "  ebook-convert input.epub output.pdf"
