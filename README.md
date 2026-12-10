# LAPORAN UJIAN PRAKTIKUM PEMROGRAMAN MOBILE
## Sistem Pemesanan Ruang Diskusi Kampus (Study Room Booking #121)

---

### Identitas Mahasiswa
* **Nama Lengkap:** Fahmi Hartanto
* **NIM:** 20240801121
* **Kategori NIM:** Ganjil (Digit terakhir: `1`; Kode identifikasi: `#121`)
* **Kelas:** K2
* **Paket Soal:** Set B — *Study Room Booking*
* **Program Studi:** Teknik Informatika — Universitas Esa Unggul
* **Repositori GitHub:** `ujian-praktikum-pemmob-k2-20240801121`

---

### Ringkasan Pemenuhan Kriteria Penilaian

| No | Komponen Penilaian | Bobot | Implementasi Teknis pada Aplikasi (Ketentuan NIM Ganjil) |
| :- | :--- | :---: | :--- |
| 1 | Layout 5 Halaman, Navigasi & Theme | 20% | 5 halaman inti, *Navigation Drawer* + *Named Routes*, *GridView* 2 kolom, tema primer *Amber* dengan *Dark Mode* sebagai tampilan awal serta tombol *switch* *Light/Dark Mode*. |
| 2 | REST API CRUD | 20% | Model `RoomBooking` (`fromJson`, `toJson`), operasi HTTP `GET` (`?_limit=5`), `POST` (menyertakan atribut `nim: "20240801121"`), dan `DELETE` berdasarkan ID ruang. |
| 3 | Database Lokal Persisten | 25% | Penyimpanan data ke berkas lokal `room_bookings.json` menggunakan `path_provider` (dengan mekanisme sinkronisasi otomatis saat aplikasi dimuat). |
| 4 | Location Based Service (LBS) | 10% | Pengambilan koordinat `latitude` dan `longitude` secara otomatis melalui paket `geolocator` disertai koordinat *fallback* kampus saat izin lokasi dibatasi. |
| 5 | Internationalization (i18n) | 15% | Lokalisasi dua bahasa (`app_id.arb` dan `app_en.arb`) dengan Bahasa Indonesia sebagai bahasa bawaan sesuai ketentuan NIM Ganjil serta tombol pengubah bahasa pada *AppBar* dan halaman pengaturan. |
| 6 | Testing & APK Release | 10% | 3 skenario pengujian otomatis (*Unit Test* model, *Unit Test* kalkulasi ringkasan, dan *Widget Test* antarmuka) lulus 100% (`All tests passed!`) dan kompilasi `app-release.apk`. |

---

### BAB 1. PENDAHULUAN

#### 1.1 Latar Belakang
Pengelolaan ruang diskusi dan ruang belajar mandiri di lingkungan perpustakaan maupun gedung kampus memerlukan pencatatan ketersediaan yang terstruktur agar tidak terjadi bentrok jadwal antar mahasiswa. Aplikasi **Study Room Booking #121** dikembangkan berbasis kerangka kerja Flutter untuk memfasilitasi mahasiswa dalam melihat daftar ruang diskusi, mencatat lokasi pemesanan berbasis koordinat geografis, serta mengelola ringkasan reservasi secara luring maupun daring.

#### 1.2 Spesifikasi Ketentuan NIM Ganjil (`20240801121`)
Berdasarkan digit terakhir NIM ganjil (`1`), aplikasi dikonfigurasi secara khusus dengan parameter berikut:
1. **Pola Navigasi:** Menggunakan *Navigation Drawer* yang dipadukan dengan *Named Routes* (`/` dan `/portal`) serta `Navigator.push`.
2. **Tata Letak Daftar Ruang:** Menggunakan komponen `GridView.builder` dengan konfigurasi 2 kolom (`crossAxisCount: 2`).
3. **Skema Tema Antarmuka:** Menggunakan warna primer *Amber* (`Colors.amber`) dengan mode awal *Dark Mode* serta opsi peralihan ke *Light Mode*.
4. **Bahasa Bawaan Aplikasi:** Menggunakan Bahasa Indonesia (`id`) sebagai bahasa awal dan mendukung peralihan dinamis ke Bahasa Inggris (`en`).
5. **Identitas Judul:** Memuat tiga digit terakhir NIM (`#121`) pada judul bilah aplikasi (*AppBar*).

---

### BAB 2. ARSITEKTUR SISTEM DAN STRUKTUR DIREKTORI

Kode sumber disusun secara modular dengan memisahkan lapisan model data, layanan eksternal/penyimpanan, dan antarmuka pengguna ke dalam direktori berikut:

```text
ujian_praktikum/
├── l10n.yaml                               # Konfigurasi pembangkitan kelas lokalisasi
├── lib/
│   ├── main.dart                           # Titik masuk aplikasi, konfigurasi tema Amber & routing
│   ├── l10n/
│   │   ├── app_en.arb                      # Kamus lokalisasi Bahasa Inggris
│   │   ├── app_id.arb                      # Kamus lokalisasi Bahasa Indonesia
│   │   └── app_localizations.dart          # Kelas lokalisasi hasil kompilasi Flutter
│   ├── models/
│   │   └── room_booking.dart               # Model data RoomBooking (fromJson, toJson, kalkulasi)
│   ├── screens/
│   │   ├── splash_screen.dart              # Halaman 1: Splash / Onboarding identitas mahasiswa
│   │   ├── portal_screen.dart              # Halaman 2, 4, 5 & Navigation Drawer utama
│   │   └── detail_reservasi_screen.dart    # Halaman 3: Detail ruang, form pemesan & ambil LBS
│   └── services/
│       ├── api_service.dart                # Integrasi REST API (GET, POST, DELETE)
│       ├── lbs_service.dart                # Layanan koordinat lokasi menggunakan geolocator
│       └── storage_service.dart            # Penyimpanan persisten room_bookings.json
├── test/
│   └── widget_test.dart                    # Pengujian Unit Test dan Widget Test
├── release/
│   └── app-release.apk                     # Berkas instalasi Android hasil build release
└── screenshots/                            # Dokumentasi visual antarmuka dan pengujian