# ✂️ Extractor (`CAPTURE.Extractor`)

📖 **Read more:** [Manual](Documentation/%F0%9F%A7%A9Manual%20and%20Artifacts/MANUAL.md) · [Contracts](Documentation/%F0%9F%A4%9DStandards%20and%20Protocols/CONTRACTS.md) · [Character](Documentation/%F0%9F%8F%9BPhilosophy/CHARACTER.md) · [Development ideas](Documentation/%F0%9F%92%A1Notes%20and%20Ideas/DEVELOPMENT-IDEAS.md)

> **Type**: Softapp launcher place: a small `display.json`, a check and this wiki. No program.
> **The window**: OS display `Scanalyzer_Extractor` — [`PODS/POD.THIN/OS/Scanalyzer Extractor/display.json`](../../../OS/Scanalyzer%20Extractor/display.json)

`display.json` in this folder gives the Launch Pad tile, with `"route": "#/scanalyzer-extractor"`. Opening it opens the OS window, which frames `APK:Softapps/SCANALYZER_SUITE/SCANALYZER.Like.audio/Web_Front/dist/index.html?solo=1#/extractor`. The folder's own manifest wins over the OS display that names the folder (`PODS/POD.THIN/WEB.OsApi/SRC/osapi/apps.py`).

## Change it
Edit `display.json` here for the tile, or the OS display for the window.

**Remote repository**: `https://github.com/LikeDotAudio/APK.softapp.CAPTURE.Extractor.git` — a submodule of the monorepo.

**Check:** `./check.sh` requires exactly one OS display to name this folder as its `launcher`. On 2026-12-24 two do, so it fails.

<!-- wiki:smoke -->
**Smoke test** — ✅ PASS 3/3 since 2026-11-12 00:15 EST — [results](Documentation/%F0%9F%A7%A9Manual%20and%20Artifacts/SMOKE.md)
<!-- /wiki:smoke -->

## 📚 Wiki
Principles, architecture and delivery: [Documentation/README.md](Documentation/README.md).
