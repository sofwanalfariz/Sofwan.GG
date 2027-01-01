# Sofwan.gg — Modular Roblox Script Hub

Modular, plug-and-play Roblox GUI hub yang aman, gampang ditambah script baru, dan otomatis update.

## Jalankan di Executor

**1. Live Loader (Disarankan — langsung deteksi script baru tanpa tunggu build):**
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/sofwanalfariz/Sofwan.GG/main/main.lua"))()
```

**2. Single-File Bundle (Lebih cepat / 1 file siap pakai, tetap bisa Reload / Update):**
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/sofwanalfariz/Sofwan.GG/main/dist/Sofwan.gg.lua"))()
```

---

## Cara Tambah Script (Langsung Terdeteksi!)

Tidak perlu edit `main.lua`, `core/`, atau `manifest.json`! Pilih cara paling gampang:

### Cara 1 — Paling Cepat (1 Baris di `quick_list.list`)
Buka [`features/external/quick_list.list`](features/external/quick_list.list) di GitHub, klik Edit, lalu tambahkan 1 baris:
```text
[Admin]
Nameless Admin = https://raw.githubusercontent.com/.../script.lua

[Blox Fruits | 2753915549, 4442272183]
My Farm = https://...
```
Atau cukup paste URL saja (`https://...`) — judul otomatis dibuat dari nama file/URL!

### Cara 2 — Drop File Langsung (Tanpa Setting / Tanpa Header!)
Upload atau buat file baru di salah satu folder berikut:
- **Script External / Hub / Admin** -> `features/external/nama_script.txt` (atau `features/external/NamaSection/nama_script.txt`)
  - Bisa isi **URL saja**, **`loadstring(...)()`**, atau **raw Lua script**!
- **Script Khusus Game** -> `features/games/<PlaceId>/nama_script.lua` (atau `.txt`)
  - Cek `PlaceId` / `GameId` langsung dari tombol **Copy PlaceId / GameId** di tab **Settings** dalam game!
  - Folder boleh diberi nama seperti `features/games/2753915549_BloxFruits/farm.lua`.
- **Fitur Universal (Semua Game)** -> `features/universal/nama_fitur.lua`
  - Jika berupa modul tabel `return { Name = ..., Elements = { ... } }` -> otomatis jadi Toggle/Slider/Dropdown lengkap dengan auto-save config.
  - Jika berupa raw Lua script biasa / URL -> otomatis dibungkus jadi tombol Run yang aman (tidak langsung jalan sendiri saat start).

Header opsional (tidak wajib) di 25 baris pertama:
```lua
-- @title: Nama Tampilan
-- @group: Nama Section
-- @tab: Nama Tab
-- @placeid: 123456789
-- @gameid: 987654321
```

---

## Cara Update

- **Di dalam game:** Buka tab **Settings** -> klik **Reload / Update**.
  - `main.lua` otomatis membaca struktur live repository (langsung mendeteksi file baru/diubah detik itu juga) sekaligus otomatis dibackup oleh `manifest.json` dari GitHub Actions.
  - `dist/Sofwan.gg.lua` otomatis mengunduh bundle terbaru saat klik **Reload / Update** (atau reload lokal jika sedang offline).
- **Di GitHub:** Setiap kamu edit/upload file di `features/`, `core/`, atau `main.lua`, workflow `.github/workflows/auto-register.yml` otomatis mengecek sintaks dengan `luau-compile`, memperbarui `manifest.json`, dan membangun ulang `dist/Sofwan.gg.lua`.

---

## CLI Lokal (Opsional)

```powershell
# Validasi sintaks & audit Zero-Leak
python tools/build_dist.py --check

# Build manifest.json + dist/Sofwan.gg.lua
python tools/build_dist.py

# Tambah script cepat lewat CLI
python tools/build_dist.py --new list Admin "Nameless Admin" https://...
python tools/build_dist.py --new external Admin my_addon https://...
python tools/build_dist.py --new game 2753915549 my_farm
python tools/build_dist.py --new universal auto_sprint
```
