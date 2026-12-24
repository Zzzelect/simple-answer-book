# Simple Answer Book

[简体中文](README.md) | **English**

A minimal desktop widget. Think of a question, press once, get an answer.

![Screenshot](screenshot.en.png)

- **Yes / No**: the pages flip and stop on Yes or No, with even odds
- **Fortune**: 60 sticks. You see the number and level first, then a reading of a few words
- Switches between Chinese and English, and follows the system dark mode
- Works offline, with no account and no data uploaded

## On a computer (Windows)

Download the repository (Code → Download ZIP), unzip it and double-click `open-widget.bat`. It opens a small window in Edge that stays above the others. Click the pin in the top right corner to turn that off or on.

`widget.ps1` does the pinning. It watches this one window in the background and exits when you close it.

You can also open `index.html` directly in Chrome or Edge (116 or later). There the pin opens a separate floating window, and the original window has to stay open, so just minimize it.

| Key | Action |
|---|---|
| Space / Enter | Get an answer |
| 1 / 2 | Switch between Yes / No and Fortune |
| L | Switch language |
| Esc | Close the history |

## On a phone (iPhone)

The `phone/` folder holds the phone version, with book and fortune stick animations. It is in Chinese only for now. Turn on GitHub Pages first (Settings → Pages → set Branch to `main`), then open this address in Safari:

`https://<username>.github.io/simple-answer-book/phone/`

Tap Share → Add to Home Screen and open it once while online. After that it works offline.

## Changing the content

The fortune readings are in `LOTS` in `index.html`, with Chinese and English side by side. After a change, raise the version number in `sw.js` so that installed copies update.

Results are random and just for fun.

The phone version embeds some glyphs from Noto Serif SC (SIL Open Font License 1.1).
