# Smart Office Debloat — Professional GUI & Console Edition

![GUI](https://img.shields.io/badge/GUI-8.5.3-2563eb)
![Console](https://img.shields.io/badge/Console-8.3.3-22c55e)
![Platform](https://img.shields.io/badge/platform-Windows-0078D4)
![Python](https://img.shields.io/badge/GUI-Python-3776AB)
![PowerShell](https://img.shields.io/badge/PowerShell-3.0%2B-5391FE)
![Status](https://img.shields.io/badge/status-release%20candidate-orange)
![License](https://img.shields.io/badge/License-MIT-green)
[![VirusTotal](https://img.shields.io/badge/VirusTotal%20CMD-0%2F61%20Detections-brightgreen?logo=virustotal)](https://www.virustotal.com/gui/file/8675f13d975534eb0056ea557497dca390e20536f755d4520f49f60af7b007e8)

**Dev by Rizki Alam Ramdhani**

**Majalengka Cyber Tester**

---

## Tentang Proyek

Smart Office Debloat merupakan tools portabel untuk optimasi konfigurasi Windows, pengelolaan aplikasi, pembersihan bloatware, pemeriksaan kesehatan sistem, dan pemulihan konfigurasi yang tersedia dalam edisi GUI berbasis Python dan edisi Console berbasis CMD serta Windows PowerShell.

Tools ini menggunakan pendekatan daftar aplikasi yang disetujui (allowlist), audit sistem, perlindungan aplikasi produktivitas, serta Dual Recovery Engine.

Dirancang untuk membantu pemeliharaan komputer pribadi, perkantoran, perusahaan, instansi, dan perangkat dengan sumber daya terbatas.

---

## Edisi Smart Office Debloat

| Edisi | Versi | Antarmuka |
|---|---|---|
| Professional Python Edition (GUI) | 8.5.3 | Grafis |
| Professional Console Edition | 8.3.3 | CMD dan Windows PowerShell |

## Professional Python Edition (GUI) V8.5.3

![Antarmuka Smart Office Debloat GUI V8.5.3](assets/gui-v8.5.3.png)

Versi GUI menyediakan antarmuka grafis bertema gelap dengan navigasi berbahasa Indonesia untuk memudahkan pengelolaan dan optimasi Windows.

### Fitur GUI

- Dashboard bertema gelap dengan header grafis, ikon berwarna, grafik CPU dan memori, indikator disk serta jumlah target aplikasi.
- Pintasan keyboard: Alt+M untuk navigasi, Ctrl+F untuk pencarian dan F5 untuk menyegarkan tampilan.
- Detail entri target dan akses detail aplikasi melalui klik dua kali.
- Pemindaian ulang dan pemilihan cakupan pengguna.
- Daftar target penghapusan otomatis serta pilihan aplikasi tambahan.
- Pilihan startup yang akan dinonaktifkan.
- Menu pengelolaan aplikasi, proses, jendela aplikasi, startup dan layanan.
- Log aktivitas dengan pencarian, filter, opsi mengikuti log dan menyalin aktivitas.
- Indikator kemajuan optimasi dan status tindak lanjut.
- Menu riwayat hasil dan pemulihan.

### Penggunaan GUI

1. Jalankan aplikasi GUI dari distribusi tepercaya dengan hak administrator.
2. Periksa target bawaan dan pilihan tambahan sebelum memulai.
3. Simpan pekerjaan yang terbuka sebelum menutup aplikasi atau menjalankan optimasi.
4. Klik **Mulai optimasi**, tunggu proses selesai dan periksa menu **Hasil**.
5. Gunakan menu **Pemulihan** apabila diperlukan.

Perubahan startup, layanan dan aplikasi tambahan harus ditinjau terlebih dahulu agar tidak mengganggu fungsi operasional Windows.

### Status pengujian GUI

Screenshot V8.5.3 menunjukkan aplikasi berjalan pada Windows build 26100 (AMD64) dengan hak administrator. Dialog Tentang aplikasi mengonfirmasi Professional Python Edition, kredit pengembang, pemrosesan hanya aplikasi yang dipilih dan tanpa restart otomatis.

| Pemeriksaan | Hasil |
|---|---|
| Total entri inventaris | 254 |
| Aplikasi target bawaan | 10 |
| Entri target bawaan | 20 |
| Entri dilindungi | 179 |
| Kemajuan pemindaian | 100% |
| Status | Audit selesai — inventaris tersedia |

Daftar target yang terlihat mencakup BingNews, BingWeather, Edge.GameAssist, GamingApp, GetHelp, MicrosoftSolitaireCollection, Windows.DevHome, WindowsFeedbackHub, YourPhone dan ZuneMusic. Masing-masing ditampilkan dengan entri Appx dan Provisioned.

Hasil ini menunjukkan keberhasilan tahap audit dan inventarisasi, bukan keberhasilan penghapusan aplikasi atau optimasi. Pengujian eksekusi optimasi, seluruh fungsi menu, kompatibilitas Windows lain dan pemulihan aktual V8.5.3 belum terverifikasi dalam dokumentasi ini.

---

## Fitur Utama Console Edition

- **Professional Multi-Color Console:** tema hitam, warna status dan kategori, tabel proses, lebar separator adaptif, 14 tahapan bernomor, timer dan laporan akhir.

- **Color-coded Status:** hijau untuk sukses/proteksi, cyan untuk sistem, kuning untuk tindakan manual, merah untuk kegagalan/bloatware, magenta untuk engine, abu-abu untuk informasi sekunder.

- **One-click Execution:** satu file CMD, tanpa instalasi tambahan atau pemilihan menu optimasi.

- **Dual Recovery Engine:** backup konfigurasi, validasi SHA-256, MachineGuid, Restore CMD otomatis, dan System Restore Point baru yang wajib terverifikasi sebelum optimasi.

- **Restore Frequency Override:** interval pembuatan restore point diubah sementara dan dikembalikan melalui `finally`; nilai awal dicatat dalam XML.

- **Application Inventory:** klasifikasi SYSTEM, PROTECTED, BLOATWARE, OPTIONAL, REVIEW dan UNKNOWN; inventaris aplikasi desktop, Appx dan provisioned packages.

- **Approved Cleanup:** penghapusan berdasarkan nama aplikasi yang ditentukan dalam kode, verifikasi hasil, pemeriksaan GUID MSI dan timeout uninstaller 120 detik.

- **Office Application Protection:** perlindungan aplikasi perkantoran, PDF, browser utama, aplikasi remote desktop, printer, driver, runtime dan aplikasi operasional yang dikenali.

- **Browser Management:** mendeteksi browser alternatif sebagai kandidat penghapusan, dengan tetap mempertahankan Google Chrome, Mozilla Firefox dan Microsoft Edge WebView2 Runtime.

- **Memory Optimization:** Memory Compression bila tersedia, Automatic Pagefile, kebijakan background Microsoft Edge dan Widgets pada Windows modern.

- **Startup Cleanup:** pengelolaan startup berdasarkan nama aplikasi tertentu, dengan ekspor registry sebelum perubahan. Scheduled Tasks diaudit, bukan dinonaktifkan.

- **Windows Update Policy:** menetapkan NoAutoUpdate dan NoAutoRebootWithLoggedOnUsers. Efektivitas kebijakan bergantung pada edisi Windows dan bukan pemblokiran update yang dijamin.

- **Safe Temporary Cleanup:** pembersihan file tingkat teratas berumur lebih dari tujuh hari pada TEMP, Windows Temp dan D3DSCache; melewati reparse points dan file yang gagal dihapus.

- **System Diagnostics:** pemeriksaan RAM, CPU, uptime, disk, storage health jika tersedia, default HTTPS browser, proses, startup, Scheduled Tasks dan audit uninstaller.

- **Verified Application Removal:** pemeriksaan ulang registrasi aplikasi setelah proses uninstall untuk memastikan hasil penghapusan.

- **Portable Reports:** log, CSV, HTML dan backup tersimpan berdasarkan lokasi file CMD.

---

## Klasifikasi Aplikasi

| Kategori | Keterangan |
|---|---|
| SYSTEM | Komponen sistem operasi Windows |
| PROTECTED | Aplikasi penting yang dilindungi |
| BLOATWARE | Aplikasi dalam daftar target penghapusan |
| OPTIONAL | Aplikasi opsional yang dipertahankan secara default |
| REVIEW | Aplikasi yang membutuhkan pemeriksaan lebih lanjut |
| UNKNOWN | Aplikasi yang belum dikenali |

Aplikasi yang tidak dikenal tidak dihapus secara otomatis.

Klasifikasi menggunakan aturan identifikasi yang telah ditentukan dalam source code.

---

## Kompatibilitas Sistem Operasi — Console Edition

| Sistem Operasi | Windows PowerShell | Status Kompatibilitas |
|---|---|---|
| Windows 8 | 3.0 | Menunggu pengujian |
| Windows 8.1 | 4.0 | Menunggu pengujian |
| Windows 10 | 5.x | Berhasil diuji |
| Windows 11 | 5.1 | Berhasil diuji |

### Dukungan Fitur Berdasarkan Sistem Operasi

| Windows | PowerShell Bawaan Umum | Penghapusan Appx | Memory Compression |
|---|---|---|---|
| 8 (6.2) | 3.0 | Manual | Dilewati |
| 8.1 (6.3) | 4.0 | Manual | Dilewati |
| 10 (10.0) | 5.x (bergantung build) | Jika parameter AllUsers tersedia | Jika didukung |
| 11 (10.0) | 5.1 | Jika parameter AllUsers tersedia | Jika didukung |

### Lingkungan Pengujian Terverifikasi

- Windows 10 Pro — Build 19045 (64-bit).
- Windows 11 Home Single Language — Build 26100 (64-bit).

Eksekusi engine utama, pembuatan System Restore Point, klasifikasi aplikasi, penghapusan bloatware yang disetujui, optimasi konfigurasi sistem dan pembuatan laporan telah diuji pada lingkungan tersebut.

Pengujian pemulihan sistem secara menyeluruh serta kompatibilitas Windows 8 dan Windows 8.1 masih diperlukan.

Windows 8 dan Windows 8.1 sudah tidak mendapatkan dukungan keamanan reguler dari Microsoft.

---

## Persyaratan Sistem — Console Edition

| Komponen | Persyaratan |
|---|---|
| Sistem Operasi | Windows Client |
| Windows PowerShell | 3.0 atau lebih baru |
| Hak Akses | Administrator |
| RAM | 4 GB direkomendasikan sebagai minimum |
| Ruang Kosong Drive Sistem | Minimal 1 GB untuk pemeriksaan awal |
| System Restore | Tersedia dan berfungsi |
| Folder CMD | Memiliki izin tulis |
| Instalasi Tambahan | Tidak diperlukan |
| Koneksi Internet | Tidak diperlukan untuk operasi utama |

Batas ruang kosong 1 GB merupakan pemeriksaan awal dan tidak menjamin kecukupan ruang VSS atau keberhasilan pembuatan System Restore Point.

---

## Instalasi dan Penggunaan — Console Edition

1. Unduh `Smart_Office_Debloat_V8.3.3_Professional_Rizki.cmd`.
2. Simpan file CMD ke folder lokal yang tepercaya dan dapat ditulis.
3. Baca daftar aplikasi target di source code CMD.
4. Backup data penting dan tutup aplikasi yang sedang digunakan.
5. Klik kanan file CMD.
6. Pilih **Run as administrator**.
7. Tunggu seluruh proses selesai.
8. Periksa `MISSION REPORT` dan `ENGINE EXIT`.
9. Periksa log serta laporan HTML.

### Melalui Command Prompt

Buka Command Prompt sebagai Administrator, kemudian jalankan:

```cmd
Smart_Office_Debloat_V8.3.3_Professional_Rizki.cmd
```

Proses otomatis langsung berjalan dan mengubah konfigurasi sistem apabila pemeriksaan pemulihan wajib berhasil.

---

## Alur Kerja — Console Edition

```mermaid
flowchart TD
    A[Administrator dan folder output] --> B[Pembuatan Restore CMD]
    B --> C[Backup dan validasi SHA-256]
    C --> D[Pembuatan dan verifikasi System Restore Point]
    D --> E{Pemulihan terverifikasi?}
    E -->|Tidak| F[Batalkan optimasi]
    E -->|Ya| G[Pemeriksaan kesehatan sistem]
    G --> H[Inventarisasi dan klasifikasi aplikasi]
    H --> I[Optimasi konfigurasi sistem]
    I --> J[Pengelolaan Windows Update]
    J --> K[Penghapusan aplikasi yang disetujui]
    K --> L[Pembersihan file sementara]
    L --> M[Verifikasi akhir]
    M --> N[Pembuatan log dan laporan]
    N --> O[Mission Report]
```

---

## Aplikasi dan Perlindungan — Console Edition

### Target Penghapusan

Target penghapusan meliputi paket tertentu dari:

- Xbox dan Gaming Services.
- Microsoft Solitaire Collection.
- Netflix.
- Instagram.
- Microsoft Clipchamp.
- Microsoft Copilot.
- Bing News.
- Bing Weather.
- Skype.
- Microsoft Teams.
- Phone Link.
- Microsoft Wallet.
- Microsoft People.
- Microsoft Get Help.
- Microsoft Messaging.
- Microsoft Mobile Plans.
- Movies & TV.
- Media Player (ZuneMusic).
- Microsoft PC Manager.
- Microsoft OneDrive.
- Google Quick Share.
- Windows PC Health Check.
- Microsoft Teams Meeting Add-in.
- HP JumpStarts.
- HP Energy Star.
- Dropbox OEM.
- Booking.com.
- LinkedIn.
- WildTangent Games.
- Aplikasi OEM tertentu.

Tidak semua aplikasi dengan merek tersebut pasti cocok dengan nama paket yang ada dalam allowlist.

Penghapusan bergantung pada metode uninstall, konteks instalasi, kemampuan sistem operasi dan ketersediaan paket.

### Aplikasi yang Dilindungi

#### Browser

- Google Chrome.
- Mozilla Firefox.
- Microsoft Edge WebView2 Runtime.

#### Aplikasi Perkantoran

- Microsoft Office.
- Microsoft 365.
- Microsoft Word.
- Microsoft Excel.
- Microsoft PowerPoint.
- Microsoft Outlook Desktop.
- Microsoft Access.
- WPS Office.
- LibreOffice.

#### Aplikasi PDF

- Nitro PDF.
- Nitro Pro.
- Foxit PDF Reader.
- Foxit PDF Editor.
- Adobe Acrobat.
- Adobe Reader.
- Sumatra PDF.

#### Aplikasi Arsip

- WinRAR.
- WinZip.
- 7-Zip.

#### Aplikasi Remote Desktop

- VNC Server.
- VNC Viewer.
- AnyDesk.
- TeamViewer.
- RustDesk.

#### Aplikasi Administrasi IT

- MikroTik WinBox.
- PuTTY.
- FileZilla.
- WinSCP.
- MySQL.
- MariaDB.
- PostgreSQL.
- Microsoft SQL Server.
- ODBC.

#### Driver dan Komponen Sistem

- Driver Intel.
- Driver AMD.
- Driver NVIDIA.
- Driver Realtek.
- Driver printer.
- Microsoft Visual C++ Redistributable.
- Microsoft .NET Runtime.
- Java Runtime.
- Microsoft Defender.
- Windows Security.
- Framework Windows yang diperlukan.

#### Aplikasi Operasional

- SIMRS.
- Aplikasi BPJS yang dikenali.
- Aplikasi E-Klaim yang dikenali.
- Aplikasi operasional lain yang sesuai aturan perlindungan.

Aplikasi yang tidak dikenal tidak ditargetkan secara otomatis.

Microsoft Edge dan browser alternatif tertentu merupakan target, tetapi browser dengan uninstaller EXE diarahkan ke uninstall manual. MSI yang memenuhi validasi dapat diproses.

OneDrive pada Windows legacy dipertahankan.

Aplikasi opsional seperti Microsoft To Do, Windows Camera dan Power Automate tidak dipilih oleh launcher standar.

Perlindungan aplikasi didasarkan pada aturan identifikasi dalam source code dan bukan jaminan kompatibilitas terhadap seluruh aplikasi pihak ketiga.

---

## Struktur Output — Console Edition

Folder backup, log dan laporan dibuat secara otomatis berdasarkan lokasi file CMD.

```text
Smart_Office_Debloat_V8.3.3_Professional_Rizki.cmd
Smart_Office_Debloat_Restore_V8.3.3_<run-id>.cmd

SmartOfficeDebloat/
|
|-- Backup/
|   |-- <run-id>/
|       |-- MachineGuid.txt
|       |-- RecoveryManifest.csv
|       |-- PreflightMemory.xml
|       |-- PreflightPagefile.xml
|       |-- PreflightPagefileSettings.xml
|       |-- PreflightPolicies.xml
|       |-- RestoreFrequencyBefore.xml
|       |-- SystemRestorePoint.csv
|
|-- Logs/
|   |-- <run-id>/
|       |-- Launcher.log
|       |-- Console.log
|       |-- Events.csv
|
|-- Reports/
    |-- <run-id>/
        |-- Compatibility.csv
        |-- Classification.csv
        |-- SystemHealth.csv
        |-- SystemRestorePoint.csv
        |-- Final_Report.html
```

File tertentu hanya tersedia apabila tahapan terkait berhasil dijalankan.

Jangan mengunggah log dan backup asli ke GitHub publik karena dapat berisi MachineGuid, SID, nama pengguna, lokasi file dan inventaris perangkat.

---

## Pemulihan Sistem (Recovery) — Console Edition

### Restore CMD

Jalankan Restore CMD yang dibuat secara otomatis sebagai Administrator.

1. Pilih backup yang sesuai.
2. Periksa pratinjau konfigurasi pemulihan.
3. Ketik `RESTORE` untuk memberikan konfirmasi.
4. Tunggu proses pemulihan selesai.
5. Periksa hasil validasi.

Engine memvalidasi hash SHA-256 dan identitas instalasi Windows sebelum melakukan pemulihan.

Restore CMD menangani:

- Memory Compression jika didukung.
- Automatic Pagefile.
- Windows Update Policy.
- Microsoft Edge Policy.
- Windows Widgets Policy.

Konfigurasi pagefile manual, startup dan instalasi ulang aplikasi membutuhkan tindakan manual.

Restore CMD tidak mengembalikan file sementara yang telah dihapus.

Backup frekuensi restore point tersedia untuk pemulihan manual apabila proses terputus secara mendadak.

### Windows System Restore

Jalankan perintah berikut:

```cmd
rstrui.exe
```

Pilih Restore Point yang dibuat oleh Smart Office Debloat.

System Restore bukan pengganti backup data atau system image.

Keberhasilan pembuatan Restore Point tidak membuktikan keberhasilan pemulihan aktual.

---

## Kode Status Eksekusi

| Kode | Status | Keterangan |
|---|---|---|
| 0 | SUCCESS | Tidak ada kegagalan atau tindakan manual yang tercatat |
| 1 | FATAL ERROR | Engine atau pemeriksaan pemulihan gagal |
| 2 | PARTIAL FAILURE | Kegagalan satu atau beberapa tahap |
| 3 | MANUAL ACTION | Tindakan manual atau restart mungkin diperlukan |

Kode 3 tidak selalu menunjukkan kegagalan sistem.

Periksa log dan laporan akhir untuk mengetahui tindakan yang diperlukan.

---

## Status Pengujian — Console Edition

### Windows 10 Pro

| Informasi | Keterangan |
|---|---|
| Sistem Operasi | Windows 10 Pro |
| Build | 19045 |
| Arsitektur | 64-bit |
| Windows PowerShell | 5.1 |
| Status Eksekusi | Berhasil |
| Penghapusan Terverifikasi | 53 entri |
| Nama Aplikasi Unik Dihapus | 28 |
| Tindakan Manual | 2 |
| Kegagalan Penghapusan | 0 |
| Restart Otomatis | Tidak |

Pengujian berhasil menjalankan mekanisme pemulihan awal, inventarisasi aplikasi, klasifikasi aplikasi, optimasi konfigurasi, penghapusan paket Appx, Provisioned Packages dan aplikasi desktop.

Microsoft Edge Desktop dan Microsoft OneDrive memerlukan tindakan manual.

### Windows 11 Home Single Language

| Informasi | Keterangan |
|---|---|
| Sistem Operasi | Windows 11 Home Single Language |
| Build | 26100 |
| Arsitektur | 64-bit |
| Windows PowerShell | 5.1 |
| Status Eksekusi | Berhasil |
| Pembuatan Restore CMD | Berhasil |
| Verifikasi Recovery Manifest | Berhasil |
| Pembuatan System Restore Point | Berhasil |
| Pengembalian Frekuensi Restore Point | Berhasil |
| Rendering Multi-Color Console | Berhasil |
| Restart Otomatis | Tidak |

Eksekusi berakhir dengan kode 3 karena Microsoft OneDrive, Microsoft Edge dan Microsoft Teams Meeting Add-in memerlukan tindakan manual.

Pengujian ini tidak membuktikan keberhasilan pemulihan aktual atau peningkatan performa.

---

## Pengujian Keamanan — VirusTotal

Smart Office Debloat V8.3.3 telah melalui pemindaian keamanan menggunakan VirusTotal untuk membantu mendeteksi indikasi virus, malware, trojan dan perangkat lunak berbahaya.

[![VirusTotal](https://img.shields.io/badge/VirusTotal%20CMD-0%2F61%20Detections-brightgreen?style=for-the-badge&logo=virustotal)](https://www.virustotal.com/gui/file/8675f13d975534eb0056ea557497dca390e20536f755d4520f49f60af7b007e8)

### Hasil Pemindaian Keamanan

| Informasi | Keterangan |
|---|---|
| Platform Pengujian | VirusTotal |
| Nama File | Smart_Office_Debloat_V8.3.3_Professional_Rizki.cmd |
| Versi | V8.3.3 Professional Console Edition |
| Ukuran File | 51.01 KB |
| Jumlah Engine Keamanan | 61 |
| Jumlah Deteksi Malware | 0 |
| Detection Ratio | 0/61 |
| Hasil Pemindaian | Tidak terdeteksi sebagai malware pada saat pengujian |

### SHA-256 File

```text
8675f13d975534eb0056ea557497dca390e20536f755d4520f49f60af7b007e8
```

Hash SHA-256 dapat digunakan untuk memeriksa apakah file yang diunduh identik dengan file yang telah melalui pemindaian VirusTotal.

### Verifikasi SHA-256

Pengguna dapat memeriksa hash file menggunakan Command Prompt:

```cmd
certutil -hashfile Smart_Office_Debloat_V8.3.3_Professional_Rizki.cmd SHA256
```

Bandingkan hasil hash dengan SHA-256 yang tercantum pada dokumentasi ini.

### Verifikasi Independen

Hasil pemindaian dapat diperiksa secara langsung melalui tautan berikut:

[**Lihat Hasil Analisis VirusTotal**](https://www.virustotal.com/gui/file/8675f13d975534eb0056ea557497dca390e20536f755d4520f49f60af7b007e8)

### Prinsip Transparansi dan Keamanan — Console Edition

Smart Office Debloat dikembangkan dengan pendekatan transparansi dan keamanan, meliputi:

- Source code terbuka dengan MIT License.
- Source code dapat diperiksa, dipelajari dan dikembangkan.
- Tidak menggunakan obfuscation pada engine utama.
- Tidak menggunakan encoding Base64 untuk menyembunyikan engine utama.
- Tidak menonaktifkan Microsoft Defender secara langsung.
- Tidak menghapus aplikasi yang tidak dikenal secara otomatis.
- Tidak melakukan pembersihan registry secara agresif.
- Tidak melakukan forced RAM trimming.
- Tidak mengubah konfigurasi Windows Services secara langsung.
- Tidak melakukan restart sistem secara otomatis.
- Pencadangan konfigurasi sebelum optimasi.
- Verifikasi integritas backup menggunakan SHA-256.
- Pembuatan System Restore Point sebelum optimasi.
- Pencatatan aktivitas melalui log dan laporan lokal.

### Catatan Keamanan

Hasil pemindaian 0/61 menunjukkan bahwa tidak ada engine keamanan yang menandai file tersebut sebagai malware pada saat pengujian dilakukan.

Hasil pemindaian bukan jaminan keamanan mutlak dan bukan sertifikasi keamanan software.

Hasil tersebut hanya berlaku untuk file CMD V8.3.3 dengan hash SHA-256 yang tercantum dalam dokumentasi ini. Hasil pemindaian GUI V8.5.3 belum tersedia dan tidak dapat disamakan dengan hasil Console Edition.

Setiap perubahan source code, modifikasi file atau pembaruan versi disarankan melalui pengujian keamanan ulang.

---

## Batasan dan Keamanan — Console Edition

- Penurunan penggunaan RAM dan peningkatan performa tidak dijamin.

- Tidak ada registry cleaner, forced RAM trimming, konfigurasi service langsung atau restart otomatis.

- Uninstaller vendor dapat mengubah komponen miliknya sendiri. Penghapusan aplikasi dapat mengurangi fungsi yang bergantung padanya.

- Windows Update otomatis dinonaktifkan melalui kebijakan. Jadwalkan pemasangan patch keamanan secara manual.

- Jangan gunakan pada perangkat produksi tanpa persetujuan dan pengujian.

- Restore Point dapat gagal akibat VSS, kebijakan, ruang disk atau konfigurasi Windows. Jika gagal, optimasi dibatalkan.

- System Protection dapat tetap aktif setelah eksekusi.

- Audit uninstaller yang hilang bukan bukti aplikasi sudah tidak terpasang.

- Tidak ada penghapusan otomatis entri registry orphan.

- SHA-256 memeriksa integritas file snapshot, bukan tanda tangan digital atau autentikasi sumber.

- Pengelolaan startup masih terbatas pada daftar nama aplikasi tertentu.

- Tidak semua aplikasi startup dinonaktifkan secara otomatis.

- Pengujian parser PowerShell, runtime Windows 8 dan Windows 8.1 serta pemulihan aktual masih diperlukan.

- Uji pada mesin virtual atau komputer nonkritis sebelum penerapan massal.

---

## Changelog V8.3.3

- Peningkatan pewarnaan console berdasarkan status, kategori dan kolom.
- Perbaikan tampilan tabel proses.
- Perbaikan tampilan inventaris aplikasi.
- Peningkatan tampilan klasifikasi aplikasi.
- Peningkatan tampilan informasi CPU dan RAM.
- Peningkatan tampilan laporan akhir.
- Penghapusan pengulangan informasi lokasi output.
- Penghapusan pengulangan kredit developer.
- Dual Recovery Engine dipertahankan.
- Arsitektur CMD standalone dipertahankan.

## Pembaruan GUI V8.5.3

- Pembaruan versi menjadi V8.5.3 Professional Python Edition.
- Tampilan tombol Mulai optimasi dengan sudut membulat dan gradasi biru-ungu.
- Dokumentasi hasil audit terbaru: 10 aplikasi target, 20 entri target dan 179 entri dilindungi.
- Tampilan header grafis, kartu dashboard dengan ikon dan indikator visual.
- Pintasan navigasi, pencarian dan penyegaran tampilan.
- Tampilan detail entri target serta akses detail aplikasi melalui klik dua kali.
- Screenshot aktual dashboard dan dialog Tentang aplikasi.

### Pembaruan Dokumentasi

- Penambahan hasil pengujian Windows 10 Pro.
- Penambahan hasil pengujian Windows 11 Home Single Language.
- Penambahan dokumentasi pengujian VirusTotal.
- Penambahan hash SHA-256 file.
- Penambahan panduan verifikasi integritas file.
- Penambahan badge keamanan VirusTotal.
- Penetapan MIT License.

---

## Privasi dan Keamanan Data

Smart Office Debloat melakukan pemrosesan informasi sistem secara lokal.

File backup, log dan laporan dapat berisi:

- Nama komputer.
- Nama pengguna.
- Informasi perangkat keras.
- Informasi aplikasi.
- Informasi proses.
- Konfigurasi registry.
- Lokasi file.
- MachineGuid.
- Security Identifier (SID).

Jangan mengunggah file backup, log, Restore CMD atau laporan asli ke repository publik tanpa memeriksa dan menghapus informasi sensitif.

---

## Pengembang

**Rizki Alam Ramdhani**

**Majalengka Cyber Tester**

| Informasi | Keterangan |
|---|---|
| Nama Proyek | Smart Office Debloat |
| Versi GUI | 8.5.3 |
| Versi Console | 8.3.3 |
| Edisi | Professional GUI & Console Edition |
| Pengembang | Rizki Alam Ramdhani |
| Bahasa GUI | Python |
| Bahasa Console | CMD dan Windows PowerShell |
| Lisensi | MIT License |
| Status | Release Candidate |

Repository Resmi:

https://github.com/MajalengkaCyberTester/Smart-Office-Debloat

---

## Kontribusi

Kontribusi dari komunitas terbuka untuk membantu pengembangan Smart Office Debloat.

Bentuk kontribusi dapat berupa:

- Pelaporan bug.
- Pengujian kompatibilitas Windows.
- Perbaikan source code.
- Peningkatan keamanan.
- Peningkatan dokumentasi.
- Pengembangan fitur baru.
- Peningkatan mekanisme pemulihan.
- Peningkatan antarmuka GUI dan console.

Gunakan GitHub Issues untuk melaporkan masalah dan Pull Request untuk mengajukan perubahan source code.

Seluruh kontribusi dan distribusi ulang harus mengikuti ketentuan MIT License.

---

## Lisensi

![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

Smart Office Debloat dilisensikan di bawah **MIT License**.

**Copyright (c) 2026 Rizki Alam Ramdhani**

Pengguna diberikan kebebasan untuk:

- Menggunakan software untuk keperluan pribadi maupun komersial.
- Mempelajari source code.
- Memodifikasi source code.
- Mengembangkan fitur baru.
- Melakukan fork repository.
- Mendistribusikan ulang software.
- Mengintegrasikan software ke dalam proyek lainnya.

Dengan ketentuan bahwa pemberitahuan hak cipta asli dan teks MIT License tetap disertakan dalam setiap salinan atau bagian substansial dari software.

Software ini disediakan sebagaimana adanya (AS IS), tanpa jaminan dalam bentuk apa pun, sesuai ketentuan MIT License.

Untuk informasi lengkap, silakan lihat file [LICENSE](LICENSE).

---

## Dukungan Proyek

Jika Smart Office Debloat bermanfaat bagi Anda:

- Berikan Star pada repository GitHub.
- Bagikan repository kepada pengguna lain.
- Laporkan bug melalui GitHub Issues.
- Bagikan hasil pengujian kompatibilitas.
- Berkontribusi dalam pengembangan proyek.

---

<div align="center">

# SMART OFFICE DEBLOAT

### Professional GUI & Console Edition

![GUI](https://img.shields.io/badge/GUI-8.5.3-blue?style=for-the-badge)
![Console](https://img.shields.io/badge/Console-8.3.3-brightgreen?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)
![VirusTotal](https://img.shields.io/badge/VirusTotal%20CMD-0%2F61-brightgreen?style=for-the-badge&logo=virustotal)

**Optimize. Protect. Recover.**

**Optimalkan. Lindungi. Pulihkan.**

**Developed by Rizki Alam Ramdhani**

**Majalengka Cyber Tester**

Copyright © 2026 Rizki Alam Ramdhani

Licensed under the MIT License

</div>
