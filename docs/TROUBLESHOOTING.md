# Sofwan.GG 2.0 — Troubleshooting Guide

---

## 1. Plugin Appears in `Quarantined` Instead of Loading

Open **Diagnostics → Errors / Feed** or check the GitHub Actions log for the exact reason:

- **Luau syntax error:** Run `luau-compile --binary features/<path>.lua` locally or inspect the CI error line number.
- **Duplicate plugin ID:** Two files share the same folder and base filename (e.g., `foo.lua` and `foo.txt` in `features/universal/`). Rename one of them.
- **Missing dependency:** Check `@dependencies:` / `Dependencies = { ... }`. Core providers are prefixed with `Core.` (e.g., `Core.UI`, `Core.Config`); plugin IDs use dot-separated paths (e.g., `universal.movement_hub`).
- **Circular dependency:** Two or more plugins depend on each other (`A -> B -> A`). Remove the cycle.
- **SHA-256 integrity mismatch:** A downloaded file did not match the SHA-256 recorded in `registry/manifest.json`. Click **Settings → Clear Cache**, then **Settings → Reload / Update**.
- **Disallowed URL scheme:** External URLs must use `https://` or `http://` without spaces or control characters.

---

## 2. Newly Uploaded File Says "Unvalidated (confirm to run)"

This is intentional security behavior:
- **Live Discovery** detects your newly uploaded file immediately without waiting for GitHub Actions, marking it `unvalidated` so unverified code is never auto-executed.
- Within ~15–20 seconds after pushing to `main`, GitHub Actions (`Auto Register & Build Distribution`) validates the file with `luau-compile`, computes its SHA-256, and publishes it to `registry/manifest.json`. Click **Settings → Reload / Update** to load the validated version.

---

## 3. Game-Specific Plugin Does Not Show Up

1. In-game, open **Settings → Runtime → Copy PlaceId / GameId**.
2. Verify your plugin is placed inside `features/games/<PlaceId>/...` OR includes `-- @placeid: <PlaceId>` / `-- @gameid: <GameId>`.
3. Check the **Catalog** tab with **Compatible Only** toggled OFF to see whether the plugin is registered, disabled, or quarantined.

---

## 4. Executor Compatibility / Network Errors

- Sofwan.GG automatically detects and falls back across `game:HttpGet`, `game:HttpGetAsync`, `request`, `http_request`, `syn.request`, and `fluxus.request`.
- If GitHub API rate-limits live discovery (`HTTP 403`), Sofwan.GG silently falls back to `registry/manifest.json` (served from unlimited GitHub Raw CDN) and local cache (`SofwanGG/cache/`).
- If completely offline, `main.lua` falls back to cached registry/plugins or local `dist/Sofwan.gg.lua` in your executor workspace.
- If your executor lacks filesystem APIs (`writefile`/`readfile`), both **Config** and **Cache** automatically operate in-memory without crashing.

---

## 5. Update Broke Something? Use Rollback

1. Open **Settings → System → Rollback** to immediately restore the previous known-good runtime snapshot.
2. If you need to clear corrupted local files, click **Settings → System → Clear Cache** and then **Reload / Update**.
3. If debugging with a developer, open **Diagnostics → Salin Laporan** to copy the sanitized report (`Build`, `Executor`, `PlaceId`, `GameId`, `Last Error`, and recent logs).

---

## 6. Local CI Validation Command Fails with `luau-compile` Missing

`--require-luau` intentionally fails rather than pretending a syntax check passed when `luau-compile` is unavailable:
- Download `luau-windows.zip` (or `luau-ubuntu.zip`) from `https://github.com/luau-lang/luau/releases/tag/0.751` and add it to `PATH`.
- Or run without `--require-luau` locally for lexical-only inspection (`python tools/builder.py --check`).
