# w86ag AI Library — Pinterest-Style Media Gallery

A clean, dark masonry grid gallery hosted on GitHub Pages (`w86ag.com`), no server needed.

---

## Folder Structure

```text
w86ag.com/
├── index.html                        ← The gallery page
├── media.json                        ← Auto-generated file list (UTF-8 JSON)
├── generate.bat                      ← Double-click on Windows to update media.json
├── CNAME                             ← Custom domain (w86ag.com)
├── .nojekyll                         ← Faster GitHub Pages deploys
├── .github/workflows/update-media.yml← Auto-updates media.json on push to media/ or podcasts/
├── README.md
├── media/                            ← DROP YOUR IMAGES & VIDEOS HERE
└── podcasts/                         ← DROP YOUR PODCASTS (AUDIO/VIDEO) HERE
```

---

## How To Use (Every Time You Add New Files)

### Option A — Local (Windows)
1. Drop your images and videos into `media/`, and podcast episodes (audio or video) into `podcasts/`.
2. Double-click **`generate.bat`** (UTF-8 safe — handles spaces, curly quotes, `!`, and Unicode filenames).
3. Push your changes to GitHub using GitHub Desktop (or git).

### Option B — Upload directly on GitHub
If you upload files to `media/` or `podcasts/` via the GitHub website, the GitHub Action (`.github/workflows/update-media.yml`) automatically updates `media.json` on `main`.

**Supported formats:**
- Images (`media/`): `jpg`, `jpeg`, `png`, `gif`, `webp`, `avif`, `svg`
- Videos (`media/`): `mp4`, `webm`, `mov`, `ogg`
- Podcasts (`podcasts/`): `mp3`, `wav`, `m4a`, `ogg`, `aac`, `flac`, `opus`, `mp4`, `webm`, `mov`

---

## Features

- Responsive masonry grid: 5 → 4 → 3 → 2 → 1 columns
- Random shuffle on page load + Shuffle button
- Filter tabs: All / Images / Videos / Podcast
- Podcast cards with built-in audio player (shows in both **Podcast** and **All** tabs)
- Video cards show a subtle badge & play icon (works on mobile too)
- Lazy-loaded images and viewport-aware video metadata loading
- Fullscreen lightbox with **Previous / Next** buttons, keyboard arrows (`←` / `→`), `Esc`, and caption counter
- Full keyboard accessibility (`Tab`, `Enter`, `Space`) & reduced-motion support

---

## Performance Tips

- Prefer **WebP** or **JPEG** over large PNG files (can cut image size by 80–90%).
- Keep `.mp4` videos compressed (H.264, 720p/1080p, under ~5 MB each) for fast loading on GitHub Pages.
- Keep filenames clean and avoid special URL characters where possible (though the gallery now URL-encodes filenames safely).

---

## Troubleshooting

| Problem | Solution |
|---|---|
| Page shows "media.json not found" | Run `generate.bat` first |
| Files not showing | Check file extension is supported |
| `generate.bat` shows 0 files | Make sure files are inside the `media/` folder |
| Videos not playing on GitHub Pages | Use H.264 `.mp4` format (best compatibility) |
