#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(dirname "$SCRIPT_DIR")"

cd "$SCRIPT_DIR/src"
pdflatex CV_Dallo.tex
bibtex CV_Dallo
pdflatex CV_Dallo.tex
pdflatex CV_Dallo.tex

cp CV_Dallo.pdf "$REPO_ROOT/static/uploads/resume.pdf"
echo "Done: resume.pdf updated."
