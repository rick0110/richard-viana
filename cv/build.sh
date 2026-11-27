#!/usr/bin/env bash
# Print the CV HTML files to PDF with Chrome (run from WSL; Chrome is the Windows install).
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
tmp=/mnt/c/Users/dell/AppData/Local/Temp/cv_build
chrome="/mnt/c/Program Files/Google/Chrome/Application/chrome.exe"
rm -rf "$tmp" && mkdir -p "$tmp" && cp "$here"/style.css "$here"/*.html "$tmp"/
for f in resume_en curriculo_pt; do
  "$chrome" --headless=new --disable-gpu --no-pdf-header-footer \
    "--print-to-pdf=C:\\Users\\dell\\AppData\\Local\\Temp\\cv_build\\$f.pdf" \
    "file:///C:/Users/dell/AppData/Local/Temp/cv_build/$f.html" >/dev/null 2>&1
done
cp "$tmp"/resume_en.pdf "$here"/Resume_Richard_Viana_EN.pdf
cp "$tmp"/curriculo_pt.pdf "$here"/Curriculo_Richard_Viana.pdf
