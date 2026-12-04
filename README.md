# English Bee — Starter Application

A lightweight, responsive study app for National University Bangladesh English Literature Honours Second Year (Session 2024–25).

## Run on Windows
1. Extract the ZIP.
2. Open Command Prompt inside the `EnglishBeeBuild` folder.
3. Run: `py -m http.server 8765` (or `python -m http.server 8000`).
4. Open `http://127.0.0.1:8765` in Chrome or Edge.

Do not open `index.html` by double-clicking: the app loads JSON data and needs a local web server.

## Features in this first build
- Four core courses and syllabus-aligned lesson outlines.
- Poet-centred Romantic Poetry profiles for Blake, Wordsworth, Coleridge, Byron, Shelley and Keats.
- Poet portraits, literary symbols, icons and responsive bookshelf interface.
- Search, bookmarks, personal notes and dark reading mode.
- IndexedDB persistence with a localStorage fallback.
- PWA manifest and basic offline caching for the app shell and same-origin files.

## Portrait images
Portraits currently load from Wikimedia Commons Special:FilePath pages. Internet is required the first time the images load. The profile pages display attribution. For a fully self-contained offline version, download the credited public-domain portraits into `assets/poets/` and change the portrait fields in `data/poets.json` to local file paths.

## Content status — read this
This is a functional starter app, not yet a complete examiner-ready study guide. It includes the full course outlines, six initial Romantic poet profiles and sample lesson content for Drama, History and Postcolonial Literature. The remaining course material needs to be expanded into medium-long explanations, Bengali vocabulary and developed exam answers, with every prescribed text checked against the official syllabus and primary texts. The plot of “Didima’s Necklace” has deliberately not been invented.

## Offline and installation
Service Worker registration works on HTTPS or localhost. To install on Android or Windows, deploy to a static HTTPS host (for example GitHub Pages), open in Chrome/Edge, and choose Install app / Add to Home Screen. The current Service Worker caches same-origin app files. External portrait images and Google Fonts may not be available offline until fetched; replace external portraits/fonts with local assets for a completely self-contained offline build.


## Phase 5 — Postcolonial Literature
The complete six-unit Postcolonial Literature course (8221157) is now included, with 48 explanatory sections, developed examination questions and answers, and Bengali vocabulary support. See `POSTCOLONIAL-LITERATURE-PHASE-5.md` for the standalone course book.

## Phone access over your home Wi-Fi
Run `START-ENGLISH-BEE.bat` on the PC. Keep the server window open, find the PC's IPv4 address with `ipconfig`, then open `http://PC-IP:8765/` on a phone connected to the same Wi-Fi. If necessary, allow inbound TCP port 8765 on the Windows Private network profile. This is LAN testing, not secure public hosting. Android Service Worker/PWA installation over a plain local-IP HTTP address is not supported; HTTPS hosting is required for installable offline use.
