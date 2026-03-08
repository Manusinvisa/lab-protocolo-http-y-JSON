# SIS048 · Lab 1.4.3 — Conexión API REST con Freezed

> **Desarrollo de Software II — Sesión 6**  
> Protocolo HTTP · JSON · Serialización con freezed + json_serializable

---

## Estructura del Proyecto

```
lib/
├── main.dart                          ← Punto de entrada + HomeScreen
├── theme/
│   └── app_theme.dart                 ← Tema Material 3
├── models/
│   ├── post.dart                      ← @freezed Post            [EDITAR]
│   ├── post.freezed.dart              ← GENERADO por freezed
│   ├── post.g.dart                    ← GENERADO por json_serializable
│   ├── user.dart                      ← @freezed User (anidado) [EDITAR]
│   ├── user.freezed.dart              ← GENERADO
│   ├── user.g.dart                    ← GENERADO
│   ├── album.dart                     ← @freezed Album + Photo   [EDITAR]
│   ├── album.freezed.dart             ← GENERADO
│   └── album.g.dart                   ← GENERADO
├── services/
│   └── api_service.dart               ← HTTP client centralizado [EDITAR]
├── widgets/
│   └── estado_widgets.dart            ← LoadingWidget + ErrorWidget
└── screens/
    ├── posts_screen.dart              ← Módulo 01: GET /posts
    ├── users_screen.dart              ← Módulo 02: GET /users (anidado)
    ├── albums_screen.dart             ← Módulo 03: Future.wait()
    └── demo_codegen_screen.dart       ← Módulo 04: Demo comparativa
```

---

## Instalación y Ejecución

### 1. Instalar dependencias
```bash
flutter pub get
```

### 2. Generar código (Freezed + json_serializable)
```bash
dart run build_runner build --delete-conflicting-outputs
```

> Los archivos `.freezed.dart` y `.g.dart` ya están pre-generados en este
> proyecto para que puedas ejecutarlo directamente. Si modificas un modelo,
> debes regenerar.

### 3. Ejecutar la app
```bash
flutter run
```

---

## API Utilizada

**JSONPlaceholder** — `https://jsonplaceholder.typicode.com`

| Módulo | Endpoint | Respuesta |
|--------|----------|-----------|
| 01 Posts | `GET /posts` | 100 objetos Post |
| 02 Users | `GET /users` | 10 objetos User (con Address, Geo, Company) |
| 03 Albums | `GET /albums` + `GET /photos?albumId=N` | Future.wait() paralelo |

---

## Conceptos Demostrados

### 01 Posts — FutureBuilder + ListView
```dart
// ✅ Future en initState(), NUNCA en build()
late final Future<List<Post>> _futurePosts;

@override
void initState() {
  super.initState();
  _futurePosts = _api.fetchPosts(); // llamada HTTP única
}

// Los 3 estados de FutureBuilder:
// ConnectionState.waiting → CircularProgressIndicator
// snapshot.hasError       → ErrorWidget
// snapshot.hasData        → ListView.separated
```

### 02 Users — Objetos Anidados
```dart
@freezed
class User with _$User {
  const factory User({
    required Address address, // objeto anidado
    required Company company, // objeto anidado
    // ...
  }) = _User;
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
// User.fromJson() deserializa Address, Geo y Company automáticamente
```

### 03 Albums — Future.wait()
```dart
// Lanza N solicitudes en PARALELO
// Tiempo total ≈ max(t1,...tN) en lugar de t1+...+tN
final photosResults = await Future.wait(
  albums.map((album) => fetchPhotosByAlbum(album.id)),
);
```

### 04 Demo — copyWith() de Freezed
```dart
// Objeto Freezed es inmutable: no puedes hacer post.title = 'nuevo'
// copyWith() crea una NUEVA instancia con el campo modificado
final postModificado = post.copyWith(title: 'Nuevo título');
// post.title sigue siendo el original (inmutabilidad garantizada)
```

---

## Comando build_runner

```bash
# Generación única
dart run build_runner build --delete-conflicting-outputs

# Modo watch (regenera al guardar)
dart run build_runner watch --delete-conflicting-outputs
```

---

## Credenciales
No requeridas. JSONPlaceholder es una API pública sin autenticación.

## Requisitos
- Flutter SDK ≥ 3.0.0
- Conexión a Internet (para las llamadas a JSONPlaceholder)
- Android: permiso `INTERNET` ya declarado en `AndroidManifest.xml`
