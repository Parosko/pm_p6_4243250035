import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'data.dart';

class HalamanDetail extends StatelessWidget {
  const HalamanDetail({super.key, required this.destinasi});

  final Destinasi? destinasi; // null jika ID pada URL tidak valid atau tidak ada

  @override
  Widget build(BuildContext context) {
    final d = destinasi;
    if (d == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Destinasi Tidak Ditemukan')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.location_off_outlined, size: 64),
                const SizedBox(height: 12),
                const Text(
                  'Destinasi tidak ditemukan.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => context.go('/'),
                  child: const Text('Kembali ke Beranda'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    // Menggunakan Stack untuk menumpuk label kategori di atas area ikon destinasi
    final gambar = AspectRatio(
      aspectRatio: 4 / 3,
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              color: d.warna.withValues(alpha: 0.15),
              child: Icon(d.ikon, size: 112, color: d.warna),
            ),
          ),
          Positioned(
            left: 16,
            top: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: skema.surface.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                d.kategori,
                style: teks.labelMedium?.copyWith(color: skema.primary),
              ),
            ),
          ),
        ],
      ),
    );

    final info = Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(d.nama, style: teks.headlineSmall),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.place_outlined, size: 18, color: skema.primary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  d.kabupatenKota,
                  style: teks.titleMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Chip(label: Text(d.kategori)),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.confirmation_number_outlined,
                size: 18,
                color: skema.onSurfaceVariant,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Tiket: ${d.hargaTiket}',
                  style: teks.bodyMedium?.copyWith(color: skema.primary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(d.deskripsi, style: teks.bodyLarge),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(d.nama)),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Layar lebar: area gambar dan informasi berdampingan
          if (constraints.maxWidth >= 700) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: gambar),
                Expanded(child: SingleChildScrollView(child: info)),
              ],
            );
          }

          // Layar sempit: area gambar di atas dan informasi di bawah
          return ListView(children: [gambar, info]);
        },
      ),
    );
  }
}
