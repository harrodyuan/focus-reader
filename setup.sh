#!/bin/sh
# Gets everything ready inside this folder. (uv and npm also keep their usual download caches.)
set -eu
cd "$(dirname "$0")"
for c in pdftotext pdftoppm ffmpeg node npm uv curl shasum; do
  command -v "$c" >/dev/null || { echo "Missing: $c. On a Mac: brew install poppler ffmpeg node uv"; exit 1; }
done
[ -x .venv/bin/python ] || uv venv --quiet --python 3.12 .venv
uv pip install --quiet --python .venv/bin/python --require-hashes -r requirements.txt
npm ci --ignore-scripts --no-audit --no-fund --silent

# The voice: Kokoro-82M (Apache-2.0), a fixed version, checked after download
base=https://huggingface.co/onnx-community/Kokoro-82M-v1.0-ONNX-timestamped/resolve/dd4401a9add81ac692d20e240d22ec9dda82cc29
mkdir -p model
get() { # file, place on the site, checksum
  ok() { echo "$2  model/$1" | shasum -a 256 -c - >/dev/null 2>&1; }
  ok "$1" "$3" && return
  echo "Downloading $1"
  curl -fL --progress-bar -o "model/$1.part" "$base/$2"
  mv "model/$1.part" "model/$1"
  ok "$1" "$3" || { rm -f "model/$1"; echo "$1 did not match its checksum, so it was removed."; exit 1; }
}
get model_fp16.onnx onnx/model_fp16.onnx 220724d5c5e0cc01be30f38faa6cf0c895a7cde6e7773e91db2973c8c7e5123c
get af_heart.bin voices/af_heart.bin d583ccff3cdca2f7fae535cb998ac07e9fcb90f09737b9a41fa2734ec44a8f0b
get tokenizer.json tokenizer.json 77a02c8e164413299b4b4c403b14f8e0e1c1b727db4d46a09d6327b861060a34
echo "Ready. Try: ./focus-reader paper.pdf"
