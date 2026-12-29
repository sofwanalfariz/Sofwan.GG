# Sofwan.gg — Closed-Source Modular Roblox GUI Framework

Repository ini bersifat **Private / Closed-Source** dan mengelola source code modular **Sofwan.gg** beserta build produksi white-label di `dist/Sofwan.gg.lua`.

## Prinsip Privasi & White-Label
- **Zero-Leak UI Policy:** Tidak ada URL repository, website, username, link eksternal, nama UI library pihak ketiga, watermark, detail logika internal, maupun istilah internal (`AGENTS`, `inbox`, `manifest`, `GitHub`, `AI`) pada UI, notifikasi, maupun log Diagnostics.
- **Pemisahan Produksi (`dist/`):** Seluruh dokumen internal (`AGENTS.md`, `inbox/`, `README.md`, `_template_*`, dan komentar planning) dikecualikan dari hasil build `dist/Sofwan.gg.lua`.

## Release Gate & Keamanan
- `.github/workflows/auto-register.yml` memvalidasi semua file `.lua` / `.luau` dengan `luau-compile --binary` setiap ada perubahan di `features/`, `core/`, `main.lua`, `tools/`, atau workflow.
- Jika lolos, CI menulis `build_id` dan `commit` (`github.sha`) ke `manifest.json` lalu membangun `dist/Sofwan.gg.lua`.
- `main.lua` memuat `core/` dan `features/` dari **commit SHA** yang tercatat di `manifest.json`, mendukung retry 3x, menunggu `game.Loaded` untuk autoexec, menampilkan notifikasi jika gagal start, dan melakukan **Hot-Reload** secara atomik (prefetch cache baru dulu, baru `Destroy` instance lama).
- Aktifkan **2FA** pada akun hosting repository untuk melindungi gerbang rilis.
- Untuk rollback, kembalikan field `commit` dan `build_id` di `manifest.json` ke rilis sehat sebelumnya.

## Validasi & Build Produksi Lokal

```bash
# Validasi saja (tanpa menulis output)
python tools/build_dist.py --check --strict-external

# Build manifest.json dan dist/Sofwan.gg.lua
python tools/build_dist.py
```

Jika `luau-compile` terpasang lokal, `build_dist.py` otomatis menjalankannya pada seluruh file `.lua`/`.luau` aktif.

## Menambah Fitur Baru
- Cepat lewat CLI:
  ```bash
  python tools/build_dist.py --new universal nama_fitur
  python tools/build_dist.py --new game 123456789 nama_fitur
  python tools/build_dist.py --new external Admin nama_addon https://...
  ```
- Atau salin manual dari template:
  - **Universal:** `features/universal/_template_universal.lua.example` (`Tab`, `TabIcon`, dan `Type` kontrol bisa otomatis ditebak).
  - **Khusus game:** `features/games/_template_game.lua.example` -> `features/games/<PlaceId>/<nama_fitur>.lua`.
  - **Addon eksternal:** `features/external/_template_external.txt.example` -> dukung header `-- @title:`, `-- @group:`, `-- @placeid:`, `-- @gameid:`. Addon dinamis/non-pinned tetap didukung (otomatis dibungkus dialog konfirmasi *tidak bisa di-unload*, guard klik ganda, dan byte-encoding URL di `dist/`).
- Lihat `AGENTS.md` untuk kontrak lengkap modul, isi `ctx`, `Id`, dan `Requires`.
