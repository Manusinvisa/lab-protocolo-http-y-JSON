// ═══════════════════════════════════════════════════════════════════
//  models/user.dart
//
//  Modelo Freezed para la entidad User de JSONPlaceholder.
//  Demuestra objetos anidados: Address → Geo, Company.
//
//  JSON de ejemplo:
//  {
//    "id": 1, "name": "Leanne Graham", "username": "Bret",
//    "email": "Sincere@april.biz", "phone": "1-770-736-0988 x56442",
//    "website": "hildegard.org",
//    "address": {
//      "street": "Kulas Light", "suite": "Apt. 556",
//      "city": "Gwenborough", "zipcode": "92998-3874",
//      "geo": { "lat": "-37.3159", "lng": "81.1496" }
//    },
//    "company": {
//      "name": "Romaguera-Crona",
//      "catchPhrase": "Multi-layered...",
//      "bs": "harness real-time..."
//    }
//  }
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

// ──────────────────────────────────────────────────────────────────
//  Geo: coordenadas geográficas
// ──────────────────────────────────────────────────────────────────
@freezed
class Geo with _$Geo {
  const factory Geo({
    required String lat,
    required String lng,
  }) = _Geo;

  factory Geo.fromJson(Map<String, dynamic> json) => _$GeoFromJson(json);
}

// ──────────────────────────────────────────────────────────────────
//  Address: dirección del usuario
// ──────────────────────────────────────────────────────────────────
@freezed
class Address with _$Address {
  const factory Address({
    required String street,
    required String suite,
    required String city,
    required String zipcode,
    required Geo geo,
  }) = _Address;

  factory Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);
}

// ──────────────────────────────────────────────────────────────────
//  Company: empresa del usuario
// ──────────────────────────────────────────────────────────────────
@freezed
class Company with _$Company {
  const factory Company({
    required String name,
    required String catchPhrase,
    required String bs,
  }) = _Company;

  factory Company.fromJson(Map<String, dynamic> json) =>
      _$CompanyFromJson(json);
}

// ──────────────────────────────────────────────────────────────────
//  User: entidad principal
// ──────────────────────────────────────────────────────────────────
@freezed
class User with _$User {
  const factory User({
    required int id,
    required String name,
    required String username,
    required String email,
    required String phone,
    required String website,
    required Address address,
    required Company company,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
