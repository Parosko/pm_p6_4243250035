import 'package:material_ui/material_ui.dart';

class HalamanTentang extends StatelessWidget {
  const HalamanTentang({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Tentang')),
      body: ListView(
        children: [
          SizedBox(
            height: 180,
            child: Stack(
              children: [
                Positioned.fill(
                  child: ColoredBox(color: skema.primaryContainer),
                ),
                Positioned(
                  right: -20,
                  bottom: -24,
                  child: Icon(
                    Icons.explore,
                    size: 160,
                    color: skema.primary.withValues(alpha: 0.2),
                  ),
                ),
                Positioned(
                  left: 20,
                  bottom: 20,
                  right: 20,
                  child: Text(
                    'Wisata Sumut',
                    style: teks.headlineSmall?.copyWith(
                      color: skema.onPrimaryContainer,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Tentang Aplikasi'),
            subtitle: Text(
              'Panduan wisata Sumatera Utara yang menampilkan daftar destinasi '
              'beserta informasi lokasi, kategori, dan deskripsi singkat.',
            ),
          ),
          const ListTile(
            leading: Icon(Icons.devices_outlined),
            title: Text('Tampilan Responsif'),
            subtitle: Text(
              'Menyesuaikan jumlah kolom grid, susunan halaman detail, dan '
              'navigasi untuk layar ponsel maupun tablet.',
            ),
          ),
          const ListTile(
            leading: Icon(Icons.school_outlined),
            title: Text('Tugas Rutin 6'),
            subtitle: Text('Mata Kuliah Pemrograman Mobile'),
          ),
        ],
      ),
    );
  }
}
