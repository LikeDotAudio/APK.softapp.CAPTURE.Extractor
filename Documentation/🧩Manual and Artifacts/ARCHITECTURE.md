# Architecture — CAPTURE.Extractor

## Use
Open **Extractor** (✂️, Scanalyzer `4 · Produce`) from the launcher. It opens `APK:Softapps/SCANALYZER_SUITE/SCANALYZER.Like.audio/Web_Front/dist/index.html?solo=1#/extractor`: Scanalyzer in single-tab mode on its Extractor tab. Load a sample, adjust the detected regions, download each region as `.wav` plus `<name>.regions.json` / `<name>.regions.csv`.

## How it works (all in Scanalyzer)
| Piece | Where |
|---|---|
| Tab routing and solo mode | `Web_Front/src/App.tsx` (`TAB_IDS`, `activeTab === 'extractor'`), `Web_Front/src/soloWindow.ts` |
| UI | `Web_Front/src/components/ExtractorTab/` (`ExtractorTab.tsx`, `WavePlayer.tsx`, `regionRescan.ts`, …) |
| Cutting DSP | crate `CAPTURE.Extractor-Engine`, compiled to WASM as `Web_Front/wasm_extractor`, run in a Web Worker (`extractorWorker.ts`, `extractorEngine.ts`); the Tauri build links it natively |

## Files here
`display.json` (the manifest) and this wiki. Nothing else.
