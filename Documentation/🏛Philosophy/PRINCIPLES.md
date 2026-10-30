# Principles — CAPTURE.Extractor

A launcher manifest; the Extractor is a tab of Scanalyzer (`SCANALYZER_SUITE/SCANALYZER.Like.audio/Web_Front/`). Ecosystem rules live in the APK.audio root's `Documentation/🏛Philosophy/` (Soft Apps laws in `Soft Apps/`).

| Principle | Kept by |
|---|---|
| **A folder declares itself; it does not duplicate the app.** Putting the Extractor on the launcher grid is this one `display.json`; no UI copy lives here. | `display.json` (`app`) |
| **One bundle, one door per job (Law 4).** The Extractor is Scanalyzer's bundle entered by deep link `?solo=1#/extractor`, not a second build. | `Web_Front/src/App.tsx:33` (`TAB_IDS`), `Web_Front/src/soloWindow.ts` |
| **One cutting engine.** Web (WASM in a worker) and desktop (Tauri) cut with the same Rust crate, `CAPTURE.Extractor-Engine`. | `Web_Front/wasm_extractor/Cargo.toml`, `Web_Front/src-tauri/Cargo.toml`, `Web_Front/src/extractorEngine.ts` |

## Where it falls short
- `arraysIn`, `dataOut` and `dataChannels` in `display.json` are descriptive only: no code reads them, and nothing publishes or subscribes `apkos/scanalyzer/handoff` or the declared topic `APK.audio/Gui/Display/Scanalyzer_Extractor`.
- The `app` URL needs Scanalyzer's `Web_Front/dist/`, which is a build (gitignored): on a node it exists only if it was built before the image was.
