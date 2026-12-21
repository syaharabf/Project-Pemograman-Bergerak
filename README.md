<div align="center">

# 🕌 Sakinah App
### *Daily Worship Tracker — Sholat Wajib & Amalan Sunnah*

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Platform](https://img.shields.io/badge/Platform-Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)](https://www.android.com)
[![Course](https://img.shields.io/badge/UAS-Pemrograman%20Bergerak-0F766E?style=for-the-badge)](#)

Aplikasi *mobile* ringan berbasis **Flutter** untuk membantu mencatat, memantau, dan mengevaluasi konsistensi ibadah harian (sholat wajib & amalan sunnah) secara lokal tanpa gangguan iklan.

[Tentang Proyek](#-tentang-proyek) • [Fitur Utama](#-fitur-utama) • [UI/UX & Tangkapan Layar](#-uiux--tangkapan-layar) • [Dokumen](#-dokumen) • [Cara Menjalankan](#-cara-menjalankan)

</div>

---

## 📌 Tentang Proyek

**Sakinah App** dikembangkan untuk memenuhi **UAS Pemrograman Bergerak (PB26)** dengan pendekatan iteratif: dimulai dari perancangan antarmuka (UI/UX) dan dokumen spesifikasi, dilanjutkan implementasi modul inti berbasis Flutter, serta penyusunan dokumen persiapan publikasi.

---

## ✨ Fitur Utama

| Modul | Deskripsi |
| :--- | :--- |
| **Dashboard Harian** | Menampilkan progres ibadah hari ini, jadwal sholat acuan, dan pengaturan lokasi. |
| **Detail Sholat Wajib** | Pencatatan status (*Tepat Waktu* / *Molor*), cara (*Berjamaah* / *Sendiri*), lokasi (*Masjid* / *Rumah* / *Kampus*), opsi *Rawatib*, dan catatan singkat. |
| **Amalan Sunnah** | *Checklist* harian untuk Tilawah Al-Qur'an, Sholat Dhuha, Sholat Rawatib, dan Puasa Sunnah. |
| **Statistik & Riwayat** | Rekap harian dan riwayat tersimpan lokal di perangkat. |

---

## 🎨 UI/UX & Tangkapan Layar

### Rancangan Antarmuka (UI/UX)

| Dashboard | Detail Amalan | Statistik |
| :---: | :---: | :---: |
| ![UI Dashboard](dashboard.png) | ![UI Detail Amalan](detail_amalan.png) | ![UI Statistik](statistik.png) |

### Hasil Build di Perangkat (Redmi Note 8 — Android 9)

- screenshots/app/dashboard_app.jpg — Dashboard & progres harian
- screenshots/app/detail_sholat_app.jpg — Form detail sholat wajib
- screenshots/app/sunnah_app.jpg — Checklist amalan sunnah
- screenshots/app/statistik_app.jpg — Rekap & riwayat lokal

---

## 📄 Dokumen

- **Spesifikasi Kebutuhan:** `Dokumen Spesifikasi Aplikasi Sakinah App.pdf`
- **Persiapan Publikasi (Soal 2 — 20%):** `Dokumen Persiapan Publikasi Sakinah App.pdf`

---

## 🛠️ Teknologi & Catatan Implementasi

- **Framework & Bahasa:** Flutter (Material 3), Dart
- **Penyimpanan Lokal:** File JSON lokal (`dart:io`) pada *build* UAS agar ringan di lingkungan pengembangan *(rencana migrasi ke SQLite/Hive serta integrasi GPS & notifikasi lokal pada rilis lanjutan)*
- **Perangkat Uji:** Redmi Note 8 (Android 9 / API 28)

---

## 👤 Pengembang

- **Nama: Syahara Bintang Fiisura**
- **Repositori: github.com/syaharabf/Project-Pemrograman-Bergerak**

---

## 🚀 Cara Menjalankan

```bash
git clone [https://github.com/syaharabf/Project-Pemrograman-Bergerak.git](https://github.com/syaharabf/Project-Pemrograman-Bergerak.git)
cd Project-Pemrograman-Bergerak
flutter pub get
flutter run 



