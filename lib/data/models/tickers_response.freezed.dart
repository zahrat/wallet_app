// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tickers_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TickersResponse {

 String get id; Quotes get quotes; String get name; String get symbol;
/// Create a copy of TickersResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TickersResponseCopyWith<TickersResponse> get copyWith => _$TickersResponseCopyWithImpl<TickersResponse>(this as TickersResponse, _$identity);

  /// Serializes this TickersResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TickersResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.quotes, quotes) || other.quotes == quotes)&&(identical(other.name, name) || other.name == name)&&(identical(other.symbol, symbol) || other.symbol == symbol));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,quotes,name,symbol);

@override
String toString() {
  return 'TickersResponse(id: $id, quotes: $quotes, name: $name, symbol: $symbol)';
}


}

/// @nodoc
abstract mixin class $TickersResponseCopyWith<$Res>  {
  factory $TickersResponseCopyWith(TickersResponse value, $Res Function(TickersResponse) _then) = _$TickersResponseCopyWithImpl;
@useResult
$Res call({
 String id, Quotes quotes, String name, String symbol
});


$QuotesCopyWith<$Res> get quotes;

}
/// @nodoc
class _$TickersResponseCopyWithImpl<$Res>
    implements $TickersResponseCopyWith<$Res> {
  _$TickersResponseCopyWithImpl(this._self, this._then);

  final TickersResponse _self;
  final $Res Function(TickersResponse) _then;

/// Create a copy of TickersResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? quotes = null,Object? name = null,Object? symbol = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,quotes: null == quotes ? _self.quotes : quotes // ignore: cast_nullable_to_non_nullable
as Quotes,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of TickersResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuotesCopyWith<$Res> get quotes {
  
  return $QuotesCopyWith<$Res>(_self.quotes, (value) {
    return _then(_self.copyWith(quotes: value));
  });
}
}


/// Adds pattern-matching-related methods to [TickersResponse].
extension TickersResponsePatterns on TickersResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TickersResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TickersResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TickersResponse value)  $default,){
final _that = this;
switch (_that) {
case _TickersResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TickersResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TickersResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  Quotes quotes,  String name,  String symbol)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TickersResponse() when $default != null:
return $default(_that.id,_that.quotes,_that.name,_that.symbol);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  Quotes quotes,  String name,  String symbol)  $default,) {final _that = this;
switch (_that) {
case _TickersResponse():
return $default(_that.id,_that.quotes,_that.name,_that.symbol);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  Quotes quotes,  String name,  String symbol)?  $default,) {final _that = this;
switch (_that) {
case _TickersResponse() when $default != null:
return $default(_that.id,_that.quotes,_that.name,_that.symbol);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TickersResponse implements TickersResponse {
  const _TickersResponse({required this.id, required this.quotes, required this.name, required this.symbol});
  factory _TickersResponse.fromJson(Map<String, dynamic> json) => _$TickersResponseFromJson(json);

@override final  String id;
@override final  Quotes quotes;
@override final  String name;
@override final  String symbol;

/// Create a copy of TickersResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TickersResponseCopyWith<_TickersResponse> get copyWith => __$TickersResponseCopyWithImpl<_TickersResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TickersResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TickersResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.quotes, quotes) || other.quotes == quotes)&&(identical(other.name, name) || other.name == name)&&(identical(other.symbol, symbol) || other.symbol == symbol));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,quotes,name,symbol);

@override
String toString() {
  return 'TickersResponse(id: $id, quotes: $quotes, name: $name, symbol: $symbol)';
}


}

/// @nodoc
abstract mixin class _$TickersResponseCopyWith<$Res> implements $TickersResponseCopyWith<$Res> {
  factory _$TickersResponseCopyWith(_TickersResponse value, $Res Function(_TickersResponse) _then) = __$TickersResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, Quotes quotes, String name, String symbol
});


@override $QuotesCopyWith<$Res> get quotes;

}
/// @nodoc
class __$TickersResponseCopyWithImpl<$Res>
    implements _$TickersResponseCopyWith<$Res> {
  __$TickersResponseCopyWithImpl(this._self, this._then);

  final _TickersResponse _self;
  final $Res Function(_TickersResponse) _then;

/// Create a copy of TickersResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? quotes = null,Object? name = null,Object? symbol = null,}) {
  return _then(_TickersResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,quotes: null == quotes ? _self.quotes : quotes // ignore: cast_nullable_to_non_nullable
as Quotes,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of TickersResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuotesCopyWith<$Res> get quotes {
  
  return $QuotesCopyWith<$Res>(_self.quotes, (value) {
    return _then(_self.copyWith(quotes: value));
  });
}
}

// dart format on
