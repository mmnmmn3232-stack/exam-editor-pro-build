#!/usr/bin/env bash
set -euo pipefail

mkdir -p assets/tessdata
model="assets/tessdata/ara.traineddata"
url="https://raw.githubusercontent.com/tesseract-ocr/tessdata_fast/main/ara.traineddata"

if [[ ! -s "$model" ]]; then
  echo "Downloading the Arabic Tesseract language model..."
  curl --fail --location --retry 3 --connect-timeout 20 "$url" --output "$model"
fi

if [[ ! -s "$model" ]]; then
  echo "Arabic OCR language model is missing or empty." >&2
  exit 1
fi

echo "Arabic OCR model ready: $(du -h "$model" | cut -f1)"
