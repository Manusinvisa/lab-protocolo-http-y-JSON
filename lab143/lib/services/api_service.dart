// ═══════════════════════════════════════════════════════════════════
//  services/api_service.dart
//
//  Servicio centralizado para el consumo de JSONPlaceholder API.
//  Demuestra:
//    • http.get() con manejo de statusCode
//    • jsonDecode() + cast + map + toList()
//    • Future.wait() para solicitudes paralelas
//    • Uso correcto de throw Exception (nunca retornar null)
// ═══════════════════════════════════════════════════════════════════

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post.dart';
import '../models/user.dart';
import '../models/album.dart';

class ApiService {
  // ── Constante de base URL ────────────────────────────────────────
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  // ── Singleton para reutilizar conexiones ─────────────────────────
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  // ── Cliente HTTP persistente ─────────────────────────────────────
  // Ventaja: reutiliza la conexión TCP para múltiples solicitudes al
  // mismo servidor, mejorando el rendimiento.
  final http.Client _client = http.Client();

  // ════════════════════════════════════════════════════════════════
  //  POSTS
  // ════════════════════════════════════════════════════════════════

  /// GET /posts → List<Post>
  ///
  /// La respuesta JSON es un array de 100 objetos Post.
  /// jsonDecode() convierte el String a List<dynamic>.
  /// Cada elemento es mapeado a un objeto Post inmutable vía Freezed.
  Future<List<Post>> fetchPosts() async {
    final response = await _client.get(
      Uri.parse('$_baseUrl/posts'),
    );

    // ⚠️ Siempre verificar statusCode. Lanzar excepción, nunca null.
    if (response.statusCode == 200) {
      // String JSON → List<dynamic> → List<Map<String,dynamic>> → List<Post>
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList
          .cast<Map<String, dynamic>>()
          .map(Post.fromJson) // Freezed deserializa cada Map
          .toList();
    } else {
      throw Exception(
          'fetchPosts() falló — HTTP ${response.statusCode}');
    }
  }

  /// GET /posts/:id → Post
  Future<Post> fetchPostById(int id) async {
    final response = await _client.get(
      Uri.parse('$_baseUrl/posts/$id'),
    );

    if (response.statusCode == 200) {
      return Post.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } else {
      throw Exception('Post $id no encontrado — HTTP ${response.statusCode}');
    }
  }

  /// GET /posts?userId=X → List<Post> (filtrado por usuario)
  Future<List<Post>> fetchPostsByUser(int userId) async {
    final response = await _client.get(
      // Uri.parse maneja correctamente los query parameters
      Uri.parse('$_baseUrl/posts?userId=$userId'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList
          .cast<Map<String, dynamic>>()
          .map(Post.fromJson)
          .toList();
    } else {
      throw Exception('fetchPostsByUser($userId) falló — HTTP ${response.statusCode}');
    }
  }

  // ════════════════════════════════════════════════════════════════
  //  USERS
  // ════════════════════════════════════════════════════════════════

  /// GET /users → List<User>
  ///
  /// Demuestra deserialización de objetos anidados:
  /// User contiene Address (que contiene Geo) y Company.
  Future<List<User>> fetchUsers() async {
    final response = await _client.get(
      Uri.parse('$_baseUrl/users'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList
          .cast<Map<String, dynamic>>()
          .map(User.fromJson) // maneja automáticamente los objetos anidados
          .toList();
    } else {
      throw Exception('fetchUsers() falló — HTTP ${response.statusCode}');
    }
  }

  // ════════════════════════════════════════════════════════════════
  //  ALBUMS  +  PHOTOS  (Future.wait demo)
  // ════════════════════════════════════════════════════════════════

  /// GET /albums → List<Album>
  Future<List<Album>> fetchAlbums() async {
    final response = await _client.get(Uri.parse('$_baseUrl/albums'));

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.cast<Map<String, dynamic>>().map(Album.fromJson).toList();
    } else {
      throw Exception('fetchAlbums() falló — HTTP ${response.statusCode}');
    }
  }

  /// GET /photos?albumId=X → List<Photo>
  Future<List<Photo>> fetchPhotosByAlbum(int albumId) async {
    final response = await _client.get(
      Uri.parse('$_baseUrl/photos?albumId=$albumId'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList
          .cast<Map<String, dynamic>>()
          .map(Photo.fromJson)
          .toList();
    } else {
      throw Exception(
          'fetchPhotosByAlbum($albumId) falló — HTTP ${response.statusCode}');
    }
  }

  /// Obtiene los primeros N álbumes con sus fotos en PARALELO.
  ///
  /// Future.wait() lanza todas las solicitudes simultáneamente.
  /// El tiempo total ≈ max(t1, t2, ... tN), no la suma.
  ///
  /// Ejemplo de uso:
  ///   final List<AlbumWithPhotos> resultado =
  ///       await apiService.fetchAlbumsWithPhotos(count: 5);
  Future<List<AlbumWithPhotos>> fetchAlbumsWithPhotos({
    int count = 5,
  }) async {
    // Paso 1: obtener los álbumes
    final albums = await fetchAlbums();
    final selected = albums.take(count).toList();

    // Paso 2: para cada álbum, lanzar la solicitud de fotos en paralelo
    final photosResults = await Future.wait(
      selected.map((album) => fetchPhotosByAlbum(album.id)),
    );

    // Paso 3: combinar álbum + sus fotos en AlbumWithPhotos
    return List.generate(
      selected.length,
      (i) => AlbumWithPhotos(
        album: selected[i],
        photos: photosResults[i],
      ),
    );
  }

  // ── Liberar recursos ─────────────────────────────────────────────
  void dispose() => _client.close();
}
