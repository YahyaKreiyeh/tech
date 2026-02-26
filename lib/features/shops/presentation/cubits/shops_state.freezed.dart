// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shops_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShopsState {

 Result<List<ShopEntity>> get status; List<ShopEntity> get allShops; List<ShopEntity> get visibleShops; bool get isRefreshing; String get searchQuery; ShopsSortOption get sortOption; ShopsAvailabilityFilter get availabilityFilter; ShopsSortOption get draftSortOption; ShopsAvailabilityFilter get draftAvailabilityFilter;
/// Create a copy of ShopsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShopsStateCopyWith<ShopsState> get copyWith => _$ShopsStateCopyWithImpl<ShopsState>(this as ShopsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopsState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.allShops, allShops)&&const DeepCollectionEquality().equals(other.visibleShops, visibleShops)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.sortOption, sortOption) || other.sortOption == sortOption)&&(identical(other.availabilityFilter, availabilityFilter) || other.availabilityFilter == availabilityFilter)&&(identical(other.draftSortOption, draftSortOption) || other.draftSortOption == draftSortOption)&&(identical(other.draftAvailabilityFilter, draftAvailabilityFilter) || other.draftAvailabilityFilter == draftAvailabilityFilter));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(allShops),const DeepCollectionEquality().hash(visibleShops),isRefreshing,searchQuery,sortOption,availabilityFilter,draftSortOption,draftAvailabilityFilter);

@override
String toString() {
  return 'ShopsState(status: $status, allShops: $allShops, visibleShops: $visibleShops, isRefreshing: $isRefreshing, searchQuery: $searchQuery, sortOption: $sortOption, availabilityFilter: $availabilityFilter, draftSortOption: $draftSortOption, draftAvailabilityFilter: $draftAvailabilityFilter)';
}


}

/// @nodoc
abstract mixin class $ShopsStateCopyWith<$Res>  {
  factory $ShopsStateCopyWith(ShopsState value, $Res Function(ShopsState) _then) = _$ShopsStateCopyWithImpl;
@useResult
$Res call({
 Result<List<ShopEntity>> status, List<ShopEntity> allShops, List<ShopEntity> visibleShops, bool isRefreshing, String searchQuery, ShopsSortOption sortOption, ShopsAvailabilityFilter availabilityFilter, ShopsSortOption draftSortOption, ShopsAvailabilityFilter draftAvailabilityFilter
});


$ResultCopyWith<List<ShopEntity>, $Res> get status;

}
/// @nodoc
class _$ShopsStateCopyWithImpl<$Res>
    implements $ShopsStateCopyWith<$Res> {
  _$ShopsStateCopyWithImpl(this._self, this._then);

  final ShopsState _self;
  final $Res Function(ShopsState) _then;

/// Create a copy of ShopsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? allShops = null,Object? visibleShops = null,Object? isRefreshing = null,Object? searchQuery = null,Object? sortOption = null,Object? availabilityFilter = null,Object? draftSortOption = null,Object? draftAvailabilityFilter = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as Result<List<ShopEntity>>,allShops: null == allShops ? _self.allShops : allShops // ignore: cast_nullable_to_non_nullable
as List<ShopEntity>,visibleShops: null == visibleShops ? _self.visibleShops : visibleShops // ignore: cast_nullable_to_non_nullable
as List<ShopEntity>,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,sortOption: null == sortOption ? _self.sortOption : sortOption // ignore: cast_nullable_to_non_nullable
as ShopsSortOption,availabilityFilter: null == availabilityFilter ? _self.availabilityFilter : availabilityFilter // ignore: cast_nullable_to_non_nullable
as ShopsAvailabilityFilter,draftSortOption: null == draftSortOption ? _self.draftSortOption : draftSortOption // ignore: cast_nullable_to_non_nullable
as ShopsSortOption,draftAvailabilityFilter: null == draftAvailabilityFilter ? _self.draftAvailabilityFilter : draftAvailabilityFilter // ignore: cast_nullable_to_non_nullable
as ShopsAvailabilityFilter,
  ));
}
/// Create a copy of ShopsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResultCopyWith<List<ShopEntity>, $Res> get status {
  
  return $ResultCopyWith<List<ShopEntity>, $Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}


/// Adds pattern-matching-related methods to [ShopsState].
extension ShopsStatePatterns on ShopsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShopsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShopsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShopsState value)  $default,){
final _that = this;
switch (_that) {
case _ShopsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShopsState value)?  $default,){
final _that = this;
switch (_that) {
case _ShopsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Result<List<ShopEntity>> status,  List<ShopEntity> allShops,  List<ShopEntity> visibleShops,  bool isRefreshing,  String searchQuery,  ShopsSortOption sortOption,  ShopsAvailabilityFilter availabilityFilter,  ShopsSortOption draftSortOption,  ShopsAvailabilityFilter draftAvailabilityFilter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShopsState() when $default != null:
return $default(_that.status,_that.allShops,_that.visibleShops,_that.isRefreshing,_that.searchQuery,_that.sortOption,_that.availabilityFilter,_that.draftSortOption,_that.draftAvailabilityFilter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Result<List<ShopEntity>> status,  List<ShopEntity> allShops,  List<ShopEntity> visibleShops,  bool isRefreshing,  String searchQuery,  ShopsSortOption sortOption,  ShopsAvailabilityFilter availabilityFilter,  ShopsSortOption draftSortOption,  ShopsAvailabilityFilter draftAvailabilityFilter)  $default,) {final _that = this;
switch (_that) {
case _ShopsState():
return $default(_that.status,_that.allShops,_that.visibleShops,_that.isRefreshing,_that.searchQuery,_that.sortOption,_that.availabilityFilter,_that.draftSortOption,_that.draftAvailabilityFilter);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Result<List<ShopEntity>> status,  List<ShopEntity> allShops,  List<ShopEntity> visibleShops,  bool isRefreshing,  String searchQuery,  ShopsSortOption sortOption,  ShopsAvailabilityFilter availabilityFilter,  ShopsSortOption draftSortOption,  ShopsAvailabilityFilter draftAvailabilityFilter)?  $default,) {final _that = this;
switch (_that) {
case _ShopsState() when $default != null:
return $default(_that.status,_that.allShops,_that.visibleShops,_that.isRefreshing,_that.searchQuery,_that.sortOption,_that.availabilityFilter,_that.draftSortOption,_that.draftAvailabilityFilter);case _:
  return null;

}
}

}

/// @nodoc


class _ShopsState implements ShopsState {
  const _ShopsState({this.status = const Result.empty(), final  List<ShopEntity> allShops = const [], final  List<ShopEntity> visibleShops = const [], this.isRefreshing = false, this.searchQuery = '', this.sortOption = ShopsSortOption.none, this.availabilityFilter = ShopsAvailabilityFilter.all, this.draftSortOption = ShopsSortOption.none, this.draftAvailabilityFilter = ShopsAvailabilityFilter.all}): _allShops = allShops,_visibleShops = visibleShops;
  

@override@JsonKey() final  Result<List<ShopEntity>> status;
 final  List<ShopEntity> _allShops;
@override@JsonKey() List<ShopEntity> get allShops {
  if (_allShops is EqualUnmodifiableListView) return _allShops;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allShops);
}

 final  List<ShopEntity> _visibleShops;
@override@JsonKey() List<ShopEntity> get visibleShops {
  if (_visibleShops is EqualUnmodifiableListView) return _visibleShops;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_visibleShops);
}

@override@JsonKey() final  bool isRefreshing;
@override@JsonKey() final  String searchQuery;
@override@JsonKey() final  ShopsSortOption sortOption;
@override@JsonKey() final  ShopsAvailabilityFilter availabilityFilter;
@override@JsonKey() final  ShopsSortOption draftSortOption;
@override@JsonKey() final  ShopsAvailabilityFilter draftAvailabilityFilter;

/// Create a copy of ShopsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShopsStateCopyWith<_ShopsState> get copyWith => __$ShopsStateCopyWithImpl<_ShopsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShopsState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._allShops, _allShops)&&const DeepCollectionEquality().equals(other._visibleShops, _visibleShops)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.sortOption, sortOption) || other.sortOption == sortOption)&&(identical(other.availabilityFilter, availabilityFilter) || other.availabilityFilter == availabilityFilter)&&(identical(other.draftSortOption, draftSortOption) || other.draftSortOption == draftSortOption)&&(identical(other.draftAvailabilityFilter, draftAvailabilityFilter) || other.draftAvailabilityFilter == draftAvailabilityFilter));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_allShops),const DeepCollectionEquality().hash(_visibleShops),isRefreshing,searchQuery,sortOption,availabilityFilter,draftSortOption,draftAvailabilityFilter);

@override
String toString() {
  return 'ShopsState(status: $status, allShops: $allShops, visibleShops: $visibleShops, isRefreshing: $isRefreshing, searchQuery: $searchQuery, sortOption: $sortOption, availabilityFilter: $availabilityFilter, draftSortOption: $draftSortOption, draftAvailabilityFilter: $draftAvailabilityFilter)';
}


}

/// @nodoc
abstract mixin class _$ShopsStateCopyWith<$Res> implements $ShopsStateCopyWith<$Res> {
  factory _$ShopsStateCopyWith(_ShopsState value, $Res Function(_ShopsState) _then) = __$ShopsStateCopyWithImpl;
@override @useResult
$Res call({
 Result<List<ShopEntity>> status, List<ShopEntity> allShops, List<ShopEntity> visibleShops, bool isRefreshing, String searchQuery, ShopsSortOption sortOption, ShopsAvailabilityFilter availabilityFilter, ShopsSortOption draftSortOption, ShopsAvailabilityFilter draftAvailabilityFilter
});


@override $ResultCopyWith<List<ShopEntity>, $Res> get status;

}
/// @nodoc
class __$ShopsStateCopyWithImpl<$Res>
    implements _$ShopsStateCopyWith<$Res> {
  __$ShopsStateCopyWithImpl(this._self, this._then);

  final _ShopsState _self;
  final $Res Function(_ShopsState) _then;

/// Create a copy of ShopsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? allShops = null,Object? visibleShops = null,Object? isRefreshing = null,Object? searchQuery = null,Object? sortOption = null,Object? availabilityFilter = null,Object? draftSortOption = null,Object? draftAvailabilityFilter = null,}) {
  return _then(_ShopsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as Result<List<ShopEntity>>,allShops: null == allShops ? _self._allShops : allShops // ignore: cast_nullable_to_non_nullable
as List<ShopEntity>,visibleShops: null == visibleShops ? _self._visibleShops : visibleShops // ignore: cast_nullable_to_non_nullable
as List<ShopEntity>,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,sortOption: null == sortOption ? _self.sortOption : sortOption // ignore: cast_nullable_to_non_nullable
as ShopsSortOption,availabilityFilter: null == availabilityFilter ? _self.availabilityFilter : availabilityFilter // ignore: cast_nullable_to_non_nullable
as ShopsAvailabilityFilter,draftSortOption: null == draftSortOption ? _self.draftSortOption : draftSortOption // ignore: cast_nullable_to_non_nullable
as ShopsSortOption,draftAvailabilityFilter: null == draftAvailabilityFilter ? _self.draftAvailabilityFilter : draftAvailabilityFilter // ignore: cast_nullable_to_non_nullable
as ShopsAvailabilityFilter,
  ));
}

/// Create a copy of ShopsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResultCopyWith<List<ShopEntity>, $Res> get status {
  
  return $ResultCopyWith<List<ShopEntity>, $Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}

// dart format on
