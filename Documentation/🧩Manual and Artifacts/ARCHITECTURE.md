# Architecture — CAPTURE.Extractor

← [Wiki home](../README.md)

| Piece | Where |
|---|---|
| This folder's tile | `display.json` here, `route: #/scanalyzer-extractor` |
| The window | `PODS/POD.THIN/OS/Scanalyzer Extractor/display.json`, id `Scanalyzer_Extractor` |
| A second display with the same launcher | `PODS/POD.THIN/OS/Capture Extractor/display.json`, id `ScanalyzerExtractor` |
| What the window frames | `SCANALYZER_SUITE/SCANALYZER.Like.audio/Web_Front/dist/index.html?solo=1#/extractor` |
| Manifest walker | `PODS/POD.THIN/WEB.OsApi/SRC/osapi/apps.py`: a folder manifest wins; `launcher_mirrors()` at `:235` serves folders that have none |
| Check | `check.sh` |
