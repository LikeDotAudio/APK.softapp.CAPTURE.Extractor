# Extractor (`CAPTURE.Extractor`)

> **Type**: `web` Softapp Launcher Manifest Entry  
> **Target App Route**: `APK:Softapps/SCANALYZER.Like.audio/Web_Front/dist/index.html?solo=1#/extractor`

---

## 📌 Architectural Purpose & Role

This directory serves as a **Softapp Launcher & Manifest Declaration** for the APK.audio WebPortal launcher.

### Why this directory contains no standalone executable source code:
- **UI & Frontend Implementation**: Built directly within the consolidated Single-Page Application (SPA) frontend in [`Scanalyzer.Like.audio`](../SCANALYZER.Like.audio/Web_Front) and loaded via deep-link routes (e.g. `APK:Softapps/SCANALYZER.Like.audio/Web_Front/dist/index.html?solo=1#/extractor`).
- **Backend / DSP Engine**: Feature extraction and data processing are handled by high-performance Rust WASM engines in `oaRustCore` or centralized Python MQTT storage services.
- **Manifest Definition**: This folder registers `Extractor` on the WebPortal launch grid via `display.json`.

---

## ⚙️ Manifest Metadata

- **Description**: EXECUTION: DEVICE UNDER TEST — Audio region extraction tool. Cuts transients, loops, or user-selected regions from sample files and writes them out.
- **Arrays In**: `['region_crop_bounds', 'source_audio_buffer']`
- **Data Out**: `['extracted_sample_files']`
- **Data Channels**: `['APK.audio/Gui/Display/Scanalyzer_Extractor', 'apkos/scanalyzer/handoff']`
