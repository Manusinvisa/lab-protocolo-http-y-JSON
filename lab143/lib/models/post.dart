// ═══════════════════════════════════════════════════════════════════
//  models/post.dart
//
//  Modelo Freezed para la entidad Post de JSONPlaceholder.
//
//  ► Archivos generados por build_runner:
//      post.freezed.dart  — ==, hashCode, copyWith, toString
//      post.g.dart        — fromJson, toJson
//
//  ► Comando para generar:
//      dart run build_runner build --delete-conflicting-outputs
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

// Asocia este archivo con los generados por build_runner
part 'post.freezed.dart';
part 'post.g.dart';

/// Entidad Post de la API JSONPlaceholder.
///
/// JSON de ejemplo:
/// ```json
/// {
///   "userId": 1,
///   "id": 1,
///   "title": "sunt aut facere repellat provident...",
///   "body": "quia et suscipit..."
/// }
/// ```
@freezed
class Post with _$Post {
  const factory Post({
    /// ID del usuario que creó el post
    required int userId,

    /// Identificador único del post
    required int id,

    /// Título del post
    required String title,

    /// Contenido del post
    required String body,
  }) = _Post;

  /// Deserializa un Map<String, dynamic> a Post.
  /// Este factory activa la generación de _$PostFromJson en post.g.dart
  factory Post.fromJson(Map<String, dynamic> json) => _$PostFromJson(json);
}
