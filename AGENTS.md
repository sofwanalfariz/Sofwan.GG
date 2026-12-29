# AGENTS.md — Aturan Permanen Pengembangan `Sofwan.gg`

Dokumen ini adalah kontrak wajib bagi setiap AI Agent yang mengembangkan, memproses `inbox/`, atau memperbaiki modul di repository **Sofwan.GG**.

## 0. Kebijakan Privasi & White-Label (WAJIB)
- **Closed-Source:** Repository ini bersifat **Private** dan tidak boleh dipublikasikan.
- **Zero-Leak UI Policy:** Di seluruh tampilan UI (Judul, Tab, Section, Label, Tombol, Dialog, Notifikasi, maupun Log di tab Diagnostics), **DILARANG KERAS** menampilkan:
  - URL repository, domain website, atau endpoint eksternal
  - Username pemilik repository (`sofwanalfariz`) atau platform hosting
  - Nama UI library pihak ketiga, author pihak ketiga, obfuscator, atau watermark apa pun
  - Detail internal/logika implementasi yang tidak perlu (`__newindex`, `RenderStepped`, path file, dll.)
  - Istilah internal/planning (`AGENTS`, `inbox`, `manifest`, `GitHub`, `AI`)
- **Proteksi Output Produksi (`dist/`):** Dokumen internal (`AGENTS.md`, `inbox/`, `README.md`, `_template_*`, dan seluruh komentar planning) **dilarang masuk** ke dalam `dist/`. Seluruh build produksi dihasilkan melalui `python tools/build_dist.py` yang meng-strip komentar, meng-encode URL addon eksternal, dan mengaudit Zero-Leak sebelum menulis `dist/Sofwan.gg.lua`.

## 1. Larangan Modifikasi File Core untuk Registrasi Fitur
- **DILARANG mengedit `main.lua` atau `core/ui_adapter.lua`** hanya untuk mendaftarkan atau menambah fitur baru.
- Semua fitur baru **wajib** dibuat sebagai file terpisah di bawah direktori `features/` agar sistem *Auto-Discovery* dan build pipeline menanganinya secara plug-and-play.
- Perubahan pada `core/` atau `main.lua` hanya diperbolehkan jika user secara eksplisit meminta perbaikan arsitektur framework.

## 2. Arsitektur Rilis Aman (Release Gate)
- Workflow `.github/workflows/auto-register.yml` berjalan saat ada perubahan di `features/**`, `core/**`, `main.lua`, `tools/**`, atau `.github/workflows/**`.
- CI menjalankan `luau-compile --binary` pada semua file `.lua` / `.luau` aktif. Jika ada satu file gagal kompilasi, `manifest.json` dan `dist/` **tidak diperbarui**.
- Jika lolos, CI menulis `build_id` dan `commit` (`github.sha` penuh 40 karakter) ke `manifest.json`, lalu meng-audit dan membangun `dist/Sofwan.gg.lua`.
- `main.lua` dijaga tetap kecil: ia menunggu `game.Loaded`, mengambil `manifest.json` (dengan retry 3x), lalu mengambil semua file `core/` dan `features/` dari **commit SHA** yang tercatat di `manifest.json` (bukan dari `main`).
- Saat **Hot-Reload**, `manifest.json` dan seluruh `core/` baru diunduh dan dikompilasi ke cache terlebih dahulu; instance lama baru di-`Destroy` jika semuanya sukses.
- Untuk **rollback**, cukup kembalikan nilai `commit` (dan `build_id`) di `manifest.json` ke SHA rilis sehat sebelumnya.
- Catatan keamanan: gerbang ini mencegah error sintaks dan versi tercampur, tetapi tidak menangkap error runtime maupun akun yang dibobol — **pastikan 2FA aktif**.

## 3. Aturan Pemrosesan `inbox/` atau Permintaan Fitur Baru

### A. Klasifikasi Folder
1. **Link skrip luar / script pihak ketiga / snippet loadstring** -> simpan di `features/external/` (`.txt` untuk URL tunggal atau snippet mentah, `.lua` untuk modul tabel standar). Subfolder `features/external/<NamaGroup>/` atau tag header `-- @title:` / `-- @group:` / `-- @placeid:` / `-- @gameid:` di 15 baris pertama otomatis mengatur nama, section, dan filter game.
   - Disarankan pin URL ke commit SHA 40 karakter (`https://raw.githubusercontent.com/<owner>/<repo>/<40-hex-sha>/<path>`) bila tersedia.
   - **JANGAN menghapus addon eksternal milik user** tanpa persetujuan eksplisit; addon dinamis/non-pinned tetap diizinkan (ditandai `[WARN]` saat build dan `pinned: false` di `manifest.json`).
   - Semua addon eksternal otomatis dibungkus dialog konfirmasi (*tidak bisa di-unload*), proteksi klik ganda, penguncian tombol setelah dijalankan, dan byte-encoding URL di `dist/`.
2. **Fitur spesifik game tertentu (`PlaceId` / `GameId`)** -> simpan di `features/games/<PlaceIdOrGameId>/<nama_fitur>.lua`, sertakan tag `-- @placeid: <id>` atau `-- @gameid: <id>` di 15 baris pertama, dan isi field `PlaceIds` / `GameIds`.
3. **Fitur umum untuk semua game** -> simpan di `features/universal/<nama_fitur>.lua` (subfolder otomatis menjadi `Section`; `Tab` dan `TabIcon` otomatis ditebak jika tidak diisi).

### B. Matriks Pemilihan Kontrol UI Otomatis & Gaya Copy Minimal
- Biarkan label berbicara sendiri: **hindari `Desc` panjang/filler**. Isi `Desc` hanya bila benar-benar perlu (1–3 kata).
- `Type` bersifat opsional (loader otomatis menebak: `Options`/`Values` -> `Dropdown`, `Min`+`Max` -> `Slider`, `Placeholder`/`Numeric`/`MultiLine` -> `Input`, `Default` boolean -> `Toggle`, `Default` `EnumItem` -> `Keybind`, `Content` tanpa `Callback` -> `Paragraph`, lainnya -> `Button`).
- **Slider**: Angka, jarak, kecepatan, intensitas, delay, FOV, skala (sertakan **Toggle** bila butuh On/Off).
- **Toggle**: Status aktif/mati terus-menerus atau loop/listener. **WAJIB** mendaftarkan semua koneksi, thread, dan fungsi pemulihan ke `ctx.Maid:GiveTask(...)` / `ctx.Maid:SetTask(...)`.
- **Button**: Aksi sekali klik.
- **Dropdown**: Pilihan satu atau beberapa opsi (`Options`, `Multi`).
- **Input**: Teks bebas / angka (`Numeric = true` bila wajib angka).
- **Keybind**: Pintasan keyboard.
- **Label / Paragraph**: Informasi statis atau teks status dinamis.

### C. Field Modul & Elemen Opsional
- **Level modul**: `Name`, `Tab`, `TabIcon`, `Section`, `Order`, `Enabled`, `PlaceIds`, `GameIds`, `Requires`, `Init(ctx)`, `Elements`.
- **Level elemen**: `Type`, `Id` (opsional, **sangat disarankan** agar ganti `Title` tidak menghapus setting tersimpan; fallback otomatis ke `Title`), `Flag` (override key global opsional), `Section`, `Title`, `Desc`, `Order`, `Default`, `Min`, `Max`, `Step`, `Suffix`, `Options`, `Multi`, `Placeholder`, `Numeric`, `MultiLine`, `Icon`, `Save` (`false` untuk tidak menyimpan), `RunOnLoad` (`false` untuk tidak jalan otomatis saat load), `Requires`, `Locked`, `LockedTitle`, `Callback`.
- **`Requires`** (bisa dipasang di level modul maupun elemen; bila tidak terpenuhi, fitur dinonaktifkan/terkunci dengan alasan jelas di UI):
  - Alias bawaan: `"metahook"`, `"filesystem"`, `"clipboard"`, `"http"`
  - Array global: `{ "hookmetamethod", "newcclosure" }`
  - Tabel kustom: `{ Globals = { "hookfunction" }, Reason = "Executor tidak mendukung hook" }` atau `{ Check = function(env) return bool, "Alasan" end }`

### D. Isi Konteks (`ctx`)
Objek `ctx` diteruskan ke `Init(ctx)` dan setiap `Callback(..., ctx)`:

| Field | Keterangan |
| --- | --- |
| `ctx.State` | Store runtime antar modul (`Get`, `Set`, `GetBuildId`, `GetStats`) |
| `ctx.Maid` | Lifecycle manager. Di `Init`, ini maid milik modul; di `Toggle`, ini *child maid* khusus toggle tersebut (otomatis dibersihkan saat OFF/unload) |
| `ctx.RootMaid` | Maid level modul (tersedia di `Callback` elemen) |
| `ctx.Logger` | Logger tersanitasi (`Info`, `Warn`, `Error`, `CopyReport`, `GetExecutorName`) |
| `ctx.Config` | Persistence per-game (`Get`, `Set`, `Save`, `Reset`, `Has`, `IsPersistent`) |
| `ctx.UI` | Adapter UI (`Notify`, `Confirm`, `GetOrCreateTab`, `GetOrCreateSection`, `AddElement`) |
| `ctx.ModuleName` | Nama modul aktif (dipakai untuk namespace config & log) |
| `ctx.CheckRequires` | Helper cek kapabilitas executor (`ok, reason = ctx.CheckRequires(spec)`) |
| `ctx.Notify(title, content, duration)` | Shortcut notifikasi di layar |

### E. Contoh Modul Lengkap (`features/universal/auto_sprint.lua`)
```lua
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

return {
    Name = "Auto Sprint",
    Tab = "Movement",
    TabIcon = "footprints",
    Section = "Sprint",
    Order = 30,
    Enabled = true,
    -- Requires = "metahook", -- Opsional: kunci seluruh modul bila executor tidak mendukung

    Init = function(ctx)
        ctx.State:Set("AutoSprintMultiplier", 1.5)
        ctx.Logger:Info(ctx.ModuleName, "Ready.")
    end,

    Elements = {
        {
            Type = "Toggle",
            Id = "auto_sprint_enabled", -- Stabil meski Title diubah nanti
            Title = "Enable Auto Sprint",
            Desc = "Increase sprint speed while moving",
            Order = 10,
            Default = false,
            Callback = function(enabled, ctx)
                if not enabled then
                    return
                end

                ctx.Maid:GiveTask(RunService.Heartbeat:Connect(function()
                    local char = Players.LocalPlayer and Players.LocalPlayer.Character
                    local hum = char and char:FindFirstChildOfClass("Humanoid")
                    if hum and hum.MoveDirection.Magnitude > 0 then
                        local mult = ctx.State:Get("AutoSprintMultiplier", 1.5)
                        hum.WalkSpeed = math.max(16, 16 * mult)
                    end
                end))

                ctx.Maid:GiveTask(function()
                    local char = Players.LocalPlayer and Players.LocalPlayer.Character
                    local hum = char and char:FindFirstChildOfClass("Humanoid")
                    if hum then
                        pcall(function() hum.WalkSpeed = 16 end)
                    end
                end)
            end,
        },
        {
            Type = "Slider",
            Id = "auto_sprint_mult",
            Title = "Sprint Multiplier",
            Desc = "Adjust sprint speed multiplier",
            Order = 20,
            Min = 1.1,
            Max = 3.0,
            Default = 1.5,
            Step = 0.1,
            Suffix = "x",
            Callback = function(value, ctx)
                ctx.State:Set("AutoSprintMultiplier", value)
            end,
        },
        {
            Type = "Button",
            Id = "auto_sprint_reset",
            Title = "Reset Sprint Speed",
            Desc = "Restore default speed immediately",
            Order = 30,
            Save = false,
            Callback = function(ctx)
                ctx.State:Set("AutoSprintMultiplier", 1.5)
                ctx.Notify("Auto Sprint", "Multiplier reset to 1.5x.", 2)
            end,
        },
    },
}
```

### F. Kebersihan Lifecycle & Error Sandboxing
- Dilarang membuat infinite loop (`while true do`) tanpa kondisi henti yang terikat pada `ctx.Maid` atau `task.spawn` yang didaftarkan ke `ctx.Maid`.
- Gunakan guard `pcall` untuk API executor khusus (`getrawmetatable`, `setreadonly`, `newcclosure`, `checkcaller`, `setclipboard`, `writefile`) atau deklarasikan lewat `Requires`.
- Jangan beri awalan `_` pada file fitur aktif; awalan `_` hanya untuk template `.example`.

## 4. Perintah Cek Sintaks, Audit & Build Produksi
Setiap kali membuat atau memodifikasi file di `features/`, `core/`, atau `main.lua`:

```powershell
# 1) Cek sintaks Luau langsung (bila luau-compile terpasang lokal)
luau-compile --binary features/universal/auto_sprint.lua | Out-Null

# Linux / macOS / CI:
# luau-compile --binary features/universal/auto_sprint.lua > /dev/null

# 2) Validasi tanpa menulis output (cek sintaks/balance, Zero-Leak, & warning URL unpinned)
python tools/build_dist.py --check

# 3) Validasi ketat URL eksternal wajib commit-pinned 40-hex SHA
python tools/build_dist.py --check --strict-external

# 4) Scaffold fitur/addon baru secara cepat
python tools/build_dist.py --new universal auto_sprint
python tools/build_dist.py --new game 123456789 auto_quest
python tools/build_dist.py --new external Admin my_addon https://raw.githubusercontent.com/<owner>/<repo>/<sha>/script.lua

# 5) Build manifest.json dan dist/Sofwan.gg.lua
python tools/build_dist.py
```

## 5. Debugging dari Tab `Diagnostics`
- Minta user menekan tombol **Salin Laporan** di tab **Diagnostics** (berisi `Build`, `Executor`, `PlaceId`, `GameId`, `Last Error`, dan log terakhir).
- Isolasi dan perbaiki **hanya modul yang bermasalah** sesuai kolom `source` pada laporan error tanpa mengubah perilaku modul lain yang sudah sehat.
