// ═══════════════════════════════════════════════════════════════════
//  screens/posts_screen.dart
//
//  Pantalla 01: Lista de Posts
//  Demuestra:
//    • Future guardado en initState() (nunca en build())
//    • FutureBuilder con los 3 estados: waiting / error / data
//    • ListView.separated con ListTile
//    • Búsqueda en cliente (filter sobre lista ya cargada)
//    • Navegación a PostDetailScreen
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import '../models/post.dart';
import '../services/api_service.dart';
import '../widgets/estado_widgets.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  final _api = ApiService();

  // ✅ CORRECTO: Future guardado en initState, NO en build()
  // Si se crea en build(), se relanza la petición en cada rebuild.
  late final Future<List<Post>> _futurePosts;

  // Estado de búsqueda local
  String _query = '';

  @override
  void initState() {
    super.initState();
    // Llamada HTTP única al montar el widget
    _futurePosts = _api.fetchPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FF),
      appBar: AppBar(
        title: const Text('01 · Posts API'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: TextField(
              onChanged: (v) => setState(() => _query = v.toLowerCase()),
              decoration: InputDecoration(
                hintText: 'Buscar posts...',
                prefixIcon: const Icon(Icons.search, size: 20),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
      ),

      body: FutureBuilder<List<Post>>(
        future: _futurePosts,
        builder: (context, snapshot) {

          // ── Estado 1: esperando respuesta HTTP ─────────────────
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget(mensaje: 'Cargando posts...');
          }

          // ── Estado 2: error en la solicitud ───────────────────
          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          // ── Estado 3: datos disponibles ───────────────────────
          final allPosts = snapshot.data!;

          // Filtrado local: no requiere otra llamada HTTP
          final posts = _query.isEmpty
              ? allPosts
              : allPosts
                  .where((p) =>
                      p.title.toLowerCase().contains(_query) ||
                      p.body.toLowerCase().contains(_query))
                  .toList();

          if (posts.isEmpty) {
            return const Center(child: Text('Sin resultados para la búsqueda.'));
          }

          return Column(
            children: [
              // Badge de contador
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Row(
                  children: [
                    _Chip(
                      label: '${posts.length} posts',
                      color: const Color(0xFF2E4D9E),
                    ),
                    if (_query.isNotEmpty) ...[
                      const SizedBox(width: 8),
                      _Chip(
                        label: 'filtrado: "$_query"',
                        color: const Color(0xFFC0392B),
                      ),
                    ],
                  ],
                ),
              ),

              // Lista principal
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(12),
                  itemCount: posts.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 6),
                  itemBuilder: (context, index) {
                    final post = posts[index];
                    return _PostCard(
                      post: post,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PostDetailScreen(post: post),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ─── Widget: tarjeta de post ──────────────────────────────────────
class _PostCard extends StatelessWidget {
  const _PostCard({required this.post, required this.onTap});
  final Post post;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar con ID
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFF2E4D9E).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    '${post.id}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2E4D9E),
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      post.body,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                        height: 1.4,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(Icons.person_outline,
                            size: 13, color: Colors.grey[500]),
                        const SizedBox(width: 3),
                        Text(
                          'userId: ${post.userId}',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: Colors.grey[300], size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Chip pequeño ────────────────────────────────────────────────
class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.color});
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
//  PostDetailScreen — detalle de un Post
//  Demuestra: copyWith() de Freezed para modificar estado local
// ═══════════════════════════════════════════════════════════════════
class PostDetailScreen extends StatefulWidget {
  const PostDetailScreen({super.key, required this.post});
  final Post post;

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  // Usamos copyWith() de Freezed para demostrar inmutabilidad
  late Post _post;
  bool _editando = false;
  late TextEditingController _titleCtrl;

  @override
  void initState() {
    super.initState();
    _post = widget.post;
    _titleCtrl = TextEditingController(text: _post.title);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FF),
      appBar: AppBar(
        title: Text('Post #${_post.id}'),
        actions: [
          IconButton(
            icon: Icon(_editando ? Icons.check : Icons.edit_outlined),
            onPressed: () {
              if (_editando) {
                // Freezed copyWith(): crea una NUEVA instancia inmutable
                // con el campo title modificado. El original no cambia.
                setState(() {
                  _post = _post.copyWith(title: _titleCtrl.text);
                  _editando = false;
                });
              } else {
                setState(() => _editando = true);
              }
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Demostración de copyWith
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F4FD),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFF2E4D9E).withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline,
                      color: Color(0xFF2E4D9E), size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '🧊 Objeto Freezed inmutable. '
                      'Toca ✏️ para editar el título con copyWith().',
                      style: const TextStyle(
                          fontSize: 12, color: Color(0xFF1F3864)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ID y userId
            Row(
              children: [
                _DetailChip(label: 'id: ${_post.id}', color: const Color(0xFF2E4D9E)),
                const SizedBox(width: 8),
                _DetailChip(label: 'userId: ${_post.userId}', color: const Color(0xFF1B7E4D)),
              ],
            ),
            const SizedBox(height: 16),

            // Título (editable con copyWith)
            const Text('Título', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF666666))),
            const SizedBox(height: 6),
            _editando
                ? TextField(
                    controller: _titleCtrl,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    maxLines: 2,
                  )
                : Text(
                    _post.title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        height: 1.4),
                  ),
            const SizedBox(height: 20),

            // Body
            const Text('Contenido', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF666666))),
            const SizedBox(height: 6),
            Text(
              _post.body,
              style: const TextStyle(fontSize: 15, height: 1.6, color: Color(0xFF333333)),
            ),
            const SizedBox(height: 30),

            // Panel de debug: toString() de Freezed
            ExpansionTile(
              title: const Text(
                'toString() generado por Freezed',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
              children: [
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1E1E),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _post.toString(),
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 11,
                      color: Color(0xFF9CDCFE),
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),

            // Panel JSON: toJson() de Freezed
            ExpansionTile(
              title: const Text(
                'toJson() generado por Freezed',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
              children: [
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1E1E),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _prettyJson(_post.toJson()),
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 11,
                      color: Color(0xFFCE9178),
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _prettyJson(Map<String, dynamic> json) {
    final buffer = StringBuffer('{\n');
    json.forEach((key, value) {
      buffer.writeln('  "$key": "$value",');
    });
    buffer.write('}');
    return buffer.toString();
  }
}

class _DetailChip extends StatelessWidget {
  const _DetailChip({required this.label, required this.color});
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
            fontSize: 12, color: color, fontWeight: FontWeight.bold),
      ),
    );
  }
}
