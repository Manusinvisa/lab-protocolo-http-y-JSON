// ═══════════════════════════════════════════════════════════════════
//  screens/albums_screen.dart
//
//  Pantalla 03: Albums + Photos con Future.wait()
//  Demuestra:
//    • Future.wait() para solicitudes HTTP en paralelo
//    • Diferencia temporal: paralelo vs secuencial
//    • Expansión de álbum para ver sus fotos
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import '../models/album.dart';
import '../services/api_service.dart';
import '../widgets/estado_widgets.dart';

class AlbumsScreen extends StatefulWidget {
  const AlbumsScreen({super.key});

  @override
  State<AlbumsScreen> createState() => _AlbumsScreenState();
}

class _AlbumsScreenState extends State<AlbumsScreen> {
  final _api = ApiService();
  late final Future<List<AlbumWithPhotos>> _futureAlbums;

  // Métricas de tiempo para comparar paralelo vs secuencial
  DateTime? _inicio;
  Duration? _duracion;

  @override
  void initState() {
    super.initState();
    _inicio = DateTime.now();
    _futureAlbums = _api.fetchAlbumsWithPhotos(count: 5).then((result) {
      _duracion = DateTime.now().difference(_inicio!);
      return result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FF),
      appBar: AppBar(title: const Text('03 · Albums + Future.wait()')),
      body: FutureBuilder<List<AlbumWithPhotos>>(
        future: _futureAlbums,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget(
              mensaje: 'Cargando 5 álbumes con fotos\nen paralelo (Future.wait)...',
            );
          }
          if (snapshot.hasError) {
            return Center
            (
              child: Text('Error: ${snapshot.error}'),
            );
          }
          final albums = snapshot.data!;

          return Column(
            children: [
              // ── Banner Future.wait ─────────────────────────
              Container(
                margin: const EdgeInsets.all(12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E5F5),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: const Color(0xFF8B2FC9).withOpacity(0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.bolt, color: Color(0xFF8B2FC9), size: 18),
                        const SizedBox(width: 8),
                        const Text(
                          'Future.wait() — Paralelo',
                          style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF4A148C)),
                        ),
                        const Spacer(),
                        if (_duracion != null)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFF8B2FC9),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '${_duracion!.inMilliseconds} ms',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '5 solicitudes GET /photos?albumId=N lanzadas en paralelo.\n'
                      'Tiempo total ≈ max(t1,t2,...t5), no t1+t2+...+t5.',
                      style: TextStyle(fontSize: 12, color: Color(0xFF4A148C)),
                    ),
                    const SizedBox(height: 6),
                    // Código demostrativo
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E1E1E),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'final results = await Future.wait(\n'
                        '  albums.map((a) => fetchPhotos(a.id)),\n'
                        ');',
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 11,
                          color: Color(0xFF9CDCFE),
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Lista de álbumes ───────────────────────────
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: albums.length,
                  itemBuilder: (context, i) =>
                      _AlbumCard(albumWithPhotos: albums[i]),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ─── Widget: tarjeta de álbum con ExpansionTile ───────────────────
class _AlbumCard extends StatelessWidget {
  const _AlbumCard({required this.albumWithPhotos});
  final AlbumWithPhotos albumWithPhotos;

  @override
  Widget build(BuildContext context) {
    final album = albumWithPhotos.album;
    final photos = albumWithPhotos.photos;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          leading: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFF8B2FC9).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.photo_album_outlined,
                color: Color(0xFF8B2FC9), size: 22),
          ),
          title: Text(
            album.title,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          subtitle: Text(
            'userId: ${album.userId}  ·  ${photos.length} fotos',
            style: TextStyle(fontSize: 11, color: Colors.grey[600]),
          ),
          children: [
            const Divider(height: 1),
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.all(10),
                itemCount: photos.take(10).length,
                itemBuilder: (context, i) {
                  final photo = photos[i];
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Column(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              photo.thumbnailUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const Icon(
                                  Icons.broken_image, color: Colors.grey),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '#${photo.id}',
                          style: const TextStyle(
                              fontSize: 10, color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
