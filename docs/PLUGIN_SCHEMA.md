# Sofwan.GG 2.0 — Plugin & Registry Schema Reference

Schema version: **`2.0.0`**  
Machine-readable schemas:
- [`schemas/plugin.schema.json`](../schemas/plugin.schema.json)
- [`schemas/registry.schema.json`](../schemas/registry.schema.json)

---

## 1. SUPF Metadata Tags

Supported inside a leading `--[[ ... ]]` block comment OR leading `-- @tag:`, `# @tag:`, `// @tag:` lines:

| Tag | Required | Format / Example | Notes |
| --- | --- | --- | --- |
| `@name` / `@title` | No (inferred from filename) | `My Auto Farm` | Display name |
| `@version` | No (default `1.0.0`) | Semver `1.0.0` or `1.0.0-beta.1` | Validated by `SEMVER_RE` |
| `@category` | No (auto-inferred) | One of the 10 canonical categories below | Normalized from aliases |
| `@game` | No | `Blox Fruits` | Mapped from known PlaceId only when explicit ID exists |
| `@placeid` / `@placeids` | No | `2753915549,4442272183` | Comma-separated integers |
| `@gameid` / `@gameids` | No | `994732206` | Comma-separated integers |
| `@author` | No (default `Sofwan.GG`) | `Developer` | Displayed in Catalog |
| `@description` / `@desc` | No | `Automatic farming module` | Short summary |
| `@type` | No (auto-classified) | `module`, `universal`, `game`, `raw_lua`, `external_url`, `loadstring`, `external_text`, `quick_list` | Explicit override |
| `@entry` | No (default `true`) | `true` / `false` | Entry point marker |
| `@dependencies` | No | `Core.UI, Core.Config>=2.0.0` | Comma-separated specs |
| `@permissions` | No | `http, metahook, filesystem, clipboard, external_exec` | Declared capabilities |
| `@group` / `@section` | No | `Admin` | UI Section name |
| `@tab` | No | `Movement` | UI Tab override |
| `@icon` | No | `zap` | Lucide icon name |
| `@order` | No (default `50`) | Integer (`10`) | Sort order |
| `@enabled` | No (default `true`) | `true` / `false` | Default activation state |
| `@tags` | No | `farm, quest` | Catalog search keywords |

### Canonical Categories (10)
`Admin`, `Farming`, `Combat`, `Utility`, `Movement`, `Teleport`, `Interface`, `Performance`, `Universal`, `Other`.

---

## 2. Generated Registry Files (`registry/`)

All files are generated deterministically by `tools/builder.py` (and GitHub Actions `auto-register.yml`):

| File | Purpose |
| --- | --- |
| `registry/manifest.json` | Primary v2.0.0 index: `core` (with SHA-256 & scope `core`/`ui`), `plugins`, `quarantined`, backward-compatible `universal`/`games`/`external` buckets, `blobs`. Synced to root `manifest.json`. |
| `registry/catalog.json` | Marketplace-ready catalog items with `tags`, `author`, `compatibility`, `confidence`, `evidence`, `suspiciousPatterns`, `uiSchema`, `sha256`. |
| `registry/categories.json` | Plugin counts and sorted IDs grouped by the 10 canonical categories. |
| `registry/games.json` | `universalPlugins`, `placeIds`, and `gameIds` lookup maps. |
| `registry/dependencies.json` | Core providers, per-plugin dependency lists, resolved topological load order, and any detected cycles/errors. |
| `registry/changelog.json` | Incremental build history tracking `added`, `modified`, `deleted`, `renamed`, and `quarantined` plugins (capped at 100 entries). |

---

## 3. Plugin Record Fields (`schemas/plugin.schema.json`)

Every validated plugin record contains:
`id`, `name`, `description`, `category`, `version`, `author`, `source`, `path`, `sourceBucket`, `type`, `game`, `placeIds`, `gameIds`, `dependencies`, `permissions`, `entry`, `sha256`, `blobSha`, `enabled`, `pinned`, `validationStatus` (`published` | `validated` | `unvalidated` | `quarantined`), `validationErrors`, `confidence`, `evidence`, `suspiciousPatterns`, `tags`, `tab`, `section`, `icon`, `order`, `uiSchema`, `updatedAt`.

> **Security Note:** Passing static analysis (`validationStatus: "published"`) verifies syntax, schema, hash integrity, and metadata structure — it is **never** proof that a third-party external script is safe. All external and unvalidated plugins require explicit user confirmation before execution.
