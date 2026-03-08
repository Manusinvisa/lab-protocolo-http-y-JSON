// ═══════════════════════════════════════════════════════════════════
//  models/album.dart
//
//  Modelos Freezed para Album y Photo de JSONPlaceholder.
//  Demuestra Future.wait() para solicitudes paralelas.
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

part 'album.freezed.dart';
part 'album.g.dart';

// ──────────────────────────────────────────────────────────────────
//  Album: GET /albums
// ──────────────────────────────────────────────────────────────────
@freezed
class Album with _$Album {
  const factory Album({
    required int userId,
    required int id,
    required String title,
  }) = _Album;

  factory Album.fromJson(Map<String, dynamic> json) => _$AlbumFromJson(json);
}

// ──────────────────────────────────────────────────────────────────
//  Photo: GET /photos?albumId=X
// ──────────────────────────────────────────────────────────────────
@freezed
class Photo with _$Photo {
  const factory Photo({
    required int albumId,
    required int id,
    required String title,
    required String url,
    required String thumbnailUrl,
  }) = _Photo;

  factory Photo.fromJson(Map<String, dynamic> json) => _$PhotoFromJson(json);
}

// ──────────────────────────────────────────────────────────────────
//  AlbumWithPhotos: álbum + sus fotos (resultado de Future.wait)
// ──────────────────────────────────────────────────────────────────
@freezed
class AlbumWithPhotos with _$AlbumWithPhotos {
  const factory AlbumWithPhotos({
    required Album album,
    required List<Photo> photos,
  }) = _AlbumWithPhotos;
}
