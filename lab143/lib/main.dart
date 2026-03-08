// ═══════════════════════════════════════════════════════════════════
//  SIS048 - Lab 1.4.3: Conexión API REST con Freezed
//  main.dart — Punto de entrada de la aplicación
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'screens/posts_screen.dart';
import 'screens/users_screen.dart';
import 'screens/albums_screen.dart';
import 'screens/demo_codegen_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const SIS048App());
}

class SIS048App extends StatelessWidget {
  const SIS048App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIS048 · Lab 1.4.3',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const HomeScreen(),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
//  Pantalla principal: navegación hacia los módulos del lab
// ═══════════════════════════════════════════════════════════════════
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FF),
      appBar: AppBar(
        title: const Text('SIS048 · Lab 1.4.3'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // ── Encabezado ──────────────────────────────────────
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primary,
                    Theme.of(context).colorScheme.secondary,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Protocolo HTTP · JSON · Freezed',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Consume una API REST pública, deserializa JSON '
                    'con Freezed + json_serializable y renderiza listas.',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.85),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _chip('http ^1.2.0'),
                      _chip('freezed ^2.5.2'),
                      _chip('json_serializable'),
                      _chip('build_runner'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            const Text(
              'Módulos del Laboratorio',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F3864),
              ),
            ),
            const SizedBox(height: 12),

            // ── Tarjetas de módulos ─────────────────────────────
            _ModuleCard(
              icon: Icons.article_outlined,
              color: const Color(0xFF2E4D9E),
              number: '01',
              title: 'Posts API',
              subtitle:
                  'GET /posts → List<Post>\nFreezeD + FutureBuilder + ListView',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PostsScreen()),
              ),
            ),
            _ModuleCard(
              icon: Icons.people_outline,
              color: const Color(0xFF1B7E4D),
              number: '02',
              title: 'Users API',
              subtitle:
                  'GET /users → List<User>\nModelo anidado (Address, Geo, Company)',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const UsersScreen()),
              ),
            ),
            _ModuleCard(
              icon: Icons.photo_album_outlined,
              color: const Color(0xFF8B2FC9),
              number: '03',
              title: 'Albums API',
              subtitle:
                  'GET /albums + GET /photos/:albumId\nFuture.wait() — solicitudes paralelas',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AlbumsScreen()),
              ),
            ),
            _ModuleCard(
              icon: Icons.code,
              color: const Color(0xFFC0392B),
              number: '04',
              title: 'Demo Codegen',
              subtitle:
                  'Comparación: Manual vs json_serializable vs Freezed\nVisualización interactiva',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DemoCodegenScreen()),
              ),
            ),

            const SizedBox(height: 24),
            // ── Nota sobre codegen ───────────────────────────────
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF8E1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFFFD54F)),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline,
                      color: Color(0xFFF57F17), size: 20),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Los archivos .freezed.dart y .g.dart en models/ '
                      'son GENERADOS por build_runner. Ejecuta:\n\n'
                      'dart run build_runner build --delete-conflicting-outputs',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF5D4037),
                        fontFamily: 'monospace',
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _chip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.4)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
//  Widget: Tarjeta de módulo
// ═══════════════════════════════════════════════════════════════════
class _ModuleCard extends StatelessWidget {
  const _ModuleCard({
    required this.icon,
    required this.color,
    required this.number,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String number;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            number,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: color,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: Colors.grey[400]),
            ],
          ),
        ),
      ),
    );
  }
}
