// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'assessment_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AssessmentDraft {
  /// Create a copy of AssessmentDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AssessmentDraftCopyWith<AssessmentDraft> get copyWith =>
      _$AssessmentDraftCopyWithImpl<AssessmentDraft>(
        this as AssessmentDraft,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as AssessmentDraft;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AssessmentDraft &&
            (identical(other.studentId, _this.studentId) ||
                other.studentId == _this.studentId) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.surah, _this.surah) ||
                other.surah == _this.surah) &&
            (identical(other.ayahFrom, _this.ayahFrom) ||
                other.ayahFrom == _this.ayahFrom) &&
            (identical(other.ayahTo, _this.ayahTo) ||
                other.ayahTo == _this.ayahTo) &&
            const DeepCollectionEquality().equals(other.scores, _this.scores) &&
            (identical(other.grade, _this.grade) ||
                other.grade == _this.grade) &&
            (identical(other.notes, _this.notes) ||
                other.notes == _this.notes) &&
            (identical(other.shared, _this.shared) ||
                other.shared == _this.shared));
  }

  @override
  int get hashCode {
    final _this = this as AssessmentDraft;
    return Object.hash(
      runtimeType,
      _this.studentId,
      _this.type,
      _this.surah,
      _this.ayahFrom,
      _this.ayahTo,
      const DeepCollectionEquality().hash(_this.scores),
      _this.grade,
      _this.notes,
      _this.shared,
    );
  }

  @override
  String toString() {
    final _this = this as AssessmentDraft;
    return 'AssessmentDraft(studentId: ${_this.studentId}, type: ${_this.type}, surah: ${_this.surah}, ayahFrom: ${_this.ayahFrom}, ayahTo: ${_this.ayahTo}, scores: ${_this.scores}, grade: ${_this.grade}, notes: ${_this.notes}, shared: ${_this.shared})';
  }
}

/// @nodoc
abstract mixin class $AssessmentDraftCopyWith<$Res> {
  factory $AssessmentDraftCopyWith(
    AssessmentDraft value,
    $Res Function(AssessmentDraft) _then,
  ) = _$AssessmentDraftCopyWithImpl;
  @useResult
  $Res call({
    String? studentId,
    AssessmentType? type,
    int? surah,
    int? ayahFrom,
    int? ayahTo,
    Map<String, int> scores,
    Grade? grade,
    String notes,
    bool shared,
  });
}

/// @nodoc
class _$AssessmentDraftCopyWithImpl<$Res>
    implements $AssessmentDraftCopyWith<$Res> {
  _$AssessmentDraftCopyWithImpl(this._self, this._then);

  final AssessmentDraft _self;
  final $Res Function(AssessmentDraft) _then;

  /// Create a copy of AssessmentDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? studentId = freezed,
    Object? type = freezed,
    Object? surah = freezed,
    Object? ayahFrom = freezed,
    Object? ayahTo = freezed,
    Object? scores = null,
    Object? grade = freezed,
    Object? notes = null,
    Object? shared = null,
  }) {
    return _then(
      AssessmentDraft(
        studentId: freezed == studentId
            ? _self.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        type: freezed == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as AssessmentType?,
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
        scores: null == scores
            ? _self.scores
            : scores // ignore: cast_nullable_to_non_nullable
                  as Map<String, int>,
        grade: freezed == grade
            ? _self.grade
            : grade // ignore: cast_nullable_to_non_nullable
                  as Grade?,
        notes: null == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        shared: null == shared
            ? _self.shared
            : shared // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AssessmentDraft].
extension AssessmentDraftPatterns on AssessmentDraft {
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
