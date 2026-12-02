// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'character_detail_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CharacterDetailState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterDetailState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CharacterDetailState()';
}


}

/// @nodoc
class $CharacterDetailStateCopyWith<$Res>  {
$CharacterDetailStateCopyWith(CharacterDetailState _, $Res Function(CharacterDetailState) __);
}


/// Adds pattern-matching-related methods to [CharacterDetailState].
extension CharacterDetailStatePatterns on CharacterDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CharacterDetailLoading value)?  loading,TResult Function( CharacterDetailFailure value)?  failure,TResult Function( CharacterDetailLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CharacterDetailLoading() when loading != null:
return loading(_that);case CharacterDetailFailure() when failure != null:
return failure(_that);case CharacterDetailLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CharacterDetailLoading value)  loading,required TResult Function( CharacterDetailFailure value)  failure,required TResult Function( CharacterDetailLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case CharacterDetailLoading():
return loading(_that);case CharacterDetailFailure():
return failure(_that);case CharacterDetailLoaded():
return loaded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CharacterDetailLoading value)?  loading,TResult? Function( CharacterDetailFailure value)?  failure,TResult? Function( CharacterDetailLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case CharacterDetailLoading() when loading != null:
return loading(_that);case CharacterDetailFailure() when failure != null:
return failure(_that);case CharacterDetailLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( AppFailure failure)?  failure,TResult Function( Character character)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CharacterDetailLoading() when loading != null:
return loading();case CharacterDetailFailure() when failure != null:
return failure(_that.failure);case CharacterDetailLoaded() when loaded != null:
return loaded(_that.character);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( AppFailure failure)  failure,required TResult Function( Character character)  loaded,}) {final _that = this;
switch (_that) {
case CharacterDetailLoading():
return loading();case CharacterDetailFailure():
return failure(_that.failure);case CharacterDetailLoaded():
return loaded(_that.character);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( AppFailure failure)?  failure,TResult? Function( Character character)?  loaded,}) {final _that = this;
switch (_that) {
case CharacterDetailLoading() when loading != null:
return loading();case CharacterDetailFailure() when failure != null:
return failure(_that.failure);case CharacterDetailLoaded() when loaded != null:
return loaded(_that.character);case _:
  return null;

}
}

}

/// @nodoc


class CharacterDetailLoading implements CharacterDetailState {
  const CharacterDetailLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterDetailLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CharacterDetailState.loading()';
}


}




/// @nodoc


class CharacterDetailFailure implements CharacterDetailState {
  const CharacterDetailFailure(this.failure);
  

 final  AppFailure failure;

/// Create a copy of CharacterDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterDetailFailureCopyWith<CharacterDetailFailure> get copyWith => _$CharacterDetailFailureCopyWithImpl<CharacterDetailFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterDetailFailure&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'CharacterDetailState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $CharacterDetailFailureCopyWith<$Res> implements $CharacterDetailStateCopyWith<$Res> {
  factory $CharacterDetailFailureCopyWith(CharacterDetailFailure value, $Res Function(CharacterDetailFailure) _then) = _$CharacterDetailFailureCopyWithImpl;
@useResult
$Res call({
 AppFailure failure
});




}
/// @nodoc
class _$CharacterDetailFailureCopyWithImpl<$Res>
    implements $CharacterDetailFailureCopyWith<$Res> {
  _$CharacterDetailFailureCopyWithImpl(this._self, this._then);

  final CharacterDetailFailure _self;
  final $Res Function(CharacterDetailFailure) _then;

/// Create a copy of CharacterDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(CharacterDetailFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure,
  ));
}


}

/// @nodoc


class CharacterDetailLoaded implements CharacterDetailState {
  const CharacterDetailLoaded(this.character);
  

 final  Character character;

/// Create a copy of CharacterDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterDetailLoadedCopyWith<CharacterDetailLoaded> get copyWith => _$CharacterDetailLoadedCopyWithImpl<CharacterDetailLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterDetailLoaded&&(identical(other.character, character) || other.character == character));
}


@override
int get hashCode {
    return Object.hash(runtimeType,character);
}

@override
String toString() {
    return 'CharacterDetailState.loaded(character: $character)';
}


}

/// @nodoc
abstract mixin class $CharacterDetailLoadedCopyWith<$Res> implements $CharacterDetailStateCopyWith<$Res> {
  factory $CharacterDetailLoadedCopyWith(CharacterDetailLoaded value, $Res Function(CharacterDetailLoaded) _then) = _$CharacterDetailLoadedCopyWithImpl;
@useResult
$Res call({
 Character character
});


$CharacterCopyWith<$Res> get character;

}
/// @nodoc
class _$CharacterDetailLoadedCopyWithImpl<$Res>
    implements $CharacterDetailLoadedCopyWith<$Res> {
  _$CharacterDetailLoadedCopyWithImpl(this._self, this._then);

  final CharacterDetailLoaded _self;
  final $Res Function(CharacterDetailLoaded) _then;

/// Create a copy of CharacterDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? character = null,}) {
  return _then(CharacterDetailLoaded(
null == character ? _self.character : character // ignore: cast_nullable_to_non_nullable
as Character,
  ));
}

/// Create a copy of CharacterDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterCopyWith<$Res> get character {
  
  return $CharacterCopyWith<$Res>(_self.character, (value) {
    return _then(_self.copyWith(character: value));
  });
}
}

// dart format on
