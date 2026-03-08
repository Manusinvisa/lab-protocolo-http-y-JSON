// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'album.dart';

T _$identity<T>(T value) => value;
final _privateConstructorUsedError = UnsupportedError('freezed private constructor');

// ─── Album ───────────────────────────────────────────────────────────────────
Album _$AlbumFromJson(Map<String, dynamic> json) => _Album.fromJson(json);
mixin _$Album {
  int get userId => throw _privateConstructorUsedError;
  int get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AlbumCopyWith<Album> get copyWith => throw _privateConstructorUsedError;
}

abstract class $AlbumCopyWith<$Res> {
  factory $AlbumCopyWith(Album v, $Res Function(Album) t) = _$AlbumCopyWithImpl<$Res, Album>;
  @useResult $Res call({int userId, int id, String title});
}
class _$AlbumCopyWithImpl<$Res, $Val extends Album> implements $AlbumCopyWith<$Res> {
  _$AlbumCopyWithImpl(this._value, this._then);
  final $Val _value; final $Res Function($Val) _then;
  @pragma('vm:prefer-inline') @override
  $Res call({Object? userId=null,Object? id=null,Object? title=null}) =>
    _then(_value.copyWith(userId:null==userId?_value.userId:userId as int,id:null==id?_value.id:id as int,title:null==title?_value.title:title as String) as $Val);
}
abstract class _$$AlbumImplCopyWith<$Res> implements $AlbumCopyWith<$Res> {
  factory _$$AlbumImplCopyWith(_$AlbumImpl v,$Res Function(_$AlbumImpl) t)=__$$AlbumImplCopyWithImpl<$Res>;
  @override @useResult $Res call({int userId,int id,String title});
}
class __$$AlbumImplCopyWithImpl<$Res> extends _$AlbumCopyWithImpl<$Res,_$AlbumImpl> implements _$$AlbumImplCopyWith<$Res> {
  __$$AlbumImplCopyWithImpl(_$AlbumImpl _v,$Res Function(_$AlbumImpl) _t):super(_v,_t);
  @pragma('vm:prefer-inline') @override
  $Res call({Object? userId=null,Object? id=null,Object? title=null})=>_then(_$AlbumImpl(userId:null==userId?_value.userId:userId as int,id:null==id?_value.id:id as int,title:null==title?_value.title:title as String));
}
@JsonSerializable()
class _$AlbumImpl implements _Album {
  const _$AlbumImpl({required this.userId,required this.id,required this.title});
  factory _$AlbumImpl.fromJson(Map<String,dynamic> json)=>_$$AlbumImplFromJson(json);
  @override final int userId; @override final int id; @override final String title;
  @override String toString()=>'Album(userId: $userId, id: $id, title: $title)';
  @override bool operator==(Object other)=>identical(this,other)||(other.runtimeType==runtimeType&&other is _$AlbumImpl&&other.userId==userId&&other.id==id&&other.title==title);
  @JsonKey(ignore:true) @override int get hashCode=>Object.hash(runtimeType,userId,id,title);
  @JsonKey(ignore:true) @override @pragma('vm:prefer-inline')
  _$$AlbumImplCopyWith<_$AlbumImpl> get copyWith=>__$$AlbumImplCopyWithImpl<_$AlbumImpl>(this,_$identity);
  @override Map<String,dynamic> toJson()=>_$$AlbumImplToJson(this);
}
abstract class _Album implements Album {
  const factory _Album({required final int userId,required final int id,required final String title})=_$AlbumImpl;
  factory _Album.fromJson(Map<String,dynamic> json)=_$AlbumImpl.fromJson;
  @override int get userId; @override int get id; @override String get title;
  @override @JsonKey(ignore:true) _$$AlbumImplCopyWith<_$AlbumImpl> get copyWith=>throw _privateConstructorUsedError;
}

// ─── Photo ───────────────────────────────────────────────────────────────────
Photo _$PhotoFromJson(Map<String, dynamic> json) => _Photo.fromJson(json);
mixin _$Photo {
  int get albumId => throw _privateConstructorUsedError;
  int get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;
  String get thumbnailUrl => throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true) $PhotoCopyWith<Photo> get copyWith => throw _privateConstructorUsedError;
}
abstract class $PhotoCopyWith<$Res> {
  factory $PhotoCopyWith(Photo v,$Res Function(Photo) t)=_$PhotoCopyWithImpl<$Res,Photo>;
  @useResult $Res call({int albumId,int id,String title,String url,String thumbnailUrl});
}
class _$PhotoCopyWithImpl<$Res,$Val extends Photo> implements $PhotoCopyWith<$Res> {
  _$PhotoCopyWithImpl(this._value,this._then);
  final $Val _value; final $Res Function($Val) _then;
  @pragma('vm:prefer-inline') @override
  $Res call({Object? albumId=null,Object? id=null,Object? title=null,Object? url=null,Object? thumbnailUrl=null})=>
    _then(_value.copyWith(albumId:null==albumId?_value.albumId:albumId as int,id:null==id?_value.id:id as int,title:null==title?_value.title:title as String,url:null==url?_value.url:url as String,thumbnailUrl:null==thumbnailUrl?_value.thumbnailUrl:thumbnailUrl as String) as $Val);
}
abstract class _$$PhotoImplCopyWith<$Res> implements $PhotoCopyWith<$Res> {
  factory _$$PhotoImplCopyWith(_$PhotoImpl v,$Res Function(_$PhotoImpl) t)=__$$PhotoImplCopyWithImpl<$Res>;
  @override @useResult $Res call({int albumId,int id,String title,String url,String thumbnailUrl});
}
class __$$PhotoImplCopyWithImpl<$Res> extends _$PhotoCopyWithImpl<$Res,_$PhotoImpl> implements _$$PhotoImplCopyWith<$Res> {
  __$$PhotoImplCopyWithImpl(_$PhotoImpl _v,$Res Function(_$PhotoImpl) _t):super(_v,_t);
  @pragma('vm:prefer-inline') @override
  $Res call({Object? albumId=null,Object? id=null,Object? title=null,Object? url=null,Object? thumbnailUrl=null})=>_then(_$PhotoImpl(albumId:null==albumId?_value.albumId:albumId as int,id:null==id?_value.id:id as int,title:null==title?_value.title:title as String,url:null==url?_value.url:url as String,thumbnailUrl:null==thumbnailUrl?_value.thumbnailUrl:thumbnailUrl as String));
}
@JsonSerializable()
class _$PhotoImpl implements _Photo {
  const _$PhotoImpl({required this.albumId,required this.id,required this.title,required this.url,required this.thumbnailUrl});
  factory _$PhotoImpl.fromJson(Map<String,dynamic> json)=>_$$PhotoImplFromJson(json);
  @override final int albumId; @override final int id; @override final String title;
  @override final String url; @override final String thumbnailUrl;
  @override String toString()=>'Photo(albumId: $albumId, id: $id, title: $title)';
  @override bool operator==(Object other)=>identical(this,other)||(other.runtimeType==runtimeType&&other is _$PhotoImpl&&other.albumId==albumId&&other.id==id&&other.title==title&&other.url==url&&other.thumbnailUrl==thumbnailUrl);
  @JsonKey(ignore:true) @override int get hashCode=>Object.hash(runtimeType,albumId,id,title,url,thumbnailUrl);
  @JsonKey(ignore:true) @override @pragma('vm:prefer-inline')
  _$$PhotoImplCopyWith<_$PhotoImpl> get copyWith=>__$$PhotoImplCopyWithImpl<_$PhotoImpl>(this,_$identity);
  @override Map<String,dynamic> toJson()=>_$$PhotoImplToJson(this);
}
abstract class _Photo implements Photo {
  const factory _Photo({required final int albumId,required final int id,required final String title,required final String url,required final String thumbnailUrl})=_$PhotoImpl;
  factory _Photo.fromJson(Map<String,dynamic> json)=_$PhotoImpl.fromJson;
  @override int get albumId; @override int get id; @override String get title;
  @override String get url; @override String get thumbnailUrl;
  @override @JsonKey(ignore:true) _$$PhotoImplCopyWith<_$PhotoImpl> get copyWith=>throw _privateConstructorUsedError;
}

// ─── AlbumWithPhotos ─────────────────────────────────────────────────────────
mixin _$AlbumWithPhotos {
  Album get album => throw _privateConstructorUsedError;
  List<Photo> get photos => throw _privateConstructorUsedError;
  @JsonKey(ignore: true) $AlbumWithPhotosCopyWith<AlbumWithPhotos> get copyWith => throw _privateConstructorUsedError;
}
abstract class $AlbumWithPhotosCopyWith<$Res> {
  factory $AlbumWithPhotosCopyWith(AlbumWithPhotos v,$Res Function(AlbumWithPhotos) t)=_$AlbumWithPhotosCopyWithImpl<$Res,AlbumWithPhotos>;
  @useResult $Res call({Album album,List<Photo> photos});
}
class _$AlbumWithPhotosCopyWithImpl<$Res,$Val extends AlbumWithPhotos> implements $AlbumWithPhotosCopyWith<$Res> {
  _$AlbumWithPhotosCopyWithImpl(this._value,this._then);
  final $Val _value; final $Res Function($Val) _then;
  @pragma('vm:prefer-inline') @override
  $Res call({Object? album=null,Object? photos=null})=>
    _then(_value.copyWith(album:null==album?_value.album:album as Album,photos:null==photos?_value.photos:photos as List<Photo>) as $Val);
}
abstract class _$$AlbumWithPhotosImplCopyWith<$Res> implements $AlbumWithPhotosCopyWith<$Res> {
  factory _$$AlbumWithPhotosImplCopyWith(_$AlbumWithPhotosImpl v,$Res Function(_$AlbumWithPhotosImpl) t)=__$$AlbumWithPhotosImplCopyWithImpl<$Res>;
  @override @useResult $Res call({Album album,List<Photo> photos});
}
class __$$AlbumWithPhotosImplCopyWithImpl<$Res> extends _$AlbumWithPhotosCopyWithImpl<$Res,_$AlbumWithPhotosImpl> implements _$$AlbumWithPhotosImplCopyWith<$Res> {
  __$$AlbumWithPhotosImplCopyWithImpl(_$AlbumWithPhotosImpl _v,$Res Function(_$AlbumWithPhotosImpl) _t):super(_v,_t);
  @pragma('vm:prefer-inline') @override
  $Res call({Object? album=null,Object? photos=null})=>_then(_$AlbumWithPhotosImpl(album:null==album?_value.album:album as Album,photos:null==photos?_value.photos:photos as List<Photo>));
}
class _$AlbumWithPhotosImpl implements _AlbumWithPhotos {
  const _$AlbumWithPhotosImpl({required this.album,required this.photos});
  @override final Album album; @override final List<Photo> photos;
  @override String toString()=>'AlbumWithPhotos(album: $album, photos: ${photos.length} fotos)';
  @override bool operator==(Object other)=>identical(this,other)||(other.runtimeType==runtimeType&&other is _$AlbumWithPhotosImpl&&other.album==album);
  @JsonKey(ignore:true) @override int get hashCode=>Object.hash(runtimeType,album);
  @JsonKey(ignore:true) @override @pragma('vm:prefer-inline')
  _$$AlbumWithPhotosImplCopyWith<_$AlbumWithPhotosImpl> get copyWith=>__$$AlbumWithPhotosImplCopyWithImpl<_$AlbumWithPhotosImpl>(this,_$identity);
}
abstract class _AlbumWithPhotos implements AlbumWithPhotos {
  const factory _AlbumWithPhotos({required final Album album,required final List<Photo> photos})=_$AlbumWithPhotosImpl;
  @override Album get album; @override List<Photo> get photos;
  @override @JsonKey(ignore:true) _$$AlbumWithPhotosImplCopyWith<_$AlbumWithPhotosImpl> get copyWith=>throw _privateConstructorUsedError;
}
