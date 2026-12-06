// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotes.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Quotes {

@JsonKey(name: 'USD') Usd get usd;
/// Create a copy of Quotes
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuotesCopyWith<Quotes> get copyWith => _$QuotesCopyWithImpl<Quotes>(this as Quotes, _$identity);

  /// Serializes this Quotes to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Quotes&&(identical(other.usd, usd) || other.usd == usd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,usd);

@override
String toString() {
  return 'Quotes(usd: $usd)';
}


}

/// @nodoc
abstract mixin class $QuotesCopyWith<$Res>  {
  factory $QuotesCopyWith(Quotes value, $Res Function(Quotes) _then) = _$QuotesCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'USD') Usd usd
});


$UsdCopyWith<$Res> get usd;

}
/// @nodoc
class _$QuotesCopyWithImpl<$Res>
    implements $QuotesCopyWith<$Res> {
  _$QuotesCopyWithImpl(this._self, this._then);

  final Quotes _self;
  final $Res Function(Quotes) _then;

/// Create a copy of Quotes
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? usd = null,}) {
  return _then(_self.copyWith(
usd: null == usd ? _self.usd : usd // ignore: cast_nullable_to_non_nullable
as Usd,
  ));
}
/// Create a copy of Quotes
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UsdCopyWith<$Res> get usd {
  
  return $UsdCopyWith<$Res>(_self.usd, (value) {
    return _then(_self.copyWith(usd: value));
  });
}
}


/// Adds pattern-matching-related methods to [Quotes].
extension QuotesPatterns on Quotes {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Quotes value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Quotes() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Quotes value)  $default,){
final _that = this;
switch (_that) {
case _Quotes():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Quotes value)?  $default,){
final _that = this;
switch (_that) {
case _Quotes() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'USD')  Usd usd)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Quotes() when $default != null:
return $default(_that.usd);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'USD')  Usd usd)  $default,) {final _that = this;
switch (_that) {
case _Quotes():
return $default(_that.usd);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'USD')  Usd usd)?  $default,) {final _that = this;
switch (_that) {
case _Quotes() when $default != null:
return $default(_that.usd);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Quotes implements Quotes {
  const _Quotes({@JsonKey(name: 'USD') required this.usd});
  factory _Quotes.fromJson(Map<String, dynamic> json) => _$QuotesFromJson(json);

@override@JsonKey(name: 'USD') final  Usd usd;

/// Create a copy of Quotes
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuotesCopyWith<_Quotes> get copyWith => __$QuotesCopyWithImpl<_Quotes>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuotesToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Quotes&&(identical(other.usd, usd) || other.usd == usd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,usd);

@override
String toString() {
  return 'Quotes(usd: $usd)';
}


}

/// @nodoc
abstract mixin class _$QuotesCopyWith<$Res> implements $QuotesCopyWith<$Res> {
  factory _$QuotesCopyWith(_Quotes value, $Res Function(_Quotes) _then) = __$QuotesCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'USD') Usd usd
});


@override $UsdCopyWith<$Res> get usd;

}
/// @nodoc
class __$QuotesCopyWithImpl<$Res>
    implements _$QuotesCopyWith<$Res> {
  __$QuotesCopyWithImpl(this._self, this._then);

  final _Quotes _self;
  final $Res Function(_Quotes) _then;

/// Create a copy of Quotes
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? usd = null,}) {
  return _then(_Quotes(
usd: null == usd ? _self.usd : usd // ignore: cast_nullable_to_non_nullable
as Usd,
  ));
}

/// Create a copy of Quotes
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UsdCopyWith<$Res> get usd {
  
  return $UsdCopyWith<$Res>(_self.usd, (value) {
    return _then(_self.copyWith(usd: value));
  });
}
}

// dart format on
