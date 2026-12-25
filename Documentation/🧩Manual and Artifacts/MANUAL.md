# Manual — CAPTURE.Extractor

← [Wiki home](../README.md)

## Purpose
The Extractor tile opens the Scanalyzer Extractor screen. There you cut regions out of one sound file and save them.

## Before you start
1. Open the APK.audio portal.
2. Have the sound file on your computer.

## Start
1. Open the Launch Pad.
2. Select **Extractor (opens Scanalyzer)**.

## Operate
1. Select a file, or drop it on the screen.
2. Wait for the regions.
3. Correct the regions. Select **Add region** for a new one.
4. Select **Examine all** if you want an analysis of each region.
5. Select **JSON** or **CSV** to save the list of regions.
6. Select **Slices** to save each region as a `.wav` file with fades.
7. Select **Save regions** to keep the regions on the record.

## The screen
![Extractor screen before a file is loaded](../%F0%9F%93%B8Shots/extractor.png)

*The Extractor screen, from the built Scanalyzer web app, before a file is loaded.*

## Troubleshooting
| Problem | Cause | Action |
|---|---|---|
| The tile opens nothing | The portal cannot find the Scanalyzer window. | Check that the web app is built. |
| No regions appear | The file is very quiet, or it has no clear events. | Change the gate values on the screen. |
| `./check.sh` fails | Two OS displays name this folder. | Keep one `launcher` entry. |

## Check the pointer
1. Run `./check.sh` in this folder.
2. Read the result.

NOTE: On 2026-12-24 the check fails. The displays `Capture Extractor` and `Scanalyzer Extractor` both name this folder.

## Limits
- This repository holds no program.
- The screen, the cutting code and the tests are in other repositories.
