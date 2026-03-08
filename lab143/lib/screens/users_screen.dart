// ═══════════════════════════════════════════════════════════════════
//  screens/users_screen.dart
//
//  Pantalla 02: Lista de Usuarios con Objetos Anidados
//  Demuestra:
//    • Freezed con objetos anidados: User → Address → Geo, Company
//    • Un solo fromJson() deserializa toda la jerarquía automáticamente
//    • ExpansionTile para mostrar datos anidados
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/api_service.dart';
import '../widgets/estado_widgets.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  final _api = ApiService();

  // Future guardado en initState, no en build()
  late final Future<List<User>> _futureUsers;

  @override
  void initState() {
    super.initState();
    _futureUsers = _api.fetchUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FF),
      appBar: AppBar(title: const Text('02 · Users API (objetos anidados)')),
      body: FutureBuilder<List<User>>(
        future: _futureUsers,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget(mensaje: 'Cargando usuarios...');
          }
          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          final users = snapshot.data!;
          return Column(
            children: [
              // Banner informativo sobre objetos anidados
              Container(
                margin: const EdgeInsets.all(12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFF1B7E4D).withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline, color: Color(0xFF1B7E4D), size: 16),
                    const SizedBox(width: 8),
                    Expanded(
                      child: RichText(
                        text: const TextSpan(
                          style: TextStyle(fontSize: 12, color: Color(0xFF1B5E20)),
                          children: [
                            TextSpan(text: 'User.fromJson() deserializa '),
                            TextSpan(text: 'automáticamente', style: TextStyle(fontWeight: FontWeight.bold)),
                            TextSpan(text: ' los objetos anidados:\nUser → Address → Geo  |  User → Company'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: users.length,
                  itemBuilder: (context, index) => _UserCard(user: users[index]),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ─── Widget: tarjeta de usuario con ExpansionTile ────────────────
class _UserCard extends StatelessWidget {
  const _UserCard({required this.user});
  final User user;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          leading: CircleAvatar(
            backgroundColor: const Color(0xFF1B7E4D).withOpacity(0.15),
            child: Text(
              '${user.id}',
              style: const TextStyle(
                  fontWeight: FontWeight.bold, color: Color(0xFF1B7E4D)),
            ),
          ),
          title: Text(
            user.name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          subtitle: Text(
            '@${user.username} · ${user.email}',
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          children: [
            const Divider(),

            // ── Address (objeto anidado nivel 1) ──────────────
            _SectionTitle(title: 'address', color: const Color(0xFF2E4D9E)),
            _JsonRow('street', user.address.street),
            _JsonRow('suite', user.address.suite),
            _JsonRow('city', user.address.city),
            _JsonRow('zipcode', user.address.zipcode),

            // ── Geo (objeto anidado nivel 2) ──────────────────
            Padding(
              padding: const EdgeInsets.only(left: 16, top: 6, bottom: 2),
              child: _SectionTitle(title: 'geo (anidado en address)', color: const Color(0xFF8B2FC9)),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Column(
                children: [
                  _JsonRow('lat', user.address.geo.lat),
                  _JsonRow('lng', user.address.geo.lng),
                ],
              ),
            ),

            const SizedBox(height: 8),
            // ── Company (objeto anidado nivel 1) ──────────────
            _SectionTitle(title: 'company', color: const Color(0xFFC0392B)),
            _JsonRow('name', user.company.name),
            _JsonRow('catchPhrase', user.company.catchPhrase),
            _JsonRow('bs', user.company.bs),

            const SizedBox(height: 8),
            // ── Otros campos del usuario ──────────────────────
            _SectionTitle(title: 'otros campos', color: Colors.grey),
            _JsonRow('phone', user.phone),
            _JsonRow('website', user.website),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.color});
  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4, top: 4),
      child: Row(
        children: [
          Container(
            width: 4, height: 16,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: color,
              fontFamily: 'monospace',
            ),
          ),
        ],
      ),
    );
  }
}

class _JsonRow extends StatelessWidget {
  const _JsonRow(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                fontFamily: 'monospace',
                color: Color(0xFF9CDCFE),
              ),
            ),
          ),
          const Text(': ', style: TextStyle(fontSize: 11, color: Colors.grey)),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 11,
                fontFamily: 'monospace',
                color: Color(0xFFCE9178),
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
