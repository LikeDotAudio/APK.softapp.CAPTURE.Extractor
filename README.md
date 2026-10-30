# Extractor (`CAPTURE.Extractor`)

> ✂️ **Extractor** — a launcher entry. This folder holds only `display.json`; the Extractor itself is a tab of Scanalyzer.Like.audio.

---

## 🧩 Architectural Role
* **Family**: CAPTURE (Scanalyzer)
* **Category**: Softapp launcher manifest (`kind: web`)
* **Pipeline Stage**: Scanalyzer `4 · Produce`, stage `10` (from `display.json`)
* **Web Portal Entry**: `APK:Softapps/SCANALYZER_SUITE/SCANALYZER.Like.audio/Web_Front/dist/index.html?solo=1#/extractor`
* **Remote Repository**: https://github.com/LikeDotAudio/APK.softapp.CAPTURE.Extractor

---

## 📌 What opens

The `app` URL opens Scanalyzer's built front end on its `extractor` tab (`Web_Front/src/App.tsx`, `TAB_IDS`); `?solo=1` is Scanalyzer's single-tab window mode (`Web_Front/src/soloWindow.ts`).

What the tab does, in the Scanalyzer code:
- **UI**: `Web_Front/src/components/ExtractorTab/` — detects regions in a loaded sample, lets you adjust the cuts, and downloads each region as a `.wav`, plus `<name>.regions.json` / `<name>.regions.csv`.
- **Cutting DSP**: the Rust crate `CAPTURE.Extractor-Engine` (`APK:Softapps/CAPTURE/CAPTURE.Extractor-Engine`), compiled to WebAssembly as `Web_Front/wasm_extractor` and run in a Web Worker (`Web_Front/src/extractorWorker.ts`, `extractorEngine.ts`); the Tauri desktop build links the same crate natively (`Web_Front/src-tauri/Cargo.toml`).

---

## ⚙️ Manifest metadata (`display.json`)

- **Description**: EXECUTION: DEVICE UNDER TEST — audio region extraction tool. Cuts transients, loops, or user-selected regions from sample files and writes them out.
- **Topic**: `APK.audio/Gui/Display/Scanalyzer_Extractor`
- **`arraysIn`** `region_crop_bounds`, `source_audio_buffer`; **`dataOut`** `extracted_sample_files`; **`dataChannels`** `APK.audio/Gui/Display/Scanalyzer_Extractor`, `apkos/scanalyzer/handoff`.

These last three keys are descriptive only: no code in the repository reads `arraysIn`, `dataOut` or `dataChannels`, and nothing publishes or subscribes `apkos/scanalyzer/handoff`.

---

## 🧭 Philosophy
1. **A folder declares itself; it does not duplicate the app.** Adding the Extractor to the launcher grid is this one `display.json` — no copy of the UI lives here (`display.json` `app`).
2. **One bundle, one door per job.** The Extractor is not a second build: it is Scanalyzer's bundle entered through its own deep link `?solo=1#/extractor`, the doctrine's Law 4 (`Web_Front/src/soloWindow.ts`).
3. **One cutting engine.** Web and desktop cut with the same Rust crate, so there is no TypeScript/Rust mirror to drift (`CAPTURE.Extractor-Engine/src/lib.rs` header, `Web_Front/src/extractorEngine.ts` header).

## 📚 Documentation
The wiki — principles, architecture, delivery — starts at [Documentation/README.md](Documentation/README.md).

<!-- wiki:smoke -->
**Smoke test** — ✅ PASS 1/1 since 2026-10-30 12:51 EDT — [results](Documentation/%F0%9F%A7%A9Manual%20and%20Artifacts/SMOKE.md)
<!-- /wiki:smoke -->
