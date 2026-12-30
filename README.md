# focus reader

Drop in a PDF. Get one page that reads it to you, one part at a time.

It is for people who find long papers hard to focus on.

- You see the **real page**, with its charts and tables. One part is lit and the rest is dim.
- A natural voice reads it, and each word lights up as it is said.
- Each part can have a note in simple words under it.
- **Speed** goes from 1× to 3×. It remembers your place.
- **Copy text** copies the part you are reading.
- The voice is made on your computer. The result is one HTML file that works offline.

## Set up (once)

You need a Mac or Linux with `poppler`, `ffmpeg`, `node` and `uv`. On a Mac:

```sh
brew install poppler ffmpeg node uv
```

Then get this folder and run its setup. It downloads the voice (about 160 MB) and everything else it needs into this folder.

```sh
git clone https://github.com/harrodyuan/focus-reader
cd focus-reader
./setup.sh
```

## Use it with Claude

Add it to Claude Code once:

```sh
claude mcp add --scope user focus-reader -- "$PWD/focus-reader" mcp
```

Then just say:

> Make a focus reader for ~/Downloads/paper.pdf

Claude splits the paper into parts, writes a simple note for each one, and makes the page. This way, Claude reads the text of the PDF to write the notes. The voice is always made on your computer. For a paper that must stay on your computer, use it without Claude, as below.

## Use it without Claude

```sh
./focus-reader paper.pdf
```

This makes `paper - focus reader.html` next to the PDF, without the simple notes. To add your own notes:

```sh
./focus-reader parts paper.pdf                  # list the parts
./focus-reader paper.pdf --notes notes.json     # a JSON list with one note per part
```

## Keys

| Key | What it does |
| --- | --- |
| Space | read or pause |
| ← → | back or next |
| F | faster |
| C | copy the text of this part |

You can also click any part of the page to jump to it.

## Good to know

- A 10-page paper takes a few minutes. Finished sound is kept in the `.sound` folder for 30 days, so a second run is quick.
- The page holds pictures of the whole paper and its sound. Share it only if you may share the paper.
- Scanned PDFs need OCR first, for example with `ocrmypdf`.
- It reads English. Formulas are shown but not read aloud.
- Splitting is done by rules. Most papers work well, but an unusual layout can split in odd places.

## What it uses

- [Kokoro-82M](https://huggingface.co/hexgrad/Kokoro-82M), an open voice model (Apache-2.0), in [this ONNX version](https://huggingface.co/onnx-community/Kokoro-82M-v1.0-ONNX-timestamped)
- [phonemizer](https://www.npmjs.com/package/phonemizer) (Apache-2.0), [ONNX Runtime](https://onnxruntime.ai), [Poppler](https://poppler.freedesktop.org) and [FFmpeg](https://ffmpeg.org)
