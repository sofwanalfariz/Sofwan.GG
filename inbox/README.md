# Feature Inbox (`inbox/`)

Taruh file `.txt` atau `.lua` berisi ide fitur, URL skrip eksternal, atau snippet Luau mentah di folder ini agar AI Agent dapat memproses dan mengubahnya menjadi modul plug-and-play di folder `features/`.

## Cara Pakai

1. Buat file baru di `inbox/`, misalnya `inbox/auto_sprint.txt` atau `inbox/esp_idea.txt`.
2. Tuliskan deskripsi fitur, PlaceId/GameId (jika khusus game tertentu), atau paste URL/kode mentah di dalamnya.
3. Minta AI Agent: *"Proses semua file di `inbox/` sesuai aturan `AGENTS.md`."*

## Aturan Penempatan Otomatis

- **Link / Hub / Script eksternal** -> `features/external/`
- **Fitur khusus game (`PlaceId` / `GameId`)** -> `features/games/<Id>/`
- **Fitur umum semua game** -> `features/universal/`

> Setelah file di `inbox/` selesai dikonversi ke `features/`, AI Agent akan membersihkan file sumber dari `inbox/` dan memverifikasi struktur modul.
