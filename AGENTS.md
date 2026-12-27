# AGENTS.md — Aturan Permanen Pengembangan `Sofwan.gg`

Dokumen ini adalah kontrak wajib bagi setiap AI Agent yang mengembangkan, memproses `inbox/`, atau memperbaiki modul di repository **Sofwan.GG**.

## 1. Larangan Modifikasi File Core untuk Registrasi Fitur
- **DILARANG mengedit `main.lua` atau `core/ui_adapter.lua`** hanya untuk mendaftarkan atau menambah fitur baru.
- Semua fitur baru **wajib** dibuat sebagai file terpisah di bawah direktori `features/` agar sistem *Auto-Discovery* dan GitHub Actions menanganinya secara plug-and-play.
- Perubahan pada `core/` hanya diperbolehkan jika user secara eksplisit meminta perbaikan arsitektur framework.

## 2. Aturan Pemrosesan `inbox/` atau Permintaan Fitur Baru
Saat user meminta memproses file di `inbox/` atau menambahkan fitur baru:

### A. Klasifikasi Folder
1. **Link skrip luar / hub pihak ketiga / snippet loadstring** -> simpan di `features/external/` (`.txt` untuk URL tunggal atau snippet mentah, `.lua` untuk modul tabel standar). Subfolder di bawah `features/external/<NamaGroup>/` otomatis menjadi nama `Section`.
2. **Fitur spesifik game tertentu (`PlaceId` / `GameId`)** -> simpan di `features/games/<PlaceIdOrGameId>/<nama_fitur>.lua`, sertakan tag komentar `-- @placeid: <id>` atau `-- @gameid: <id>` di 15 baris pertama, dan isi field `PlaceIds` / `GameIds` pada tabel return modul.
3. **Fitur umum untuk semua game** -> simpan di `features/universal/<nama_fitur>.lua`.

### B. Matriks Pemilihan Kontrol UI Otomatis
Pilih tipe elemen UI pada `Elements` berdasarkan sifat fitur:
- **Slider**: Mengatur angka, jarak, kecepatan, intensitas, delay, FOV, atau skala (tambahkan **Toggle** di atasnya bila fitur butuh status On/Off).
- **Toggle**: Status aktif/mati terus-menerus atau loop/listener (`RunService`, `CharacterAdded`, event hook). **WAJIB** mendaftarkan semua koneksi, thread, dan fungsi pemulihan ke `ctx.Maid:GiveTask(...)` / `ctx.Maid:SetTask(...)` agar bersih total saat Toggle dimatikan atau UI di-unload.
- **Button**: Aksi sekali klik atau memuat skrip eksternal.
- **Dropdown**: Memilih satu atau beberapa opsi dari daftar tetap (`Options`, `Multi`).
- **Input**: Teks bebas, parameter string, atau ID aset (`Numeric = true` jika wajib angka).
- **Keybind**: Tombol pintasan keyboard.
- **Label / Paragraph**: Informasi statis atau status teks dinamis.

### C. Kebersihan Lifecycle & Error Sandboxing
- Dilarang membuat infinite loop (`while true do`) tanpa kondisi henti yang terikat pada `ctx.Maid` atau `task.spawn` yang didaftarkan ke `ctx.Maid`.
- Gunakan guard `pcall` untuk API executor khusus (`getrawmetatable`, `setreadonly`, `newcclosure`, `checkcaller`, `setclipboard`, `writefile`) agar modul tetap aman saat dijalankan di Roblox Studio atau executor terbatas.

## 3. Validasi & Sinkronisasi Manifest
- Setiap kali membuat atau memodifikasi file di `features/`, wajib melakukan validasi sintaks Luau/Lua dan memastikan struktur kontrak modul valid (`Name`, `Tab`, `Elements`, `Order`, `Callback`).
- Perbarui `manifest.json` lokal jika diminta oleh user (atau verifikasi kompatibilitasnya dengan scanner `.github/workflows/auto-register.yml`).
- Jangan beri awalan `_` pada file fitur aktif; awalan `_` hanya untuk template `.example` yang sengaja diabaikan oleh scanner.

## 4. Debugging dari Tab `Diagnostics`
- Jika user menempelkan laporan error dari Tab **Diagnostics**, isolasi dan perbaiki **hanya modul yang bermasalah** sesuai kolom `source` pada log error tanpa merusak atau mengubah perilaku modul lain yang sudah berjalan normal.
