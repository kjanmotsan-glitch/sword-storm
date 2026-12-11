# Sword Storm · 10,000 blades

Control **10,000 flying swords** with your hands (or mouse/keyboard).

## Live demo

Enable **GitHub Pages** (Settings → Pages → Deploy from branch `main` / root), then open:

**https://kjanmotsan-glitch.github.io/sword-storm/**

> Camera + MediaPipe need **https://** or **localhost** — not `file://`.

## Controls

| Input | Effect |
|-------|--------|
| Fist / Space | Unleash the storm |
| Open hand, point, pinch, L-shape… | Modes (see on-screen legend) |
| Two hands heart / **H** / **R** | Portrait of You + roses |
| **F** | Fullscreen |

## Tech

- Three.js instanced swords + cinematic bloom composite
- MediaPipe Hands with **One Euro** smoothing + confidence blending
- Procedural Web Audio, haptics, FOV kick
- Gesture hysteresis / time-based debouncer (patterns adapted from MIT open-source hand demos — see `ATTRIBUTION.md`)

## Local

```bash
npx serve .
# open http://localhost:3000
```

## License

Demo code in this repo is provided as-is for personal / educational use.
Third-party ideas retain MIT notices in `ATTRIBUTION.md`.
