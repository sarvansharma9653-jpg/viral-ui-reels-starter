# Viral UI Reels Starter (Free Local $0/mo Workflow + FFmpeg 48kHz Fix)

<a href="https://fazier.com" target="_blank"><img src="https://fazier.com/api/v1//public/badges/launch_badges.svg?badge_type=featured&theme=light" width="250" alt="Fazier badge" /></a>

- **Live Landing Page:** https://sarvansharma9653-jpg.github.io/viral-ui-reels-starter/

A free open-source starter sample for builders and creators automating **9:16 animated UI Reels & YouTube Shorts** locally with **Remotion + Edge-TTS + FFmpeg** ($0/month software fees).

> **Want the complete plug-and-play UI Video Agent + 50 UGC Ad Prompts?**
> Grab [**UI Video Agent + 50 UGC Ad Prompts**](https://sarvan20.gumroad.com/l/viral-ui-reels-studio) (`$12` one-time): includes the full **UI Video Agent Setup Guide**, standalone `EditorialUIReel.jsx` React/Remotion component, automated `render.mjs` word-boundary engine, **50 ready-made UGC ad prompts (JSON + Text)**, **30 viral 4-beat hooks**, **8 verified CC0 1.0 UI sound effects**, and **3 Free Bonus Digital Bundles**.
>
> **3 Free Bonus Bundles ($0+):** [2026–2027 Planner Bundle](https://sarvan20.gumroad.com/l/gyluy) · [Premium All-in-One Bundle](https://sarvan20.gumroad.com/l/kpbmp) · [6000+ Kids Worksheets](https://sarvan20.gumroad.com/l/ljaark)

---

## Why Use This Local Stack?

| SaaS Stack (~$79/mo) | Local Open Stack ($0/mo) |
|---|---|
| Paid AI Voiceover Subscription | Microsoft Edge Neural TTS (`msedge-tts`) + `WordBoundary` sync |
| Paid Auto-Caption Apps | Exact `100ns` word timestamps -> Yellow Pill Karaoke + `.srt` |
| Cloud Video Rendering Credits | Remotion H.264 local render + Ephemeral Port binding |
| Tinny / Unbalanced Audio | FFmpeg broadcast `-16 LUFS` mastering locked at `48 kHz` |

---

## Included Open-Source Fixes

### 1. Fixing Robotic AAC Ringing (`loudnorm` 96kHz Gotcha)
FFmpeg's `loudnorm` filter internally upsamples to 192kHz / 96kHz during processing. Without appending `aresample=48000` and `-ar 48000`, AAC encoders export a 96 kHz stream that sounds harsh on phone speakers.

See [`ffmpeg-fix/master-48khz.sh`](./ffmpeg-fix/master-48khz.sh):

```bash
ffmpeg -y -i input.mp4 -c:v copy \
  -af "loudnorm=I=-16:TP=-4.5:LRA=11,aresample=48000" \
  -ar 48000 -c:a aac -b:a 192k output_mastered.mp4
```

### 2. Broadcast Vocal Warmth Chain (Without Metallic Resonance)
```bash
ffmpeg -y -i speech_raw.mp3 \
  -af "highpass=f=80,equalizer=f=180:width_type=o:width=1.2:g=1.6,acompressor=threshold=-18dB:ratio=2.2:attack=15:release=120,aresample=48000" \
  -ar 48000 -ac 2 -b:a 192k speech_clean.mp3
```

### 3. Avoiding Remotion `localhost:3000` Port Collisions
If you already have a server running on port `3000`, `selectComposition()` / `renderMedia()` can connect to the wrong page unless you pass a free ephemeral port:

```js
import net from 'net';

function getFreePort() {
  return new Promise((resolve, reject) => {
    const srv = net.createServer();
    srv.listen(0, '127.0.0.1', () => {
      const { port } = srv.address();
      srv.close(() => resolve(port));
    });
    srv.on('error', reject);
  });
}
```

### 4. Sample 4-Beat Reel Preset
Check [`sample-preset.json`](./sample-preset.json) for the 4-beat Hook → UI Workflow → Value Anchor → CTA JSON format.

---

## Full Kit & 3 Free Bonus Bundles ($12 One-Time)

- **UI Video Agent + 50 UGC Ad Prompts (`$12`):** https://sarvan20.gumroad.com/l/viral-ui-reels-studio
- **Free Bonus #1 — 2026–2027 Life & Business Planner (PLR + MRR):** https://sarvan20.gumroad.com/l/gyluy
- **Free Bonus #2 — Premium All-in-One Bundle:** https://sarvan20.gumroad.com/l/kpbmp
- **Free Bonus #3 — Mega Kids Learning Bundle (6000+ Worksheets):** https://sarvan20.gumroad.com/l/ljaark
