# Sofwan.gg — Modular Plug-and-Play Roblox GUI Framework

**Sofwan.gg** adalah framework GUI Roblox berbasis Luau dengan desain **iOS Glassmorphism** (menggunakan [Footagesus/WindUI](https://github.com/Footagesus/WindUI) + tema kustom `SofwanGlass`, transparansi acrylic, serta kontrol topbar gaya Mac), dilengkapi sistem:

- **Auto-Discovery (`manifest.json` + GitHub Actions)** — Tambah file ke `features/`, push ke GitHub, dan fitur otomatis terdaftar tanpa menyentuh `main.lua`.
- **Smart Content Sniffer** — Mendukung modul tabel standar, fungsi tunggal (`Smart Fallback`), URL skrip eksternal 1 baris, hingga raw Lua snippet secara aman.
- **Lifecycle Management (`Maid`)** — Setiap modul dan setiap `Toggle` memiliki `Maid` terisolasi. Mematikan toggle, `Hot-Reload`, atau `Unload UI` membersihkan seluruh koneksi `RunService`, thread, dan memulihkan properti (`CanCollide`, `Lighting`) tanpa sisa.
- **Per-Game Config Persistence** — Menyimpan otomatis setting Toggle, Slider, Dropdown, Input, dan Keybind per `game.GameId` dengan fallback memori untuk Roblox Studio.
- **Error Sandboxing & Diagnostics** — Kegagalan di satu modul tidak menghentikan modul lain dan langsung tercatat di tab `Diagnostics` lengkap dengan tombol **Copy Error Log**.

---

## Cara Menjalankan (Loader)

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/sofwanalfariz/Sofwan.GG/main/main.lua", true))()
```

---

## Struktur Repository

```text
.
├── .github/workflows/auto-register.yml  # Auto-scan features/ dan update manifest.json
├── core/
│   ├── maid.lua                         # Lifecycle & connection cleanup manager
│   ├── logger.lua                       # Centralized log & clipboard/textbox reporter
│   ├── state.lua                        # Runtime registry & module stats
│   ├── config.lua                       # Auto-save/load per GameId (dengan fallback Studio)
│   ├── ui_adapter.lua                   # Wrapper WindUI dengan tema iOS Glassmorphism
│   └── loader.lua                       # Auto-discovery, smart parser, & built-in tabs
├── features/
│   ├── universal/                       # Aktif di semua game
│   ├── games/                           # Aktif hanya jika PlaceId / GameId cocok
│   └── external/                        # URL eksternal / script pihak ketiga
├── inbox/                               # Tempat menaruh ide mentah untuk diproses AI Agent
├── manifest.json                        # Daftar modul otomatis untuk loader
├── main.lua                             # Single entry point + single-instance guard
└── AGENTS.md                            # Aturan permanen AI Agent
```

---

## Cara Menambah Fitur Baru

1. **Fitur Universal:** Buat file `.lua` di `features/universal/` mengikuti format `features/universal/_template_universal.lua.example`.
2. **Fitur Khusus Game:** Buat folder berisi ID game di `features/games/<PlaceIdOrGameId>/nama_fitur.lua` (atau tambahkan `-- @placeid: 12345` di 15 baris awal). Lihat `features/games/_template_game.lua.example`.
3. **Skrip Eksternal:** Buat file `.txt` berisi URL raw di `features/external/nama_script.txt` (atau `.lua` untuk modul/snippet). Subfolder di bawah `features/external/` otomatis menjadi `Section`.
4. **Push ke `main`:** GitHub Actions akan memperbarui `manifest.json` secara otomatis. Tekan **Hot-Reload Modules** di tab **Settings** tanpa perlu restart game.
