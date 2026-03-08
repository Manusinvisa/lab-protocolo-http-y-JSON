// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Geo _$GeoFromJson(Map<String, dynamic> json) {
  return _Geo.fromJson(json);
}

mixin _$Geo {
  String get lat => throw _privateConstructorUsedError;
  String get lng => throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GeoCopyWith<Geo> get copyWith => throw _privateConstructorUsedError;
}

abstract class $GeoCopyWith<$Res> {
  factory $GeoCopyWith(Geo value, $Res Function(Geo) then) =
      _$GeoCopyWithImpl<$Res, Geo>;
  @useResult
  $Res call({String lat, String lng});
}

class _$GeoCopyWithImpl<$Res, $Val extends Geo> implements $GeoCopyWith<$Res> {
  _$GeoCopyWithImpl(this._value, this._then);
  final $Val _value;
  final $Res Function($Val) _then;
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? lat = null, Object? lng = null}) {
    return _then(_value.copyWith(
      lat: null == lat ? _value.lat : lat as String,
      lng: null == lng ? _value.lng : lng as String,
    ) as $Val);
  }
}

abstract class _$$GeoImplCopyWith<$Res> implements $GeoCopyWith<$Res> {
  factory _$$GeoImplCopyWith(_$GeoImpl value, $Res Function(_$GeoImpl) then) =
      __$$GeoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String lat, String lng});
}

class __$$GeoImplCopyWithImpl<$Res> extends _$GeoCopyWithImpl<$Res, _$GeoImpl>
    implements _$$GeoImplCopyWith<$Res> {
  __$$GeoImplCopyWithImpl(_$GeoImpl _value, $Res Function(_$GeoImpl) _then)
      : super(_value, _then);
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? lat = null, Object? lng = null}) {
    return _then(_$GeoImpl(
      lat: null == lat ? _value.lat : lat as String,
      lng: null == lng ? _value.lng : lng as String,
    ));
  }
}

@JsonSerializable()
class _$GeoImpl implements _Geo {
  const _$GeoImpl({required this.lat, required this.lng});
  factory _$GeoImpl.fromJson(Map<String, dynamic> json) =>
      _$$GeoImplFromJson(json);
  @override
  final String lat;
  @override
  final String lng;
  @override
  String toString() => 'Geo(lat: $lat, lng: $lng)';
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is _$GeoImpl &&
          (identical(other.lat, lat) || other.lat == lat) &&
          (identical(other.lng, lng) || other.lng == lng));
  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, lat, lng);
  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GeoImplCopyWith<_$GeoImpl> get copyWith =>
      __$$GeoImplCopyWithImpl<_$GeoImpl>(this, _$identity);
  @override
  Map<String, dynamic> toJson() => _$$GeoImplToJson(this);
}

abstract class _Geo implements Geo {
  const factory _Geo({required final String lat, required final String lng}) =
      _$GeoImpl;
  factory _Geo.fromJson(Map<String, dynamic> json) = _$GeoImpl.fromJson;
  @override
  String get lat;
  @override
  String get lng;
  @override
  @JsonKey(ignore: true)
  _$$GeoImplCopyWith<_$GeoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

// ─── Address ────────────────────────────────────────────────────────────────
Address _$AddressFromJson(Map<String, dynamic> json) {
  return _Address.fromJson(json);
}

mixin _$Address {
  String get street => throw _privateConstructorUsedError;
  String get suite => throw _privateConstructorUsedError;
  String get city => throw _privateConstructorUsedError;
  String get zipcode => throw _privateConstructorUsedError;
  Geo get geo => throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AddressCopyWith<Address> get copyWith => throw _privateConstructorUsedError;
}

abstract class $AddressCopyWith<$Res> {
  factory $AddressCopyWith(Address value, $Res Function(Address) then) =
      _$AddressCopyWithImpl<$Res, Address>;
  @useResult
  $Res call({String street, String suite, String city, String zipcode, Geo geo});
  $GeoCopyWith<$Res> get geo;
}

class _$AddressCopyWithImpl<$Res, $Val extends Address>
    implements $AddressCopyWith<$Res> {
  _$AddressCopyWithImpl(this._value, this._then);
  final $Val _value;
  final $Res Function($Val) _then;
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? street=null,Object? suite=null,Object? city=null,Object? zipcode=null,Object? geo=null}) {
    return _then(_value.copyWith(
      street: null==street?_value.street:street as String,
      suite: null==suite?_value.suite:suite as String,
      city: null==city?_value.city:city as String,
      zipcode: null==zipcode?_value.zipcode:zipcode as String,
      geo: null==geo?_value.geo:geo as Geo,
    ) as $Val);
  }
  @override
  @pragma('vm:prefer-inline')
  $GeoCopyWith<$Res> get geo {
    return $GeoCopyWith<$Res>(_value.geo, (value) {
      return _then(_value.copyWith(geo: value) as $Val);
    });
  }
}

abstract class _$$AddressImplCopyWith<$Res> implements $AddressCopyWith<$Res> {
  factory _$$AddressImplCopyWith(_$AddressImpl v,$Res Function(_$AddressImpl) t) = __$$AddressImplCopyWithImpl<$Res>;
  @override @useResult
  $Res call({String street,String suite,String city,String zipcode,Geo geo});
  @override $GeoCopyWith<$Res> get geo;
}
class __$$AddressImplCopyWithImpl<$Res> extends _$AddressCopyWithImpl<$Res,_$AddressImpl> implements _$$AddressImplCopyWith<$Res> {
  __$$AddressImplCopyWithImpl(_$AddressImpl _v,$Res Function(_$AddressImpl) _t):super(_v,_t);
  @pragma('vm:prefer-inline') @override
  $Res call({Object? street=null,Object? suite=null,Object? city=null,Object? zipcode=null,Object? geo=null}) {
    return _then(_$AddressImpl(
      street:null==street?_value.street:street as String,
      suite:null==suite?_value.suite:suite as String,
      city:null==city?_value.city:city as String,
      zipcode:null==zipcode?_value.zipcode:zipcode as String,
      geo:null==geo?_value.geo:geo as Geo,
    ));
  }
  @override @pragma('vm:prefer-inline')
  $GeoCopyWith<$Res> get geo => $GeoCopyWith<$Res>(_value.geo,(v)=>_then(_value.copyWith(geo:v)));
}

@JsonSerializable()
class _$AddressImpl implements _Address {
  const _$AddressImpl({required this.street,required this.suite,required this.city,required this.zipcode,required this.geo});
  factory _$AddressImpl.fromJson(Map<String,dynamic> json)=>_$$AddressImplFromJson(json);
  @override final String street;
  @override final String suite;
  @override final String city;
  @override final String zipcode;
  @override final Geo geo;
  @override String toString()=>'Address(street: $street, suite: $suite, city: $city, zipcode: $zipcode, geo: $geo)';
  @override bool operator==(Object other)=>identical(this,other)||(other.runtimeType==runtimeType&&other is _$AddressImpl&&other.street==street&&other.suite==suite&&other.city==city&&other.zipcode==zipcode&&other.geo==geo);
  @JsonKey(ignore:true) @override int get hashCode=>Object.hash(runtimeType,street,suite,city,zipcode,geo);
  @JsonKey(ignore:true) @override @pragma('vm:prefer-inline')
  _$$AddressImplCopyWith<_$AddressImpl> get copyWith=>__$$AddressImplCopyWithImpl<_$AddressImpl>(this,_$identity);
  @override Map<String,dynamic> toJson()=>_$$AddressImplToJson(this);
}
abstract class _Address implements Address {
  const factory _Address({required final String street,required final String suite,required final String city,required final String zipcode,required final Geo geo})=_$AddressImpl;
  factory _Address.fromJson(Map<String,dynamic> json)=_$AddressImpl.fromJson;
  @override String get street; @override String get suite; @override String get city; @override String get zipcode; @override Geo get geo;
  @override @JsonKey(ignore:true) _$$AddressImplCopyWith<_$AddressImpl> get copyWith=>throw _privateConstructorUsedError;
}

// ─── Company ─────────────────────────────────────────────────────────────────
Company _$CompanyFromJson(Map<String,dynamic> json)=>_Company.fromJson(json);
mixin _$Company {
  String get name=>throw _privateConstructorUsedError;
  String get catchPhrase=>throw _privateConstructorUsedError;
  String get bs=>throw _privateConstructorUsedError;
  Map<String,dynamic> toJson()=>throw _privateConstructorUsedError;
  @JsonKey(ignore:true) $CompanyCopyWith<Company> get copyWith=>throw _privateConstructorUsedError;
}
abstract class $CompanyCopyWith<$Res>{
  factory $CompanyCopyWith(Company value,$Res Function(Company) then)=_$CompanyCopyWithImpl<$Res,Company>;
  @useResult $Res call({String name,String catchPhrase,String bs});
}
class _$CompanyCopyWithImpl<$Res,$Val extends Company> implements $CompanyCopyWith<$Res>{
  _$CompanyCopyWithImpl(this._value,this._then);
  final $Val _value; final $Res Function($Val) _then;
  @pragma('vm:prefer-inline') @override
  $Res call({Object? name=null,Object? catchPhrase=null,Object? bs=null}){
    return _then(_value.copyWith(name:null==name?_value.name:name as String,catchPhrase:null==catchPhrase?_value.catchPhrase:catchPhrase as String,bs:null==bs?_value.bs:bs as String) as $Val);
  }
}
abstract class _$$CompanyImplCopyWith<$Res> implements $CompanyCopyWith<$Res>{
  factory _$$CompanyImplCopyWith(_$CompanyImpl v,$Res Function(_$CompanyImpl) t)=__$$CompanyImplCopyWithImpl<$Res>;
  @override @useResult $Res call({String name,String catchPhrase,String bs});
}
class __$$CompanyImplCopyWithImpl<$Res> extends _$CompanyCopyWithImpl<$Res,_$CompanyImpl> implements _$$CompanyImplCopyWith<$Res>{
  __$$CompanyImplCopyWithImpl(_$CompanyImpl _v,$Res Function(_$CompanyImpl) _t):super(_v,_t);
  @pragma('vm:prefer-inline') @override
  $Res call({Object? name=null,Object? catchPhrase=null,Object? bs=null})=>_then(_$CompanyImpl(name:null==name?_value.name:name as String,catchPhrase:null==catchPhrase?_value.catchPhrase:catchPhrase as String,bs:null==bs?_value.bs:bs as String));
}
@JsonSerializable()
class _$CompanyImpl implements _Company{
  const _$CompanyImpl({required this.name,required this.catchPhrase,required this.bs});
  factory _$CompanyImpl.fromJson(Map<String,dynamic> json)=>_$$CompanyImplFromJson(json);
  @override final String name; @override final String catchPhrase; @override final String bs;
  @override String toString()=>'Company(name: $name, catchPhrase: $catchPhrase, bs: $bs)';
  @override bool operator==(Object other)=>identical(this,other)||(other.runtimeType==runtimeType&&other is _$CompanyImpl&&other.name==name&&other.catchPhrase==catchPhrase&&other.bs==bs);
  @JsonKey(ignore:true) @override int get hashCode=>Object.hash(runtimeType,name,catchPhrase,bs);
  @JsonKey(ignore:true) @override @pragma('vm:prefer-inline')
  _$$CompanyImplCopyWith<_$CompanyImpl> get copyWith=>__$$CompanyImplCopyWithImpl<_$CompanyImpl>(this,_$identity);
  @override Map<String,dynamic> toJson()=>_$$CompanyImplToJson(this);
}
abstract class _Company implements Company{
  const factory _Company({required final String name,required final String catchPhrase,required final String bs})=_$CompanyImpl;
  factory _Company.fromJson(Map<String,dynamic> json)=_$CompanyImpl.fromJson;
  @override String get name; @override String get catchPhrase; @override String get bs;
  @override @JsonKey(ignore:true) _$$CompanyImplCopyWith<_$CompanyImpl> get copyWith=>throw _privateConstructorUsedError;
}

// ─── User ─────────────────────────────────────────────────────────────────
User _$UserFromJson(Map<String,dynamic> json)=>_User.fromJson(json);
mixin _$User {
  int get id=>throw _privateConstructorUsedError;
  String get name=>throw _privateConstructorUsedError;
  String get username=>throw _privateConstructorUsedError;
  String get email=>throw _privateConstructorUsedError;
  String get phone=>throw _privateConstructorUsedError;
  String get website=>throw _privateConstructorUsedError;
  Address get address=>throw _privateConstructorUsedError;
  Company get company=>throw _privateConstructorUsedError;
  Map<String,dynamic> toJson()=>throw _privateConstructorUsedError;
  @JsonKey(ignore:true) $UserCopyWith<User> get copyWith=>throw _privateConstructorUsedError;
}
abstract class $UserCopyWith<$Res>{
  factory $UserCopyWith(User value,$Res Function(User) then)=_$UserCopyWithImpl<$Res,User>;
  @useResult $Res call({int id,String name,String username,String email,String phone,String website,Address address,Company company});
  $AddressCopyWith<$Res> get address;
  $CompanyCopyWith<$Res> get company;
}
class _$UserCopyWithImpl<$Res,$Val extends User> implements $UserCopyWith<$Res>{
  _$UserCopyWithImpl(this._value,this._then);
  final $Val _value; final $Res Function($Val) _then;
  @pragma('vm:prefer-inline') @override
  $Res call({Object? id=null,Object? name=null,Object? username=null,Object? email=null,Object? phone=null,Object? website=null,Object? address=null,Object? company=null}){
    return _then(_value.copyWith(id:null==id?_value.id:id as int,name:null==name?_value.name:name as String,username:null==username?_value.username:username as String,email:null==email?_value.email:email as String,phone:null==phone?_value.phone:phone as String,website:null==website?_value.website:website as String,address:null==address?_value.address:address as Address,company:null==company?_value.company:company as Company) as $Val);
  }
  @override @pragma('vm:prefer-inline')
  $AddressCopyWith<$Res> get address=>$AddressCopyWith<$Res>(_value.address,(v)=>_then(_value.copyWith(address:v) as $Val));
  @override @pragma('vm:prefer-inline')
  $CompanyCopyWith<$Res> get company=>$CompanyCopyWith<$Res>(_value.company,(v)=>_then(_value.copyWith(company:v) as $Val));
}
abstract class _$$UserImplCopyWith<$Res> implements $UserCopyWith<$Res>{
  factory _$$UserImplCopyWith(_$UserImpl v,$Res Function(_$UserImpl) t)=__$$UserImplCopyWithImpl<$Res>;
  @override @useResult $Res call({int id,String name,String username,String email,String phone,String website,Address address,Company company});
  @override $AddressCopyWith<$Res> get address;
  @override $CompanyCopyWith<$Res> get company;
}
class __$$UserImplCopyWithImpl<$Res> extends _$UserCopyWithImpl<$Res,_$UserImpl> implements _$$UserImplCopyWith<$Res>{
  __$$UserImplCopyWithImpl(_$UserImpl _v,$Res Function(_$UserImpl) _t):super(_v,_t);
  @pragma('vm:prefer-inline') @override
  $Res call({Object? id=null,Object? name=null,Object? username=null,Object? email=null,Object? phone=null,Object? website=null,Object? address=null,Object? company=null})=>_then(_$UserImpl(id:null==id?_value.id:id as int,name:null==name?_value.name:name as String,username:null==username?_value.username:username as String,email:null==email?_value.email:email as String,phone:null==phone?_value.phone:phone as String,website:null==website?_value.website:website as String,address:null==address?_value.address:address as Address,company:null==company?_value.company:company as Company));
  @override @pragma('vm:prefer-inline')
  $AddressCopyWith<$Res> get address=>$AddressCopyWith<$Res>(_value.address,(v)=>_then(_value.copyWith(address:v)));
  @override @pragma('vm:prefer-inline')
  $CompanyCopyWith<$Res> get company=>$CompanyCopyWith<$Res>(_value.company,(v)=>_then(_value.copyWith(company:v)));
}
@JsonSerializable()
class _$UserImpl implements _User{
  const _$UserImpl({required this.id,required this.name,required this.username,required this.email,required this.phone,required this.website,required this.address,required this.company});
  factory _$UserImpl.fromJson(Map<String,dynamic> json)=>_$$UserImplFromJson(json);
  @override final int id; @override final String name; @override final String username;
  @override final String email; @override final String phone; @override final String website;
  @override final Address address; @override final Company company;
  @override String toString()=>'User(id: $id, name: $name, username: $username, email: $email, phone: $phone, website: $website, address: $address, company: $company)';
  @override bool operator==(Object other)=>identical(this,other)||(other.runtimeType==runtimeType&&other is _$UserImpl&&other.id==id&&other.name==name&&other.username==username&&other.email==email&&other.phone==phone&&other.website==website&&other.address==address&&other.company==company);
  @JsonKey(ignore:true) @override int get hashCode=>Object.hash(runtimeType,id,name,username,email,phone,website,address,company);
  @JsonKey(ignore:true) @override @pragma('vm:prefer-inline')
  _$$UserImplCopyWith<_$UserImpl> get copyWith=>__$$UserImplCopyWithImpl<_$UserImpl>(this,_$identity);
  @override Map<String,dynamic> toJson()=>_$$UserImplToJson(this);
}
abstract class _User implements User{
  const factory _User({required final int id,required final String name,required final String username,required final String email,required final String phone,required final String website,required final Address address,required final Company company})=_$UserImpl;
  factory _User.fromJson(Map<String,dynamic> json)=_$UserImpl.fromJson;
  @override int get id; @override String get name; @override String get username;
  @override String get email; @override String get phone; @override String get website;
  @override Address get address; @override Company get company;
  @override @JsonKey(ignore:true) _$$UserImplCopyWith<_$UserImpl> get copyWith=>throw _privateConstructorUsedError;
}
