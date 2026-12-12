# Smart Office Debloat V8.3.3 — Professional Console Edition

![Version](https://img.shields.io/badge/version-8.3.3-22c55e) ![Platform](https://img.shields.io/badge/platform-Windows-0078D4) ![PowerShell](https://img.shields.io/badge/PowerShell-3.0%2B-5391FE) ![Status](https://img.shields.io/badge/status-release%20candidate-orange)

**Dev by Rizki Alam Ramdhani**

Portable Windows optimization and application cleanup tool berbasis CMD dan Windows PowerShell, dengan pendekatan allowlist, audit sistem, dan Dual Recovery Engine. Dirancang untuk komputer perkantoran dengan sumber daya terbatas.

## Screenshots

![Professional Console dan Recovery](assets/screenshot-01.png)
![Process Scanner dan Application Classification](assets/screenshot-02.png)
![Optimization Engine](assets/screenshot-03.png)

> Screenshot aktual V8.3.3 pada Windows 11. Unggah ketiga gambar ke folder `assets` dengan nama di atas; potong atau samarkan informasi perangkat dan penggunaan RAM yang tidak ingin dipublikasikan.

## Fitur utama

- **Professional Multi-Color Console:** tema hitam, warna status dan kategori, tabel proses, lebar separator adaptif, 14 tahapan bernomor, timer dan laporan akhir.
- **Color-coded status:** hijau untuk sukses/proteksi, cyan untuk sistem, kuning untuk tindakan manual, merah untuk kegagalan/bloatware, magenta untuk engine, abu-abu untuk informasi sekunder.

- **One-click execution:** satu CMD, tanpa instalasi atau menu optimasi.
- **Dual Recovery Engine:** backup konfigurasi, validasi SHA-256, MachineGuid, Restore CMD otomatis, dan System Restore Point baru yang wajib terverifikasi sebelum optimasi.
- **Restore frequency override:** interval pembuatan restore point diubah sementara dan dikembalikan melalui `finally`; nilai awal dicatat dalam XML.
- **Application inventory:** klasifikasi SYSTEM, PROTECTED, BLOATWARE, OPTIONAL, REVIEW, UNKNOWN; inventaris desktop, Appx dan provisioned packages.
- **Approved cleanup:** penghapusan berdasarkan nama yang ditentukan dalam kode; verifikasi hasil, pemeriksaan GUID MSI dan timeout uninstaller 120 detik.
- **Memory optimization:** Memory Compression bila tersedia, automatic pagefile, kebijakan background Edge dan Widgets pada Windows modern.
- **Startup cleanup:** hanya nama startup tertentu, dengan ekspor registry sebelum perubahan. Scheduled tasks diaudit, bukan dinonaktifkan.
- **Windows Update policy:** menetapkan NoAutoUpdate dan NoAutoRebootWithLoggedOnUsers. Efektivitas kebijakan bergantung pada edisi Windows; bukan pemblokiran update yang dijamin.
- **Safe temporary cleanup:** file tingkat teratas berumur lebih dari tujuh hari pada TEMP, Windows Temp dan D3DSCache; melewati reparse points dan file yang gagal dihapus.
- **System diagnostics:** RAM, CPU, uptime, disk, storage health jika tersedia, default HTTPS browser, proses, startup, scheduled tasks dan audit uninstaller.
- **Portable reports:** log, CSV, HTML dan backup tersimpan di lokasi CMD.

## Kompatibilitas yang ditargetkan

| Windows | PowerShell bawaan umum | Appx removal | Memory Compression |
|---|---|---|---|
| 8 (6.2) | 3.0 | Manual | Dilewati |
| 8.1 (6.3) | 4.0 | Manual | Dilewati |
| 10 (10.0) | 5.x (bergantung build) | Jika parameter AllUsers tersedia | Jika didukung |
| 11 (10.0) | 5.1 | Jika parameter AllUsers tersedia | Jika didukung |

Windows client saja; administrator, Windows PowerShell 3.0+, akses tulis ke folder CMD, System Restore yang berfungsi, dan minimal 1 GB ruang kosong pada drive sistem untuk pemeriksaan awal. Batas 1 GB tidak menjamin kecukupan ruang VSS. Eksekusi V8.3.3 telah diuji pada Windows 11 Home Single Language build 26100; Windows 8/8.1/10 masih merupakan target kompatibilitas. Windows 8/8.1 sudah tidak mendapat dukungan keamanan reguler.

## Instalasi dan penggunaan

1. Simpan `Smart_Office_Debloat_V8.3.3_Professional_Rizki.cmd` ke folder lokal yang tepercaya dan dapat ditulis.
2. Baca daftar aplikasi target di sumber CMD. Backup data penting dan tutup aplikasi yang sedang digunakan.
3. Klik kanan CMD → **Run as administrator**. Proses otomatis langsung berjalan dan mengubah konfigurasi sistem jika recovery gate lolos.
4. Tunggu `MISSION REPORT` dan `ENGINE EXIT`. Periksa log serta laporan HTML.

```cmd
Smart_Office_Debloat_V8.3.3_Professional_Rizki.cmd
```

## Alur kerja

```mermaid
flowchart TD
 A[Administrator dan folder output] --> B[Generate Restore CMD]
 B --> C[Backup dan SHA-256]
 C --> D[Create and verify System Restore Point]
 D --> E{Verified?}
 E -->|No| F[Abort optimization]
 E -->|Yes| G[Health and application inventory]
 G --> H[Supported optimization and approved cleanup]
 H --> I[Final verification and reports]
```

## Aplikasi dan perlindungan

Target meliputi paket tertentu dari Xbox/Gaming Services, Solitaire, Netflix, Instagram, Clipchamp, Copilot, Bing News/Weather, Skype, Teams, Phone Link, Wallet, People, Get Help, Movies & TV, Media Player (ZuneMusic), beberapa aplikasi OEM, OneDrive, Quick Share, PC Health Check dan Teams Meeting Add-in. Tidak semua aplikasi dengan merek tersebut pasti cocok dengan nama paket yang ada dalam allowlist.

Chrome, Firefox, Office, WPS, Nitro, Foxit, Acrobat, WinRAR, VNC, WebView2, printer, driver, runtime dan aplikasi operasional yang dikenali oleh aturan proteksi dimaksudkan untuk dipertahankan. Aplikasi tidak dikenal tidak ditargetkan otomatis. Edge dan browser alternatif tertentu merupakan target, tetapi browser EXE diarahkan ke uninstall manual; MSI yang memenuhi validasi dapat diproses. OneDrive legacy dipertahankan. Aplikasi opsional seperti To Do, Camera dan Power Automate tidak dipilih oleh launcher standar.

## Output

```text
Smart_Office_Debloat_V8.3.3_Professional_Rizki.cmd
Smart_Office_Debloat_Restore_V8.3.3_<run-id>.cmd
SmartOfficeDebloat/
  Backup/<run-id>/
    MachineGuid.txt
    RecoveryManifest.csv
    PreflightMemory.xml
    PreflightPagefile.xml
    PreflightPagefileSettings.xml
    PreflightPolicies.xml
    RestoreFrequencyBefore.xml
    SystemRestorePoint.csv
  Logs/<run-id>/
    Launcher.log
    Console.log
    Events.csv
  Reports/<run-id>/
    Compatibility.csv
    Classification.csv
    SystemHealth.csv
    SystemRestorePoint.csv
    Final_Report.html
```

File tertentu hanya tersedia bila tahap terkait berhasil dijalankan. Jangan unggah log/backup asli ke GitHub publik: dapat berisi MachineGuid, SID, nama pengguna, path, dan inventaris perangkat.

## Recovery

Jalankan Restore CMD yang dibuat otomatis sebagai administrator, pilih backup yang sesuai, periksa preview dan ketik `RESTORE`. Engine memvalidasi hash dan identitas instalasi Windows. Restore CMD menangani Memory Compression (jika didukung), automatic pagefile dan kebijakan registry yang dicadangkan. Pagefile manual, startup dan reinstall aplikasi membutuhkan tindakan manual. Restore CMD tidak mengembalikan file temp yang dihapus. Backup frekuensi restore point tersedia untuk pemulihan manual jika proses terputus mendadak.

Untuk Windows System Restore, jalankan `rstrui.exe` dan pilih restore point yang sesuai. System Restore bukan pengganti backup data atau system image. Keberhasilan pembuatan restore point tidak membuktikan keberhasilan pemulihan aktual.

## Exit codes

| Code | Arti |
|---|---|
| 0 | Tidak ada kegagalan atau tindakan manual yang tercatat |
| 1 | Fatal error / recovery gate gagal |
| 2 | Kegagalan satu atau beberapa tahap |
| 3 | Tindakan manual atau restart diperlukan |

## Batasan dan keamanan

- Penurunan penggunaan RAM dan peningkatan performa tidak dijamin.

- Tidak ada registry cleaner, forced RAM trimming, konfigurasi service langsung atau restart otomatis.
- Uninstaller vendor dapat mengubah komponen miliknya sendiri; penghapusan aplikasi dapat mengurangi fungsi yang bergantung padanya.
- Windows Update otomatis dinonaktifkan melalui kebijakan; jadwalkan patch keamanan secara manual. Jangan gunakan pada perangkat produksi tanpa persetujuan dan pengujian.
- Restore Point dapat gagal akibat VSS, kebijakan, ruang disk atau konfigurasi Windows. Jika gagal, optimasi dibatalkan. System Protection dapat tetap aktif setelah eksekusi.
- Audit uninstaller yang hilang bukan bukti aplikasi sudah tidak terpasang. Tidak ada penghapusan otomatis entri registry orphan.
- SHA-256 memeriksa integritas file snapshot, bukan tanda tangan digital atau autentikasi sumber.
- Pengujian parser PowerShell, runtime pada Windows 8/8.1/10 serta pemulihan aktual masih diperlukan. Uji pada VM atau komputer nonkritis sebelum deployment massal.

## Status pengujian

Pada Windows 11 Home Single Language build 26100, pembuatan Restore CMD, verifikasi manifest, pembuatan restore point, pengembalian frekuensi restore point, dan rendering console berhasil. Eksekusi berakhir dengan kode 3 karena OneDrive, Edge dan Teams Meeting Add-in memerlukan tindakan manual. Pengujian ini tidak membuktikan keberhasilan pemulihan aktual atau peningkatan performa.

## Changelog V8.3.3

- Pewarnaan console berdasarkan status, kategori dan kolom.
- Perbaikan tabel proses dan inventaris aplikasi.
- Penghapusan pengulangan informasi lokasi output dan kredit developer.
- Dual Recovery Engine dan arsitektur CMD standalone dipertahankan.

## Developer

**Rizki Alam Ramdhani**

Version: **8.3.3 Professional Console Edition**

## License

Lisensi belum ditentukan oleh pengembang. Tidak ada lisensi open-source yang diasumsikan dalam paket dokumentasi ini.
