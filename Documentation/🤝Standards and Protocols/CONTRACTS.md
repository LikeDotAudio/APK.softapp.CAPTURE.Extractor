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

This file wins over an OS display that names the folder (`PODS/POD.THIN/WEB.OsApi/SRC/osapi/apps.py:213-269`, `:293`).

## Launcher contract with the OS
| Item | Value | Kept by |
|---|---|---|
| Display key | `"launcher": "APK:Softapps/CAPTURE/CAPTURE.Extractor"` | `PODS/POD.THIN/OS/*/display.json` |
| Exactly one display names this folder | `./check.sh` exit 0; several or none give 1; no OS tree gives 2 | `check.sh:11-22` |
| Route slug | the display id in lower case with `-` | `PODS/POD.THIN/OS/core/route/route.js:79-85` |

## What the tile opens
The display `Scanalyzer_Extractor` frames `APK:Softapps/SCANALYZER_SUITE/SCANALYZER.Like.audio/Web_Front/dist/index.html?solo=1#/extractor`, topic `APK.audio/Gui/Display/Scanalyzer_Extractor`. The cutting code is the `extractor_engine` crate in CAPTURE.Extractor-Engine.

## Current state of the check

`./check.sh` exits 1 when two displays name this folder. At this audit two did: `PODS/POD.THIN/OS/Capture Extractor/display.json` (id `ScanalyzerExtractor`) and `PODS/POD.THIN/OS/Scanalyzer Extractor/display.json` (id `Scanalyzer_Extractor`). Both frame the same Scanalyzer page. The check holds the rule "exactly one", so the OS tree does not meet it now.

## Audit coverage

Read in full: `README.md`, `check.sh`, `display.json`. `check.sh` was run. Read elsewhere: the two OS displays and the cited lines of `apps.py` and `route.js`. Not read: the licence and the other Documentation pages.
