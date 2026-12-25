# Principles — CAPTURE.Extractor

← [Wiki home](../README.md)

1. **One source per window.** The OS display describes the Extractor window. This folder does not copy it.
2. **The tile stays where people look.** The folder is kept, and it has its own small `display.json` with a route.
3. **A pointer points by route.** `#/scanalyzer-extractor` is the address form of the display id (`OS.routeSlug`, `PODS/POD.THIN/OS/core/route/route.js:79`).
4. **A silent loss is made loud.** `check.sh` counts the displays that name this folder.

## Where it falls short
Two OS displays name this folder, so `check.sh` fails.
