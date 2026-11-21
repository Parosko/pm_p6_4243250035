import 'package:material_ui/material_ui.dart';

class Destinasi {
  const Destinasi({
    required this.id,
    required this.nama,
    required this.kabupatenKota,
    required this.kategori,
    required this.deskripsi,
    required this.hargaTiket,
    required this.ikon,
    required this.warna,
  });

  final int id;
  final String nama;
  final String kabupatenKota;
  final String kategori;
  final String deskripsi;
  final String hargaTiket;
  final IconData ikon;
  final Color warna;
}

// Catatan: informasi harga tiket belum diverifikasi dari pengelola resmi,
// sehingga ditandai untuk diperiksa kembali sebelum dijadikan acuan resmi.
const daftarDestinasi = <Destinasi>[
  Destinasi(
    id: 1,
    nama: 'Danau Toba',
    kabupatenKota: 'Kabupaten Samosir',
    kategori: 'Wisata Alam',
    deskripsi:
        'Danau vulkanik terbesar di Indonesia yang menjadi ikon pariwisata Sumatera Utara. '
        'Pengunjung dapat menikmati pemandangan perairan luas, perbukitan hijau, serta suasana '
        'budaya masyarakat Batak di sekitar Pulau Samosir.',
    hargaTiket: 'Gratis / perlu diperiksa per lokasi',
    ikon: Icons.water,
    warna: Color(0xFF0277BD),
  ),
  Destinasi(
    id: 2,
    nama: 'Bukit Lawang',
    kabupatenKota: 'Kabupaten Langkat',
    kategori: 'Ekowisata',
    deskripsi:
        'Kawasan wisata alam di tepi Taman Nasional Gunung Leuser yang dikenal sebagai habitat '
        'orangutan Sumatera. Pengunjung biasanya menyusuri jalur hutan dan menikmati aliran '
        'Sungai Bahorok.',
    hargaTiket: 'Perlu diperiksa (belum diverifikasi)',
    ikon: Icons.forest,
    warna: Color(0xFF2E7D32),
  ),
  Destinasi(
    id: 3,
    nama: 'Berastagi',
    kabupatenKota: 'Kabupaten Karo',
    kategori: 'Dataran Tinggi',
    deskripsi:
        'Kota wisata berhawa sejuk di dataran tinggi Karo yang dikelilingi pemandangan gunung '
        'dan lahan pertanian. Destinasi ini populer dengan pasar buah, bunga, serta panorama '
        'alam pegunungan.',
    hargaTiket: 'Gratis / perlu diperiksa per lokasi',
    ikon: Icons.terrain,
    warna: Color(0xFF00695C),
  ),
  Destinasi(
    id: 4,
    nama: 'Istana Maimun',
    kabupatenKota: 'Kota Medan',
    kategori: 'Wisata Budaya',
    deskripsi:
        'Bangunan bersejarah peninggalan Kesultanan Deli yang terletak di pusat Kota Medan. '
        'Arsitekturnya menampilkan perpaduan corak Melayu dengan beragam unsur budaya lain '
        'dan menjadi salah satu tujuan wisata budaya utama di Medan.',
    hargaTiket: 'Perlu diperiksa (belum diverifikasi)',
    ikon: Icons.account_balance,
    warna: Color(0xFFF9A825),
  ),
  Destinasi(
    id: 5,
    nama: 'Air Terjun Sipiso-piso',
    kabupatenKota: 'Kabupaten Karo',
    kategori: 'Wisata Alam',
    deskripsi:
        'Air terjun tinggi yang berada di kawasan perbukitan utara Danau Toba. Dari gardu '
        'pandang di bagian atas, pengunjung dapat melihat aliran air terjun sekaligus '
        'bentang alam Danau Toba dari kejauhan.',
    hargaTiket: 'Perlu diperiksa (belum diverifikasi)',
    ikon: Icons.waves,
    warna: Color(0xFF00838F),
  ),
  Destinasi(
    id: 6,
    nama: 'Tangkahan',
    kabupatenKota: 'Kabupaten Langkat',
    kategori: 'Ekowisata',
    deskripsi:
        'Kawasan ekowisata berbasis masyarakat yang berada di sekitar Taman Nasional Gunung '
        'Leuser. Tempat ini menawarkan suasana hutan tropis yang tenang, aliran sungai jernih, '
        'serta kegiatan wisata alam yang ramah lingkungan.',
    hargaTiket: 'Perlu diperiksa (belum diverifikasi)',
    ikon: Icons.park,
    warna: Color(0xFF558B2F),
  ),
];

Destinasi? cariDestinasi(int id) {
  for (final d in daftarDestinasi) {
    if (d.id == id) return d;
  }
  return null;
}
