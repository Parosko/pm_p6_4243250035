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
            leading: Icon(Icons.info_outlined),
            title: Text('Disclaimer'),
            subtitle: Text(
              'Informasi yang ditampilkan mungkin belum yang terbaru'
              ' silahkan cek sumber terpercaya lainnya untuk konfirmasi.',
            ),
          ),
        ],
      ),
    );
  }
}
