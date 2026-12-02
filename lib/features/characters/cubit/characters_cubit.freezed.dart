// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'characters_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CharactersState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CharactersState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CharactersState()';
}


}

/// @nodoc
class $CharactersStateCopyWith<$Res>  {
$CharactersStateCopyWith(CharactersState _, $Res Function(CharactersState) __);
}


/// Adds pattern-matching-related methods to [CharactersState].
extension CharactersStatePatterns on CharactersState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CharactersLoading value)?  loading,TResult Function( CharactersFailure value)?  failure,TResult Function( CharactersLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CharactersLoading() when loading != null:
return loading(_that);case CharactersFailure() when failure != null:
return failure(_that);case CharactersLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CharactersLoading value)  loading,required TResult Function( CharactersFailure value)  failure,required TResult Function( CharactersLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case CharactersLoading():
return loading(_that);case CharactersFailure():
return failure(_that);case CharactersLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CharactersLoading value)?  loading,TResult? Function( CharactersFailure value)?  failure,TResult? Function( CharactersLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case CharactersLoading() when loading != null:
return loading(_that);case CharactersFailure() when failure != null:
return failure(_that);case CharactersLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( AppFailure failure)?  failure,TResult Function( List<Character> items,  int? nextPage,  bool isLoadingMore,  AppFailure? loadMoreFailure,  AppFailure? refreshFailure)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CharactersLoading() when loading != null:
return loading();case CharactersFailure() when failure != null:
return failure(_that.failure);case CharactersLoaded() when loaded != null:
return loaded(_that.items,_that.nextPage,_that.isLoadingMore,_that.loadMoreFailure,_that.refreshFailure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( AppFailure failure)  failure,required TResult Function( List<Character> items,  int? nextPage,  bool isLoadingMore,  AppFailure? loadMoreFailure,  AppFailure? refreshFailure)  loaded,}) {final _that = this;
switch (_that) {
case CharactersLoading():
return loading();case CharactersFailure():
return failure(_that.failure);case CharactersLoaded():
return loaded(_that.items,_that.nextPage,_that.isLoadingMore,_that.loadMoreFailure,_that.refreshFailure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( AppFailure failure)?  failure,TResult? Function( List<Character> items,  int? nextPage,  bool isLoadingMore,  AppFailure? loadMoreFailure,  AppFailure? refreshFailure)?  loaded,}) {final _that = this;
switch (_that) {
case CharactersLoading() when loading != null:
return loading();case CharactersFailure() when failure != null:
return failure(_that.failure);case CharactersLoaded() when loaded != null:
return loaded(_that.items,_that.nextPage,_that.isLoadingMore,_that.loadMoreFailure,_that.refreshFailure);case _:
  return null;

}
}

}

/// @nodoc


class CharactersLoading implements CharactersState {
  const CharactersLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CharactersLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CharactersState.loading()';
}


}




/// @nodoc


class CharactersFailure implements CharactersState {
  const CharactersFailure(this.failure);
  

 final  AppFailure failure;

/// Create a copy of CharactersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharactersFailureCopyWith<CharactersFailure> get copyWith => _$CharactersFailureCopyWithImpl<CharactersFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CharactersFailure&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'CharactersState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $CharactersFailureCopyWith<$Res> implements $CharactersStateCopyWith<$Res> {
  factory $CharactersFailureCopyWith(CharactersFailure value, $Res Function(CharactersFailure) _then) = _$CharactersFailureCopyWithImpl;
@useResult
$Res call({
 AppFailure failure
});




}
/// @nodoc
class _$CharactersFailureCopyWithImpl<$Res>
    implements $CharactersFailureCopyWith<$Res> {
  _$CharactersFailureCopyWithImpl(this._self, this._then);

  final CharactersFailure _self;
  final $Res Function(CharactersFailure) _then;

/// Create a copy of CharactersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(CharactersFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure,
  ));
}


}

/// @nodoc


class CharactersLoaded implements CharactersState {
  const CharactersLoaded({required  List<Character> items, this.nextPage, this.isLoadingMore = false, this.loadMoreFailure, this.refreshFailure}): _items = items;
  

 final  List<Character> _items;
 List<Character> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  int? nextPage;
@JsonKey() final  bool isLoadingMore;
 final  AppFailure? loadMoreFailure;
 final  AppFailure? refreshFailure;

/// Create a copy of CharactersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharactersLoadedCopyWith<CharactersLoaded> get copyWith => _$CharactersLoadedCopyWithImpl<CharactersLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CharactersLoaded&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.nextPage, nextPage) || other.nextPage == nextPage)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.loadMoreFailure, loadMoreFailure) || other.loadMoreFailure == loadMoreFailure)&&(identical(other.refreshFailure, refreshFailure) || other.refreshFailure == refreshFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextPage,isLoadingMore,loadMoreFailure,refreshFailure);
}

@override
String toString() {
    return 'CharactersState.loaded(items: $items, nextPage: $nextPage, isLoadingMore: $isLoadingMore, loadMoreFailure: $loadMoreFailure, refreshFailure: $refreshFailure)';
}


}

/// @nodoc
abstract mixin class $CharactersLoadedCopyWith<$Res> implements $CharactersStateCopyWith<$Res> {
  factory $CharactersLoadedCopyWith(CharactersLoaded value, $Res Function(CharactersLoaded) _then) = _$CharactersLoadedCopyWithImpl;
@useResult
$Res call({
 List<Character> items, int? nextPage, bool isLoadingMore, AppFailure? loadMoreFailure, AppFailure? refreshFailure
});




}
/// @nodoc
class _$CharactersLoadedCopyWithImpl<$Res>
    implements $CharactersLoadedCopyWith<$Res> {
  _$CharactersLoadedCopyWithImpl(this._self, this._then);

  final CharactersLoaded _self;
  final $Res Function(CharactersLoaded) _then;

/// Create a copy of CharactersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? items = null,Object? nextPage = freezed,Object? isLoadingMore = null,Object? loadMoreFailure = freezed,Object? refreshFailure = freezed,}) {
  return _then(CharactersLoaded(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Character>,nextPage: freezed == nextPage ? _self.nextPage : nextPage // ignore: cast_nullable_to_non_nullable
as int?,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,loadMoreFailure: freezed == loadMoreFailure ? _self.loadMoreFailure : loadMoreFailure // ignore: cast_nullable_to_non_nullable
as AppFailure?,refreshFailure: freezed == refreshFailure ? _self.refreshFailure : refreshFailure // ignore: cast_nullable_to_non_nullable
as AppFailure?,
  ));
}


}

// dart format on
