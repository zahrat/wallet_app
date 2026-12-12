// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'usd.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Usd {

 double get price;@JsonKey(name: 'percent_change_24h') double get percentChange24h;
/// Create a copy of Usd
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UsdCopyWith<Usd> get copyWith => _$UsdCopyWithImpl<Usd>(this as Usd, _$identity);

  /// Serializes this Usd to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Usd&&(identical(other.price, price) || other.price == price)&&(identical(other.percentChange24h, percentChange24h) || other.percentChange24h == percentChange24h));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,price,percentChange24h);

@override
String toString() {
  return 'Usd(price: $price, percentChange24h: $percentChange24h)';
}


}

/// @nodoc
abstract mixin class $UsdCopyWith<$Res>  {
  factory $UsdCopyWith(Usd value, $Res Function(Usd) _then) = _$UsdCopyWithImpl;
@useResult
$Res call({
 double price,@JsonKey(name: 'percent_change_24h') double percentChange24h
});




}
/// @nodoc
class _$UsdCopyWithImpl<$Res>
    implements $UsdCopyWith<$Res> {
  _$UsdCopyWithImpl(this._self, this._then);

  final Usd _self;
  final $Res Function(Usd) _then;

/// Create a copy of Usd
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? price = null,Object? percentChange24h = null,}) {
  return _then(_self.copyWith(
price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,percentChange24h: null == percentChange24h ? _self.percentChange24h : percentChange24h // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [Usd].
extension UsdPatterns on Usd {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Usd value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Usd() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Usd value)  $default,){
final _that = this;
switch (_that) {
case _Usd():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Usd value)?  $default,){
final _that = this;
switch (_that) {
case _Usd() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double price, @JsonKey(name: 'percent_change_24h')  double percentChange24h)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Usd() when $default != null:
return $default(_that.price,_that.percentChange24h);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double price, @JsonKey(name: 'percent_change_24h')  double percentChange24h)  $default,) {final _that = this;
switch (_that) {
case _Usd():
return $default(_that.price,_that.percentChange24h);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double price, @JsonKey(name: 'percent_change_24h')  double percentChange24h)?  $default,) {final _that = this;
switch (_that) {
case _Usd() when $default != null:
return $default(_that.price,_that.percentChange24h);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Usd implements Usd {
  const _Usd({required this.price, @JsonKey(name: 'percent_change_24h') required this.percentChange24h});
  factory _Usd.fromJson(Map<String, dynamic> json) => _$UsdFromJson(json);

@override final  double price;
@override@JsonKey(name: 'percent_change_24h') final  double percentChange24h;

/// Create a copy of Usd
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UsdCopyWith<_Usd> get copyWith => __$UsdCopyWithImpl<_Usd>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UsdToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Usd&&(identical(other.price, price) || other.price == price)&&(identical(other.percentChange24h, percentChange24h) || other.percentChange24h == percentChange24h));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,price,percentChange24h);

@override
String toString() {
  return 'Usd(price: $price, percentChange24h: $percentChange24h)';
}


}

/// @nodoc
abstract mixin class _$UsdCopyWith<$Res> implements $UsdCopyWith<$Res> {
  factory _$UsdCopyWith(_Usd value, $Res Function(_Usd) _then) = __$UsdCopyWithImpl;
@override @useResult
$Res call({
 double price,@JsonKey(name: 'percent_change_24h') double percentChange24h
});




}
/// @nodoc
class __$UsdCopyWithImpl<$Res>
    implements _$UsdCopyWith<$Res> {
  __$UsdCopyWithImpl(this._self, this._then);

  final _Usd _self;
  final $Res Function(_Usd) _then;

/// Create a copy of Usd
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? price = null,Object? percentChange24h = null,}) {
  return _then(_Usd(
price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,percentChange24h: null == percentChange24h ? _self.percentChange24h : percentChange24h // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
