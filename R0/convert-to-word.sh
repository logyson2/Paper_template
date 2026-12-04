#!/bin/bash
# ============================================
# LaTeX to Word Conversion Script
# ============================================
#
# Prerequisites:
# - Pandoc must be installed
#   macOS: brew install pandoc
#   Linux: sudo apt-get install pandoc
#
# Usage:
#   bash convert-to-word.sh
#   or
#   chmod +x convert-to-word.sh && ./convert-to-word.sh
#
# Output:
#   main.docx (Microsoft Word format)
# ============================================

echo "========================================"
echo "LaTeX to Word Converter"
echo "========================================"
echo

# Check if Pandoc is installed
if ! command -v pandoc &> /dev/null; then
    echo "[ERROR] Pandoc is not installed!"
    echo
    echo "Please install Pandoc:"
    echo "  macOS:  brew install pandoc"
    echo "  Linux:  sudo apt-get install pandoc"
    echo
    echo "After installation, restart this script."
    exit 1
fi

echo "[1/3] Checking Pandoc version..."
pandoc --version | head -1
echo

echo "[2/3] Converting main.tex to main.docx..."
echo "This may take a few moments..."
echo

# Convert LaTeX to Word
# Options:
#   --bibliography: Include references from BibTeX
#   --citeproc: Process citations
#   --number-sections: Number sections automatically
#   --toc: Include table of contents
pandoc main.tex \
    --bibliography=endnote/references.bib \
    --citeproc \
    --number-sections \
    -o main.docx

if [ $? -ne 0 ]; then
    echo
    echo "[ERROR] Conversion failed!"
    echo "Please check the error messages above."
    exit 1
fi

echo
echo "[3/3] Success!"
echo
echo "Output file: main.docx"
echo "Location: $(pwd)/main.docx"
echo
echo "Note: Please review the Word document and adjust:"
echo "  - Formatting (fonts, spacing)"
echo "  - Figure positions"
echo "  - Table layouts"
echo "  - Equation formatting (if needed)"
echo
echo "========================================"
