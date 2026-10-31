# 🔍 Architecture audit — CAPTURE.Extractor (2026-10-30)

Audited against the APK.audio multi-repo architecture standard: coupling, boundaries, duplication, contracts.
← [Audits](INDEX.md) · Improvements: [🛣Roadmap/IMPROVEMENTS.md](../%F0%9F%9B%A3Roadmap/IMPROVEMENTS.md)

## Bounded context
A Softapp launcher place: a folder whose Launch Pad tile is generated from the OS display `PODS/POD.THIN/OS/Scanalyzer Extractor/display.json` (`"launcher": "APK:Softapps/CAPTURE/CAPTURE.Extractor"`). It contains only the README and the wiki: no manifest and no code. 12 tracked files, all Markdown.

**Sampled:** every tracked file, plus the OS display folder it points at.

## Context map
| Talks to | How (topic / endpoint / file / import) | Relationship |
|---|---|---|
| OS display `Scanalyzer_Extractor` (`POD.THIN/OS/Scanalyzer Extractor/display.json`) | that display's `launcher` field names this folder, and `launcher_mirrors()` / `walk_project()` in `WEB.OsApi/SRC/server.py` use it as this folder's manifest | Conformist (single source upstream) |
| `SCANALYZER.Like.audio` Web_Front | the OS window frames `.../Web_Front/dist/index.html?solo=1#/extractor` | none from this repo (OS-owned) |

## Scorecard
| Category | Score (0–3) | Finding |
|---|---|---|
| Coupling & Cohesion | 3 | No code and no file references. The only link points the other way: the OS display names this folder's portal path, matched as a suffix, so the same path works in a checkout and in the image. |
| Boundary Integrity | 3 | Nothing external is called. |
| Duplication Control | 3 | The old `display.json` copy that drifted from the OS display was removed (LOOSE-softapps-12-softapp-folders, commit `da41b84`), leaving one source. |
| Testing & Contracts | 3 | `./check.sh` asserts one OS display still names this folder as its `launcher`. |
| Change management | 3 | README "Change it" says where to edit, how to regenerate, and what moving the folder implies. The history of the removed copy is recorded with its commit. |
Score key: 3 meets the standard · 2 minor gaps · 1 significant gaps · 0 absent / violated.

## Findings
1. **Good: single source of truth.** `README.md` explains that the tile is generated from the OS display, and that the local `display.json` was deleted because the two drifted. This is exactly the duplication the standard targets, already fixed.
2. **Good: a stable identifier rather than a location.** ARCHITECTURE.md: "The match is on the portal path as a suffix of the walked path", so `APK:Softapps/CAPTURE/CAPTURE.Extractor` resolves both in a checkout and in the image.
Delivered: the reverse-dependency check (`./check.sh`) — see [🌍Publishing/DELIVERY.md](../%F0%9F%8C%8DPublishing/DELIVERY.md).
