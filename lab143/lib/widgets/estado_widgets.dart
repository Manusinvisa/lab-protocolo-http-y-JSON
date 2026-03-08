// ═══════════════════════════════════════════════════════════════════
//  widgets/estado_widgets.dart
//
//  Widgets reutilizables para los estados de FutureBuilder:
//    • LoadingWidget  — ConnectionState.waiting
//    • ErrorWidget    — snapshot.hasError
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

/// Widget para el estado de carga (ConnectionState.waiting)
class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key, this.mensaje = 'Cargando...'});
  final String mensaje;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            width: 48,
            height: 48,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              color: Color(0xFF2E4D9E),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            mensaje,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
              height: 1.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'GET https://jsonplaceholder.typicode.com',
            style: TextStyle(
              fontFamily: 'monospace',
              fontSize: 11,
              color: Colors.grey[400],
            ),
          ),
        ],
      ),
    );
  }
}

/// Widget para el estado de error (snapshot.hasError)
///
/// Nota: Se nombra ErrorDisplayWidget internamente para no
/// colisionar con el ErrorWidget de Flutter.
// ignore: must_be_immutable
class ErrorWidget extends StatelessWidget {
  const ErrorWidget({super.key, required this.error, this.onRetry});
  final String error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.wifi_off_outlined,
                  size: 48, color: Colors.red.shade400),
            ),
            const SizedBox(height: 20),
            const Text(
              'Error de conexión',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFFC0392B),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                error,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 11,
                  color: Color(0xFFF48771),
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 16),
            if (onRetry != null)
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh, size: 18),
                label: const Text('Reintentar'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E4D9E),
                  foregroundColor: Colors.white,
                ),
              ),
            const SizedBox(height: 12),
            const Text(
              'Verifica que el permiso INTERNET\nestá en AndroidManifest.xml',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
