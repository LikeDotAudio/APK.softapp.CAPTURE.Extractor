# Delivery — CAPTURE.Extractor

## Build and test
Nothing to build here: `display.json` and docs. `.apk.scripts/smoke.py` (root) checks HEAD is on origin — see [SMOKE.md](../%F0%9F%A7%A9Manual%20and%20Artifacts/SMOKE.md). No CI in this repo.

## Where it lands
- **apk.audio** — on a push to the APK.audio root's `main`, `.github/workflows/ci.yml` builds Scanalyzer's `Web_Front` (`wasm-pack build wasm_analyzer`, `wasm-pack build wasm_extractor`, `npm ci`, `npx vite build --base ./`) and uploads the tree with `PODS/POD.THIN/WEB.Frontend-Assets/.apk.scripts/deploy.py`. The screen is then `https://apk.audio/APK:Softapps/SCANALYZER_SUITE/SCANALYZER.Like.audio/Web_Front/dist/index.html?solo=1#/extractor`. This repo reaches that run only through a submodule bump (`.apk.scripts/deploy_all.py`).
- **A node** — the manifest is copied with the Softapps tree into WEB.Frontend-Assets (`/srv/www/Softapps`) and Storage-Portal (`DATABASE.server.SQL`, `:8080`). Scanalyzer's `dist/` is there only if `npm run build` ran locally before the image build. After an edit: `up-stack.sh WEB.Frontend-Assets` and `up-stack.sh DATABASE.server.SQL`.

## Not automated
The root submodule bump; the local Scanalyzer build before node images; any check that `#/extractor` opens the Extractor tab.

Repository: `https://github.com/LikeDotAudio/APK.softapp.CAPTURE.Extractor`
