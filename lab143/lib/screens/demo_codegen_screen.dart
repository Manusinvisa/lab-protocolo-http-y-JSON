// ═══════════════════════════════════════════════════════════════════
//  screens/demo_codegen_screen.dart
//
//  Pantalla 04: Demo Interactiva — Comparación de Enfoques
//  Demuestra visualmente:
//    • Serialización MANUAL (fromJson/toJson a mano)
//    • json_serializable (código generado, solo JSON)
//    • Freezed + json_serializable (código generado + inmutable)
//  El usuario puede ver el código equivalente de cada enfoque
//  y los artefactos generados.
// ═══════════════════════════════════════════════════════════════════

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/post.dart';

class DemoCodegenScreen extends StatefulWidget {
  const DemoCodegenScreen({super.key});

  @override
  State<DemoCodegenScreen> createState() => _DemoCodegenScreenState();
}

class _DemoCodegenScreenState extends State<DemoCodegenScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Post de ejemplo para las demostraciones
  final _jsonEjemplo = const {
    'userId': 1,
    'id': 42,
    'title': 'Aprendiendo Freezed en Flutter',
    'body': 'Freezed genera copyWith, ==, hashCode y toJson automáticamente.',
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FF),
      appBar: AppBar(
        title: const Text('04 · Demo Codegen'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'Manual'),
            Tab(text: 'json_serial.'),
            Tab(text: 'Freezed'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _ManualTab(jsonData: _jsonEjemplo),
          _JsonSerializableTab(jsonData: _jsonEjemplo),
          _FreezedTab(jsonData: _jsonEjemplo),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
//  Tab 1: Serialización Manual
// ═══════════════════════════════════════════════════════════════════
class _ManualTab extends StatelessWidget {
  const _ManualTab({required this.jsonData});
  final Map<String, dynamic> jsonData;

  @override
  Widget build(BuildContext context) {
    // Simulación de fromJson manual
    final id = jsonData['id'] as int;
    final userId = jsonData['userId'] as int;
    final title = jsonData['title'] as String;
    final body = jsonData['body'] as String;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ProConCard(
            pros: const ['Sin dependencias extra', 'Fácil de entender'],
            cons: const [
              'Código repetitivo (boilerplate)',
              'Errores solo en runtime',
              'Sin copyWith, ==, hashCode',
              'No escala en proyectos grandes',
            ],
            color: const Color(0xFFC0392B),
          ),
          const SizedBox(height: 16),
          _CodeBlock(
            titulo: 'Código fuente (escribes TÚ todo esto)',
            codigo: '''class Post {
  final int userId, id;
  final String title, body;

  const Post({
    required this.userId, required this.id,
    required this.title,  required this.body,
  });

  // ❌ Debes escribir esto MANUALMENTE
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      userId: json['userId'] as int,    // ⚠️ error en runtime
      id:     json['id']     as int,    //    si el nombre está
      title:  json['title']  as String, //    mal escrito
      body:   json['body']   as String,
    );
  }

  // ❌ También manual
  Map<String, dynamic> toJson() => {
    'userId': userId, 'id': id,
    'title': title,   'body': body,
  };

  // ❌ Y esto también...
  Post copyWith({int? userId, int? id,
                 String? title, String? body}) {
    return Post(
      userId: userId ?? this.userId,
      id:     id     ?? this.id,
      title:  title  ?? this.title,
      body:   body   ?? this.body,
    );
  }
  @override
  bool operator ==(Object other) => /* ... */;
  @override
  int get hashCode => /* ... */;
  @override
  String toString() => 'Post(id: \$id, title: \$title)';
}''',
            color: const Color(0xFFC0392B),
          ),
          const SizedBox(height: 12),
          _ResultadoCard(
            titulo: 'Resultado de fromJson()',
            campos: [
              ('userId', '$userId'),
              ('id', '$id'),
              ('title', title),
              ('body', body),
            ],
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
//  Tab 2: json_serializable
// ═══════════════════════════════════════════════════════════════════
class _JsonSerializableTab extends StatelessWidget {
  const _JsonSerializableTab({required this.jsonData});
  final Map<String, dynamic> jsonData;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ProConCard(
            pros: const [
              'fromJson/toJson generados automáticamente',
              'Type-safe: errores en compilación',
              '@JsonKey para renaming y defaults',
            ],
            cons: const [
              'Sin inmutabilidad garantizada',
              'Sin copyWith automático',
              'Sin == ni hashCode generados',
            ],
            color: const Color(0xFF2E4D9E),
          ),
          const SizedBox(height: 16),
          _CodeBlock(
            titulo: 'Código fuente (lo que escribes tú)',
            codigo: '''import \'package:json_annotation/json_annotation.dart\';

part \'post.g.dart\'; // ← archivo generado por build_runner

@JsonSerializable()
class Post {
  final int userId, id;
  final String title, body;

  const Post({required this.userId, required this.id,
              required this.title,  required this.body});

  // ✅ Delega en el código GENERADO
  factory Post.fromJson(Map<String, dynamic> json)
      => _\$PostFromJson(json);

  Map<String, dynamic> toJson() => _\$PostToJson(this);
}''',
            color: const Color(0xFF2E4D9E),
          ),
          const SizedBox(height: 12),
          _CodeBlock(
            titulo: 'post.g.dart — GENERADO por build_runner',
            codigo: '''// GENERATED CODE - DO NOT MODIFY BY HAND

Post _\$PostFromJson(Map<String, dynamic> json) => Post(
  userId: (json[\'userId\'] as num).toInt(),
  id:     (json[\'id\']     as num).toInt(),
  title:   json[\'title\']  as String,
  body:    json[\'body\']   as String,
);

Map<String, dynamic> _\$PostToJson(Post instance) =>
    <String, dynamic>{
      \'userId\': instance.userId,
      \'id\':     instance.id,
      \'title\':  instance.title,
      \'body\':   instance.body,
    };''',
            color: Colors.grey,
            generado: true,
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
//  Tab 3: Freezed + json_serializable
// ═══════════════════════════════════════════════════════════════════
class _FreezedTab extends StatefulWidget {
  const _FreezedTab({required this.jsonData});
  final Map<String, dynamic> jsonData;

  @override
  State<_FreezedTab> createState() => _FreezedTabState();
}

class _FreezedTabState extends State<_FreezedTab> {
  // Demostración en vivo con el modelo Freezed real
  late Post _post;
  String _ultimaOperacion = 'Post creado con fromJson()';

  @override
  void initState() {
    super.initState();
    _post = Post.fromJson(widget.jsonData);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ProConCard(
            pros: const [
              'fromJson/toJson generados (json_serializable)',
              'copyWith(), ==, hashCode, toString() generados',
              'Inmutabilidad garantizada (todos final)',
              'Union types / Sealed classes',
              'Estándar de la industria Flutter',
            ],
            cons: const [
              'Mayor configuración inicial',
              'Requiere build_runner',
            ],
            color: const Color(0xFF1B7E4D),
          ),
          const SizedBox(height: 16),

          // ── Demo en vivo ─────────────────────────────────────
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                  color: const Color(0xFF1B7E4D).withOpacity(0.4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.play_circle_outline,
                        color: Color(0xFF1B7E4D), size: 18),
                    SizedBox(width: 8),
                    Text(
                      'Demo en Vivo — Objeto Freezed real',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B5E20),
                          fontSize: 13),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  _ultimaOperacion,
                  style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF2E7D32),
                      fontFamily: 'monospace'),
                ),
                const SizedBox(height: 12),
                // Estado actual
                _ResultadoCard(
                  titulo: 'Estado actual del objeto',
                  campos: [
                    ('id', '${_post.id}'),
                    ('userId', '${_post.userId}'),
                    ('title', _post.title),
                    ('body', _post.body),
                  ],
                ),
                const SizedBox(height: 12),
                // Botones de demostración
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _DemoButton(
                      label: 'copyWith(title: ...)',
                      color: const Color(0xFF2E4D9E),
                      onPressed: () {
                        setState(() {
                          _post = _post.copyWith(
                              title: 'Título modificado con copyWith()');
                          _ultimaOperacion =
                              '_post.copyWith(title: "Título modificado...")';
                        });
                      },
                    ),
                    _DemoButton(
                      label: 'Restaurar fromJson()',
                      color: const Color(0xFF8B2FC9),
                      onPressed: () {
                        setState(() {
                          _post = Post.fromJson(widget.jsonData);
                          _ultimaOperacion =
                              'Post.fromJson(jsonData) — restaurado';
                        });
                      },
                    ),
                    _DemoButton(
                      label: 'Mostrar toJson()',
                      color: const Color(0xFFC0392B),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text('toJson()'),
                            content: Text(
                              const JsonEncoder.withIndent('  ')
                                  .convert(_post.toJson()),
                              style: const TextStyle(
                                  fontFamily: 'monospace', fontSize: 13),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Cerrar'),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    _DemoButton(
                      label: '== (igualdad de valor)',
                      color: const Color(0xFF1B7E4D),
                      onPressed: () {
                        final copia = Post.fromJson(widget.jsonData);
                        final igual = _post == copia;
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text(
                            '_post == otraCopia → $igual\n'
                            '(Freezed compara por VALOR, no por referencia)',
                          ),
                          backgroundColor:
                              igual ? Colors.green : Colors.orange,
                        ));
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),
          _CodeBlock(
            titulo: 'Código fuente Freezed (lo que escribes tú)',
            codigo: '''import \'package:freezed_annotation/freezed_annotation.dart\';

part \'post.freezed.dart\'; // generado: ==, hashCode, copyWith
part \'post.g.dart\';       // generado: fromJson, toJson

@freezed
class Post with _\$Post {
  const factory Post({
    required int    userId,
    required int    id,
    required String title,
    required String body,
  }) = _Post; // clase privada generada

  // ✅ Activa la generación de fromJson/toJson
  factory Post.fromJson(Map<String, dynamic> json)
      => _\$PostFromJson(json);
}''',
            color: const Color(0xFF1B7E4D),
          ),
          const SizedBox(height: 12),
          _ArtefactosCard(),
        ],
      ),
    );
  }
}

// ─── Widgets auxiliares ───────────────────────────────────────────

class _ProConCard extends StatelessWidget {
  const _ProConCard(
      {required this.pros, required this.cons, required this.color});
  final List<String> pros;
  final List<String> cons;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10),
                bottomLeft: Radius.circular(10),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('✅ Ventajas',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: Colors.green)),
                const SizedBox(height: 6),
                ...pros.map((p) => Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Text('• $p',
                          style: const TextStyle(fontSize: 11)),
                    )),
              ],
            ),
          ),
        ),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('❌ Limitaciones',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: Colors.red)),
                const SizedBox(height: 6),
                ...cons.map((c) => Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Text('• $c',
                          style: const TextStyle(fontSize: 11)),
                    )),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CodeBlock extends StatelessWidget {
  const _CodeBlock(
      {required this.titulo,
      required this.codigo,
      required this.color,
      this.generado = false});
  final String titulo;
  final String codigo;
  final Color color;
  final bool generado;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (generado)
              Container(
                margin: const EdgeInsets.only(right: 6),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text('GENERADO',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold)),
              ),
            Expanded(
              child: Text(
                titulo,
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: color),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.copy, size: 16),
              onPressed: () {
                Clipboard.setData(ClipboardData(text: codigo));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text('Código copiado al portapapeles')),
                );
              },
            ),
          ],
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            codigo,
            style: const TextStyle(
              fontFamily: 'monospace',
              fontSize: 11,
              color: Color(0xFFD4D4D4),
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}

class _ResultadoCard extends StatelessWidget {
  const _ResultadoCard({required this.titulo, required this.campos});
  final String titulo;
  final List<(String, String)> campos;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '// $titulo',
            style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 11,
                color: Color(0xFF6A9955)),
          ),
          const SizedBox(height: 6),
          ...campos.map((campo) => Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: RichText(
                  text: TextSpan(
                    style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 11,
                        height: 1.5),
                    children: [
                      TextSpan(
                          text: campo.$1,
                          style: const TextStyle(color: Color(0xFF9CDCFE))),
                      const TextSpan(
                          text: ': ',
                          style: TextStyle(color: Colors.white)),
                      TextSpan(
                          text: '"${campo.$2}"',
                          style:
                              const TextStyle(color: Color(0xFFCE9178))),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}

class _DemoButton extends StatelessWidget {
  const _DemoButton(
      {required this.label,
      required this.color,
      required this.onPressed});
  final String label;
  final Color color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        textStyle: const TextStyle(fontSize: 11),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(label),
    );
  }
}

class _ArtefactosCard extends StatelessWidget {
  const _ArtefactosCard();

  @override
  Widget build(BuildContext context) {
    const items = [
      ('copyWith()', 'Copia inmutable con campos modificados'),
      ('== & hashCode', 'Igualdad por valor (deep equality)'),
      ('toString()', 'Representación legible para debug'),
      ('fromJson()', 'Generado por json_serializable'),
      ('toJson()', 'Generado por json_serializable'),
      ('Inmutabilidad', 'Todos los campos son final'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '🧩 Artefactos generados automáticamente',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
        ),
        const SizedBox(height: 8),
        ...items.map((item) => ListTile(
              dense: true,
              leading: const Icon(Icons.auto_awesome,
                  color: Color(0xFF1B7E4D), size: 18),
              title: Text(item.$1,
                  style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1B7E4D))),
              subtitle: Text(item.$2,
                  style: const TextStyle(fontSize: 11)),
              contentPadding: EdgeInsets.zero,
            )),
      ],
    );
  }
}
