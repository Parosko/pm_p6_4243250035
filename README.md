# Wisata Sumut

Aplikasi panduan wisata Sumatera Utara berbasis Flutter untuk memenuhi **Tugas Rutin 6** mata kuliah Pemrograman Mobile (Layout Responsif dan Navigasi Multi-Screen).

## Identitas Mahasiswa

- **Nama**: `Farizky Aulia Lubis`
- **NIM**: `4243250035`
- **Kelas**: `PSIK 24C`
- **Program Studi**: Ilmu Komputer 
- **Mata Kuliah**: Pemrograman Mobile 

## Deskripsi Singkat

**Wisata Sumut** menampilkan daftar destinasi wisata Sumatera Utara secara lokal (Danau Toba, Bukit Lawang, Berastagi, Istana Maimun, Air Terjun Sipiso-piso, dan Tangkahan) dalam tampilan grid responsif. Pengguna dapat membuka halaman detail setiap destinasi melalui rute `/destinasi/:id`, melihat halaman khusus jika ID tidak ditemukan, serta berpindah antara tab **Wisata** dan **Tentang** dengan tetap mempertahankan posisi navigasi masing-masing tab.

> **Catatan data**: Informasi harga tiket pada aplikasi ditandai sebagai belum diverifikasi agar tidak disajikan sebagai tarif resmi sebelum diperiksa langsung ke pengelola destinasi.

## Teknologi yang Digunakan

- Flutter & Dart (Material 3)
- `material_ui`
- `go_router` (`StatefulShellRoute.indexedStack` dan path parameter `:id`)
- Widget layout responsif (`LayoutBuilder`, `MediaQuery.sizeOf`, `GridView.builder`, `Stack`, `Row`, `Column`, `Expanded`, `ListView`, `NavigationBar`, `NavigationRail`)

## Tangkapan Layar

| Halaman Daftar (Ponsel) | Halaman Detail (Ponsel) |
| --- | --- |
| ![Daftar Ponsel](screenshots/daftar_ponsel.png) | ![Detail Ponsel](screenshots/detail_ponsel.png) |

| Halaman Daftar (Tablet / Layar Lebar) | Halaman Detail (Tablet / Layar Lebar) |
| --- | --- |
| ![Daftar Tablet](screenshots/daftar_tablet.png) | ![Detail Tablet](screenshots/detail_tablet.png) |

## Penjelasan Keputusan Responsif

Aplikasi Wisata Sumut menerapkan desain responsif dengan memisahkan keputusan tata letak tingkat aplikasi dan tingkat komponen lokal. Untuk navigasi utama di `KerangkaNavigasi`, aplikasi menggunakan `MediaQuery.sizeOf(context).width` karena keputusan berpindah dari `NavigationBar` di bagian bawah ke `NavigationRail` di bagian samping bergantung pada lebar keseluruhan jendela aplikasi. Batas lebar yang dipakai adalah 840 dp sesuai acuan Material Design 3 untuk membedakan layar ponsel atau tablet potret dengan layar lebar seperti tablet lanskap dan desktop.

Sementara itu, keputusan tata letak di dalam halaman menggunakan `LayoutBuilder` karena widget perlu membaca ruang aktual yang diberikan oleh parent, terutama saat ruang halaman berkurang oleh `NavigationRail`. Pada halaman daftar wisata, `LayoutBuilder` mengatur jumlah kolom `GridView.builder` menjadi 2 kolom untuk lebar di bawah 600 dp, 3 kolom untuk rentang 600 sampai 899 dp, dan 4 kolom untuk lebar 900 dp ke atas. Pada halaman detail destinasi, `LayoutBuilder` memakai batas 700 dp untuk beralih dari susunan vertikal menggunakan `ListView` menjadi susunan berdampingan menggunakan `Row` dan `Expanded`. Teks panjang di dalam baris ditangani dengan `Expanded` dan `TextOverflow.ellipsis` agar tidak terjadi overflow pada lebar 360 dp hingga 1280 dp.

## Pernyataan Penggunaan AI

Pengerjaan tugas ini dibantu oleh asisten AI untuk menyusun struktur kode Flutter, pengujian widget.Seluruh kode telah diperiksa, diuji, dan dipahami kembali oleh mahasiswa.
