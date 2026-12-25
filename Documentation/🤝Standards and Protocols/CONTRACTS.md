# Contracts — CAPTURE.Extractor

← [Wiki home](../README.md)

## Manifest (`display.json`)
| Key | Value |
|---|---|
| `id` | `SCANALIZER_Extractor_Extractor` |
| `name` | `Extractor (opens Scanalyzer)` |
| `group` / `subGroup` / `stage` | `Ingest & Capture` / `Capture Tools` / `10` |
| `route` | `#/scanalyzer-extractor` |
| `class` / `autostart` | `execution` / `false` |

This file wins over an OS display that names the folder (`PODS/POD.THIN/WEB.OsApi/SRC/osapi/apps.py:219-235`, `:293`).

## Launcher contract with the OS
| Item | Value | Kept by |
|---|---|---|
| Display key | `"launcher": "APK:Softapps/CAPTURE/CAPTURE.Extractor"` | `PODS/POD.THIN/OS/*/display.json` |
| Exactly one display names this folder | `./check.sh` exit 0; several or none give 1; no OS tree gives 2 | `check.sh:51-62` |
| Route slug | the display id in lower case with `-` | `PODS/POD.THIN/OS/core/route/route.js:79-85` |

## What the tile opens
The display `Scanalyzer_Extractor` frames `APK:Softapps/SCANALYZER_SUITE/SCANALYZER.Like.audio/Web_Front/dist/index.html?solo=1#/extractor`, topic `APK.audio/Gui/Display/Scanalyzer_Extractor`. The cutting code is the `extractor_engine` crate in CAPTURE.Extractor-Engine.
