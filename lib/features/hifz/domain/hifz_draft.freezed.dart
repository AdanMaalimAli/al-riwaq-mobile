// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hifz_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HifzDraft {
  /// Create a copy of HifzDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HifzDraftCopyWith<HifzDraft> get copyWith =>
      _$HifzDraftCopyWithImpl<HifzDraft>(this as HifzDraft, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as HifzDraft;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HifzDraft &&
            (identical(other.date, _this.date) || other.date == _this.date) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.surah, _this.surah) ||
                other.surah == _this.surah) &&
            (identical(other.ayahFrom, _this.ayahFrom) ||
                other.ayahFrom == _this.ayahFrom) &&
            (identical(other.ayahTo, _this.ayahTo) ||
                other.ayahTo == _this.ayahTo) &&
            (identical(other.mistakes, _this.mistakes) ||
                other.mistakes == _this.mistakes) &&
            (identical(other.quality, _this.quality) ||
                other.quality == _this.quality) &&
            (identical(other.notes, _this.notes) ||
                other.notes == _this.notes));
  }

  @override
  int get hashCode {
    final _this = this as HifzDraft;
    return Object.hash(
      runtimeType,
      _this.date,
      _this.type,
      _this.surah,
      _this.ayahFrom,
      _this.ayahTo,
      _this.mistakes,
      _this.quality,
      _this.notes,
    );
  }

  @override
  String toString() {
    final _this = this as HifzDraft;
    return 'HifzDraft(date: ${_this.date}, type: ${_this.type}, surah: ${_this.surah}, ayahFrom: ${_this.ayahFrom}, ayahTo: ${_this.ayahTo}, mistakes: ${_this.mistakes}, quality: ${_this.quality}, notes: ${_this.notes})';
  }
}

/// @nodoc
abstract mixin class $HifzDraftCopyWith<$Res> {
  factory $HifzDraftCopyWith(HifzDraft value, $Res Function(HifzDraft) _then) =
      _$HifzDraftCopyWithImpl;
  @useResult
  $Res call({
    DateTime date,
    HifzType type,
    int? surah,
    int? ayahFrom,
    int? ayahTo,
    int mistakes,
    Grade? quality,
    String notes,
  });
}

/// @nodoc
class _$HifzDraftCopyWithImpl<$Res> implements $HifzDraftCopyWith<$Res> {
  _$HifzDraftCopyWithImpl(this._self, this._then);

  final HifzDraft _self;
  final $Res Function(HifzDraft) _then;

  /// Create a copy of HifzDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? type = null,
    Object? surah = freezed,
    Object? ayahFrom = freezed,
    Object? ayahTo = freezed,
    Object? mistakes = null,
    Object? quality = freezed,
    Object? notes = null,
  }) {
    return _then(
      HifzDraft(
        date: null == date
            ? _self.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as HifzType,
        surah: freezed == surah
            ? _self.surah
            : surah // ignore: cast_nullable_to_non_nullable
                  as int?,
        ayahFrom: freezed == ayahFrom
            ? _self.ayahFrom
            : ayahFrom // ignore: cast_nullable_to_non_nullable
                  as int?,
        ayahTo: freezed == ayahTo
            ? _self.ayahTo
            : ayahTo // ignore: cast_nullable_to_non_nullable
                  as int?,
        mistakes: null == mistakes
            ? _self.mistakes
            : mistakes // ignore: cast_nullable_to_non_nullable
                  as int,
        quality: freezed == quality
            ? _self.quality
            : quality // ignore: cast_nullable_to_non_nullable
                  as Grade?,
        notes: null == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [HifzDraft].
extension HifzDraftPatterns on HifzDraft {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({required TResult orElse()}) {
    final _that = this;
    switch (_that) {
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>() {
    final _that = this;
    switch (_that) {
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>() {
    final _that = this;
    switch (_that) {
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({required TResult orElse()}) {
    final _that = this;
    switch (_that) {
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>() {
    final _that = this;
    switch (_that) {
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>() {
    final _that = this;
    switch (_that) {
      case _:
        return null;
    }
  }
}
