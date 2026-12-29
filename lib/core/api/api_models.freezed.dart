// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'api_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ApiError {
  /// Create a copy of ApiError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ApiErrorCopyWith<ApiError> get copyWith =>
      _$ApiErrorCopyWithImpl<ApiError>(this as ApiError, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as ApiError;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ApiError &&
            (identical(other.code, _this.code) || other.code == _this.code) &&
            (identical(other.message, _this.message) ||
                other.message == _this.message) &&
            const DeepCollectionEquality().equals(
              other.details,
              _this.details,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ApiError;
    return Object.hash(
      runtimeType,
      _this.code,
      _this.message,
      const DeepCollectionEquality().hash(_this.details),
    );
  }

  @override
  String toString() {
    final _this = this as ApiError;
    return 'ApiError(code: ${_this.code}, message: ${_this.message}, details: ${_this.details})';
  }
}

/// @nodoc
abstract mixin class $ApiErrorCopyWith<$Res> {
  factory $ApiErrorCopyWith(ApiError value, $Res Function(ApiError) _then) =
      _$ApiErrorCopyWithImpl;
  @useResult
  $Res call({
    String code,
    String message,
    @JsonKey(includeIfNull: false) List<ApiErrorDetail>? details,
  });
}

/// @nodoc
class _$ApiErrorCopyWithImpl<$Res> implements $ApiErrorCopyWith<$Res> {
  _$ApiErrorCopyWithImpl(this._self, this._then);

  final ApiError _self;
  final $Res Function(ApiError) _then;

  /// Create a copy of ApiError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? message = null,
    Object? details = freezed,
  }) {
    return _then(
      ApiError(
        code: null == code
            ? _self.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        details: freezed == details
            ? _self.details
            : details // ignore: cast_nullable_to_non_nullable
                  as List<ApiErrorDetail>?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ApiError].
extension ApiErrorPatterns on ApiError {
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

/// @nodoc
mixin _$ApiErrorDetail {
  /// Create a copy of ApiErrorDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ApiErrorDetailCopyWith<ApiErrorDetail> get copyWith =>
      _$ApiErrorDetailCopyWithImpl<ApiErrorDetail>(
        this as ApiErrorDetail,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ApiErrorDetail;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ApiErrorDetail &&
            (identical(other.field, _this.field) ||
                other.field == _this.field) &&
            (identical(other.message, _this.message) ||
                other.message == _this.message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ApiErrorDetail;
    return Object.hash(runtimeType, _this.field, _this.message);
  }

  @override
  String toString() {
    final _this = this as ApiErrorDetail;
    return 'ApiErrorDetail(field: ${_this.field}, message: ${_this.message})';
  }
}

/// @nodoc
abstract mixin class $ApiErrorDetailCopyWith<$Res> {
  factory $ApiErrorDetailCopyWith(
    ApiErrorDetail value,
    $Res Function(ApiErrorDetail) _then,
  ) = _$ApiErrorDetailCopyWithImpl;
  @useResult
  $Res call({String field, String message});
}

/// @nodoc
class _$ApiErrorDetailCopyWithImpl<$Res>
    implements $ApiErrorDetailCopyWith<$Res> {
  _$ApiErrorDetailCopyWithImpl(this._self, this._then);

  final ApiErrorDetail _self;
  final $Res Function(ApiErrorDetail) _then;

  /// Create a copy of ApiErrorDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? field = null, Object? message = null}) {
    return _then(
      ApiErrorDetail(
        field: null == field
            ? _self.field
            : field // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ApiErrorDetail].
extension ApiErrorDetailPatterns on ApiErrorDetail {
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

/// @nodoc
mixin _$Assessment {
  /// Create a copy of Assessment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AssessmentCopyWith<Assessment> get copyWith =>
      _$AssessmentCopyWithImpl<Assessment>(this as Assessment, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as Assessment;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Assessment &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.markazId, _this.markazId) ||
                other.markazId == _this.markazId) &&
            (identical(other.studentId, _this.studentId) ||
                other.studentId == _this.studentId) &&
            (identical(other.tutorId, _this.tutorId) ||
                other.tutorId == _this.tutorId) &&
            (identical(other.courseId, _this.courseId) ||
                other.courseId == _this.courseId) &&
            (identical(other.sessionId, _this.sessionId) ||
                other.sessionId == _this.sessionId) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.surah, _this.surah) ||
                other.surah == _this.surah) &&
            (identical(other.ayahFrom, _this.ayahFrom) ||
                other.ayahFrom == _this.ayahFrom) &&
            (identical(other.ayahTo, _this.ayahTo) ||
                other.ayahTo == _this.ayahTo) &&
            (identical(other.grade, _this.grade) ||
                other.grade == _this.grade) &&
            (identical(other.notes, _this.notes) ||
                other.notes == _this.notes) &&
            (identical(other.sharedWithParent, _this.sharedWithParent) ||
                other.sharedWithParent == _this.sharedWithParent) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) ||
                other.updatedAt == _this.updatedAt) &&
            (identical(other.student, _this.student) ||
                other.student == _this.student) &&
            (identical(other.tutor, _this.tutor) ||
                other.tutor == _this.tutor) &&
            const DeepCollectionEquality().equals(other.scores, _this.scores) &&
            (identical(other.canEdit, _this.canEdit) ||
                other.canEdit == _this.canEdit));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as Assessment;
    return Object.hashAll([
      runtimeType,
      _this.id,
      _this.markazId,
      _this.studentId,
      _this.tutorId,
      _this.courseId,
      _this.sessionId,
      _this.type,
      _this.title,
      _this.surah,
      _this.ayahFrom,
      _this.ayahTo,
      _this.grade,
      _this.notes,
      _this.sharedWithParent,
      _this.createdAt,
      _this.updatedAt,
      _this.student,
      _this.tutor,
      const DeepCollectionEquality().hash(_this.scores),
      _this.canEdit,
    ]);
  }

  @override
  String toString() {
    final _this = this as Assessment;
    return 'Assessment(id: ${_this.id}, markazId: ${_this.markazId}, studentId: ${_this.studentId}, tutorId: ${_this.tutorId}, courseId: ${_this.courseId}, sessionId: ${_this.sessionId}, type: ${_this.type}, title: ${_this.title}, surah: ${_this.surah}, ayahFrom: ${_this.ayahFrom}, ayahTo: ${_this.ayahTo}, grade: ${_this.grade}, notes: ${_this.notes}, sharedWithParent: ${_this.sharedWithParent}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, student: ${_this.student}, tutor: ${_this.tutor}, scores: ${_this.scores}, canEdit: ${_this.canEdit})';
  }
}

/// @nodoc
abstract mixin class $AssessmentCopyWith<$Res> {
  factory $AssessmentCopyWith(
    Assessment value,
    $Res Function(Assessment) _then,
  ) = _$AssessmentCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String markazId,
    String studentId,
    String tutorId,
    String? courseId,
    String? sessionId,
    AssessmentType type,
    String? title,
    int? surah,
    int? ayahFrom,
    int? ayahTo,
    Grade? grade,
    String? notes,
    bool sharedWithParent,
    DateTime createdAt,
    DateTime updatedAt,
    UserSummary student,
    UserSummary tutor,
    List<AssessmentScore> scores,
    bool canEdit,
  });

  $UserSummaryCopyWith<$Res> get student;
  $UserSummaryCopyWith<$Res> get tutor;
}

/// @nodoc
class _$AssessmentCopyWithImpl<$Res> implements $AssessmentCopyWith<$Res> {
  _$AssessmentCopyWithImpl(this._self, this._then);

  final Assessment _self;
  final $Res Function(Assessment) _then;

  /// Create a copy of Assessment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? markazId = null,
    Object? studentId = null,
    Object? tutorId = null,
    Object? courseId = freezed,
    Object? sessionId = freezed,
    Object? type = null,
    Object? title = freezed,
    Object? surah = freezed,
    Object? ayahFrom = freezed,
    Object? ayahTo = freezed,
    Object? grade = freezed,
    Object? notes = freezed,
    Object? sharedWithParent = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? student = null,
    Object? tutor = null,
    Object? scores = null,
    Object? canEdit = null,
  }) {
    return _then(
      Assessment(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        markazId: null == markazId
            ? _self.markazId
            : markazId // ignore: cast_nullable_to_non_nullable
                  as String,
        studentId: null == studentId
            ? _self.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as String,
        tutorId: null == tutorId
            ? _self.tutorId
            : tutorId // ignore: cast_nullable_to_non_nullable
                  as String,
        courseId: freezed == courseId
            ? _self.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as String?,
        sessionId: freezed == sessionId
            ? _self.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as String?,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as AssessmentType,
        title: freezed == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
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
        grade: freezed == grade
            ? _self.grade
            : grade // ignore: cast_nullable_to_non_nullable
                  as Grade?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        sharedWithParent: null == sharedWithParent
            ? _self.sharedWithParent
            : sharedWithParent // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _self.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        student: null == student
            ? _self.student
            : student // ignore: cast_nullable_to_non_nullable
                  as UserSummary,
        tutor: null == tutor
            ? _self.tutor
            : tutor // ignore: cast_nullable_to_non_nullable
                  as UserSummary,
        scores: null == scores
            ? _self.scores
            : scores // ignore: cast_nullable_to_non_nullable
                  as List<AssessmentScore>,
        canEdit: null == canEdit
            ? _self.canEdit
            : canEdit // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }

  /// Create a copy of Assessment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserSummaryCopyWith<$Res> get student {
    return $UserSummaryCopyWith<$Res>(_self.student, (value) {
      return _then(_self.copyWith(student: value));
    });
  }

  /// Create a copy of Assessment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserSummaryCopyWith<$Res> get tutor {
    return $UserSummaryCopyWith<$Res>(_self.tutor, (value) {
      return _then(_self.copyWith(tutor: value));
    });
  }
}

/// Adds pattern-matching-related methods to [Assessment].
extension AssessmentPatterns on Assessment {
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

/// @nodoc
mixin _$AssessmentCreate {
  /// Create a copy of AssessmentCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AssessmentCreateCopyWith<AssessmentCreate> get copyWith =>
      _$AssessmentCreateCopyWithImpl<AssessmentCreate>(
        this as AssessmentCreate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as AssessmentCreate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AssessmentCreate &&
            (identical(other.studentId, _this.studentId) ||
                other.studentId == _this.studentId) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.courseId, _this.courseId) ||
                other.courseId == _this.courseId) &&
            (identical(other.sessionId, _this.sessionId) ||
                other.sessionId == _this.sessionId) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.surah, _this.surah) ||
                other.surah == _this.surah) &&
            (identical(other.ayahFrom, _this.ayahFrom) ||
                other.ayahFrom == _this.ayahFrom) &&
            (identical(other.ayahTo, _this.ayahTo) ||
                other.ayahTo == _this.ayahTo) &&
            (identical(other.grade, _this.grade) ||
                other.grade == _this.grade) &&
            (identical(other.notes, _this.notes) ||
                other.notes == _this.notes) &&
            (identical(other.sharedWithParent, _this.sharedWithParent) ||
                other.sharedWithParent == _this.sharedWithParent) &&
            const DeepCollectionEquality().equals(other.scores, _this.scores));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as AssessmentCreate;
    return Object.hash(
      runtimeType,
      _this.studentId,
      _this.type,
      _this.courseId,
      _this.sessionId,
      _this.title,
      _this.surah,
      _this.ayahFrom,
      _this.ayahTo,
      _this.grade,
      _this.notes,
      _this.sharedWithParent,
      const DeepCollectionEquality().hash(_this.scores),
    );
  }

  @override
  String toString() {
    final _this = this as AssessmentCreate;
    return 'AssessmentCreate(studentId: ${_this.studentId}, type: ${_this.type}, courseId: ${_this.courseId}, sessionId: ${_this.sessionId}, title: ${_this.title}, surah: ${_this.surah}, ayahFrom: ${_this.ayahFrom}, ayahTo: ${_this.ayahTo}, grade: ${_this.grade}, notes: ${_this.notes}, sharedWithParent: ${_this.sharedWithParent}, scores: ${_this.scores})';
  }
}

/// @nodoc
abstract mixin class $AssessmentCreateCopyWith<$Res> {
  factory $AssessmentCreateCopyWith(
    AssessmentCreate value,
    $Res Function(AssessmentCreate) _then,
  ) = _$AssessmentCreateCopyWithImpl;
  @useResult
  $Res call({
    String studentId,
    AssessmentType type,
    @JsonKey(includeIfNull: false) String? courseId,
    @JsonKey(includeIfNull: false) String? sessionId,
    @JsonKey(includeIfNull: false) String? title,
    @JsonKey(includeIfNull: false) int? surah,
    @JsonKey(includeIfNull: false) int? ayahFrom,
    @JsonKey(includeIfNull: false) int? ayahTo,
    @JsonKey(includeIfNull: false) Grade? grade,
    @JsonKey(includeIfNull: false) String? notes,
    bool sharedWithParent,
    @JsonKey(includeIfNull: false) List<AssessmentScoreInput>? scores,
  });
}

/// @nodoc
class _$AssessmentCreateCopyWithImpl<$Res>
    implements $AssessmentCreateCopyWith<$Res> {
  _$AssessmentCreateCopyWithImpl(this._self, this._then);

  final AssessmentCreate _self;
  final $Res Function(AssessmentCreate) _then;

  /// Create a copy of AssessmentCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? studentId = null,
    Object? type = null,
    Object? courseId = freezed,
    Object? sessionId = freezed,
    Object? title = freezed,
    Object? surah = freezed,
    Object? ayahFrom = freezed,
    Object? ayahTo = freezed,
    Object? grade = freezed,
    Object? notes = freezed,
    Object? sharedWithParent = null,
    Object? scores = freezed,
  }) {
    return _then(
      AssessmentCreate(
        studentId: null == studentId
            ? _self.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as AssessmentType,
        courseId: freezed == courseId
            ? _self.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as String?,
        sessionId: freezed == sessionId
            ? _self.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as String?,
        title: freezed == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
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
        grade: freezed == grade
            ? _self.grade
            : grade // ignore: cast_nullable_to_non_nullable
                  as Grade?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        sharedWithParent: null == sharedWithParent
            ? _self.sharedWithParent
            : sharedWithParent // ignore: cast_nullable_to_non_nullable
                  as bool,
        scores: freezed == scores
            ? _self.scores
            : scores // ignore: cast_nullable_to_non_nullable
                  as List<AssessmentScoreInput>?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AssessmentCreate].
extension AssessmentCreatePatterns on AssessmentCreate {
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

/// @nodoc
mixin _$AssessmentPage {
  /// Create a copy of AssessmentPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AssessmentPageCopyWith<AssessmentPage> get copyWith =>
      _$AssessmentPageCopyWithImpl<AssessmentPage>(
        this as AssessmentPage,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as AssessmentPage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AssessmentPage &&
            const DeepCollectionEquality().equals(other.items, _this.items) &&
            (identical(other.nextCursor, _this.nextCursor) ||
                other.nextCursor == _this.nextCursor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as AssessmentPage;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.items),
      _this.nextCursor,
    );
  }

  @override
  String toString() {
    final _this = this as AssessmentPage;
    return 'AssessmentPage(items: ${_this.items}, nextCursor: ${_this.nextCursor})';
  }
}

/// @nodoc
abstract mixin class $AssessmentPageCopyWith<$Res> {
  factory $AssessmentPageCopyWith(
    AssessmentPage value,
    $Res Function(AssessmentPage) _then,
  ) = _$AssessmentPageCopyWithImpl;
  @useResult
  $Res call({List<Assessment> items, String? nextCursor});
}

/// @nodoc
class _$AssessmentPageCopyWithImpl<$Res>
    implements $AssessmentPageCopyWith<$Res> {
  _$AssessmentPageCopyWithImpl(this._self, this._then);

  final AssessmentPage _self;
  final $Res Function(AssessmentPage) _then;

  /// Create a copy of AssessmentPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null, Object? nextCursor = freezed}) {
    return _then(
      AssessmentPage(
        items: null == items
            ? _self.items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<Assessment>,
        nextCursor: freezed == nextCursor
            ? _self.nextCursor
            : nextCursor // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AssessmentPage].
extension AssessmentPagePatterns on AssessmentPage {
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

/// @nodoc
mixin _$AssessmentScore {
  /// Create a copy of AssessmentScore
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AssessmentScoreCopyWith<AssessmentScore> get copyWith =>
      _$AssessmentScoreCopyWithImpl<AssessmentScore>(
        this as AssessmentScore,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as AssessmentScore;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AssessmentScore &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.assessmentId, _this.assessmentId) ||
                other.assessmentId == _this.assessmentId) &&
            (identical(other.criterion, _this.criterion) ||
                other.criterion == _this.criterion) &&
            (identical(other.score, _this.score) ||
                other.score == _this.score));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as AssessmentScore;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.assessmentId,
      _this.criterion,
      _this.score,
    );
  }

  @override
  String toString() {
    final _this = this as AssessmentScore;
    return 'AssessmentScore(id: ${_this.id}, assessmentId: ${_this.assessmentId}, criterion: ${_this.criterion}, score: ${_this.score})';
  }
}

/// @nodoc
abstract mixin class $AssessmentScoreCopyWith<$Res> {
  factory $AssessmentScoreCopyWith(
    AssessmentScore value,
    $Res Function(AssessmentScore) _then,
  ) = _$AssessmentScoreCopyWithImpl;
  @useResult
  $Res call({String id, String assessmentId, String criterion, int score});
}

/// @nodoc
class _$AssessmentScoreCopyWithImpl<$Res>
    implements $AssessmentScoreCopyWith<$Res> {
  _$AssessmentScoreCopyWithImpl(this._self, this._then);

  final AssessmentScore _self;
  final $Res Function(AssessmentScore) _then;

  /// Create a copy of AssessmentScore
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? assessmentId = null,
    Object? criterion = null,
    Object? score = null,
  }) {
    return _then(
      AssessmentScore(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        assessmentId: null == assessmentId
            ? _self.assessmentId
            : assessmentId // ignore: cast_nullable_to_non_nullable
                  as String,
        criterion: null == criterion
            ? _self.criterion
            : criterion // ignore: cast_nullable_to_non_nullable
                  as String,
        score: null == score
            ? _self.score
            : score // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AssessmentScore].
extension AssessmentScorePatterns on AssessmentScore {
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

/// @nodoc
mixin _$AssessmentScoreInput {
  /// Create a copy of AssessmentScoreInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AssessmentScoreInputCopyWith<AssessmentScoreInput> get copyWith =>
      _$AssessmentScoreInputCopyWithImpl<AssessmentScoreInput>(
        this as AssessmentScoreInput,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as AssessmentScoreInput;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AssessmentScoreInput &&
            (identical(other.criterion, _this.criterion) ||
                other.criterion == _this.criterion) &&
            (identical(other.score, _this.score) ||
                other.score == _this.score));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as AssessmentScoreInput;
    return Object.hash(runtimeType, _this.criterion, _this.score);
  }

  @override
  String toString() {
    final _this = this as AssessmentScoreInput;
    return 'AssessmentScoreInput(criterion: ${_this.criterion}, score: ${_this.score})';
  }
}

/// @nodoc
abstract mixin class $AssessmentScoreInputCopyWith<$Res> {
  factory $AssessmentScoreInputCopyWith(
    AssessmentScoreInput value,
    $Res Function(AssessmentScoreInput) _then,
  ) = _$AssessmentScoreInputCopyWithImpl;
  @useResult
  $Res call({String criterion, int score});
}

/// @nodoc
class _$AssessmentScoreInputCopyWithImpl<$Res>
    implements $AssessmentScoreInputCopyWith<$Res> {
  _$AssessmentScoreInputCopyWithImpl(this._self, this._then);

  final AssessmentScoreInput _self;
  final $Res Function(AssessmentScoreInput) _then;

  /// Create a copy of AssessmentScoreInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? criterion = null, Object? score = null}) {
    return _then(
      AssessmentScoreInput(
        criterion: null == criterion
            ? _self.criterion
            : criterion // ignore: cast_nullable_to_non_nullable
                  as String,
        score: null == score
            ? _self.score
            : score // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AssessmentScoreInput].
extension AssessmentScoreInputPatterns on AssessmentScoreInput {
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

/// @nodoc
mixin _$AssessmentUpdate {
  /// Create a copy of AssessmentUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AssessmentUpdateCopyWith<AssessmentUpdate> get copyWith =>
      _$AssessmentUpdateCopyWithImpl<AssessmentUpdate>(
        this as AssessmentUpdate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as AssessmentUpdate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AssessmentUpdate &&
            (identical(other.courseId, _this.courseId) ||
                other.courseId == _this.courseId) &&
            (identical(other.sessionId, _this.sessionId) ||
                other.sessionId == _this.sessionId) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.surah, _this.surah) ||
                other.surah == _this.surah) &&
            (identical(other.ayahFrom, _this.ayahFrom) ||
                other.ayahFrom == _this.ayahFrom) &&
            (identical(other.ayahTo, _this.ayahTo) ||
                other.ayahTo == _this.ayahTo) &&
            (identical(other.grade, _this.grade) ||
                other.grade == _this.grade) &&
            (identical(other.notes, _this.notes) ||
                other.notes == _this.notes) &&
            (identical(other.sharedWithParent, _this.sharedWithParent) ||
                other.sharedWithParent == _this.sharedWithParent) &&
            const DeepCollectionEquality().equals(other.scores, _this.scores));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as AssessmentUpdate;
    return Object.hash(
      runtimeType,
      _this.courseId,
      _this.sessionId,
      _this.type,
      _this.title,
      _this.surah,
      _this.ayahFrom,
      _this.ayahTo,
      _this.grade,
      _this.notes,
      _this.sharedWithParent,
      const DeepCollectionEquality().hash(_this.scores),
    );
  }

  @override
  String toString() {
    final _this = this as AssessmentUpdate;
    return 'AssessmentUpdate(courseId: ${_this.courseId}, sessionId: ${_this.sessionId}, type: ${_this.type}, title: ${_this.title}, surah: ${_this.surah}, ayahFrom: ${_this.ayahFrom}, ayahTo: ${_this.ayahTo}, grade: ${_this.grade}, notes: ${_this.notes}, sharedWithParent: ${_this.sharedWithParent}, scores: ${_this.scores})';
  }
}

/// @nodoc
abstract mixin class $AssessmentUpdateCopyWith<$Res> {
  factory $AssessmentUpdateCopyWith(
    AssessmentUpdate value,
    $Res Function(AssessmentUpdate) _then,
  ) = _$AssessmentUpdateCopyWithImpl;
  @useResult
  $Res call({
    @JsonKey(includeIfNull: false) String? courseId,
    @JsonKey(includeIfNull: false) String? sessionId,
    @JsonKey(includeIfNull: false) AssessmentType? type,
    @JsonKey(includeIfNull: false) String? title,
    @JsonKey(includeIfNull: false) int? surah,
    @JsonKey(includeIfNull: false) int? ayahFrom,
    @JsonKey(includeIfNull: false) int? ayahTo,
    @JsonKey(includeIfNull: false) Grade? grade,
    @JsonKey(includeIfNull: false) String? notes,
    @JsonKey(includeIfNull: false) bool? sharedWithParent,
    @JsonKey(includeIfNull: false) List<AssessmentScoreInput>? scores,
  });
}

/// @nodoc
class _$AssessmentUpdateCopyWithImpl<$Res>
    implements $AssessmentUpdateCopyWith<$Res> {
  _$AssessmentUpdateCopyWithImpl(this._self, this._then);

  final AssessmentUpdate _self;
  final $Res Function(AssessmentUpdate) _then;

  /// Create a copy of AssessmentUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? courseId = freezed,
    Object? sessionId = freezed,
    Object? type = freezed,
    Object? title = freezed,
    Object? surah = freezed,
    Object? ayahFrom = freezed,
    Object? ayahTo = freezed,
    Object? grade = freezed,
    Object? notes = freezed,
    Object? sharedWithParent = freezed,
    Object? scores = freezed,
  }) {
    return _then(
      AssessmentUpdate(
        courseId: freezed == courseId
            ? _self.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as String?,
        sessionId: freezed == sessionId
            ? _self.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as String?,
        type: freezed == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as AssessmentType?,
        title: freezed == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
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
        grade: freezed == grade
            ? _self.grade
            : grade // ignore: cast_nullable_to_non_nullable
                  as Grade?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        sharedWithParent: freezed == sharedWithParent
            ? _self.sharedWithParent
            : sharedWithParent // ignore: cast_nullable_to_non_nullable
                  as bool?,
        scores: freezed == scores
            ? _self.scores
            : scores // ignore: cast_nullable_to_non_nullable
                  as List<AssessmentScoreInput>?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AssessmentUpdate].
extension AssessmentUpdatePatterns on AssessmentUpdate {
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

/// @nodoc
mixin _$Attendance {
  /// Create a copy of Attendance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceCopyWith<Attendance> get copyWith =>
      _$AttendanceCopyWithImpl<Attendance>(this as Attendance, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as Attendance;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Attendance &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.markazId, _this.markazId) ||
                other.markazId == _this.markazId) &&
            (identical(other.sessionId, _this.sessionId) ||
                other.sessionId == _this.sessionId) &&
            (identical(other.studentId, _this.studentId) ||
                other.studentId == _this.studentId) &&
            (identical(other.status, _this.status) ||
                other.status == _this.status) &&
            (identical(other.note, _this.note) || other.note == _this.note) &&
            (identical(other.markedById, _this.markedById) ||
                other.markedById == _this.markedById) &&
            (identical(other.markedAt, _this.markedAt) ||
                other.markedAt == _this.markedAt) &&
            (identical(other.updatedAt, _this.updatedAt) ||
                other.updatedAt == _this.updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as Attendance;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.markazId,
      _this.sessionId,
      _this.studentId,
      _this.status,
      _this.note,
      _this.markedById,
      _this.markedAt,
      _this.updatedAt,
    );
  }

  @override
  String toString() {
    final _this = this as Attendance;
    return 'Attendance(id: ${_this.id}, markazId: ${_this.markazId}, sessionId: ${_this.sessionId}, studentId: ${_this.studentId}, status: ${_this.status}, note: ${_this.note}, markedById: ${_this.markedById}, markedAt: ${_this.markedAt}, updatedAt: ${_this.updatedAt})';
  }
}

/// @nodoc
abstract mixin class $AttendanceCopyWith<$Res> {
  factory $AttendanceCopyWith(
    Attendance value,
    $Res Function(Attendance) _then,
  ) = _$AttendanceCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String markazId,
    String sessionId,
    String studentId,
    AttendanceStatus status,
    String? note,
    String markedById,
    DateTime markedAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class _$AttendanceCopyWithImpl<$Res> implements $AttendanceCopyWith<$Res> {
  _$AttendanceCopyWithImpl(this._self, this._then);

  final Attendance _self;
  final $Res Function(Attendance) _then;

  /// Create a copy of Attendance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? markazId = null,
    Object? sessionId = null,
    Object? studentId = null,
    Object? status = null,
    Object? note = freezed,
    Object? markedById = null,
    Object? markedAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      Attendance(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        markazId: null == markazId
            ? _self.markazId
            : markazId // ignore: cast_nullable_to_non_nullable
                  as String,
        sessionId: null == sessionId
            ? _self.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as String,
        studentId: null == studentId
            ? _self.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as AttendanceStatus,
        note: freezed == note
            ? _self.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
        markedById: null == markedById
            ? _self.markedById
            : markedById // ignore: cast_nullable_to_non_nullable
                  as String,
        markedAt: null == markedAt
            ? _self.markedAt
            : markedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _self.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [Attendance].
extension AttendancePatterns on Attendance {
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

/// @nodoc
mixin _$AttendanceBulkUpsert {
  /// Create a copy of AttendanceBulkUpsert
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceBulkUpsertCopyWith<AttendanceBulkUpsert> get copyWith =>
      _$AttendanceBulkUpsertCopyWithImpl<AttendanceBulkUpsert>(
        this as AttendanceBulkUpsert,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as AttendanceBulkUpsert;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendanceBulkUpsert &&
            const DeepCollectionEquality().equals(other.items, _this.items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as AttendanceBulkUpsert;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.items),
    );
  }

  @override
  String toString() {
    final _this = this as AttendanceBulkUpsert;
    return 'AttendanceBulkUpsert(items: ${_this.items})';
  }
}

/// @nodoc
abstract mixin class $AttendanceBulkUpsertCopyWith<$Res> {
  factory $AttendanceBulkUpsertCopyWith(
    AttendanceBulkUpsert value,
    $Res Function(AttendanceBulkUpsert) _then,
  ) = _$AttendanceBulkUpsertCopyWithImpl;
  @useResult
  $Res call({List<AttendanceUpsertItem> items});
}

/// @nodoc
class _$AttendanceBulkUpsertCopyWithImpl<$Res>
    implements $AttendanceBulkUpsertCopyWith<$Res> {
  _$AttendanceBulkUpsertCopyWithImpl(this._self, this._then);

  final AttendanceBulkUpsert _self;
  final $Res Function(AttendanceBulkUpsert) _then;

  /// Create a copy of AttendanceBulkUpsert
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null}) {
    return _then(
      AttendanceBulkUpsert(
        items: null == items
            ? _self.items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<AttendanceUpsertItem>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AttendanceBulkUpsert].
extension AttendanceBulkUpsertPatterns on AttendanceBulkUpsert {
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

/// @nodoc
mixin _$AttendanceRosterEntry {
  /// Create a copy of AttendanceRosterEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceRosterEntryCopyWith<AttendanceRosterEntry> get copyWith =>
      _$AttendanceRosterEntryCopyWithImpl<AttendanceRosterEntry>(
        this as AttendanceRosterEntry,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as AttendanceRosterEntry;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendanceRosterEntry &&
            (identical(other.studentId, _this.studentId) ||
                other.studentId == _this.studentId) &&
            (identical(other.student, _this.student) ||
                other.student == _this.student) &&
            (identical(other.attendance, _this.attendance) ||
                other.attendance == _this.attendance));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as AttendanceRosterEntry;
    return Object.hash(
      runtimeType,
      _this.studentId,
      _this.student,
      _this.attendance,
    );
  }

  @override
  String toString() {
    final _this = this as AttendanceRosterEntry;
    return 'AttendanceRosterEntry(studentId: ${_this.studentId}, student: ${_this.student}, attendance: ${_this.attendance})';
  }
}

/// @nodoc
abstract mixin class $AttendanceRosterEntryCopyWith<$Res> {
  factory $AttendanceRosterEntryCopyWith(
    AttendanceRosterEntry value,
    $Res Function(AttendanceRosterEntry) _then,
  ) = _$AttendanceRosterEntryCopyWithImpl;
  @useResult
  $Res call({String studentId, UserSummary student, Attendance? attendance});

  $UserSummaryCopyWith<$Res> get student;
  $AttendanceCopyWith<$Res>? get attendance;
}

/// @nodoc
class _$AttendanceRosterEntryCopyWithImpl<$Res>
    implements $AttendanceRosterEntryCopyWith<$Res> {
  _$AttendanceRosterEntryCopyWithImpl(this._self, this._then);

  final AttendanceRosterEntry _self;
  final $Res Function(AttendanceRosterEntry) _then;

  /// Create a copy of AttendanceRosterEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? studentId = null,
    Object? student = null,
    Object? attendance = freezed,
  }) {
    return _then(
      AttendanceRosterEntry(
        studentId: null == studentId
            ? _self.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as String,
        student: null == student
            ? _self.student
            : student // ignore: cast_nullable_to_non_nullable
                  as UserSummary,
        attendance: freezed == attendance
            ? _self.attendance
            : attendance // ignore: cast_nullable_to_non_nullable
                  as Attendance?,
      ),
    );
  }

  /// Create a copy of AttendanceRosterEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserSummaryCopyWith<$Res> get student {
    return $UserSummaryCopyWith<$Res>(_self.student, (value) {
      return _then(_self.copyWith(student: value));
    });
  }

  /// Create a copy of AttendanceRosterEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AttendanceCopyWith<$Res>? get attendance {
    if (_self.attendance == null) {
      return null;
    }

    return $AttendanceCopyWith<$Res>(_self.attendance!, (value) {
      return _then(_self.copyWith(attendance: value));
    });
  }
}

/// Adds pattern-matching-related methods to [AttendanceRosterEntry].
extension AttendanceRosterEntryPatterns on AttendanceRosterEntry {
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

/// @nodoc
mixin _$AttendanceRosterPage {
  /// Create a copy of AttendanceRosterPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceRosterPageCopyWith<AttendanceRosterPage> get copyWith =>
      _$AttendanceRosterPageCopyWithImpl<AttendanceRosterPage>(
        this as AttendanceRosterPage,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as AttendanceRosterPage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendanceRosterPage &&
            const DeepCollectionEquality().equals(other.items, _this.items) &&
            (identical(other.nextCursor, _this.nextCursor) ||
                other.nextCursor == _this.nextCursor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as AttendanceRosterPage;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.items),
      _this.nextCursor,
    );
  }

  @override
  String toString() {
    final _this = this as AttendanceRosterPage;
    return 'AttendanceRosterPage(items: ${_this.items}, nextCursor: ${_this.nextCursor})';
  }
}

/// @nodoc
abstract mixin class $AttendanceRosterPageCopyWith<$Res> {
  factory $AttendanceRosterPageCopyWith(
    AttendanceRosterPage value,
    $Res Function(AttendanceRosterPage) _then,
  ) = _$AttendanceRosterPageCopyWithImpl;
  @useResult
  $Res call({List<AttendanceRosterEntry> items, String? nextCursor});
}

/// @nodoc
class _$AttendanceRosterPageCopyWithImpl<$Res>
    implements $AttendanceRosterPageCopyWith<$Res> {
  _$AttendanceRosterPageCopyWithImpl(this._self, this._then);

  final AttendanceRosterPage _self;
  final $Res Function(AttendanceRosterPage) _then;

  /// Create a copy of AttendanceRosterPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null, Object? nextCursor = freezed}) {
    return _then(
      AttendanceRosterPage(
        items: null == items
            ? _self.items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<AttendanceRosterEntry>,
        nextCursor: freezed == nextCursor
            ? _self.nextCursor
            : nextCursor // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AttendanceRosterPage].
extension AttendanceRosterPagePatterns on AttendanceRosterPage {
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

/// @nodoc
mixin _$AttendanceUpsertItem {
  /// Create a copy of AttendanceUpsertItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceUpsertItemCopyWith<AttendanceUpsertItem> get copyWith =>
      _$AttendanceUpsertItemCopyWithImpl<AttendanceUpsertItem>(
        this as AttendanceUpsertItem,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as AttendanceUpsertItem;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendanceUpsertItem &&
            (identical(other.studentId, _this.studentId) ||
                other.studentId == _this.studentId) &&
            (identical(other.status, _this.status) ||
                other.status == _this.status) &&
            (identical(other.note, _this.note) || other.note == _this.note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as AttendanceUpsertItem;
    return Object.hash(runtimeType, _this.studentId, _this.status, _this.note);
  }

  @override
  String toString() {
    final _this = this as AttendanceUpsertItem;
    return 'AttendanceUpsertItem(studentId: ${_this.studentId}, status: ${_this.status}, note: ${_this.note})';
  }
}

/// @nodoc
abstract mixin class $AttendanceUpsertItemCopyWith<$Res> {
  factory $AttendanceUpsertItemCopyWith(
    AttendanceUpsertItem value,
    $Res Function(AttendanceUpsertItem) _then,
  ) = _$AttendanceUpsertItemCopyWithImpl;
  @useResult
  $Res call({
    String studentId,
    AttendanceStatus status,
    @JsonKey(includeIfNull: false) String? note,
  });
}

/// @nodoc
class _$AttendanceUpsertItemCopyWithImpl<$Res>
    implements $AttendanceUpsertItemCopyWith<$Res> {
  _$AttendanceUpsertItemCopyWithImpl(this._self, this._then);

  final AttendanceUpsertItem _self;
  final $Res Function(AttendanceUpsertItem) _then;

  /// Create a copy of AttendanceUpsertItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? studentId = null,
    Object? status = null,
    Object? note = freezed,
  }) {
    return _then(
      AttendanceUpsertItem(
        studentId: null == studentId
            ? _self.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as AttendanceStatus,
        note: freezed == note
            ? _self.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AttendanceUpsertItem].
extension AttendanceUpsertItemPatterns on AttendanceUpsertItem {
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

/// @nodoc
mixin _$ChildLink {
  /// Create a copy of ChildLink
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChildLinkCopyWith<ChildLink> get copyWith =>
      _$ChildLinkCopyWithImpl<ChildLink>(this as ChildLink, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as ChildLink;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChildLink &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.studentId, _this.studentId) ||
                other.studentId == _this.studentId) &&
            (identical(other.relation, _this.relation) ||
                other.relation == _this.relation) &&
            (identical(other.student, _this.student) ||
                other.student == _this.student));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ChildLink;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.studentId,
      _this.relation,
      _this.student,
    );
  }

  @override
  String toString() {
    final _this = this as ChildLink;
    return 'ChildLink(id: ${_this.id}, studentId: ${_this.studentId}, relation: ${_this.relation}, student: ${_this.student})';
  }
}

/// @nodoc
abstract mixin class $ChildLinkCopyWith<$Res> {
  factory $ChildLinkCopyWith(ChildLink value, $Res Function(ChildLink) _then) =
      _$ChildLinkCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String studentId,
    String? relation,
    UserSummary student,
  });

  $UserSummaryCopyWith<$Res> get student;
}

/// @nodoc
class _$ChildLinkCopyWithImpl<$Res> implements $ChildLinkCopyWith<$Res> {
  _$ChildLinkCopyWithImpl(this._self, this._then);

  final ChildLink _self;
  final $Res Function(ChildLink) _then;

  /// Create a copy of ChildLink
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? studentId = null,
    Object? relation = freezed,
    Object? student = null,
  }) {
    return _then(
      ChildLink(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        studentId: null == studentId
            ? _self.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as String,
        relation: freezed == relation
            ? _self.relation
            : relation // ignore: cast_nullable_to_non_nullable
                  as String?,
        student: null == student
            ? _self.student
            : student // ignore: cast_nullable_to_non_nullable
                  as UserSummary,
      ),
    );
  }

  /// Create a copy of ChildLink
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserSummaryCopyWith<$Res> get student {
    return $UserSummaryCopyWith<$Res>(_self.student, (value) {
      return _then(_self.copyWith(student: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ChildLink].
extension ChildLinkPatterns on ChildLink {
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

/// @nodoc
mixin _$ClassGroup {
  /// Create a copy of ClassGroup
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClassGroupCopyWith<ClassGroup> get copyWith =>
      _$ClassGroupCopyWithImpl<ClassGroup>(this as ClassGroup, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as ClassGroup;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClassGroup &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.markazId, _this.markazId) ||
                other.markazId == _this.markazId) &&
            (identical(other.courseId, _this.courseId) ||
                other.courseId == _this.courseId) &&
            (identical(other.tutorId, _this.tutorId) ||
                other.tutorId == _this.tutorId) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.capacity, _this.capacity) ||
                other.capacity == _this.capacity) &&
            (identical(other.active, _this.active) ||
                other.active == _this.active) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) ||
                other.updatedAt == _this.updatedAt) &&
            (identical(other.course, _this.course) ||
                other.course == _this.course) &&
            (identical(other.tutor, _this.tutor) ||
                other.tutor == _this.tutor) &&
            (identical(other.studentCount, _this.studentCount) ||
                other.studentCount == _this.studentCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ClassGroup;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.markazId,
      _this.courseId,
      _this.tutorId,
      _this.name,
      _this.capacity,
      _this.active,
      _this.createdAt,
      _this.updatedAt,
      _this.course,
      _this.tutor,
      _this.studentCount,
    );
  }

  @override
  String toString() {
    final _this = this as ClassGroup;
    return 'ClassGroup(id: ${_this.id}, markazId: ${_this.markazId}, courseId: ${_this.courseId}, tutorId: ${_this.tutorId}, name: ${_this.name}, capacity: ${_this.capacity}, active: ${_this.active}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, course: ${_this.course}, tutor: ${_this.tutor}, studentCount: ${_this.studentCount})';
  }
}

/// @nodoc
abstract mixin class $ClassGroupCopyWith<$Res> {
  factory $ClassGroupCopyWith(
    ClassGroup value,
    $Res Function(ClassGroup) _then,
  ) = _$ClassGroupCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String markazId,
    String courseId,
    String tutorId,
    String name,
    int? capacity,
    bool active,
    DateTime createdAt,
    DateTime updatedAt,
    CourseSummary course,
    UserSummary tutor,
    int studentCount,
  });

  $CourseSummaryCopyWith<$Res> get course;
  $UserSummaryCopyWith<$Res> get tutor;
}

/// @nodoc
class _$ClassGroupCopyWithImpl<$Res> implements $ClassGroupCopyWith<$Res> {
  _$ClassGroupCopyWithImpl(this._self, this._then);

  final ClassGroup _self;
  final $Res Function(ClassGroup) _then;

  /// Create a copy of ClassGroup
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? markazId = null,
    Object? courseId = null,
    Object? tutorId = null,
    Object? name = null,
    Object? capacity = freezed,
    Object? active = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? course = null,
    Object? tutor = null,
    Object? studentCount = null,
  }) {
    return _then(
      ClassGroup(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        markazId: null == markazId
            ? _self.markazId
            : markazId // ignore: cast_nullable_to_non_nullable
                  as String,
        courseId: null == courseId
            ? _self.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as String,
        tutorId: null == tutorId
            ? _self.tutorId
            : tutorId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        capacity: freezed == capacity
            ? _self.capacity
            : capacity // ignore: cast_nullable_to_non_nullable
                  as int?,
        active: null == active
            ? _self.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _self.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        course: null == course
            ? _self.course
            : course // ignore: cast_nullable_to_non_nullable
                  as CourseSummary,
        tutor: null == tutor
            ? _self.tutor
            : tutor // ignore: cast_nullable_to_non_nullable
                  as UserSummary,
        studentCount: null == studentCount
            ? _self.studentCount
            : studentCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }

  /// Create a copy of ClassGroup
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CourseSummaryCopyWith<$Res> get course {
    return $CourseSummaryCopyWith<$Res>(_self.course, (value) {
      return _then(_self.copyWith(course: value));
    });
  }

  /// Create a copy of ClassGroup
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserSummaryCopyWith<$Res> get tutor {
    return $UserSummaryCopyWith<$Res>(_self.tutor, (value) {
      return _then(_self.copyWith(tutor: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ClassGroup].
extension ClassGroupPatterns on ClassGroup {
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

/// @nodoc
mixin _$ClassGroupCreate {
  /// Create a copy of ClassGroupCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClassGroupCreateCopyWith<ClassGroupCreate> get copyWith =>
      _$ClassGroupCreateCopyWithImpl<ClassGroupCreate>(
        this as ClassGroupCreate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ClassGroupCreate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClassGroupCreate &&
            (identical(other.courseId, _this.courseId) ||
                other.courseId == _this.courseId) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.tutorId, _this.tutorId) ||
                other.tutorId == _this.tutorId) &&
            (identical(other.capacity, _this.capacity) ||
                other.capacity == _this.capacity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ClassGroupCreate;
    return Object.hash(
      runtimeType,
      _this.courseId,
      _this.name,
      _this.tutorId,
      _this.capacity,
    );
  }

  @override
  String toString() {
    final _this = this as ClassGroupCreate;
    return 'ClassGroupCreate(courseId: ${_this.courseId}, name: ${_this.name}, tutorId: ${_this.tutorId}, capacity: ${_this.capacity})';
  }
}

/// @nodoc
abstract mixin class $ClassGroupCreateCopyWith<$Res> {
  factory $ClassGroupCreateCopyWith(
    ClassGroupCreate value,
    $Res Function(ClassGroupCreate) _then,
  ) = _$ClassGroupCreateCopyWithImpl;
  @useResult
  $Res call({
    String courseId,
    String name,
    String tutorId,
    @JsonKey(includeIfNull: false) int? capacity,
  });
}

/// @nodoc
class _$ClassGroupCreateCopyWithImpl<$Res>
    implements $ClassGroupCreateCopyWith<$Res> {
  _$ClassGroupCreateCopyWithImpl(this._self, this._then);

  final ClassGroupCreate _self;
  final $Res Function(ClassGroupCreate) _then;

  /// Create a copy of ClassGroupCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? courseId = null,
    Object? name = null,
    Object? tutorId = null,
    Object? capacity = freezed,
  }) {
    return _then(
      ClassGroupCreate(
        courseId: null == courseId
            ? _self.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        tutorId: null == tutorId
            ? _self.tutorId
            : tutorId // ignore: cast_nullable_to_non_nullable
                  as String,
        capacity: freezed == capacity
            ? _self.capacity
            : capacity // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ClassGroupCreate].
extension ClassGroupCreatePatterns on ClassGroupCreate {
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

/// @nodoc
mixin _$ClassGroupDetail {
  /// Create a copy of ClassGroupDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClassGroupDetailCopyWith<ClassGroupDetail> get copyWith =>
      _$ClassGroupDetailCopyWithImpl<ClassGroupDetail>(
        this as ClassGroupDetail,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ClassGroupDetail;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClassGroupDetail &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.markazId, _this.markazId) ||
                other.markazId == _this.markazId) &&
            (identical(other.courseId, _this.courseId) ||
                other.courseId == _this.courseId) &&
            (identical(other.tutorId, _this.tutorId) ||
                other.tutorId == _this.tutorId) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.capacity, _this.capacity) ||
                other.capacity == _this.capacity) &&
            (identical(other.active, _this.active) ||
                other.active == _this.active) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) ||
                other.updatedAt == _this.updatedAt) &&
            (identical(other.course, _this.course) ||
                other.course == _this.course) &&
            (identical(other.tutor, _this.tutor) ||
                other.tutor == _this.tutor) &&
            (identical(other.studentCount, _this.studentCount) ||
                other.studentCount == _this.studentCount) &&
            const DeepCollectionEquality().equals(
              other.scheduleRules,
              _this.scheduleRules,
            ) &&
            const DeepCollectionEquality().equals(
              other.enrollments,
              _this.enrollments,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ClassGroupDetail;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.markazId,
      _this.courseId,
      _this.tutorId,
      _this.name,
      _this.capacity,
      _this.active,
      _this.createdAt,
      _this.updatedAt,
      _this.course,
      _this.tutor,
      _this.studentCount,
      const DeepCollectionEquality().hash(_this.scheduleRules),
      const DeepCollectionEquality().hash(_this.enrollments),
    );
  }

  @override
  String toString() {
    final _this = this as ClassGroupDetail;
    return 'ClassGroupDetail(id: ${_this.id}, markazId: ${_this.markazId}, courseId: ${_this.courseId}, tutorId: ${_this.tutorId}, name: ${_this.name}, capacity: ${_this.capacity}, active: ${_this.active}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, course: ${_this.course}, tutor: ${_this.tutor}, studentCount: ${_this.studentCount}, scheduleRules: ${_this.scheduleRules}, enrollments: ${_this.enrollments})';
  }
}

/// @nodoc
abstract mixin class $ClassGroupDetailCopyWith<$Res> {
  factory $ClassGroupDetailCopyWith(
    ClassGroupDetail value,
    $Res Function(ClassGroupDetail) _then,
  ) = _$ClassGroupDetailCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String markazId,
    String courseId,
    String tutorId,
    String name,
    int? capacity,
    bool active,
    DateTime createdAt,
    DateTime updatedAt,
    CourseSummary course,
    UserSummary tutor,
    int studentCount,
    List<ScheduleRule> scheduleRules,
    List<Enrollment> enrollments,
  });

  $CourseSummaryCopyWith<$Res> get course;
  $UserSummaryCopyWith<$Res> get tutor;
}

/// @nodoc
class _$ClassGroupDetailCopyWithImpl<$Res>
    implements $ClassGroupDetailCopyWith<$Res> {
  _$ClassGroupDetailCopyWithImpl(this._self, this._then);

  final ClassGroupDetail _self;
  final $Res Function(ClassGroupDetail) _then;

  /// Create a copy of ClassGroupDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? markazId = null,
    Object? courseId = null,
    Object? tutorId = null,
    Object? name = null,
    Object? capacity = freezed,
    Object? active = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? course = null,
    Object? tutor = null,
    Object? studentCount = null,
    Object? scheduleRules = null,
    Object? enrollments = null,
  }) {
    return _then(
      ClassGroupDetail(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        markazId: null == markazId
            ? _self.markazId
            : markazId // ignore: cast_nullable_to_non_nullable
                  as String,
        courseId: null == courseId
            ? _self.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as String,
        tutorId: null == tutorId
            ? _self.tutorId
            : tutorId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        capacity: freezed == capacity
            ? _self.capacity
            : capacity // ignore: cast_nullable_to_non_nullable
                  as int?,
        active: null == active
            ? _self.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _self.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        course: null == course
            ? _self.course
            : course // ignore: cast_nullable_to_non_nullable
                  as CourseSummary,
        tutor: null == tutor
            ? _self.tutor
            : tutor // ignore: cast_nullable_to_non_nullable
                  as UserSummary,
        studentCount: null == studentCount
            ? _self.studentCount
            : studentCount // ignore: cast_nullable_to_non_nullable
                  as int,
        scheduleRules: null == scheduleRules
            ? _self.scheduleRules
            : scheduleRules // ignore: cast_nullable_to_non_nullable
                  as List<ScheduleRule>,
        enrollments: null == enrollments
            ? _self.enrollments
            : enrollments // ignore: cast_nullable_to_non_nullable
                  as List<Enrollment>,
      ),
    );
  }

  /// Create a copy of ClassGroupDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CourseSummaryCopyWith<$Res> get course {
    return $CourseSummaryCopyWith<$Res>(_self.course, (value) {
      return _then(_self.copyWith(course: value));
    });
  }

  /// Create a copy of ClassGroupDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserSummaryCopyWith<$Res> get tutor {
    return $UserSummaryCopyWith<$Res>(_self.tutor, (value) {
      return _then(_self.copyWith(tutor: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ClassGroupDetail].
extension ClassGroupDetailPatterns on ClassGroupDetail {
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

/// @nodoc
mixin _$ClassGroupPage {
  /// Create a copy of ClassGroupPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClassGroupPageCopyWith<ClassGroupPage> get copyWith =>
      _$ClassGroupPageCopyWithImpl<ClassGroupPage>(
        this as ClassGroupPage,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ClassGroupPage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClassGroupPage &&
            const DeepCollectionEquality().equals(other.items, _this.items) &&
            (identical(other.nextCursor, _this.nextCursor) ||
                other.nextCursor == _this.nextCursor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ClassGroupPage;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.items),
      _this.nextCursor,
    );
  }

  @override
  String toString() {
    final _this = this as ClassGroupPage;
    return 'ClassGroupPage(items: ${_this.items}, nextCursor: ${_this.nextCursor})';
  }
}

/// @nodoc
abstract mixin class $ClassGroupPageCopyWith<$Res> {
  factory $ClassGroupPageCopyWith(
    ClassGroupPage value,
    $Res Function(ClassGroupPage) _then,
  ) = _$ClassGroupPageCopyWithImpl;
  @useResult
  $Res call({List<ClassGroup> items, String? nextCursor});
}

/// @nodoc
class _$ClassGroupPageCopyWithImpl<$Res>
    implements $ClassGroupPageCopyWith<$Res> {
  _$ClassGroupPageCopyWithImpl(this._self, this._then);

  final ClassGroupPage _self;
  final $Res Function(ClassGroupPage) _then;

  /// Create a copy of ClassGroupPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null, Object? nextCursor = freezed}) {
    return _then(
      ClassGroupPage(
        items: null == items
            ? _self.items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<ClassGroup>,
        nextCursor: freezed == nextCursor
            ? _self.nextCursor
            : nextCursor // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ClassGroupPage].
extension ClassGroupPagePatterns on ClassGroupPage {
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

/// @nodoc
mixin _$ClassGroupSummary {
  /// Create a copy of ClassGroupSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClassGroupSummaryCopyWith<ClassGroupSummary> get copyWith =>
      _$ClassGroupSummaryCopyWithImpl<ClassGroupSummary>(
        this as ClassGroupSummary,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ClassGroupSummary;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClassGroupSummary &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.courseId, _this.courseId) ||
                other.courseId == _this.courseId) &&
            (identical(other.course, _this.course) ||
                other.course == _this.course) &&
            (identical(other.studentCount, _this.studentCount) ||
                other.studentCount == _this.studentCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ClassGroupSummary;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.name,
      _this.courseId,
      _this.course,
      _this.studentCount,
    );
  }

  @override
  String toString() {
    final _this = this as ClassGroupSummary;
    return 'ClassGroupSummary(id: ${_this.id}, name: ${_this.name}, courseId: ${_this.courseId}, course: ${_this.course}, studentCount: ${_this.studentCount})';
  }
}

/// @nodoc
abstract mixin class $ClassGroupSummaryCopyWith<$Res> {
  factory $ClassGroupSummaryCopyWith(
    ClassGroupSummary value,
    $Res Function(ClassGroupSummary) _then,
  ) = _$ClassGroupSummaryCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    String courseId,
    CourseSummary course,
    int studentCount,
  });

  $CourseSummaryCopyWith<$Res> get course;
}

/// @nodoc
class _$ClassGroupSummaryCopyWithImpl<$Res>
    implements $ClassGroupSummaryCopyWith<$Res> {
  _$ClassGroupSummaryCopyWithImpl(this._self, this._then);

  final ClassGroupSummary _self;
  final $Res Function(ClassGroupSummary) _then;

  /// Create a copy of ClassGroupSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? courseId = null,
    Object? course = null,
    Object? studentCount = null,
  }) {
    return _then(
      ClassGroupSummary(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        courseId: null == courseId
            ? _self.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as String,
        course: null == course
            ? _self.course
            : course // ignore: cast_nullable_to_non_nullable
                  as CourseSummary,
        studentCount: null == studentCount
            ? _self.studentCount
            : studentCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }

  /// Create a copy of ClassGroupSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CourseSummaryCopyWith<$Res> get course {
    return $CourseSummaryCopyWith<$Res>(_self.course, (value) {
      return _then(_self.copyWith(course: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ClassGroupSummary].
extension ClassGroupSummaryPatterns on ClassGroupSummary {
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

/// @nodoc
mixin _$ClassGroupUpdate {
  /// Create a copy of ClassGroupUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClassGroupUpdateCopyWith<ClassGroupUpdate> get copyWith =>
      _$ClassGroupUpdateCopyWithImpl<ClassGroupUpdate>(
        this as ClassGroupUpdate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ClassGroupUpdate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClassGroupUpdate &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.tutorId, _this.tutorId) ||
                other.tutorId == _this.tutorId) &&
            (identical(other.capacity, _this.capacity) ||
                other.capacity == _this.capacity) &&
            (identical(other.active, _this.active) ||
                other.active == _this.active));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ClassGroupUpdate;
    return Object.hash(
      runtimeType,
      _this.name,
      _this.tutorId,
      _this.capacity,
      _this.active,
    );
  }

  @override
  String toString() {
    final _this = this as ClassGroupUpdate;
    return 'ClassGroupUpdate(name: ${_this.name}, tutorId: ${_this.tutorId}, capacity: ${_this.capacity}, active: ${_this.active})';
  }
}

/// @nodoc
abstract mixin class $ClassGroupUpdateCopyWith<$Res> {
  factory $ClassGroupUpdateCopyWith(
    ClassGroupUpdate value,
    $Res Function(ClassGroupUpdate) _then,
  ) = _$ClassGroupUpdateCopyWithImpl;
  @useResult
  $Res call({
    @JsonKey(includeIfNull: false) String? name,
    @JsonKey(includeIfNull: false) String? tutorId,
    @JsonKey(includeIfNull: false) int? capacity,
    @JsonKey(includeIfNull: false) bool? active,
  });
}

/// @nodoc
class _$ClassGroupUpdateCopyWithImpl<$Res>
    implements $ClassGroupUpdateCopyWith<$Res> {
  _$ClassGroupUpdateCopyWithImpl(this._self, this._then);

  final ClassGroupUpdate _self;
  final $Res Function(ClassGroupUpdate) _then;

  /// Create a copy of ClassGroupUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? tutorId = freezed,
    Object? capacity = freezed,
    Object? active = freezed,
  }) {
    return _then(
      ClassGroupUpdate(
        name: freezed == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        tutorId: freezed == tutorId
            ? _self.tutorId
            : tutorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        capacity: freezed == capacity
            ? _self.capacity
            : capacity // ignore: cast_nullable_to_non_nullable
                  as int?,
        active: freezed == active
            ? _self.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ClassGroupUpdate].
extension ClassGroupUpdatePatterns on ClassGroupUpdate {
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

/// @nodoc
mixin _$ClassSession {
  /// Create a copy of ClassSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClassSessionCopyWith<ClassSession> get copyWith =>
      _$ClassSessionCopyWithImpl<ClassSession>(
        this as ClassSession,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ClassSession;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClassSession &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.markazId, _this.markazId) ||
                other.markazId == _this.markazId) &&
            (identical(other.classGroupId, _this.classGroupId) ||
                other.classGroupId == _this.classGroupId) &&
            (identical(other.tutorId, _this.tutorId) ||
                other.tutorId == _this.tutorId) &&
            (identical(other.scheduleRuleId, _this.scheduleRuleId) ||
                other.scheduleRuleId == _this.scheduleRuleId) &&
            (identical(other.lessonId, _this.lessonId) ||
                other.lessonId == _this.lessonId) &&
            (identical(other.topic, _this.topic) ||
                other.topic == _this.topic) &&
            (identical(other.startsAt, _this.startsAt) ||
                other.startsAt == _this.startsAt) &&
            (identical(other.endsAt, _this.endsAt) ||
                other.endsAt == _this.endsAt) &&
            (identical(other.mode, _this.mode) || other.mode == _this.mode) &&
            (identical(other.status, _this.status) ||
                other.status == _this.status) &&
            (identical(other.meetingUrl, _this.meetingUrl) ||
                other.meetingUrl == _this.meetingUrl) &&
            (identical(other.location, _this.location) ||
                other.location == _this.location) &&
            (identical(other.startedAt, _this.startedAt) ||
                other.startedAt == _this.startedAt) &&
            (identical(other.endedAt, _this.endedAt) ||
                other.endedAt == _this.endedAt) &&
            (identical(other.cancelReason, _this.cancelReason) ||
                other.cancelReason == _this.cancelReason) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) ||
                other.updatedAt == _this.updatedAt) &&
            (identical(other.classGroup, _this.classGroup) ||
                other.classGroup == _this.classGroup) &&
            (identical(other.lesson, _this.lesson) ||
                other.lesson == _this.lesson));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ClassSession;
    return Object.hashAll([
      runtimeType,
      _this.id,
      _this.markazId,
      _this.classGroupId,
      _this.tutorId,
      _this.scheduleRuleId,
      _this.lessonId,
      _this.topic,
      _this.startsAt,
      _this.endsAt,
      _this.mode,
      _this.status,
      _this.meetingUrl,
      _this.location,
      _this.startedAt,
      _this.endedAt,
      _this.cancelReason,
      _this.createdAt,
      _this.updatedAt,
      _this.classGroup,
      _this.lesson,
    ]);
  }

  @override
  String toString() {
    final _this = this as ClassSession;
    return 'ClassSession(id: ${_this.id}, markazId: ${_this.markazId}, classGroupId: ${_this.classGroupId}, tutorId: ${_this.tutorId}, scheduleRuleId: ${_this.scheduleRuleId}, lessonId: ${_this.lessonId}, topic: ${_this.topic}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, mode: ${_this.mode}, status: ${_this.status}, meetingUrl: ${_this.meetingUrl}, location: ${_this.location}, startedAt: ${_this.startedAt}, endedAt: ${_this.endedAt}, cancelReason: ${_this.cancelReason}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, classGroup: ${_this.classGroup}, lesson: ${_this.lesson})';
  }
}

/// @nodoc
abstract mixin class $ClassSessionCopyWith<$Res> {
  factory $ClassSessionCopyWith(
    ClassSession value,
    $Res Function(ClassSession) _then,
  ) = _$ClassSessionCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String markazId,
    String classGroupId,
    String tutorId,
    String? scheduleRuleId,
    String? lessonId,
    String? topic,
    DateTime startsAt,
    DateTime endsAt,
    ClassMode mode,
    ClassStatus status,
    String? meetingUrl,
    String? location,
    DateTime? startedAt,
    DateTime? endedAt,
    String? cancelReason,
    DateTime createdAt,
    DateTime updatedAt,
    ClassGroupSummary classGroup,
    LessonSummary? lesson,
  });

  $ClassGroupSummaryCopyWith<$Res> get classGroup;
  $LessonSummaryCopyWith<$Res>? get lesson;
}

/// @nodoc
class _$ClassSessionCopyWithImpl<$Res> implements $ClassSessionCopyWith<$Res> {
  _$ClassSessionCopyWithImpl(this._self, this._then);

  final ClassSession _self;
  final $Res Function(ClassSession) _then;

  /// Create a copy of ClassSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? markazId = null,
    Object? classGroupId = null,
    Object? tutorId = null,
    Object? scheduleRuleId = freezed,
    Object? lessonId = freezed,
    Object? topic = freezed,
    Object? startsAt = null,
    Object? endsAt = null,
    Object? mode = null,
    Object? status = null,
    Object? meetingUrl = freezed,
    Object? location = freezed,
    Object? startedAt = freezed,
    Object? endedAt = freezed,
    Object? cancelReason = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? classGroup = null,
    Object? lesson = freezed,
  }) {
    return _then(
      ClassSession(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        markazId: null == markazId
            ? _self.markazId
            : markazId // ignore: cast_nullable_to_non_nullable
                  as String,
        classGroupId: null == classGroupId
            ? _self.classGroupId
            : classGroupId // ignore: cast_nullable_to_non_nullable
                  as String,
        tutorId: null == tutorId
            ? _self.tutorId
            : tutorId // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduleRuleId: freezed == scheduleRuleId
            ? _self.scheduleRuleId
            : scheduleRuleId // ignore: cast_nullable_to_non_nullable
                  as String?,
        lessonId: freezed == lessonId
            ? _self.lessonId
            : lessonId // ignore: cast_nullable_to_non_nullable
                  as String?,
        topic: freezed == topic
            ? _self.topic
            : topic // ignore: cast_nullable_to_non_nullable
                  as String?,
        startsAt: null == startsAt
            ? _self.startsAt
            : startsAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        endsAt: null == endsAt
            ? _self.endsAt
            : endsAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        mode: null == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as ClassMode,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ClassStatus,
        meetingUrl: freezed == meetingUrl
            ? _self.meetingUrl
            : meetingUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _self.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        startedAt: freezed == startedAt
            ? _self.startedAt
            : startedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endedAt: freezed == endedAt
            ? _self.endedAt
            : endedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        cancelReason: freezed == cancelReason
            ? _self.cancelReason
            : cancelReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _self.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        classGroup: null == classGroup
            ? _self.classGroup
            : classGroup // ignore: cast_nullable_to_non_nullable
                  as ClassGroupSummary,
        lesson: freezed == lesson
            ? _self.lesson
            : lesson // ignore: cast_nullable_to_non_nullable
                  as LessonSummary?,
      ),
    );
  }

  /// Create a copy of ClassSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ClassGroupSummaryCopyWith<$Res> get classGroup {
    return $ClassGroupSummaryCopyWith<$Res>(_self.classGroup, (value) {
      return _then(_self.copyWith(classGroup: value));
    });
  }

  /// Create a copy of ClassSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LessonSummaryCopyWith<$Res>? get lesson {
    if (_self.lesson == null) {
      return null;
    }

    return $LessonSummaryCopyWith<$Res>(_self.lesson!, (value) {
      return _then(_self.copyWith(lesson: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ClassSession].
extension ClassSessionPatterns on ClassSession {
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

/// @nodoc
mixin _$ClassSessionDetail {
  /// Create a copy of ClassSessionDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClassSessionDetailCopyWith<ClassSessionDetail> get copyWith =>
      _$ClassSessionDetailCopyWithImpl<ClassSessionDetail>(
        this as ClassSessionDetail,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ClassSessionDetail;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClassSessionDetail &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.markazId, _this.markazId) ||
                other.markazId == _this.markazId) &&
            (identical(other.classGroupId, _this.classGroupId) ||
                other.classGroupId == _this.classGroupId) &&
            (identical(other.tutorId, _this.tutorId) ||
                other.tutorId == _this.tutorId) &&
            (identical(other.scheduleRuleId, _this.scheduleRuleId) ||
                other.scheduleRuleId == _this.scheduleRuleId) &&
            (identical(other.lessonId, _this.lessonId) ||
                other.lessonId == _this.lessonId) &&
            (identical(other.topic, _this.topic) ||
                other.topic == _this.topic) &&
            (identical(other.startsAt, _this.startsAt) ||
                other.startsAt == _this.startsAt) &&
            (identical(other.endsAt, _this.endsAt) ||
                other.endsAt == _this.endsAt) &&
            (identical(other.mode, _this.mode) || other.mode == _this.mode) &&
            (identical(other.status, _this.status) ||
                other.status == _this.status) &&
            (identical(other.meetingUrl, _this.meetingUrl) ||
                other.meetingUrl == _this.meetingUrl) &&
            (identical(other.location, _this.location) ||
                other.location == _this.location) &&
            (identical(other.startedAt, _this.startedAt) ||
                other.startedAt == _this.startedAt) &&
            (identical(other.endedAt, _this.endedAt) ||
                other.endedAt == _this.endedAt) &&
            (identical(other.cancelReason, _this.cancelReason) ||
                other.cancelReason == _this.cancelReason) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) ||
                other.updatedAt == _this.updatedAt) &&
            (identical(other.classGroup, _this.classGroup) ||
                other.classGroup == _this.classGroup) &&
            (identical(other.tutor, _this.tutor) ||
                other.tutor == _this.tutor) &&
            (identical(other.lesson, _this.lesson) ||
                other.lesson == _this.lesson) &&
            (identical(other.canManage, _this.canManage) ||
                other.canManage == _this.canManage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ClassSessionDetail;
    return Object.hashAll([
      runtimeType,
      _this.id,
      _this.markazId,
      _this.classGroupId,
      _this.tutorId,
      _this.scheduleRuleId,
      _this.lessonId,
      _this.topic,
      _this.startsAt,
      _this.endsAt,
      _this.mode,
      _this.status,
      _this.meetingUrl,
      _this.location,
      _this.startedAt,
      _this.endedAt,
      _this.cancelReason,
      _this.createdAt,
      _this.updatedAt,
      _this.classGroup,
      _this.tutor,
      _this.lesson,
      _this.canManage,
    ]);
  }

  @override
  String toString() {
    final _this = this as ClassSessionDetail;
    return 'ClassSessionDetail(id: ${_this.id}, markazId: ${_this.markazId}, classGroupId: ${_this.classGroupId}, tutorId: ${_this.tutorId}, scheduleRuleId: ${_this.scheduleRuleId}, lessonId: ${_this.lessonId}, topic: ${_this.topic}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, mode: ${_this.mode}, status: ${_this.status}, meetingUrl: ${_this.meetingUrl}, location: ${_this.location}, startedAt: ${_this.startedAt}, endedAt: ${_this.endedAt}, cancelReason: ${_this.cancelReason}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, classGroup: ${_this.classGroup}, tutor: ${_this.tutor}, lesson: ${_this.lesson}, canManage: ${_this.canManage})';
  }
}

/// @nodoc
abstract mixin class $ClassSessionDetailCopyWith<$Res> {
  factory $ClassSessionDetailCopyWith(
    ClassSessionDetail value,
    $Res Function(ClassSessionDetail) _then,
  ) = _$ClassSessionDetailCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String markazId,
    String classGroupId,
    String tutorId,
    String? scheduleRuleId,
    String? lessonId,
    String? topic,
    DateTime startsAt,
    DateTime endsAt,
    ClassMode mode,
    ClassStatus status,
    String? meetingUrl,
    String? location,
    DateTime? startedAt,
    DateTime? endedAt,
    String? cancelReason,
    DateTime createdAt,
    DateTime updatedAt,
    ClassGroupDetail classGroup,
    UserSummary tutor,
    LessonDetail? lesson,
    bool canManage,
  });

  $ClassGroupDetailCopyWith<$Res> get classGroup;
  $UserSummaryCopyWith<$Res> get tutor;
  $LessonDetailCopyWith<$Res>? get lesson;
}

/// @nodoc
class _$ClassSessionDetailCopyWithImpl<$Res>
    implements $ClassSessionDetailCopyWith<$Res> {
  _$ClassSessionDetailCopyWithImpl(this._self, this._then);

  final ClassSessionDetail _self;
  final $Res Function(ClassSessionDetail) _then;

  /// Create a copy of ClassSessionDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? markazId = null,
    Object? classGroupId = null,
    Object? tutorId = null,
    Object? scheduleRuleId = freezed,
    Object? lessonId = freezed,
    Object? topic = freezed,
    Object? startsAt = null,
    Object? endsAt = null,
    Object? mode = null,
    Object? status = null,
    Object? meetingUrl = freezed,
    Object? location = freezed,
    Object? startedAt = freezed,
    Object? endedAt = freezed,
    Object? cancelReason = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? classGroup = null,
    Object? tutor = null,
    Object? lesson = freezed,
    Object? canManage = null,
  }) {
    return _then(
      ClassSessionDetail(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        markazId: null == markazId
            ? _self.markazId
            : markazId // ignore: cast_nullable_to_non_nullable
                  as String,
        classGroupId: null == classGroupId
            ? _self.classGroupId
            : classGroupId // ignore: cast_nullable_to_non_nullable
                  as String,
        tutorId: null == tutorId
            ? _self.tutorId
            : tutorId // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduleRuleId: freezed == scheduleRuleId
            ? _self.scheduleRuleId
            : scheduleRuleId // ignore: cast_nullable_to_non_nullable
                  as String?,
        lessonId: freezed == lessonId
            ? _self.lessonId
            : lessonId // ignore: cast_nullable_to_non_nullable
                  as String?,
        topic: freezed == topic
            ? _self.topic
            : topic // ignore: cast_nullable_to_non_nullable
                  as String?,
        startsAt: null == startsAt
            ? _self.startsAt
            : startsAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        endsAt: null == endsAt
            ? _self.endsAt
            : endsAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        mode: null == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as ClassMode,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ClassStatus,
        meetingUrl: freezed == meetingUrl
            ? _self.meetingUrl
            : meetingUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _self.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        startedAt: freezed == startedAt
            ? _self.startedAt
            : startedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endedAt: freezed == endedAt
            ? _self.endedAt
            : endedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        cancelReason: freezed == cancelReason
            ? _self.cancelReason
            : cancelReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _self.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        classGroup: null == classGroup
            ? _self.classGroup
            : classGroup // ignore: cast_nullable_to_non_nullable
                  as ClassGroupDetail,
        tutor: null == tutor
            ? _self.tutor
            : tutor // ignore: cast_nullable_to_non_nullable
                  as UserSummary,
        lesson: freezed == lesson
            ? _self.lesson
            : lesson // ignore: cast_nullable_to_non_nullable
                  as LessonDetail?,
        canManage: null == canManage
            ? _self.canManage
            : canManage // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }

  /// Create a copy of ClassSessionDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ClassGroupDetailCopyWith<$Res> get classGroup {
    return $ClassGroupDetailCopyWith<$Res>(_self.classGroup, (value) {
      return _then(_self.copyWith(classGroup: value));
    });
  }

  /// Create a copy of ClassSessionDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserSummaryCopyWith<$Res> get tutor {
    return $UserSummaryCopyWith<$Res>(_self.tutor, (value) {
      return _then(_self.copyWith(tutor: value));
    });
  }

  /// Create a copy of ClassSessionDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LessonDetailCopyWith<$Res>? get lesson {
    if (_self.lesson == null) {
      return null;
    }

    return $LessonDetailCopyWith<$Res>(_self.lesson!, (value) {
      return _then(_self.copyWith(lesson: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ClassSessionDetail].
extension ClassSessionDetailPatterns on ClassSessionDetail {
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

/// @nodoc
mixin _$ClassSessionPage {
  /// Create a copy of ClassSessionPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClassSessionPageCopyWith<ClassSessionPage> get copyWith =>
      _$ClassSessionPageCopyWithImpl<ClassSessionPage>(
        this as ClassSessionPage,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ClassSessionPage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClassSessionPage &&
            const DeepCollectionEquality().equals(other.items, _this.items) &&
            (identical(other.nextCursor, _this.nextCursor) ||
                other.nextCursor == _this.nextCursor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ClassSessionPage;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.items),
      _this.nextCursor,
    );
  }

  @override
  String toString() {
    final _this = this as ClassSessionPage;
    return 'ClassSessionPage(items: ${_this.items}, nextCursor: ${_this.nextCursor})';
  }
}

/// @nodoc
abstract mixin class $ClassSessionPageCopyWith<$Res> {
  factory $ClassSessionPageCopyWith(
    ClassSessionPage value,
    $Res Function(ClassSessionPage) _then,
  ) = _$ClassSessionPageCopyWithImpl;
  @useResult
  $Res call({List<ClassSession> items, String? nextCursor});
}

/// @nodoc
class _$ClassSessionPageCopyWithImpl<$Res>
    implements $ClassSessionPageCopyWith<$Res> {
  _$ClassSessionPageCopyWithImpl(this._self, this._then);

  final ClassSessionPage _self;
  final $Res Function(ClassSessionPage) _then;

  /// Create a copy of ClassSessionPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null, Object? nextCursor = freezed}) {
    return _then(
      ClassSessionPage(
        items: null == items
            ? _self.items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<ClassSession>,
        nextCursor: freezed == nextCursor
            ? _self.nextCursor
            : nextCursor // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ClassSessionPage].
extension ClassSessionPagePatterns on ClassSessionPage {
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

/// @nodoc
mixin _$Conversation {
  /// Create a copy of Conversation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ConversationCopyWith<Conversation> get copyWith =>
      _$ConversationCopyWithImpl<Conversation>(
        this as Conversation,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as Conversation;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Conversation &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.markazId, _this.markazId) ||
                other.markazId == _this.markazId) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.classGroupId, _this.classGroupId) ||
                other.classGroupId == _this.classGroupId) &&
            (identical(other.lastMessageAt, _this.lastMessageAt) ||
                other.lastMessageAt == _this.lastMessageAt) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt) &&
            (identical(other.classGroup, _this.classGroup) ||
                other.classGroup == _this.classGroup) &&
            (identical(other.segment, _this.segment) ||
                other.segment == _this.segment) &&
            (identical(other.otherUser, _this.otherUser) ||
                other.otherUser == _this.otherUser) &&
            (identical(other.lastMessage, _this.lastMessage) ||
                other.lastMessage == _this.lastMessage) &&
            (identical(other.unreadCount, _this.unreadCount) ||
                other.unreadCount == _this.unreadCount) &&
            (identical(other.readUpTo, _this.readUpTo) ||
                other.readUpTo == _this.readUpTo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as Conversation;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.markazId,
      _this.type,
      _this.classGroupId,
      _this.lastMessageAt,
      _this.createdAt,
      _this.classGroup,
      _this.segment,
      _this.otherUser,
      _this.lastMessage,
      _this.unreadCount,
      _this.readUpTo,
    );
  }

  @override
  String toString() {
    final _this = this as Conversation;
    return 'Conversation(id: ${_this.id}, markazId: ${_this.markazId}, type: ${_this.type}, classGroupId: ${_this.classGroupId}, lastMessageAt: ${_this.lastMessageAt}, createdAt: ${_this.createdAt}, classGroup: ${_this.classGroup}, segment: ${_this.segment}, otherUser: ${_this.otherUser}, lastMessage: ${_this.lastMessage}, unreadCount: ${_this.unreadCount}, readUpTo: ${_this.readUpTo})';
  }
}

/// @nodoc
abstract mixin class $ConversationCopyWith<$Res> {
  factory $ConversationCopyWith(
    Conversation value,
    $Res Function(Conversation) _then,
  ) = _$ConversationCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String markazId,
    ConversationType type,
    String? classGroupId,
    DateTime? lastMessageAt,
    DateTime createdAt,
    ClassGroupSummary? classGroup,
    ConversationSegment segment,
    UserSummary? otherUser,
    Message? lastMessage,
    int unreadCount,
    DateTime? readUpTo,
  });

  $ClassGroupSummaryCopyWith<$Res>? get classGroup;
  $UserSummaryCopyWith<$Res>? get otherUser;
  $MessageCopyWith<$Res>? get lastMessage;
}

/// @nodoc
class _$ConversationCopyWithImpl<$Res> implements $ConversationCopyWith<$Res> {
  _$ConversationCopyWithImpl(this._self, this._then);

  final Conversation _self;
  final $Res Function(Conversation) _then;

  /// Create a copy of Conversation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? markazId = null,
    Object? type = null,
    Object? classGroupId = freezed,
    Object? lastMessageAt = freezed,
    Object? createdAt = null,
    Object? classGroup = freezed,
    Object? segment = null,
    Object? otherUser = freezed,
    Object? lastMessage = freezed,
    Object? unreadCount = null,
    Object? readUpTo = freezed,
  }) {
    return _then(
      Conversation(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        markazId: null == markazId
            ? _self.markazId
            : markazId // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as ConversationType,
        classGroupId: freezed == classGroupId
            ? _self.classGroupId
            : classGroupId // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastMessageAt: freezed == lastMessageAt
            ? _self.lastMessageAt
            : lastMessageAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        classGroup: freezed == classGroup
            ? _self.classGroup
            : classGroup // ignore: cast_nullable_to_non_nullable
                  as ClassGroupSummary?,
        segment: null == segment
            ? _self.segment
            : segment // ignore: cast_nullable_to_non_nullable
                  as ConversationSegment,
        otherUser: freezed == otherUser
            ? _self.otherUser
            : otherUser // ignore: cast_nullable_to_non_nullable
                  as UserSummary?,
        lastMessage: freezed == lastMessage
            ? _self.lastMessage
            : lastMessage // ignore: cast_nullable_to_non_nullable
                  as Message?,
        unreadCount: null == unreadCount
            ? _self.unreadCount
            : unreadCount // ignore: cast_nullable_to_non_nullable
                  as int,
        readUpTo: freezed == readUpTo
            ? _self.readUpTo
            : readUpTo // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }

  /// Create a copy of Conversation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ClassGroupSummaryCopyWith<$Res>? get classGroup {
    if (_self.classGroup == null) {
      return null;
    }

    return $ClassGroupSummaryCopyWith<$Res>(_self.classGroup!, (value) {
      return _then(_self.copyWith(classGroup: value));
    });
  }

  /// Create a copy of Conversation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserSummaryCopyWith<$Res>? get otherUser {
    if (_self.otherUser == null) {
      return null;
    }

    return $UserSummaryCopyWith<$Res>(_self.otherUser!, (value) {
      return _then(_self.copyWith(otherUser: value));
    });
  }

  /// Create a copy of Conversation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageCopyWith<$Res>? get lastMessage {
    if (_self.lastMessage == null) {
      return null;
    }

    return $MessageCopyWith<$Res>(_self.lastMessage!, (value) {
      return _then(_self.copyWith(lastMessage: value));
    });
  }
}

/// Adds pattern-matching-related methods to [Conversation].
extension ConversationPatterns on Conversation {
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

/// @nodoc
mixin _$ConversationCreate {
  /// Create a copy of ConversationCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ConversationCreateCopyWith<ConversationCreate> get copyWith =>
      _$ConversationCreateCopyWithImpl<ConversationCreate>(
        this as ConversationCreate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ConversationCreate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ConversationCreate &&
            (identical(other.userId, _this.userId) ||
                other.userId == _this.userId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ConversationCreate;
    return Object.hash(runtimeType, _this.userId);
  }

  @override
  String toString() {
    final _this = this as ConversationCreate;
    return 'ConversationCreate(userId: ${_this.userId})';
  }
}

/// @nodoc
abstract mixin class $ConversationCreateCopyWith<$Res> {
  factory $ConversationCreateCopyWith(
    ConversationCreate value,
    $Res Function(ConversationCreate) _then,
  ) = _$ConversationCreateCopyWithImpl;
  @useResult
  $Res call({String userId});
}

/// @nodoc
class _$ConversationCreateCopyWithImpl<$Res>
    implements $ConversationCreateCopyWith<$Res> {
  _$ConversationCreateCopyWithImpl(this._self, this._then);

  final ConversationCreate _self;
  final $Res Function(ConversationCreate) _then;

  /// Create a copy of ConversationCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userId = null}) {
    return _then(
      ConversationCreate(
        userId: null == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ConversationCreate].
extension ConversationCreatePatterns on ConversationCreate {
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

/// @nodoc
mixin _$ConversationPage {
  /// Create a copy of ConversationPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ConversationPageCopyWith<ConversationPage> get copyWith =>
      _$ConversationPageCopyWithImpl<ConversationPage>(
        this as ConversationPage,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ConversationPage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ConversationPage &&
            const DeepCollectionEquality().equals(other.items, _this.items) &&
            (identical(other.nextCursor, _this.nextCursor) ||
                other.nextCursor == _this.nextCursor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ConversationPage;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.items),
      _this.nextCursor,
    );
  }

  @override
  String toString() {
    final _this = this as ConversationPage;
    return 'ConversationPage(items: ${_this.items}, nextCursor: ${_this.nextCursor})';
  }
}

/// @nodoc
abstract mixin class $ConversationPageCopyWith<$Res> {
  factory $ConversationPageCopyWith(
    ConversationPage value,
    $Res Function(ConversationPage) _then,
  ) = _$ConversationPageCopyWithImpl;
  @useResult
  $Res call({List<Conversation> items, String? nextCursor});
}

/// @nodoc
class _$ConversationPageCopyWithImpl<$Res>
    implements $ConversationPageCopyWith<$Res> {
  _$ConversationPageCopyWithImpl(this._self, this._then);

  final ConversationPage _self;
  final $Res Function(ConversationPage) _then;

  /// Create a copy of ConversationPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null, Object? nextCursor = freezed}) {
    return _then(
      ConversationPage(
        items: null == items
            ? _self.items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<Conversation>,
        nextCursor: freezed == nextCursor
            ? _self.nextCursor
            : nextCursor // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ConversationPage].
extension ConversationPagePatterns on ConversationPage {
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

/// @nodoc
mixin _$Course {
  /// Create a copy of Course
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CourseCopyWith<Course> get copyWith =>
      _$CourseCopyWithImpl<Course>(this as Course, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as Course;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Course &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.markazId, _this.markazId) ||
                other.markazId == _this.markazId) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.category, _this.category) ||
                other.category == _this.category) &&
            (identical(other.level, _this.level) ||
                other.level == _this.level) &&
            (identical(other.description, _this.description) ||
                other.description == _this.description) &&
            (identical(other.coverUrl, _this.coverUrl) ||
                other.coverUrl == _this.coverUrl) &&
            (identical(other.capacity, _this.capacity) ||
                other.capacity == _this.capacity) &&
            (identical(other.active, _this.active) ||
                other.active == _this.active) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) ||
                other.updatedAt == _this.updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as Course;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.markazId,
      _this.title,
      _this.category,
      _this.level,
      _this.description,
      _this.coverUrl,
      _this.capacity,
      _this.active,
      _this.createdAt,
      _this.updatedAt,
    );
  }

  @override
  String toString() {
    final _this = this as Course;
    return 'Course(id: ${_this.id}, markazId: ${_this.markazId}, title: ${_this.title}, category: ${_this.category}, level: ${_this.level}, description: ${_this.description}, coverUrl: ${_this.coverUrl}, capacity: ${_this.capacity}, active: ${_this.active}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
  }
}

/// @nodoc
abstract mixin class $CourseCopyWith<$Res> {
  factory $CourseCopyWith(Course value, $Res Function(Course) _then) =
      _$CourseCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String markazId,
    String title,
    CourseCategory category,
    String? level,
    String? description,
    String? coverUrl,
    int? capacity,
    bool active,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class _$CourseCopyWithImpl<$Res> implements $CourseCopyWith<$Res> {
  _$CourseCopyWithImpl(this._self, this._then);

  final Course _self;
  final $Res Function(Course) _then;

  /// Create a copy of Course
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? markazId = null,
    Object? title = null,
    Object? category = null,
    Object? level = freezed,
    Object? description = freezed,
    Object? coverUrl = freezed,
    Object? capacity = freezed,
    Object? active = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      Course(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        markazId: null == markazId
            ? _self.markazId
            : markazId // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as CourseCategory,
        level: freezed == level
            ? _self.level
            : level // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        coverUrl: freezed == coverUrl
            ? _self.coverUrl
            : coverUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        capacity: freezed == capacity
            ? _self.capacity
            : capacity // ignore: cast_nullable_to_non_nullable
                  as int?,
        active: null == active
            ? _self.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _self.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [Course].
extension CoursePatterns on Course {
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

/// @nodoc
mixin _$CourseCreate {
  /// Create a copy of CourseCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CourseCreateCopyWith<CourseCreate> get copyWith =>
      _$CourseCreateCopyWithImpl<CourseCreate>(
        this as CourseCreate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as CourseCreate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CourseCreate &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.category, _this.category) ||
                other.category == _this.category) &&
            (identical(other.level, _this.level) ||
                other.level == _this.level) &&
            (identical(other.description, _this.description) ||
                other.description == _this.description) &&
            (identical(other.capacity, _this.capacity) ||
                other.capacity == _this.capacity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as CourseCreate;
    return Object.hash(
      runtimeType,
      _this.title,
      _this.category,
      _this.level,
      _this.description,
      _this.capacity,
    );
  }

  @override
  String toString() {
    final _this = this as CourseCreate;
    return 'CourseCreate(title: ${_this.title}, category: ${_this.category}, level: ${_this.level}, description: ${_this.description}, capacity: ${_this.capacity})';
  }
}

/// @nodoc
abstract mixin class $CourseCreateCopyWith<$Res> {
  factory $CourseCreateCopyWith(
    CourseCreate value,
    $Res Function(CourseCreate) _then,
  ) = _$CourseCreateCopyWithImpl;
  @useResult
  $Res call({
    String title,
    CourseCategory category,
    @JsonKey(includeIfNull: false) String? level,
    @JsonKey(includeIfNull: false) String? description,
    @JsonKey(includeIfNull: false) int? capacity,
  });
}

/// @nodoc
class _$CourseCreateCopyWithImpl<$Res> implements $CourseCreateCopyWith<$Res> {
  _$CourseCreateCopyWithImpl(this._self, this._then);

  final CourseCreate _self;
  final $Res Function(CourseCreate) _then;

  /// Create a copy of CourseCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? category = null,
    Object? level = freezed,
    Object? description = freezed,
    Object? capacity = freezed,
  }) {
    return _then(
      CourseCreate(
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as CourseCategory,
        level: freezed == level
            ? _self.level
            : level // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        capacity: freezed == capacity
            ? _self.capacity
            : capacity // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CourseCreate].
extension CourseCreatePatterns on CourseCreate {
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

/// @nodoc
mixin _$CourseDetail {
  /// Create a copy of CourseDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CourseDetailCopyWith<CourseDetail> get copyWith =>
      _$CourseDetailCopyWithImpl<CourseDetail>(
        this as CourseDetail,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as CourseDetail;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CourseDetail &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.markazId, _this.markazId) ||
                other.markazId == _this.markazId) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.category, _this.category) ||
                other.category == _this.category) &&
            (identical(other.level, _this.level) ||
                other.level == _this.level) &&
            (identical(other.description, _this.description) ||
                other.description == _this.description) &&
            (identical(other.coverUrl, _this.coverUrl) ||
                other.coverUrl == _this.coverUrl) &&
            (identical(other.capacity, _this.capacity) ||
                other.capacity == _this.capacity) &&
            (identical(other.active, _this.active) ||
                other.active == _this.active) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) ||
                other.updatedAt == _this.updatedAt) &&
            const DeepCollectionEquality().equals(
              other.lessons,
              _this.lessons,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as CourseDetail;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.markazId,
      _this.title,
      _this.category,
      _this.level,
      _this.description,
      _this.coverUrl,
      _this.capacity,
      _this.active,
      _this.createdAt,
      _this.updatedAt,
      const DeepCollectionEquality().hash(_this.lessons),
    );
  }

  @override
  String toString() {
    final _this = this as CourseDetail;
    return 'CourseDetail(id: ${_this.id}, markazId: ${_this.markazId}, title: ${_this.title}, category: ${_this.category}, level: ${_this.level}, description: ${_this.description}, coverUrl: ${_this.coverUrl}, capacity: ${_this.capacity}, active: ${_this.active}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, lessons: ${_this.lessons})';
  }
}

/// @nodoc
abstract mixin class $CourseDetailCopyWith<$Res> {
  factory $CourseDetailCopyWith(
    CourseDetail value,
    $Res Function(CourseDetail) _then,
  ) = _$CourseDetailCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String markazId,
    String title,
    CourseCategory category,
    String? level,
    String? description,
    String? coverUrl,
    int? capacity,
    bool active,
    DateTime createdAt,
    DateTime updatedAt,
    List<LessonDetail> lessons,
  });
}

/// @nodoc
class _$CourseDetailCopyWithImpl<$Res> implements $CourseDetailCopyWith<$Res> {
  _$CourseDetailCopyWithImpl(this._self, this._then);

  final CourseDetail _self;
  final $Res Function(CourseDetail) _then;

  /// Create a copy of CourseDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? markazId = null,
    Object? title = null,
    Object? category = null,
    Object? level = freezed,
    Object? description = freezed,
    Object? coverUrl = freezed,
    Object? capacity = freezed,
    Object? active = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? lessons = null,
  }) {
    return _then(
      CourseDetail(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        markazId: null == markazId
            ? _self.markazId
            : markazId // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as CourseCategory,
        level: freezed == level
            ? _self.level
            : level // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        coverUrl: freezed == coverUrl
            ? _self.coverUrl
            : coverUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        capacity: freezed == capacity
            ? _self.capacity
            : capacity // ignore: cast_nullable_to_non_nullable
                  as int?,
        active: null == active
            ? _self.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _self.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        lessons: null == lessons
            ? _self.lessons
            : lessons // ignore: cast_nullable_to_non_nullable
                  as List<LessonDetail>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CourseDetail].
extension CourseDetailPatterns on CourseDetail {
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

/// @nodoc
mixin _$CoursePage {
  /// Create a copy of CoursePage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CoursePageCopyWith<CoursePage> get copyWith =>
      _$CoursePageCopyWithImpl<CoursePage>(this as CoursePage, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as CoursePage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CoursePage &&
            const DeepCollectionEquality().equals(other.items, _this.items) &&
            (identical(other.nextCursor, _this.nextCursor) ||
                other.nextCursor == _this.nextCursor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as CoursePage;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.items),
      _this.nextCursor,
    );
  }

  @override
  String toString() {
    final _this = this as CoursePage;
    return 'CoursePage(items: ${_this.items}, nextCursor: ${_this.nextCursor})';
  }
}

/// @nodoc
abstract mixin class $CoursePageCopyWith<$Res> {
  factory $CoursePageCopyWith(
    CoursePage value,
    $Res Function(CoursePage) _then,
  ) = _$CoursePageCopyWithImpl;
  @useResult
  $Res call({List<Course> items, String? nextCursor});
}

/// @nodoc
class _$CoursePageCopyWithImpl<$Res> implements $CoursePageCopyWith<$Res> {
  _$CoursePageCopyWithImpl(this._self, this._then);

  final CoursePage _self;
  final $Res Function(CoursePage) _then;

  /// Create a copy of CoursePage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null, Object? nextCursor = freezed}) {
    return _then(
      CoursePage(
        items: null == items
            ? _self.items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<Course>,
        nextCursor: freezed == nextCursor
            ? _self.nextCursor
            : nextCursor // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CoursePage].
extension CoursePagePatterns on CoursePage {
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

/// @nodoc
mixin _$CourseSummary {
  /// Create a copy of CourseSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CourseSummaryCopyWith<CourseSummary> get copyWith =>
      _$CourseSummaryCopyWithImpl<CourseSummary>(
        this as CourseSummary,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as CourseSummary;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CourseSummary &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.category, _this.category) ||
                other.category == _this.category) &&
            (identical(other.level, _this.level) ||
                other.level == _this.level));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as CourseSummary;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.title,
      _this.category,
      _this.level,
    );
  }

  @override
  String toString() {
    final _this = this as CourseSummary;
    return 'CourseSummary(id: ${_this.id}, title: ${_this.title}, category: ${_this.category}, level: ${_this.level})';
  }
}

/// @nodoc
abstract mixin class $CourseSummaryCopyWith<$Res> {
  factory $CourseSummaryCopyWith(
    CourseSummary value,
    $Res Function(CourseSummary) _then,
  ) = _$CourseSummaryCopyWithImpl;
  @useResult
  $Res call({String id, String title, CourseCategory category, String? level});
}

/// @nodoc
class _$CourseSummaryCopyWithImpl<$Res>
    implements $CourseSummaryCopyWith<$Res> {
  _$CourseSummaryCopyWithImpl(this._self, this._then);

  final CourseSummary _self;
  final $Res Function(CourseSummary) _then;

  /// Create a copy of CourseSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? category = null,
    Object? level = freezed,
  }) {
    return _then(
      CourseSummary(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as CourseCategory,
        level: freezed == level
            ? _self.level
            : level // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CourseSummary].
extension CourseSummaryPatterns on CourseSummary {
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

/// @nodoc
mixin _$CourseUpdate {
  /// Create a copy of CourseUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CourseUpdateCopyWith<CourseUpdate> get copyWith =>
      _$CourseUpdateCopyWithImpl<CourseUpdate>(
        this as CourseUpdate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as CourseUpdate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CourseUpdate &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.category, _this.category) ||
                other.category == _this.category) &&
            (identical(other.level, _this.level) ||
                other.level == _this.level) &&
            (identical(other.description, _this.description) ||
                other.description == _this.description) &&
            (identical(other.capacity, _this.capacity) ||
                other.capacity == _this.capacity) &&
            (identical(other.active, _this.active) ||
                other.active == _this.active));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as CourseUpdate;
    return Object.hash(
      runtimeType,
      _this.title,
      _this.category,
      _this.level,
      _this.description,
      _this.capacity,
      _this.active,
    );
  }

  @override
  String toString() {
    final _this = this as CourseUpdate;
    return 'CourseUpdate(title: ${_this.title}, category: ${_this.category}, level: ${_this.level}, description: ${_this.description}, capacity: ${_this.capacity}, active: ${_this.active})';
  }
}

/// @nodoc
abstract mixin class $CourseUpdateCopyWith<$Res> {
  factory $CourseUpdateCopyWith(
    CourseUpdate value,
    $Res Function(CourseUpdate) _then,
  ) = _$CourseUpdateCopyWithImpl;
  @useResult
  $Res call({
    @JsonKey(includeIfNull: false) String? title,
    @JsonKey(includeIfNull: false) CourseCategory? category,
    @JsonKey(includeIfNull: false) String? level,
    @JsonKey(includeIfNull: false) String? description,
    @JsonKey(includeIfNull: false) int? capacity,
    @JsonKey(includeIfNull: false) bool? active,
  });
}

/// @nodoc
class _$CourseUpdateCopyWithImpl<$Res> implements $CourseUpdateCopyWith<$Res> {
  _$CourseUpdateCopyWithImpl(this._self, this._then);

  final CourseUpdate _self;
  final $Res Function(CourseUpdate) _then;

  /// Create a copy of CourseUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = freezed,
    Object? category = freezed,
    Object? level = freezed,
    Object? description = freezed,
    Object? capacity = freezed,
    Object? active = freezed,
  }) {
    return _then(
      CourseUpdate(
        title: freezed == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        category: freezed == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as CourseCategory?,
        level: freezed == level
            ? _self.level
            : level // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        capacity: freezed == capacity
            ? _self.capacity
            : capacity // ignore: cast_nullable_to_non_nullable
                  as int?,
        active: freezed == active
            ? _self.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CourseUpdate].
extension CourseUpdatePatterns on CourseUpdate {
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

/// @nodoc
mixin _$Enrollment {
  /// Create a copy of Enrollment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EnrollmentCopyWith<Enrollment> get copyWith =>
      _$EnrollmentCopyWithImpl<Enrollment>(this as Enrollment, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as Enrollment;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Enrollment &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.markazId, _this.markazId) ||
                other.markazId == _this.markazId) &&
            (identical(other.classGroupId, _this.classGroupId) ||
                other.classGroupId == _this.classGroupId) &&
            (identical(other.studentId, _this.studentId) ||
                other.studentId == _this.studentId) &&
            (identical(other.active, _this.active) ||
                other.active == _this.active) &&
            (identical(other.enrolledAt, _this.enrolledAt) ||
                other.enrolledAt == _this.enrolledAt) &&
            (identical(other.endedAt, _this.endedAt) ||
                other.endedAt == _this.endedAt) &&
            (identical(other.student, _this.student) ||
                other.student == _this.student));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as Enrollment;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.markazId,
      _this.classGroupId,
      _this.studentId,
      _this.active,
      _this.enrolledAt,
      _this.endedAt,
      _this.student,
    );
  }

  @override
  String toString() {
    final _this = this as Enrollment;
    return 'Enrollment(id: ${_this.id}, markazId: ${_this.markazId}, classGroupId: ${_this.classGroupId}, studentId: ${_this.studentId}, active: ${_this.active}, enrolledAt: ${_this.enrolledAt}, endedAt: ${_this.endedAt}, student: ${_this.student})';
  }
}

/// @nodoc
abstract mixin class $EnrollmentCopyWith<$Res> {
  factory $EnrollmentCopyWith(
    Enrollment value,
    $Res Function(Enrollment) _then,
  ) = _$EnrollmentCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String markazId,
    String classGroupId,
    String studentId,
    bool active,
    DateTime enrolledAt,
    DateTime? endedAt,
    UserSummary student,
  });

  $UserSummaryCopyWith<$Res> get student;
}

/// @nodoc
class _$EnrollmentCopyWithImpl<$Res> implements $EnrollmentCopyWith<$Res> {
  _$EnrollmentCopyWithImpl(this._self, this._then);

  final Enrollment _self;
  final $Res Function(Enrollment) _then;

  /// Create a copy of Enrollment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? markazId = null,
    Object? classGroupId = null,
    Object? studentId = null,
    Object? active = null,
    Object? enrolledAt = null,
    Object? endedAt = freezed,
    Object? student = null,
  }) {
    return _then(
      Enrollment(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        markazId: null == markazId
            ? _self.markazId
            : markazId // ignore: cast_nullable_to_non_nullable
                  as String,
        classGroupId: null == classGroupId
            ? _self.classGroupId
            : classGroupId // ignore: cast_nullable_to_non_nullable
                  as String,
        studentId: null == studentId
            ? _self.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as String,
        active: null == active
            ? _self.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool,
        enrolledAt: null == enrolledAt
            ? _self.enrolledAt
            : enrolledAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        endedAt: freezed == endedAt
            ? _self.endedAt
            : endedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        student: null == student
            ? _self.student
            : student // ignore: cast_nullable_to_non_nullable
                  as UserSummary,
      ),
    );
  }

  /// Create a copy of Enrollment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserSummaryCopyWith<$Res> get student {
    return $UserSummaryCopyWith<$Res>(_self.student, (value) {
      return _then(_self.copyWith(student: value));
    });
  }
}

/// Adds pattern-matching-related methods to [Enrollment].
extension EnrollmentPatterns on Enrollment {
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

/// @nodoc
mixin _$EnrollmentCreate {
  /// Create a copy of EnrollmentCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EnrollmentCreateCopyWith<EnrollmentCreate> get copyWith =>
      _$EnrollmentCreateCopyWithImpl<EnrollmentCreate>(
        this as EnrollmentCreate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as EnrollmentCreate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EnrollmentCreate &&
            const DeepCollectionEquality().equals(
              other.studentIds,
              _this.studentIds,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as EnrollmentCreate;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.studentIds),
    );
  }

  @override
  String toString() {
    final _this = this as EnrollmentCreate;
    return 'EnrollmentCreate(studentIds: ${_this.studentIds})';
  }
}

/// @nodoc
abstract mixin class $EnrollmentCreateCopyWith<$Res> {
  factory $EnrollmentCreateCopyWith(
    EnrollmentCreate value,
    $Res Function(EnrollmentCreate) _then,
  ) = _$EnrollmentCreateCopyWithImpl;
  @useResult
  $Res call({List<String> studentIds});
}

/// @nodoc
class _$EnrollmentCreateCopyWithImpl<$Res>
    implements $EnrollmentCreateCopyWith<$Res> {
  _$EnrollmentCreateCopyWithImpl(this._self, this._then);

  final EnrollmentCreate _self;
  final $Res Function(EnrollmentCreate) _then;

  /// Create a copy of EnrollmentCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? studentIds = null}) {
    return _then(
      EnrollmentCreate(
        studentIds: null == studentIds
            ? _self.studentIds
            : studentIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [EnrollmentCreate].
extension EnrollmentCreatePatterns on EnrollmentCreate {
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

/// @nodoc
mixin _$ErrorResponse {
  /// Create a copy of ErrorResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ErrorResponseCopyWith<ErrorResponse> get copyWith =>
      _$ErrorResponseCopyWithImpl<ErrorResponse>(
        this as ErrorResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ErrorResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ErrorResponse &&
            (identical(other.error, _this.error) ||
                other.error == _this.error));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ErrorResponse;
    return Object.hash(runtimeType, _this.error);
  }

  @override
  String toString() {
    final _this = this as ErrorResponse;
    return 'ErrorResponse(error: ${_this.error})';
  }
}

/// @nodoc
abstract mixin class $ErrorResponseCopyWith<$Res> {
  factory $ErrorResponseCopyWith(
    ErrorResponse value,
    $Res Function(ErrorResponse) _then,
  ) = _$ErrorResponseCopyWithImpl;
  @useResult
  $Res call({ApiError error});

  $ApiErrorCopyWith<$Res> get error;
}

/// @nodoc
class _$ErrorResponseCopyWithImpl<$Res>
    implements $ErrorResponseCopyWith<$Res> {
  _$ErrorResponseCopyWithImpl(this._self, this._then);

  final ErrorResponse _self;
  final $Res Function(ErrorResponse) _then;

  /// Create a copy of ErrorResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? error = null}) {
    return _then(
      ErrorResponse(
        error: null == error
            ? _self.error
            : error // ignore: cast_nullable_to_non_nullable
                  as ApiError,
      ),
    );
  }

  /// Create a copy of ErrorResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ApiErrorCopyWith<$Res> get error {
    return $ApiErrorCopyWith<$Res>(_self.error, (value) {
      return _then(_self.copyWith(error: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ErrorResponse].
extension ErrorResponsePatterns on ErrorResponse {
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

/// @nodoc
mixin _$Guardian {
  /// Create a copy of Guardian
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GuardianCopyWith<Guardian> get copyWith =>
      _$GuardianCopyWithImpl<Guardian>(this as Guardian, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as Guardian;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Guardian &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.parentId, _this.parentId) ||
                other.parentId == _this.parentId) &&
            (identical(other.studentId, _this.studentId) ||
                other.studentId == _this.studentId) &&
            (identical(other.relation, _this.relation) ||
                other.relation == _this.relation) &&
            (identical(other.parent, _this.parent) ||
                other.parent == _this.parent));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as Guardian;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.parentId,
      _this.studentId,
      _this.relation,
      _this.parent,
    );
  }

  @override
  String toString() {
    final _this = this as Guardian;
    return 'Guardian(id: ${_this.id}, parentId: ${_this.parentId}, studentId: ${_this.studentId}, relation: ${_this.relation}, parent: ${_this.parent})';
  }
}

/// @nodoc
abstract mixin class $GuardianCopyWith<$Res> {
  factory $GuardianCopyWith(Guardian value, $Res Function(Guardian) _then) =
      _$GuardianCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String parentId,
    String studentId,
    String? relation,
    ParentContact parent,
  });

  $ParentContactCopyWith<$Res> get parent;
}

/// @nodoc
class _$GuardianCopyWithImpl<$Res> implements $GuardianCopyWith<$Res> {
  _$GuardianCopyWithImpl(this._self, this._then);

  final Guardian _self;
  final $Res Function(Guardian) _then;

  /// Create a copy of Guardian
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? parentId = null,
    Object? studentId = null,
    Object? relation = freezed,
    Object? parent = null,
  }) {
    return _then(
      Guardian(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        parentId: null == parentId
            ? _self.parentId
            : parentId // ignore: cast_nullable_to_non_nullable
                  as String,
        studentId: null == studentId
            ? _self.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as String,
        relation: freezed == relation
            ? _self.relation
            : relation // ignore: cast_nullable_to_non_nullable
                  as String?,
        parent: null == parent
            ? _self.parent
            : parent // ignore: cast_nullable_to_non_nullable
                  as ParentContact,
      ),
    );
  }

  /// Create a copy of Guardian
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ParentContactCopyWith<$Res> get parent {
    return $ParentContactCopyWith<$Res>(_self.parent, (value) {
      return _then(_self.copyWith(parent: value));
    });
  }
}

/// Adds pattern-matching-related methods to [Guardian].
extension GuardianPatterns on Guardian {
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

/// @nodoc
mixin _$GuardianCreate {
  /// Create a copy of GuardianCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GuardianCreateCopyWith<GuardianCreate> get copyWith =>
      _$GuardianCreateCopyWithImpl<GuardianCreate>(
        this as GuardianCreate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as GuardianCreate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GuardianCreate &&
            (identical(other.parentId, _this.parentId) ||
                other.parentId == _this.parentId) &&
            (identical(other.studentId, _this.studentId) ||
                other.studentId == _this.studentId) &&
            (identical(other.relation, _this.relation) ||
                other.relation == _this.relation));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as GuardianCreate;
    return Object.hash(
      runtimeType,
      _this.parentId,
      _this.studentId,
      _this.relation,
    );
  }

  @override
  String toString() {
    final _this = this as GuardianCreate;
    return 'GuardianCreate(parentId: ${_this.parentId}, studentId: ${_this.studentId}, relation: ${_this.relation})';
  }
}

/// @nodoc
abstract mixin class $GuardianCreateCopyWith<$Res> {
  factory $GuardianCreateCopyWith(
    GuardianCreate value,
    $Res Function(GuardianCreate) _then,
  ) = _$GuardianCreateCopyWithImpl;
  @useResult
  $Res call({
    String parentId,
    String studentId,
    @JsonKey(includeIfNull: false) String? relation,
  });
}

/// @nodoc
class _$GuardianCreateCopyWithImpl<$Res>
    implements $GuardianCreateCopyWith<$Res> {
  _$GuardianCreateCopyWithImpl(this._self, this._then);

  final GuardianCreate _self;
  final $Res Function(GuardianCreate) _then;

  /// Create a copy of GuardianCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? parentId = null,
    Object? studentId = null,
    Object? relation = freezed,
  }) {
    return _then(
      GuardianCreate(
        parentId: null == parentId
            ? _self.parentId
            : parentId // ignore: cast_nullable_to_non_nullable
                  as String,
        studentId: null == studentId
            ? _self.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as String,
        relation: freezed == relation
            ? _self.relation
            : relation // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [GuardianCreate].
extension GuardianCreatePatterns on GuardianCreate {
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

/// @nodoc
mixin _$HifzChange {
  /// Create a copy of HifzChange
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HifzChangeCopyWith<HifzChange> get copyWith =>
      _$HifzChangeCopyWithImpl<HifzChange>(this as HifzChange, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as HifzChange;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HifzChange &&
            (identical(other.record, _this.record) ||
                other.record == _this.record) &&
            (identical(other.progress, _this.progress) ||
                other.progress == _this.progress));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as HifzChange;
    return Object.hash(runtimeType, _this.record, _this.progress);
  }

  @override
  String toString() {
    final _this = this as HifzChange;
    return 'HifzChange(record: ${_this.record}, progress: ${_this.progress})';
  }
}

/// @nodoc
abstract mixin class $HifzChangeCopyWith<$Res> {
  factory $HifzChangeCopyWith(
    HifzChange value,
    $Res Function(HifzChange) _then,
  ) = _$HifzChangeCopyWithImpl;
  @useResult
  $Res call({HifzRecord record, StudentProgress? progress});

  $HifzRecordCopyWith<$Res> get record;
  $StudentProgressCopyWith<$Res>? get progress;
}

/// @nodoc
class _$HifzChangeCopyWithImpl<$Res> implements $HifzChangeCopyWith<$Res> {
  _$HifzChangeCopyWithImpl(this._self, this._then);

  final HifzChange _self;
  final $Res Function(HifzChange) _then;

  /// Create a copy of HifzChange
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? record = null, Object? progress = freezed}) {
    return _then(
      HifzChange(
        record: null == record
            ? _self.record
            : record // ignore: cast_nullable_to_non_nullable
                  as HifzRecord,
        progress: freezed == progress
            ? _self.progress
            : progress // ignore: cast_nullable_to_non_nullable
                  as StudentProgress?,
      ),
    );
  }

  /// Create a copy of HifzChange
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $HifzRecordCopyWith<$Res> get record {
    return $HifzRecordCopyWith<$Res>(_self.record, (value) {
      return _then(_self.copyWith(record: value));
    });
  }

  /// Create a copy of HifzChange
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StudentProgressCopyWith<$Res>? get progress {
    if (_self.progress == null) {
      return null;
    }

    return $StudentProgressCopyWith<$Res>(_self.progress!, (value) {
      return _then(_self.copyWith(progress: value));
    });
  }
}

/// Adds pattern-matching-related methods to [HifzChange].
extension HifzChangePatterns on HifzChange {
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

/// @nodoc
mixin _$HifzRecord {
  /// Create a copy of HifzRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HifzRecordCopyWith<HifzRecord> get copyWith =>
      _$HifzRecordCopyWithImpl<HifzRecord>(this as HifzRecord, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as HifzRecord;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HifzRecord &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.markazId, _this.markazId) ||
                other.markazId == _this.markazId) &&
            (identical(other.studentId, _this.studentId) ||
                other.studentId == _this.studentId) &&
            (identical(other.tutorId, _this.tutorId) ||
                other.tutorId == _this.tutorId) &&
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
                other.notes == _this.notes) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt) &&
            (identical(other.canEdit, _this.canEdit) ||
                other.canEdit == _this.canEdit));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as HifzRecord;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.markazId,
      _this.studentId,
      _this.tutorId,
      _this.date,
      _this.type,
      _this.surah,
      _this.ayahFrom,
      _this.ayahTo,
      _this.mistakes,
      _this.quality,
      _this.notes,
      _this.createdAt,
      _this.canEdit,
    );
  }

  @override
  String toString() {
    final _this = this as HifzRecord;
    return 'HifzRecord(id: ${_this.id}, markazId: ${_this.markazId}, studentId: ${_this.studentId}, tutorId: ${_this.tutorId}, date: ${_this.date}, type: ${_this.type}, surah: ${_this.surah}, ayahFrom: ${_this.ayahFrom}, ayahTo: ${_this.ayahTo}, mistakes: ${_this.mistakes}, quality: ${_this.quality}, notes: ${_this.notes}, createdAt: ${_this.createdAt}, canEdit: ${_this.canEdit})';
  }
}

/// @nodoc
abstract mixin class $HifzRecordCopyWith<$Res> {
  factory $HifzRecordCopyWith(
    HifzRecord value,
    $Res Function(HifzRecord) _then,
  ) = _$HifzRecordCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String markazId,
    String studentId,
    String tutorId,
    String date,
    HifzType type,
    int surah,
    int ayahFrom,
    int ayahTo,
    int? mistakes,
    Grade? quality,
    String? notes,
    DateTime createdAt,
    bool canEdit,
  });
}

/// @nodoc
class _$HifzRecordCopyWithImpl<$Res> implements $HifzRecordCopyWith<$Res> {
  _$HifzRecordCopyWithImpl(this._self, this._then);

  final HifzRecord _self;
  final $Res Function(HifzRecord) _then;

  /// Create a copy of HifzRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? markazId = null,
    Object? studentId = null,
    Object? tutorId = null,
    Object? date = null,
    Object? type = null,
    Object? surah = null,
    Object? ayahFrom = null,
    Object? ayahTo = null,
    Object? mistakes = freezed,
    Object? quality = freezed,
    Object? notes = freezed,
    Object? createdAt = null,
    Object? canEdit = null,
  }) {
    return _then(
      HifzRecord(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        markazId: null == markazId
            ? _self.markazId
            : markazId // ignore: cast_nullable_to_non_nullable
                  as String,
        studentId: null == studentId
            ? _self.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as String,
        tutorId: null == tutorId
            ? _self.tutorId
            : tutorId // ignore: cast_nullable_to_non_nullable
                  as String,
        date: null == date
            ? _self.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as HifzType,
        surah: null == surah
            ? _self.surah
            : surah // ignore: cast_nullable_to_non_nullable
                  as int,
        ayahFrom: null == ayahFrom
            ? _self.ayahFrom
            : ayahFrom // ignore: cast_nullable_to_non_nullable
                  as int,
        ayahTo: null == ayahTo
            ? _self.ayahTo
            : ayahTo // ignore: cast_nullable_to_non_nullable
                  as int,
        mistakes: freezed == mistakes
            ? _self.mistakes
            : mistakes // ignore: cast_nullable_to_non_nullable
                  as int?,
        quality: freezed == quality
            ? _self.quality
            : quality // ignore: cast_nullable_to_non_nullable
                  as Grade?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        canEdit: null == canEdit
            ? _self.canEdit
            : canEdit // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [HifzRecord].
extension HifzRecordPatterns on HifzRecord {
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

/// @nodoc
mixin _$HifzRecordCreate {
  /// Create a copy of HifzRecordCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HifzRecordCreateCopyWith<HifzRecordCreate> get copyWith =>
      _$HifzRecordCreateCopyWithImpl<HifzRecordCreate>(
        this as HifzRecordCreate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as HifzRecordCreate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HifzRecordCreate &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as HifzRecordCreate;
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
    final _this = this as HifzRecordCreate;
    return 'HifzRecordCreate(date: ${_this.date}, type: ${_this.type}, surah: ${_this.surah}, ayahFrom: ${_this.ayahFrom}, ayahTo: ${_this.ayahTo}, mistakes: ${_this.mistakes}, quality: ${_this.quality}, notes: ${_this.notes})';
  }
}

/// @nodoc
abstract mixin class $HifzRecordCreateCopyWith<$Res> {
  factory $HifzRecordCreateCopyWith(
    HifzRecordCreate value,
    $Res Function(HifzRecordCreate) _then,
  ) = _$HifzRecordCreateCopyWithImpl;
  @useResult
  $Res call({
    String date,
    HifzType type,
    int surah,
    int ayahFrom,
    int ayahTo,
    @JsonKey(includeIfNull: false) int? mistakes,
    @JsonKey(includeIfNull: false) Grade? quality,
    @JsonKey(includeIfNull: false) String? notes,
  });
}

/// @nodoc
class _$HifzRecordCreateCopyWithImpl<$Res>
    implements $HifzRecordCreateCopyWith<$Res> {
  _$HifzRecordCreateCopyWithImpl(this._self, this._then);

  final HifzRecordCreate _self;
  final $Res Function(HifzRecordCreate) _then;

  /// Create a copy of HifzRecordCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? type = null,
    Object? surah = null,
    Object? ayahFrom = null,
    Object? ayahTo = null,
    Object? mistakes = freezed,
    Object? quality = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      HifzRecordCreate(
        date: null == date
            ? _self.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as HifzType,
        surah: null == surah
            ? _self.surah
            : surah // ignore: cast_nullable_to_non_nullable
                  as int,
        ayahFrom: null == ayahFrom
            ? _self.ayahFrom
            : ayahFrom // ignore: cast_nullable_to_non_nullable
                  as int,
        ayahTo: null == ayahTo
            ? _self.ayahTo
            : ayahTo // ignore: cast_nullable_to_non_nullable
                  as int,
        mistakes: freezed == mistakes
            ? _self.mistakes
            : mistakes // ignore: cast_nullable_to_non_nullable
                  as int?,
        quality: freezed == quality
            ? _self.quality
            : quality // ignore: cast_nullable_to_non_nullable
                  as Grade?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [HifzRecordCreate].
extension HifzRecordCreatePatterns on HifzRecordCreate {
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

/// @nodoc
mixin _$HifzRecordPage {
  /// Create a copy of HifzRecordPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HifzRecordPageCopyWith<HifzRecordPage> get copyWith =>
      _$HifzRecordPageCopyWithImpl<HifzRecordPage>(
        this as HifzRecordPage,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as HifzRecordPage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HifzRecordPage &&
            const DeepCollectionEquality().equals(other.items, _this.items) &&
            (identical(other.nextCursor, _this.nextCursor) ||
                other.nextCursor == _this.nextCursor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as HifzRecordPage;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.items),
      _this.nextCursor,
    );
  }

  @override
  String toString() {
    final _this = this as HifzRecordPage;
    return 'HifzRecordPage(items: ${_this.items}, nextCursor: ${_this.nextCursor})';
  }
}

/// @nodoc
abstract mixin class $HifzRecordPageCopyWith<$Res> {
  factory $HifzRecordPageCopyWith(
    HifzRecordPage value,
    $Res Function(HifzRecordPage) _then,
  ) = _$HifzRecordPageCopyWithImpl;
  @useResult
  $Res call({List<HifzRecord> items, String? nextCursor});
}

/// @nodoc
class _$HifzRecordPageCopyWithImpl<$Res>
    implements $HifzRecordPageCopyWith<$Res> {
  _$HifzRecordPageCopyWithImpl(this._self, this._then);

  final HifzRecordPage _self;
  final $Res Function(HifzRecordPage) _then;

  /// Create a copy of HifzRecordPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null, Object? nextCursor = freezed}) {
    return _then(
      HifzRecordPage(
        items: null == items
            ? _self.items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<HifzRecord>,
        nextCursor: freezed == nextCursor
            ? _self.nextCursor
            : nextCursor // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [HifzRecordPage].
extension HifzRecordPagePatterns on HifzRecordPage {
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

/// @nodoc
mixin _$HifzRecordUpdate {
  /// Create a copy of HifzRecordUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HifzRecordUpdateCopyWith<HifzRecordUpdate> get copyWith =>
      _$HifzRecordUpdateCopyWithImpl<HifzRecordUpdate>(
        this as HifzRecordUpdate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as HifzRecordUpdate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HifzRecordUpdate &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as HifzRecordUpdate;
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
    final _this = this as HifzRecordUpdate;
    return 'HifzRecordUpdate(date: ${_this.date}, type: ${_this.type}, surah: ${_this.surah}, ayahFrom: ${_this.ayahFrom}, ayahTo: ${_this.ayahTo}, mistakes: ${_this.mistakes}, quality: ${_this.quality}, notes: ${_this.notes})';
  }
}

/// @nodoc
abstract mixin class $HifzRecordUpdateCopyWith<$Res> {
  factory $HifzRecordUpdateCopyWith(
    HifzRecordUpdate value,
    $Res Function(HifzRecordUpdate) _then,
  ) = _$HifzRecordUpdateCopyWithImpl;
  @useResult
  $Res call({
    @JsonKey(includeIfNull: false) String? date,
    @JsonKey(includeIfNull: false) HifzType? type,
    @JsonKey(includeIfNull: false) int? surah,
    @JsonKey(includeIfNull: false) int? ayahFrom,
    @JsonKey(includeIfNull: false) int? ayahTo,
    @JsonKey(includeIfNull: false) int? mistakes,
    @JsonKey(includeIfNull: false) Grade? quality,
    @JsonKey(includeIfNull: false) String? notes,
  });
}

/// @nodoc
class _$HifzRecordUpdateCopyWithImpl<$Res>
    implements $HifzRecordUpdateCopyWith<$Res> {
  _$HifzRecordUpdateCopyWithImpl(this._self, this._then);

  final HifzRecordUpdate _self;
  final $Res Function(HifzRecordUpdate) _then;

  /// Create a copy of HifzRecordUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = freezed,
    Object? type = freezed,
    Object? surah = freezed,
    Object? ayahFrom = freezed,
    Object? ayahTo = freezed,
    Object? mistakes = freezed,
    Object? quality = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      HifzRecordUpdate(
        date: freezed == date
            ? _self.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String?,
        type: freezed == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as HifzType?,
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
        mistakes: freezed == mistakes
            ? _self.mistakes
            : mistakes // ignore: cast_nullable_to_non_nullable
                  as int?,
        quality: freezed == quality
            ? _self.quality
            : quality // ignore: cast_nullable_to_non_nullable
                  as Grade?,
        notes: freezed == notes
            ? _self.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [HifzRecordUpdate].
extension HifzRecordUpdatePatterns on HifzRecordUpdate {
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

/// @nodoc
mixin _$Invitation {
  /// Create a copy of Invitation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InvitationCopyWith<Invitation> get copyWith =>
      _$InvitationCopyWithImpl<Invitation>(this as Invitation, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as Invitation;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Invitation &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.email, _this.email) ||
                other.email == _this.email) &&
            (identical(other.role, _this.role) || other.role == _this.role) &&
            (identical(other.studentId, _this.studentId) ||
                other.studentId == _this.studentId) &&
            (identical(other.status, _this.status) ||
                other.status == _this.status) &&
            (identical(other.invitedById, _this.invitedById) ||
                other.invitedById == _this.invitedById) &&
            (identical(other.expiresAt, _this.expiresAt) ||
                other.expiresAt == _this.expiresAt) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as Invitation;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.email,
      _this.role,
      _this.studentId,
      _this.status,
      _this.invitedById,
      _this.expiresAt,
      _this.createdAt,
    );
  }

  @override
  String toString() {
    final _this = this as Invitation;
    return 'Invitation(id: ${_this.id}, email: ${_this.email}, role: ${_this.role}, studentId: ${_this.studentId}, status: ${_this.status}, invitedById: ${_this.invitedById}, expiresAt: ${_this.expiresAt}, createdAt: ${_this.createdAt})';
  }
}

/// @nodoc
abstract mixin class $InvitationCopyWith<$Res> {
  factory $InvitationCopyWith(
    Invitation value,
    $Res Function(Invitation) _then,
  ) = _$InvitationCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String? email,
    MemberRole role,
    String? studentId,
    InvitationStatus status,
    String invitedById,
    DateTime expiresAt,
    DateTime createdAt,
  });
}

/// @nodoc
class _$InvitationCopyWithImpl<$Res> implements $InvitationCopyWith<$Res> {
  _$InvitationCopyWithImpl(this._self, this._then);

  final Invitation _self;
  final $Res Function(Invitation) _then;

  /// Create a copy of Invitation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = freezed,
    Object? role = null,
    Object? studentId = freezed,
    Object? status = null,
    Object? invitedById = null,
    Object? expiresAt = null,
    Object? createdAt = null,
  }) {
    return _then(
      Invitation(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        email: freezed == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        role: null == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as MemberRole,
        studentId: freezed == studentId
            ? _self.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as InvitationStatus,
        invitedById: null == invitedById
            ? _self.invitedById
            : invitedById // ignore: cast_nullable_to_non_nullable
                  as String,
        expiresAt: null == expiresAt
            ? _self.expiresAt
            : expiresAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [Invitation].
extension InvitationPatterns on Invitation {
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

/// @nodoc
mixin _$InvitationCreate {
  /// Create a copy of InvitationCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InvitationCreateCopyWith<InvitationCreate> get copyWith =>
      _$InvitationCreateCopyWithImpl<InvitationCreate>(
        this as InvitationCreate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as InvitationCreate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InvitationCreate &&
            (identical(other.email, _this.email) ||
                other.email == _this.email) &&
            (identical(other.role, _this.role) || other.role == _this.role) &&
            (identical(other.studentId, _this.studentId) ||
                other.studentId == _this.studentId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as InvitationCreate;
    return Object.hash(runtimeType, _this.email, _this.role, _this.studentId);
  }

  @override
  String toString() {
    final _this = this as InvitationCreate;
    return 'InvitationCreate(email: ${_this.email}, role: ${_this.role}, studentId: ${_this.studentId})';
  }
}

/// @nodoc
abstract mixin class $InvitationCreateCopyWith<$Res> {
  factory $InvitationCreateCopyWith(
    InvitationCreate value,
    $Res Function(InvitationCreate) _then,
  ) = _$InvitationCreateCopyWithImpl;
  @useResult
  $Res call({
    String email,
    InvitedRole role,
    @JsonKey(includeIfNull: false) String? studentId,
  });
}

/// @nodoc
class _$InvitationCreateCopyWithImpl<$Res>
    implements $InvitationCreateCopyWith<$Res> {
  _$InvitationCreateCopyWithImpl(this._self, this._then);

  final InvitationCreate _self;
  final $Res Function(InvitationCreate) _then;

  /// Create a copy of InvitationCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? role = null,
    Object? studentId = freezed,
  }) {
    return _then(
      InvitationCreate(
        email: null == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as InvitedRole,
        studentId: freezed == studentId
            ? _self.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [InvitationCreate].
extension InvitationCreatePatterns on InvitationCreate {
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

/// @nodoc
mixin _$InvitationPage {
  /// Create a copy of InvitationPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InvitationPageCopyWith<InvitationPage> get copyWith =>
      _$InvitationPageCopyWithImpl<InvitationPage>(
        this as InvitationPage,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as InvitationPage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InvitationPage &&
            const DeepCollectionEquality().equals(other.items, _this.items) &&
            (identical(other.nextCursor, _this.nextCursor) ||
                other.nextCursor == _this.nextCursor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as InvitationPage;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.items),
      _this.nextCursor,
    );
  }

  @override
  String toString() {
    final _this = this as InvitationPage;
    return 'InvitationPage(items: ${_this.items}, nextCursor: ${_this.nextCursor})';
  }
}

/// @nodoc
abstract mixin class $InvitationPageCopyWith<$Res> {
  factory $InvitationPageCopyWith(
    InvitationPage value,
    $Res Function(InvitationPage) _then,
  ) = _$InvitationPageCopyWithImpl;
  @useResult
  $Res call({List<Invitation> items, String? nextCursor});
}

/// @nodoc
class _$InvitationPageCopyWithImpl<$Res>
    implements $InvitationPageCopyWith<$Res> {
  _$InvitationPageCopyWithImpl(this._self, this._then);

  final InvitationPage _self;
  final $Res Function(InvitationPage) _then;

  /// Create a copy of InvitationPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null, Object? nextCursor = freezed}) {
    return _then(
      InvitationPage(
        items: null == items
            ? _self.items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<Invitation>,
        nextCursor: freezed == nextCursor
            ? _self.nextCursor
            : nextCursor // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [InvitationPage].
extension InvitationPagePatterns on InvitationPage {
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

/// @nodoc
mixin _$LessonCreate {
  /// Create a copy of LessonCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LessonCreateCopyWith<LessonCreate> get copyWith =>
      _$LessonCreateCopyWithImpl<LessonCreate>(
        this as LessonCreate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as LessonCreate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LessonCreate &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.content, _this.content) ||
                other.content == _this.content));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as LessonCreate;
    return Object.hash(runtimeType, _this.title, _this.content);
  }

  @override
  String toString() {
    final _this = this as LessonCreate;
    return 'LessonCreate(title: ${_this.title}, content: ${_this.content})';
  }
}

/// @nodoc
abstract mixin class $LessonCreateCopyWith<$Res> {
  factory $LessonCreateCopyWith(
    LessonCreate value,
    $Res Function(LessonCreate) _then,
  ) = _$LessonCreateCopyWithImpl;
  @useResult
  $Res call({String title, @JsonKey(includeIfNull: false) String? content});
}

/// @nodoc
class _$LessonCreateCopyWithImpl<$Res> implements $LessonCreateCopyWith<$Res> {
  _$LessonCreateCopyWithImpl(this._self, this._then);

  final LessonCreate _self;
  final $Res Function(LessonCreate) _then;

  /// Create a copy of LessonCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? title = null, Object? content = freezed}) {
    return _then(
      LessonCreate(
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        content: freezed == content
            ? _self.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [LessonCreate].
extension LessonCreatePatterns on LessonCreate {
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

/// @nodoc
mixin _$LessonDetail {
  /// Create a copy of LessonDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LessonDetailCopyWith<LessonDetail> get copyWith =>
      _$LessonDetailCopyWithImpl<LessonDetail>(
        this as LessonDetail,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as LessonDetail;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LessonDetail &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.courseId, _this.courseId) ||
                other.courseId == _this.courseId) &&
            (identical(other.position, _this.position) ||
                other.position == _this.position) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.content, _this.content) ||
                other.content == _this.content) &&
            (identical(other.libraryItem, _this.libraryItem) ||
                other.libraryItem == _this.libraryItem));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as LessonDetail;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.courseId,
      _this.position,
      _this.title,
      _this.content,
      _this.libraryItem,
    );
  }

  @override
  String toString() {
    final _this = this as LessonDetail;
    return 'LessonDetail(id: ${_this.id}, courseId: ${_this.courseId}, position: ${_this.position}, title: ${_this.title}, content: ${_this.content}, libraryItem: ${_this.libraryItem})';
  }
}

/// @nodoc
abstract mixin class $LessonDetailCopyWith<$Res> {
  factory $LessonDetailCopyWith(
    LessonDetail value,
    $Res Function(LessonDetail) _then,
  ) = _$LessonDetailCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String courseId,
    int position,
    String title,
    String? content,
    LibraryItemSummary? libraryItem,
  });

  $LibraryItemSummaryCopyWith<$Res>? get libraryItem;
}

/// @nodoc
class _$LessonDetailCopyWithImpl<$Res> implements $LessonDetailCopyWith<$Res> {
  _$LessonDetailCopyWithImpl(this._self, this._then);

  final LessonDetail _self;
  final $Res Function(LessonDetail) _then;

  /// Create a copy of LessonDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? courseId = null,
    Object? position = null,
    Object? title = null,
    Object? content = freezed,
    Object? libraryItem = freezed,
  }) {
    return _then(
      LessonDetail(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        courseId: null == courseId
            ? _self.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as String,
        position: null == position
            ? _self.position
            : position // ignore: cast_nullable_to_non_nullable
                  as int,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        content: freezed == content
            ? _self.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String?,
        libraryItem: freezed == libraryItem
            ? _self.libraryItem
            : libraryItem // ignore: cast_nullable_to_non_nullable
                  as LibraryItemSummary?,
      ),
    );
  }

  /// Create a copy of LessonDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LibraryItemSummaryCopyWith<$Res>? get libraryItem {
    if (_self.libraryItem == null) {
      return null;
    }

    return $LibraryItemSummaryCopyWith<$Res>(_self.libraryItem!, (value) {
      return _then(_self.copyWith(libraryItem: value));
    });
  }
}

/// Adds pattern-matching-related methods to [LessonDetail].
extension LessonDetailPatterns on LessonDetail {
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

/// @nodoc
mixin _$LessonOrder {
  /// Create a copy of LessonOrder
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LessonOrderCopyWith<LessonOrder> get copyWith =>
      _$LessonOrderCopyWithImpl<LessonOrder>(this as LessonOrder, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as LessonOrder;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LessonOrder &&
            const DeepCollectionEquality().equals(
              other.lessonIds,
              _this.lessonIds,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as LessonOrder;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.lessonIds),
    );
  }

  @override
  String toString() {
    final _this = this as LessonOrder;
    return 'LessonOrder(lessonIds: ${_this.lessonIds})';
  }
}

/// @nodoc
abstract mixin class $LessonOrderCopyWith<$Res> {
  factory $LessonOrderCopyWith(
    LessonOrder value,
    $Res Function(LessonOrder) _then,
  ) = _$LessonOrderCopyWithImpl;
  @useResult
  $Res call({List<String> lessonIds});
}

/// @nodoc
class _$LessonOrderCopyWithImpl<$Res> implements $LessonOrderCopyWith<$Res> {
  _$LessonOrderCopyWithImpl(this._self, this._then);

  final LessonOrder _self;
  final $Res Function(LessonOrder) _then;

  /// Create a copy of LessonOrder
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? lessonIds = null}) {
    return _then(
      LessonOrder(
        lessonIds: null == lessonIds
            ? _self.lessonIds
            : lessonIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [LessonOrder].
extension LessonOrderPatterns on LessonOrder {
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

/// @nodoc
mixin _$LessonSummary {
  /// Create a copy of LessonSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LessonSummaryCopyWith<LessonSummary> get copyWith =>
      _$LessonSummaryCopyWithImpl<LessonSummary>(
        this as LessonSummary,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as LessonSummary;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LessonSummary &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.position, _this.position) ||
                other.position == _this.position) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as LessonSummary;
    return Object.hash(runtimeType, _this.id, _this.position, _this.title);
  }

  @override
  String toString() {
    final _this = this as LessonSummary;
    return 'LessonSummary(id: ${_this.id}, position: ${_this.position}, title: ${_this.title})';
  }
}

/// @nodoc
abstract mixin class $LessonSummaryCopyWith<$Res> {
  factory $LessonSummaryCopyWith(
    LessonSummary value,
    $Res Function(LessonSummary) _then,
  ) = _$LessonSummaryCopyWithImpl;
  @useResult
  $Res call({String id, int position, String title});
}

/// @nodoc
class _$LessonSummaryCopyWithImpl<$Res>
    implements $LessonSummaryCopyWith<$Res> {
  _$LessonSummaryCopyWithImpl(this._self, this._then);

  final LessonSummary _self;
  final $Res Function(LessonSummary) _then;

  /// Create a copy of LessonSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? position = null,
    Object? title = null,
  }) {
    return _then(
      LessonSummary(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        position: null == position
            ? _self.position
            : position // ignore: cast_nullable_to_non_nullable
                  as int,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [LessonSummary].
extension LessonSummaryPatterns on LessonSummary {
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

/// @nodoc
mixin _$LessonUpdate {
  /// Create a copy of LessonUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LessonUpdateCopyWith<LessonUpdate> get copyWith =>
      _$LessonUpdateCopyWithImpl<LessonUpdate>(
        this as LessonUpdate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as LessonUpdate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LessonUpdate &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.content, _this.content) ||
                other.content == _this.content));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as LessonUpdate;
    return Object.hash(runtimeType, _this.title, _this.content);
  }

  @override
  String toString() {
    final _this = this as LessonUpdate;
    return 'LessonUpdate(title: ${_this.title}, content: ${_this.content})';
  }
}

/// @nodoc
abstract mixin class $LessonUpdateCopyWith<$Res> {
  factory $LessonUpdateCopyWith(
    LessonUpdate value,
    $Res Function(LessonUpdate) _then,
  ) = _$LessonUpdateCopyWithImpl;
  @useResult
  $Res call({
    @JsonKey(includeIfNull: false) String? title,
    @JsonKey(includeIfNull: false) String? content,
  });
}

/// @nodoc
class _$LessonUpdateCopyWithImpl<$Res> implements $LessonUpdateCopyWith<$Res> {
  _$LessonUpdateCopyWithImpl(this._self, this._then);

  final LessonUpdate _self;
  final $Res Function(LessonUpdate) _then;

  /// Create a copy of LessonUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? title = freezed, Object? content = freezed}) {
    return _then(
      LessonUpdate(
        title: freezed == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        content: freezed == content
            ? _self.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [LessonUpdate].
extension LessonUpdatePatterns on LessonUpdate {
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

/// @nodoc
mixin _$LibraryItem {
  /// Create a copy of LibraryItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LibraryItemCopyWith<LibraryItem> get copyWith =>
      _$LibraryItemCopyWithImpl<LibraryItem>(this as LibraryItem, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as LibraryItem;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LibraryItem &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.markazId, _this.markazId) ||
                other.markazId == _this.markazId) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.description, _this.description) ||
                other.description == _this.description) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.url, _this.url) || other.url == _this.url) &&
            (identical(other.sizeBytes, _this.sizeBytes) ||
                other.sizeBytes == _this.sizeBytes) &&
            (identical(other.language, _this.language) ||
                other.language == _this.language) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as LibraryItem;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.markazId,
      _this.title,
      _this.description,
      _this.type,
      _this.url,
      _this.sizeBytes,
      _this.language,
      _this.createdAt,
    );
  }

  @override
  String toString() {
    final _this = this as LibraryItem;
    return 'LibraryItem(id: ${_this.id}, markazId: ${_this.markazId}, title: ${_this.title}, description: ${_this.description}, type: ${_this.type}, url: ${_this.url}, sizeBytes: ${_this.sizeBytes}, language: ${_this.language}, createdAt: ${_this.createdAt})';
  }
}

/// @nodoc
abstract mixin class $LibraryItemCopyWith<$Res> {
  factory $LibraryItemCopyWith(
    LibraryItem value,
    $Res Function(LibraryItem) _then,
  ) = _$LibraryItemCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String markazId,
    String title,
    String? description,
    LibraryItemType type,
    String? url,
    int? sizeBytes,
    String? language,
    DateTime createdAt,
  });
}

/// @nodoc
class _$LibraryItemCopyWithImpl<$Res> implements $LibraryItemCopyWith<$Res> {
  _$LibraryItemCopyWithImpl(this._self, this._then);

  final LibraryItem _self;
  final $Res Function(LibraryItem) _then;

  /// Create a copy of LibraryItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? markazId = null,
    Object? title = null,
    Object? description = freezed,
    Object? type = null,
    Object? url = freezed,
    Object? sizeBytes = freezed,
    Object? language = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      LibraryItem(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        markazId: null == markazId
            ? _self.markazId
            : markazId // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as LibraryItemType,
        url: freezed == url
            ? _self.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String?,
        sizeBytes: freezed == sizeBytes
            ? _self.sizeBytes
            : sizeBytes // ignore: cast_nullable_to_non_nullable
                  as int?,
        language: freezed == language
            ? _self.language
            : language // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [LibraryItem].
extension LibraryItemPatterns on LibraryItem {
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

/// @nodoc
mixin _$LibraryItemPage {
  /// Create a copy of LibraryItemPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LibraryItemPageCopyWith<LibraryItemPage> get copyWith =>
      _$LibraryItemPageCopyWithImpl<LibraryItemPage>(
        this as LibraryItemPage,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as LibraryItemPage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LibraryItemPage &&
            const DeepCollectionEquality().equals(other.items, _this.items) &&
            (identical(other.nextCursor, _this.nextCursor) ||
                other.nextCursor == _this.nextCursor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as LibraryItemPage;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.items),
      _this.nextCursor,
    );
  }

  @override
  String toString() {
    final _this = this as LibraryItemPage;
    return 'LibraryItemPage(items: ${_this.items}, nextCursor: ${_this.nextCursor})';
  }
}

/// @nodoc
abstract mixin class $LibraryItemPageCopyWith<$Res> {
  factory $LibraryItemPageCopyWith(
    LibraryItemPage value,
    $Res Function(LibraryItemPage) _then,
  ) = _$LibraryItemPageCopyWithImpl;
  @useResult
  $Res call({List<LibraryItem> items, String? nextCursor});
}

/// @nodoc
class _$LibraryItemPageCopyWithImpl<$Res>
    implements $LibraryItemPageCopyWith<$Res> {
  _$LibraryItemPageCopyWithImpl(this._self, this._then);

  final LibraryItemPage _self;
  final $Res Function(LibraryItemPage) _then;

  /// Create a copy of LibraryItemPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null, Object? nextCursor = freezed}) {
    return _then(
      LibraryItemPage(
        items: null == items
            ? _self.items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<LibraryItem>,
        nextCursor: freezed == nextCursor
            ? _self.nextCursor
            : nextCursor // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [LibraryItemPage].
extension LibraryItemPagePatterns on LibraryItemPage {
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

/// @nodoc
mixin _$LibraryItemSummary {
  /// Create a copy of LibraryItemSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LibraryItemSummaryCopyWith<LibraryItemSummary> get copyWith =>
      _$LibraryItemSummaryCopyWithImpl<LibraryItemSummary>(
        this as LibraryItemSummary,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as LibraryItemSummary;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LibraryItemSummary &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.url, _this.url) || other.url == _this.url));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as LibraryItemSummary;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.title,
      _this.type,
      _this.url,
    );
  }

  @override
  String toString() {
    final _this = this as LibraryItemSummary;
    return 'LibraryItemSummary(id: ${_this.id}, title: ${_this.title}, type: ${_this.type}, url: ${_this.url})';
  }
}

/// @nodoc
abstract mixin class $LibraryItemSummaryCopyWith<$Res> {
  factory $LibraryItemSummaryCopyWith(
    LibraryItemSummary value,
    $Res Function(LibraryItemSummary) _then,
  ) = _$LibraryItemSummaryCopyWithImpl;
  @useResult
  $Res call({String id, String title, LibraryItemType type, String? url});
}

/// @nodoc
class _$LibraryItemSummaryCopyWithImpl<$Res>
    implements $LibraryItemSummaryCopyWith<$Res> {
  _$LibraryItemSummaryCopyWithImpl(this._self, this._then);

  final LibraryItemSummary _self;
  final $Res Function(LibraryItemSummary) _then;

  /// Create a copy of LibraryItemSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? type = null,
    Object? url = freezed,
  }) {
    return _then(
      LibraryItemSummary(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as LibraryItemType,
        url: freezed == url
            ? _self.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [LibraryItemSummary].
extension LibraryItemSummaryPatterns on LibraryItemSummary {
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

/// @nodoc
mixin _$Markaz {
  /// Create a copy of Markaz
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MarkazCopyWith<Markaz> get copyWith =>
      _$MarkazCopyWithImpl<Markaz>(this as Markaz, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as Markaz;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Markaz &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.slug, _this.slug) || other.slug == _this.slug) &&
            (identical(other.logoUrl, _this.logoUrl) ||
                other.logoUrl == _this.logoUrl) &&
            (identical(other.description, _this.description) ||
                other.description == _this.description) &&
            (identical(other.country, _this.country) ||
                other.country == _this.country) &&
            (identical(other.timezone, _this.timezone) ||
                other.timezone == _this.timezone) &&
            (identical(other.currency, _this.currency) ||
                other.currency == _this.currency) &&
            (identical(other.status, _this.status) ||
                other.status == _this.status) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) ||
                other.updatedAt == _this.updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as Markaz;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.name,
      _this.slug,
      _this.logoUrl,
      _this.description,
      _this.country,
      _this.timezone,
      _this.currency,
      _this.status,
      _this.createdAt,
      _this.updatedAt,
    );
  }

  @override
  String toString() {
    final _this = this as Markaz;
    return 'Markaz(id: ${_this.id}, name: ${_this.name}, slug: ${_this.slug}, logoUrl: ${_this.logoUrl}, description: ${_this.description}, country: ${_this.country}, timezone: ${_this.timezone}, currency: ${_this.currency}, status: ${_this.status}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
  }
}

/// @nodoc
abstract mixin class $MarkazCopyWith<$Res> {
  factory $MarkazCopyWith(Markaz value, $Res Function(Markaz) _then) =
      _$MarkazCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    String slug,
    String? logoUrl,
    String? description,
    String? country,
    String timezone,
    String currency,
    MarkazStatus status,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class _$MarkazCopyWithImpl<$Res> implements $MarkazCopyWith<$Res> {
  _$MarkazCopyWithImpl(this._self, this._then);

  final Markaz _self;
  final $Res Function(Markaz) _then;

  /// Create a copy of Markaz
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? slug = null,
    Object? logoUrl = freezed,
    Object? description = freezed,
    Object? country = freezed,
    Object? timezone = null,
    Object? currency = null,
    Object? status = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      Markaz(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        slug: null == slug
            ? _self.slug
            : slug // ignore: cast_nullable_to_non_nullable
                  as String,
        logoUrl: freezed == logoUrl
            ? _self.logoUrl
            : logoUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        country: freezed == country
            ? _self.country
            : country // ignore: cast_nullable_to_non_nullable
                  as String?,
        timezone: null == timezone
            ? _self.timezone
            : timezone // ignore: cast_nullable_to_non_nullable
                  as String,
        currency: null == currency
            ? _self.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as MarkazStatus,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _self.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [Markaz].
extension MarkazPatterns on Markaz {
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

/// @nodoc
mixin _$MarkazCreate {
  /// Create a copy of MarkazCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MarkazCreateCopyWith<MarkazCreate> get copyWith =>
      _$MarkazCreateCopyWithImpl<MarkazCreate>(
        this as MarkazCreate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as MarkazCreate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarkazCreate &&
            (identical(other.owner, _this.owner) ||
                other.owner == _this.owner) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.description, _this.description) ||
                other.description == _this.description) &&
            (identical(other.country, _this.country) ||
                other.country == _this.country) &&
            (identical(other.timezone, _this.timezone) ||
                other.timezone == _this.timezone) &&
            (identical(other.currency, _this.currency) ||
                other.currency == _this.currency));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as MarkazCreate;
    return Object.hash(
      runtimeType,
      _this.owner,
      _this.name,
      _this.description,
      _this.country,
      _this.timezone,
      _this.currency,
    );
  }

  @override
  String toString() {
    final _this = this as MarkazCreate;
    return 'MarkazCreate(owner: ${_this.owner}, name: ${_this.name}, description: ${_this.description}, country: ${_this.country}, timezone: ${_this.timezone}, currency: ${_this.currency})';
  }
}

/// @nodoc
abstract mixin class $MarkazCreateCopyWith<$Res> {
  factory $MarkazCreateCopyWith(
    MarkazCreate value,
    $Res Function(MarkazCreate) _then,
  ) = _$MarkazCreateCopyWithImpl;
  @useResult
  $Res call({
    MarkazOwner owner,
    String name,
    @JsonKey(includeIfNull: false) String? description,
    @JsonKey(includeIfNull: false) String? country,
    @JsonKey(includeIfNull: false) String? timezone,
    @JsonKey(includeIfNull: false) String? currency,
  });

  $MarkazOwnerCopyWith<$Res> get owner;
}

/// @nodoc
class _$MarkazCreateCopyWithImpl<$Res> implements $MarkazCreateCopyWith<$Res> {
  _$MarkazCreateCopyWithImpl(this._self, this._then);

  final MarkazCreate _self;
  final $Res Function(MarkazCreate) _then;

  /// Create a copy of MarkazCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? owner = null,
    Object? name = null,
    Object? description = freezed,
    Object? country = freezed,
    Object? timezone = freezed,
    Object? currency = freezed,
  }) {
    return _then(
      MarkazCreate(
        owner: null == owner
            ? _self.owner
            : owner // ignore: cast_nullable_to_non_nullable
                  as MarkazOwner,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        country: freezed == country
            ? _self.country
            : country // ignore: cast_nullable_to_non_nullable
                  as String?,
        timezone: freezed == timezone
            ? _self.timezone
            : timezone // ignore: cast_nullable_to_non_nullable
                  as String?,
        currency: freezed == currency
            ? _self.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }

  /// Create a copy of MarkazCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MarkazOwnerCopyWith<$Res> get owner {
    return $MarkazOwnerCopyWith<$Res>(_self.owner, (value) {
      return _then(_self.copyWith(owner: value));
    });
  }
}

/// Adds pattern-matching-related methods to [MarkazCreate].
extension MarkazCreatePatterns on MarkazCreate {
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

/// @nodoc
mixin _$MarkazDashboard {
  /// Create a copy of MarkazDashboard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MarkazDashboardCopyWith<MarkazDashboard> get copyWith =>
      _$MarkazDashboardCopyWithImpl<MarkazDashboard>(
        this as MarkazDashboard,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as MarkazDashboard;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarkazDashboard &&
            (identical(other.students, _this.students) ||
                other.students == _this.students) &&
            (identical(other.tutors, _this.tutors) ||
                other.tutors == _this.tutors) &&
            (identical(other.parents, _this.parents) ||
                other.parents == _this.parents) &&
            (identical(other.courses, _this.courses) ||
                other.courses == _this.courses) &&
            (identical(other.classes, _this.classes) ||
                other.classes == _this.classes) &&
            (identical(other.pendingInvitations, _this.pendingInvitations) ||
                other.pendingInvitations == _this.pendingInvitations) &&
            (identical(other.sessionsToday, _this.sessionsToday) ||
                other.sessionsToday == _this.sessionsToday) &&
            (identical(other.attendedLast30Days, _this.attendedLast30Days) ||
                other.attendedLast30Days == _this.attendedLast30Days) &&
            (identical(other.markedLast30Days, _this.markedLast30Days) ||
                other.markedLast30Days == _this.markedLast30Days) &&
            (identical(other.subscription, _this.subscription) ||
                other.subscription == _this.subscription));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as MarkazDashboard;
    return Object.hash(
      runtimeType,
      _this.students,
      _this.tutors,
      _this.parents,
      _this.courses,
      _this.classes,
      _this.pendingInvitations,
      _this.sessionsToday,
      _this.attendedLast30Days,
      _this.markedLast30Days,
      _this.subscription,
    );
  }

  @override
  String toString() {
    final _this = this as MarkazDashboard;
    return 'MarkazDashboard(students: ${_this.students}, tutors: ${_this.tutors}, parents: ${_this.parents}, courses: ${_this.courses}, classes: ${_this.classes}, pendingInvitations: ${_this.pendingInvitations}, sessionsToday: ${_this.sessionsToday}, attendedLast30Days: ${_this.attendedLast30Days}, markedLast30Days: ${_this.markedLast30Days}, subscription: ${_this.subscription})';
  }
}

/// @nodoc
abstract mixin class $MarkazDashboardCopyWith<$Res> {
  factory $MarkazDashboardCopyWith(
    MarkazDashboard value,
    $Res Function(MarkazDashboard) _then,
  ) = _$MarkazDashboardCopyWithImpl;
  @useResult
  $Res call({
    int students,
    int tutors,
    int parents,
    int courses,
    int classes,
    int pendingInvitations,
    SessionsToday sessionsToday,
    int attendedLast30Days,
    int markedLast30Days,
    SubscriptionUsage? subscription,
  });

  $SessionsTodayCopyWith<$Res> get sessionsToday;
  $SubscriptionUsageCopyWith<$Res>? get subscription;
}

/// @nodoc
class _$MarkazDashboardCopyWithImpl<$Res>
    implements $MarkazDashboardCopyWith<$Res> {
  _$MarkazDashboardCopyWithImpl(this._self, this._then);

  final MarkazDashboard _self;
  final $Res Function(MarkazDashboard) _then;

  /// Create a copy of MarkazDashboard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? students = null,
    Object? tutors = null,
    Object? parents = null,
    Object? courses = null,
    Object? classes = null,
    Object? pendingInvitations = null,
    Object? sessionsToday = null,
    Object? attendedLast30Days = null,
    Object? markedLast30Days = null,
    Object? subscription = freezed,
  }) {
    return _then(
      MarkazDashboard(
        students: null == students
            ? _self.students
            : students // ignore: cast_nullable_to_non_nullable
                  as int,
        tutors: null == tutors
            ? _self.tutors
            : tutors // ignore: cast_nullable_to_non_nullable
                  as int,
        parents: null == parents
            ? _self.parents
            : parents // ignore: cast_nullable_to_non_nullable
                  as int,
        courses: null == courses
            ? _self.courses
            : courses // ignore: cast_nullable_to_non_nullable
                  as int,
        classes: null == classes
            ? _self.classes
            : classes // ignore: cast_nullable_to_non_nullable
                  as int,
        pendingInvitations: null == pendingInvitations
            ? _self.pendingInvitations
            : pendingInvitations // ignore: cast_nullable_to_non_nullable
                  as int,
        sessionsToday: null == sessionsToday
            ? _self.sessionsToday
            : sessionsToday // ignore: cast_nullable_to_non_nullable
                  as SessionsToday,
        attendedLast30Days: null == attendedLast30Days
            ? _self.attendedLast30Days
            : attendedLast30Days // ignore: cast_nullable_to_non_nullable
                  as int,
        markedLast30Days: null == markedLast30Days
            ? _self.markedLast30Days
            : markedLast30Days // ignore: cast_nullable_to_non_nullable
                  as int,
        subscription: freezed == subscription
            ? _self.subscription
            : subscription // ignore: cast_nullable_to_non_nullable
                  as SubscriptionUsage?,
      ),
    );
  }

  /// Create a copy of MarkazDashboard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SessionsTodayCopyWith<$Res> get sessionsToday {
    return $SessionsTodayCopyWith<$Res>(_self.sessionsToday, (value) {
      return _then(_self.copyWith(sessionsToday: value));
    });
  }

  /// Create a copy of MarkazDashboard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubscriptionUsageCopyWith<$Res>? get subscription {
    if (_self.subscription == null) {
      return null;
    }

    return $SubscriptionUsageCopyWith<$Res>(_self.subscription!, (value) {
      return _then(_self.copyWith(subscription: value));
    });
  }
}

/// Adds pattern-matching-related methods to [MarkazDashboard].
extension MarkazDashboardPatterns on MarkazDashboard {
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

/// @nodoc
mixin _$MarkazDetail {
  /// Create a copy of MarkazDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MarkazDetailCopyWith<MarkazDetail> get copyWith =>
      _$MarkazDetailCopyWithImpl<MarkazDetail>(
        this as MarkazDetail,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as MarkazDetail;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarkazDetail &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.slug, _this.slug) || other.slug == _this.slug) &&
            (identical(other.logoUrl, _this.logoUrl) ||
                other.logoUrl == _this.logoUrl) &&
            (identical(other.description, _this.description) ||
                other.description == _this.description) &&
            (identical(other.country, _this.country) ||
                other.country == _this.country) &&
            (identical(other.timezone, _this.timezone) ||
                other.timezone == _this.timezone) &&
            (identical(other.currency, _this.currency) ||
                other.currency == _this.currency) &&
            (identical(other.status, _this.status) ||
                other.status == _this.status) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) ||
                other.updatedAt == _this.updatedAt) &&
            (identical(other.subscription, _this.subscription) ||
                other.subscription == _this.subscription));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as MarkazDetail;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.name,
      _this.slug,
      _this.logoUrl,
      _this.description,
      _this.country,
      _this.timezone,
      _this.currency,
      _this.status,
      _this.createdAt,
      _this.updatedAt,
      _this.subscription,
    );
  }

  @override
  String toString() {
    final _this = this as MarkazDetail;
    return 'MarkazDetail(id: ${_this.id}, name: ${_this.name}, slug: ${_this.slug}, logoUrl: ${_this.logoUrl}, description: ${_this.description}, country: ${_this.country}, timezone: ${_this.timezone}, currency: ${_this.currency}, status: ${_this.status}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, subscription: ${_this.subscription})';
  }
}

/// @nodoc
abstract mixin class $MarkazDetailCopyWith<$Res> {
  factory $MarkazDetailCopyWith(
    MarkazDetail value,
    $Res Function(MarkazDetail) _then,
  ) = _$MarkazDetailCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    String slug,
    String? logoUrl,
    String? description,
    String? country,
    String timezone,
    String currency,
    MarkazStatus status,
    DateTime createdAt,
    DateTime updatedAt,
    Subscription? subscription,
  });

  $SubscriptionCopyWith<$Res>? get subscription;
}

/// @nodoc
class _$MarkazDetailCopyWithImpl<$Res> implements $MarkazDetailCopyWith<$Res> {
  _$MarkazDetailCopyWithImpl(this._self, this._then);

  final MarkazDetail _self;
  final $Res Function(MarkazDetail) _then;

  /// Create a copy of MarkazDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? slug = null,
    Object? logoUrl = freezed,
    Object? description = freezed,
    Object? country = freezed,
    Object? timezone = null,
    Object? currency = null,
    Object? status = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? subscription = freezed,
  }) {
    return _then(
      MarkazDetail(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        slug: null == slug
            ? _self.slug
            : slug // ignore: cast_nullable_to_non_nullable
                  as String,
        logoUrl: freezed == logoUrl
            ? _self.logoUrl
            : logoUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        country: freezed == country
            ? _self.country
            : country // ignore: cast_nullable_to_non_nullable
                  as String?,
        timezone: null == timezone
            ? _self.timezone
            : timezone // ignore: cast_nullable_to_non_nullable
                  as String,
        currency: null == currency
            ? _self.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as MarkazStatus,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _self.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        subscription: freezed == subscription
            ? _self.subscription
            : subscription // ignore: cast_nullable_to_non_nullable
                  as Subscription?,
      ),
    );
  }

  /// Create a copy of MarkazDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubscriptionCopyWith<$Res>? get subscription {
    if (_self.subscription == null) {
      return null;
    }

    return $SubscriptionCopyWith<$Res>(_self.subscription!, (value) {
      return _then(_self.copyWith(subscription: value));
    });
  }
}

/// Adds pattern-matching-related methods to [MarkazDetail].
extension MarkazDetailPatterns on MarkazDetail {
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

/// @nodoc
mixin _$MarkazOwner {
  /// Create a copy of MarkazOwner
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MarkazOwnerCopyWith<MarkazOwner> get copyWith =>
      _$MarkazOwnerCopyWithImpl<MarkazOwner>(this as MarkazOwner, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as MarkazOwner;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarkazOwner &&
            (identical(other.email, _this.email) ||
                other.email == _this.email) &&
            (identical(other.firstName, _this.firstName) ||
                other.firstName == _this.firstName) &&
            (identical(other.lastName, _this.lastName) ||
                other.lastName == _this.lastName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as MarkazOwner;
    return Object.hash(
      runtimeType,
      _this.email,
      _this.firstName,
      _this.lastName,
    );
  }

  @override
  String toString() {
    final _this = this as MarkazOwner;
    return 'MarkazOwner(email: ${_this.email}, firstName: ${_this.firstName}, lastName: ${_this.lastName})';
  }
}

/// @nodoc
abstract mixin class $MarkazOwnerCopyWith<$Res> {
  factory $MarkazOwnerCopyWith(
    MarkazOwner value,
    $Res Function(MarkazOwner) _then,
  ) = _$MarkazOwnerCopyWithImpl;
  @useResult
  $Res call({String email, String firstName, String lastName});
}

/// @nodoc
class _$MarkazOwnerCopyWithImpl<$Res> implements $MarkazOwnerCopyWith<$Res> {
  _$MarkazOwnerCopyWithImpl(this._self, this._then);

  final MarkazOwner _self;
  final $Res Function(MarkazOwner) _then;

  /// Create a copy of MarkazOwner
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? firstName = null,
    Object? lastName = null,
  }) {
    return _then(
      MarkazOwner(
        email: null == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        firstName: null == firstName
            ? _self.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String,
        lastName: null == lastName
            ? _self.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [MarkazOwner].
extension MarkazOwnerPatterns on MarkazOwner {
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

/// @nodoc
mixin _$MarkazSummary {
  /// Create a copy of MarkazSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MarkazSummaryCopyWith<MarkazSummary> get copyWith =>
      _$MarkazSummaryCopyWithImpl<MarkazSummary>(
        this as MarkazSummary,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as MarkazSummary;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarkazSummary &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.slug, _this.slug) || other.slug == _this.slug) &&
            (identical(other.logoUrl, _this.logoUrl) ||
                other.logoUrl == _this.logoUrl) &&
            (identical(other.timezone, _this.timezone) ||
                other.timezone == _this.timezone));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as MarkazSummary;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.name,
      _this.slug,
      _this.logoUrl,
      _this.timezone,
    );
  }

  @override
  String toString() {
    final _this = this as MarkazSummary;
    return 'MarkazSummary(id: ${_this.id}, name: ${_this.name}, slug: ${_this.slug}, logoUrl: ${_this.logoUrl}, timezone: ${_this.timezone})';
  }
}

/// @nodoc
abstract mixin class $MarkazSummaryCopyWith<$Res> {
  factory $MarkazSummaryCopyWith(
    MarkazSummary value,
    $Res Function(MarkazSummary) _then,
  ) = _$MarkazSummaryCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String name,
    String slug,
    String? logoUrl,
    String timezone,
  });
}

/// @nodoc
class _$MarkazSummaryCopyWithImpl<$Res>
    implements $MarkazSummaryCopyWith<$Res> {
  _$MarkazSummaryCopyWithImpl(this._self, this._then);

  final MarkazSummary _self;
  final $Res Function(MarkazSummary) _then;

  /// Create a copy of MarkazSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? slug = null,
    Object? logoUrl = freezed,
    Object? timezone = null,
  }) {
    return _then(
      MarkazSummary(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        slug: null == slug
            ? _self.slug
            : slug // ignore: cast_nullable_to_non_nullable
                  as String,
        logoUrl: freezed == logoUrl
            ? _self.logoUrl
            : logoUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        timezone: null == timezone
            ? _self.timezone
            : timezone // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [MarkazSummary].
extension MarkazSummaryPatterns on MarkazSummary {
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

/// @nodoc
mixin _$MarkazUpdate {
  /// Create a copy of MarkazUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MarkazUpdateCopyWith<MarkazUpdate> get copyWith =>
      _$MarkazUpdateCopyWithImpl<MarkazUpdate>(
        this as MarkazUpdate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as MarkazUpdate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarkazUpdate &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.description, _this.description) ||
                other.description == _this.description) &&
            (identical(other.country, _this.country) ||
                other.country == _this.country) &&
            (identical(other.timezone, _this.timezone) ||
                other.timezone == _this.timezone) &&
            (identical(other.currency, _this.currency) ||
                other.currency == _this.currency));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as MarkazUpdate;
    return Object.hash(
      runtimeType,
      _this.name,
      _this.description,
      _this.country,
      _this.timezone,
      _this.currency,
    );
  }

  @override
  String toString() {
    final _this = this as MarkazUpdate;
    return 'MarkazUpdate(name: ${_this.name}, description: ${_this.description}, country: ${_this.country}, timezone: ${_this.timezone}, currency: ${_this.currency})';
  }
}

/// @nodoc
abstract mixin class $MarkazUpdateCopyWith<$Res> {
  factory $MarkazUpdateCopyWith(
    MarkazUpdate value,
    $Res Function(MarkazUpdate) _then,
  ) = _$MarkazUpdateCopyWithImpl;
  @useResult
  $Res call({
    @JsonKey(includeIfNull: false) String? name,
    @JsonKey(includeIfNull: false) String? description,
    @JsonKey(includeIfNull: false) String? country,
    @JsonKey(includeIfNull: false) String? timezone,
    @JsonKey(includeIfNull: false) String? currency,
  });
}

/// @nodoc
class _$MarkazUpdateCopyWithImpl<$Res> implements $MarkazUpdateCopyWith<$Res> {
  _$MarkazUpdateCopyWithImpl(this._self, this._then);

  final MarkazUpdate _self;
  final $Res Function(MarkazUpdate) _then;

  /// Create a copy of MarkazUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? description = freezed,
    Object? country = freezed,
    Object? timezone = freezed,
    Object? currency = freezed,
  }) {
    return _then(
      MarkazUpdate(
        name: freezed == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        country: freezed == country
            ? _self.country
            : country // ignore: cast_nullable_to_non_nullable
                  as String?,
        timezone: freezed == timezone
            ? _self.timezone
            : timezone // ignore: cast_nullable_to_non_nullable
                  as String?,
        currency: freezed == currency
            ? _self.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [MarkazUpdate].
extension MarkazUpdatePatterns on MarkazUpdate {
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

/// @nodoc
mixin _$Membership {
  /// Create a copy of Membership
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MembershipCopyWith<Membership> get copyWith =>
      _$MembershipCopyWithImpl<Membership>(this as Membership, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as Membership;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Membership &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.markazId, _this.markazId) ||
                other.markazId == _this.markazId) &&
            (identical(other.userId, _this.userId) ||
                other.userId == _this.userId) &&
            (identical(other.role, _this.role) || other.role == _this.role) &&
            (identical(other.active, _this.active) ||
                other.active == _this.active) &&
            (identical(other.joinedAt, _this.joinedAt) ||
                other.joinedAt == _this.joinedAt) &&
            (identical(other.markaz, _this.markaz) ||
                other.markaz == _this.markaz));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as Membership;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.markazId,
      _this.userId,
      _this.role,
      _this.active,
      _this.joinedAt,
      _this.markaz,
    );
  }

  @override
  String toString() {
    final _this = this as Membership;
    return 'Membership(id: ${_this.id}, markazId: ${_this.markazId}, userId: ${_this.userId}, role: ${_this.role}, active: ${_this.active}, joinedAt: ${_this.joinedAt}, markaz: ${_this.markaz})';
  }
}

/// @nodoc
abstract mixin class $MembershipCopyWith<$Res> {
  factory $MembershipCopyWith(
    Membership value,
    $Res Function(Membership) _then,
  ) = _$MembershipCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String markazId,
    String userId,
    MemberRole role,
    bool active,
    DateTime joinedAt,
    MarkazSummary markaz,
  });

  $MarkazSummaryCopyWith<$Res> get markaz;
}

/// @nodoc
class _$MembershipCopyWithImpl<$Res> implements $MembershipCopyWith<$Res> {
  _$MembershipCopyWithImpl(this._self, this._then);

  final Membership _self;
  final $Res Function(Membership) _then;

  /// Create a copy of Membership
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? markazId = null,
    Object? userId = null,
    Object? role = null,
    Object? active = null,
    Object? joinedAt = null,
    Object? markaz = null,
  }) {
    return _then(
      Membership(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        markazId: null == markazId
            ? _self.markazId
            : markazId // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as MemberRole,
        active: null == active
            ? _self.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool,
        joinedAt: null == joinedAt
            ? _self.joinedAt
            : joinedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        markaz: null == markaz
            ? _self.markaz
            : markaz // ignore: cast_nullable_to_non_nullable
                  as MarkazSummary,
      ),
    );
  }

  /// Create a copy of Membership
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MarkazSummaryCopyWith<$Res> get markaz {
    return $MarkazSummaryCopyWith<$Res>(_self.markaz, (value) {
      return _then(_self.copyWith(markaz: value));
    });
  }
}

/// Adds pattern-matching-related methods to [Membership].
extension MembershipPatterns on Membership {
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

/// @nodoc
mixin _$MeResponse {
  /// Create a copy of MeResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MeResponseCopyWith<MeResponse> get copyWith =>
      _$MeResponseCopyWithImpl<MeResponse>(this as MeResponse, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as MeResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MeResponse &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            const DeepCollectionEquality().equals(
              other.memberships,
              _this.memberships,
            ) &&
            (identical(other.activeMarkaz, _this.activeMarkaz) ||
                other.activeMarkaz == _this.activeMarkaz) &&
            (identical(other.role, _this.role) || other.role == _this.role) &&
            (identical(other.restriction, _this.restriction) ||
                other.restriction == _this.restriction));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as MeResponse;
    return Object.hash(
      runtimeType,
      _this.user,
      const DeepCollectionEquality().hash(_this.memberships),
      _this.activeMarkaz,
      _this.role,
      _this.restriction,
    );
  }

  @override
  String toString() {
    final _this = this as MeResponse;
    return 'MeResponse(user: ${_this.user}, memberships: ${_this.memberships}, activeMarkaz: ${_this.activeMarkaz}, role: ${_this.role}, restriction: ${_this.restriction})';
  }
}

/// @nodoc
abstract mixin class $MeResponseCopyWith<$Res> {
  factory $MeResponseCopyWith(
    MeResponse value,
    $Res Function(MeResponse) _then,
  ) = _$MeResponseCopyWithImpl;
  @useResult
  $Res call({
    User user,
    List<Membership> memberships,
    Markaz? activeMarkaz,
    MemberRole? role,
    MarkazRestriction? restriction,
  });

  $UserCopyWith<$Res> get user;
  $MarkazCopyWith<$Res>? get activeMarkaz;
}

/// @nodoc
class _$MeResponseCopyWithImpl<$Res> implements $MeResponseCopyWith<$Res> {
  _$MeResponseCopyWithImpl(this._self, this._then);

  final MeResponse _self;
  final $Res Function(MeResponse) _then;

  /// Create a copy of MeResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? memberships = null,
    Object? activeMarkaz = freezed,
    Object? role = freezed,
    Object? restriction = freezed,
  }) {
    return _then(
      MeResponse(
        user: null == user
            ? _self.user
            : user // ignore: cast_nullable_to_non_nullable
                  as User,
        memberships: null == memberships
            ? _self.memberships
            : memberships // ignore: cast_nullable_to_non_nullable
                  as List<Membership>,
        activeMarkaz: freezed == activeMarkaz
            ? _self.activeMarkaz
            : activeMarkaz // ignore: cast_nullable_to_non_nullable
                  as Markaz?,
        role: freezed == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as MemberRole?,
        restriction: freezed == restriction
            ? _self.restriction
            : restriction // ignore: cast_nullable_to_non_nullable
                  as MarkazRestriction?,
      ),
    );
  }

  /// Create a copy of MeResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res> get user {
    return $UserCopyWith<$Res>(_self.user, (value) {
      return _then(_self.copyWith(user: value));
    });
  }

  /// Create a copy of MeResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MarkazCopyWith<$Res>? get activeMarkaz {
    if (_self.activeMarkaz == null) {
      return null;
    }

    return $MarkazCopyWith<$Res>(_self.activeMarkaz!, (value) {
      return _then(_self.copyWith(activeMarkaz: value));
    });
  }
}

/// Adds pattern-matching-related methods to [MeResponse].
extension MeResponsePatterns on MeResponse {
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

/// @nodoc
mixin _$Message {
  /// Create a copy of Message
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessageCopyWith<Message> get copyWith =>
      _$MessageCopyWithImpl<Message>(this as Message, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as Message;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Message &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.conversationId, _this.conversationId) ||
                other.conversationId == _this.conversationId) &&
            (identical(other.senderId, _this.senderId) ||
                other.senderId == _this.senderId) &&
            (identical(other.body, _this.body) || other.body == _this.body) &&
            (identical(other.fileKey, _this.fileKey) ||
                other.fileKey == _this.fileKey) &&
            (identical(other.fileType, _this.fileType) ||
                other.fileType == _this.fileType) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt) &&
            (identical(other.editedAt, _this.editedAt) ||
                other.editedAt == _this.editedAt) &&
            (identical(other.deletedAt, _this.deletedAt) ||
                other.deletedAt == _this.deletedAt) &&
            (identical(other.sender, _this.sender) ||
                other.sender == _this.sender));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as Message;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.conversationId,
      _this.senderId,
      _this.body,
      _this.fileKey,
      _this.fileType,
      _this.createdAt,
      _this.editedAt,
      _this.deletedAt,
      _this.sender,
    );
  }

  @override
  String toString() {
    final _this = this as Message;
    return 'Message(id: ${_this.id}, conversationId: ${_this.conversationId}, senderId: ${_this.senderId}, body: ${_this.body}, fileKey: ${_this.fileKey}, fileType: ${_this.fileType}, createdAt: ${_this.createdAt}, editedAt: ${_this.editedAt}, deletedAt: ${_this.deletedAt}, sender: ${_this.sender})';
  }
}

/// @nodoc
abstract mixin class $MessageCopyWith<$Res> {
  factory $MessageCopyWith(Message value, $Res Function(Message) _then) =
      _$MessageCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String conversationId,
    String senderId,
    String? body,
    String? fileKey,
    String? fileType,
    DateTime createdAt,
    DateTime? editedAt,
    DateTime? deletedAt,
    UserSummary sender,
  });

  $UserSummaryCopyWith<$Res> get sender;
}

/// @nodoc
class _$MessageCopyWithImpl<$Res> implements $MessageCopyWith<$Res> {
  _$MessageCopyWithImpl(this._self, this._then);

  final Message _self;
  final $Res Function(Message) _then;

  /// Create a copy of Message
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? conversationId = null,
    Object? senderId = null,
    Object? body = freezed,
    Object? fileKey = freezed,
    Object? fileType = freezed,
    Object? createdAt = null,
    Object? editedAt = freezed,
    Object? deletedAt = freezed,
    Object? sender = null,
  }) {
    return _then(
      Message(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        conversationId: null == conversationId
            ? _self.conversationId
            : conversationId // ignore: cast_nullable_to_non_nullable
                  as String,
        senderId: null == senderId
            ? _self.senderId
            : senderId // ignore: cast_nullable_to_non_nullable
                  as String,
        body: freezed == body
            ? _self.body
            : body // ignore: cast_nullable_to_non_nullable
                  as String?,
        fileKey: freezed == fileKey
            ? _self.fileKey
            : fileKey // ignore: cast_nullable_to_non_nullable
                  as String?,
        fileType: freezed == fileType
            ? _self.fileType
            : fileType // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        editedAt: freezed == editedAt
            ? _self.editedAt
            : editedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        deletedAt: freezed == deletedAt
            ? _self.deletedAt
            : deletedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        sender: null == sender
            ? _self.sender
            : sender // ignore: cast_nullable_to_non_nullable
                  as UserSummary,
      ),
    );
  }

  /// Create a copy of Message
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserSummaryCopyWith<$Res> get sender {
    return $UserSummaryCopyWith<$Res>(_self.sender, (value) {
      return _then(_self.copyWith(sender: value));
    });
  }
}

/// Adds pattern-matching-related methods to [Message].
extension MessagePatterns on Message {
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

/// @nodoc
mixin _$MessageCreate {
  /// Create a copy of MessageCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessageCreateCopyWith<MessageCreate> get copyWith =>
      _$MessageCreateCopyWithImpl<MessageCreate>(
        this as MessageCreate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as MessageCreate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageCreate &&
            (identical(other.body, _this.body) || other.body == _this.body));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as MessageCreate;
    return Object.hash(runtimeType, _this.body);
  }

  @override
  String toString() {
    final _this = this as MessageCreate;
    return 'MessageCreate(body: ${_this.body})';
  }
}

/// @nodoc
abstract mixin class $MessageCreateCopyWith<$Res> {
  factory $MessageCreateCopyWith(
    MessageCreate value,
    $Res Function(MessageCreate) _then,
  ) = _$MessageCreateCopyWithImpl;
  @useResult
  $Res call({String body});
}

/// @nodoc
class _$MessageCreateCopyWithImpl<$Res>
    implements $MessageCreateCopyWith<$Res> {
  _$MessageCreateCopyWithImpl(this._self, this._then);

  final MessageCreate _self;
  final $Res Function(MessageCreate) _then;

  /// Create a copy of MessageCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? body = null}) {
    return _then(
      MessageCreate(
        body: null == body
            ? _self.body
            : body // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [MessageCreate].
extension MessageCreatePatterns on MessageCreate {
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

/// @nodoc
mixin _$MessagePage {
  /// Create a copy of MessagePage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessagePageCopyWith<MessagePage> get copyWith =>
      _$MessagePageCopyWithImpl<MessagePage>(this as MessagePage, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as MessagePage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessagePage &&
            const DeepCollectionEquality().equals(other.items, _this.items) &&
            (identical(other.nextCursor, _this.nextCursor) ||
                other.nextCursor == _this.nextCursor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as MessagePage;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.items),
      _this.nextCursor,
    );
  }

  @override
  String toString() {
    final _this = this as MessagePage;
    return 'MessagePage(items: ${_this.items}, nextCursor: ${_this.nextCursor})';
  }
}

/// @nodoc
abstract mixin class $MessagePageCopyWith<$Res> {
  factory $MessagePageCopyWith(
    MessagePage value,
    $Res Function(MessagePage) _then,
  ) = _$MessagePageCopyWithImpl;
  @useResult
  $Res call({List<Message> items, String? nextCursor});
}

/// @nodoc
class _$MessagePageCopyWithImpl<$Res> implements $MessagePageCopyWith<$Res> {
  _$MessagePageCopyWithImpl(this._self, this._then);

  final MessagePage _self;
  final $Res Function(MessagePage) _then;

  /// Create a copy of MessagePage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null, Object? nextCursor = freezed}) {
    return _then(
      MessagePage(
        items: null == items
            ? _self.items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<Message>,
        nextCursor: freezed == nextCursor
            ? _self.nextCursor
            : nextCursor // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [MessagePage].
extension MessagePagePatterns on MessagePage {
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

/// @nodoc
mixin _$Notification {
  /// Create a copy of Notification
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationCopyWith<Notification> get copyWith =>
      _$NotificationCopyWithImpl<Notification>(
        this as Notification,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as Notification;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Notification &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.body, _this.body) || other.body == _this.body) &&
            (identical(other.data, _this.data) || other.data == _this.data) &&
            (identical(other.readAt, _this.readAt) ||
                other.readAt == _this.readAt) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as Notification;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.type,
      _this.title,
      _this.body,
      _this.data,
      _this.readAt,
      _this.createdAt,
    );
  }

  @override
  String toString() {
    final _this = this as Notification;
    return 'Notification(id: ${_this.id}, type: ${_this.type}, title: ${_this.title}, body: ${_this.body}, data: ${_this.data}, readAt: ${_this.readAt}, createdAt: ${_this.createdAt})';
  }
}

/// @nodoc
abstract mixin class $NotificationCopyWith<$Res> {
  factory $NotificationCopyWith(
    Notification value,
    $Res Function(Notification) _then,
  ) = _$NotificationCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String type,
    String title,
    String? body,
    NotificationData? data,
    DateTime? readAt,
    DateTime createdAt,
  });

  $NotificationDataCopyWith<$Res>? get data;
}

/// @nodoc
class _$NotificationCopyWithImpl<$Res> implements $NotificationCopyWith<$Res> {
  _$NotificationCopyWithImpl(this._self, this._then);

  final Notification _self;
  final $Res Function(Notification) _then;

  /// Create a copy of Notification
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? title = null,
    Object? body = freezed,
    Object? data = freezed,
    Object? readAt = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      Notification(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        body: freezed == body
            ? _self.body
            : body // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: freezed == data
            ? _self.data
            : data // ignore: cast_nullable_to_non_nullable
                  as NotificationData?,
        readAt: freezed == readAt
            ? _self.readAt
            : readAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }

  /// Create a copy of Notification
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NotificationDataCopyWith<$Res>? get data {
    if (_self.data == null) {
      return null;
    }

    return $NotificationDataCopyWith<$Res>(_self.data!, (value) {
      return _then(_self.copyWith(data: value));
    });
  }
}

/// Adds pattern-matching-related methods to [Notification].
extension NotificationPatterns on Notification {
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

/// @nodoc
mixin _$NotificationData {
  /// Create a copy of NotificationData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationDataCopyWith<NotificationData> get copyWith =>
      _$NotificationDataCopyWithImpl<NotificationData>(
        this as NotificationData,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationData;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationData &&
            (identical(other.sessionId, _this.sessionId) ||
                other.sessionId == _this.sessionId) &&
            (identical(other.conversationId, _this.conversationId) ||
                other.conversationId == _this.conversationId) &&
            (identical(other.studentId, _this.studentId) ||
                other.studentId == _this.studentId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as NotificationData;
    return Object.hash(
      runtimeType,
      _this.sessionId,
      _this.conversationId,
      _this.studentId,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationData;
    return 'NotificationData(sessionId: ${_this.sessionId}, conversationId: ${_this.conversationId}, studentId: ${_this.studentId})';
  }
}

/// @nodoc
abstract mixin class $NotificationDataCopyWith<$Res> {
  factory $NotificationDataCopyWith(
    NotificationData value,
    $Res Function(NotificationData) _then,
  ) = _$NotificationDataCopyWithImpl;
  @useResult
  $Res call({
    @JsonKey(includeIfNull: false) String? sessionId,
    @JsonKey(includeIfNull: false) String? conversationId,
    @JsonKey(includeIfNull: false) String? studentId,
  });
}

/// @nodoc
class _$NotificationDataCopyWithImpl<$Res>
    implements $NotificationDataCopyWith<$Res> {
  _$NotificationDataCopyWithImpl(this._self, this._then);

  final NotificationData _self;
  final $Res Function(NotificationData) _then;

  /// Create a copy of NotificationData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = freezed,
    Object? conversationId = freezed,
    Object? studentId = freezed,
  }) {
    return _then(
      NotificationData(
        sessionId: freezed == sessionId
            ? _self.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as String?,
        conversationId: freezed == conversationId
            ? _self.conversationId
            : conversationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        studentId: freezed == studentId
            ? _self.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [NotificationData].
extension NotificationDataPatterns on NotificationData {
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

/// @nodoc
mixin _$NotificationPage {
  /// Create a copy of NotificationPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationPageCopyWith<NotificationPage> get copyWith =>
      _$NotificationPageCopyWithImpl<NotificationPage>(
        this as NotificationPage,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationPage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationPage &&
            const DeepCollectionEquality().equals(other.items, _this.items) &&
            (identical(other.nextCursor, _this.nextCursor) ||
                other.nextCursor == _this.nextCursor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as NotificationPage;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.items),
      _this.nextCursor,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationPage;
    return 'NotificationPage(items: ${_this.items}, nextCursor: ${_this.nextCursor})';
  }
}

/// @nodoc
abstract mixin class $NotificationPageCopyWith<$Res> {
  factory $NotificationPageCopyWith(
    NotificationPage value,
    $Res Function(NotificationPage) _then,
  ) = _$NotificationPageCopyWithImpl;
  @useResult
  $Res call({List<Notification> items, String? nextCursor});
}

/// @nodoc
class _$NotificationPageCopyWithImpl<$Res>
    implements $NotificationPageCopyWith<$Res> {
  _$NotificationPageCopyWithImpl(this._self, this._then);

  final NotificationPage _self;
  final $Res Function(NotificationPage) _then;

  /// Create a copy of NotificationPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null, Object? nextCursor = freezed}) {
    return _then(
      NotificationPage(
        items: null == items
            ? _self.items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<Notification>,
        nextCursor: freezed == nextCursor
            ? _self.nextCursor
            : nextCursor // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [NotificationPage].
extension NotificationPagePatterns on NotificationPage {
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

/// @nodoc
mixin _$NotificationPreference {
  /// Create a copy of NotificationPreference
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationPreferenceCopyWith<NotificationPreference> get copyWith =>
      _$NotificationPreferenceCopyWithImpl<NotificationPreference>(
        this as NotificationPreference,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationPreference;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationPreference &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.push, _this.push) || other.push == _this.push) &&
            (identical(other.email, _this.email) ||
                other.email == _this.email));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as NotificationPreference;
    return Object.hash(runtimeType, _this.type, _this.push, _this.email);
  }

  @override
  String toString() {
    final _this = this as NotificationPreference;
    return 'NotificationPreference(type: ${_this.type}, push: ${_this.push}, email: ${_this.email})';
  }
}

/// @nodoc
abstract mixin class $NotificationPreferenceCopyWith<$Res> {
  factory $NotificationPreferenceCopyWith(
    NotificationPreference value,
    $Res Function(NotificationPreference) _then,
  ) = _$NotificationPreferenceCopyWithImpl;
  @useResult
  $Res call({String type, bool push, bool email});
}

/// @nodoc
class _$NotificationPreferenceCopyWithImpl<$Res>
    implements $NotificationPreferenceCopyWith<$Res> {
  _$NotificationPreferenceCopyWithImpl(this._self, this._then);

  final NotificationPreference _self;
  final $Res Function(NotificationPreference) _then;

  /// Create a copy of NotificationPreference
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? type = null, Object? push = null, Object? email = null}) {
    return _then(
      NotificationPreference(
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        push: null == push
            ? _self.push
            : push // ignore: cast_nullable_to_non_nullable
                  as bool,
        email: null == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [NotificationPreference].
extension NotificationPreferencePatterns on NotificationPreference {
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

/// @nodoc
mixin _$NotificationPreferencePage {
  /// Create a copy of NotificationPreferencePage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationPreferencePageCopyWith<NotificationPreferencePage>
  get copyWith =>
      _$NotificationPreferencePageCopyWithImpl<NotificationPreferencePage>(
        this as NotificationPreferencePage,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationPreferencePage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationPreferencePage &&
            const DeepCollectionEquality().equals(other.items, _this.items) &&
            (identical(other.nextCursor, _this.nextCursor) ||
                other.nextCursor == _this.nextCursor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as NotificationPreferencePage;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.items),
      _this.nextCursor,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationPreferencePage;
    return 'NotificationPreferencePage(items: ${_this.items}, nextCursor: ${_this.nextCursor})';
  }
}

/// @nodoc
abstract mixin class $NotificationPreferencePageCopyWith<$Res> {
  factory $NotificationPreferencePageCopyWith(
    NotificationPreferencePage value,
    $Res Function(NotificationPreferencePage) _then,
  ) = _$NotificationPreferencePageCopyWithImpl;
  @useResult
  $Res call({List<NotificationPreference> items, String? nextCursor});
}

/// @nodoc
class _$NotificationPreferencePageCopyWithImpl<$Res>
    implements $NotificationPreferencePageCopyWith<$Res> {
  _$NotificationPreferencePageCopyWithImpl(this._self, this._then);

  final NotificationPreferencePage _self;
  final $Res Function(NotificationPreferencePage) _then;

  /// Create a copy of NotificationPreferencePage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null, Object? nextCursor = freezed}) {
    return _then(
      NotificationPreferencePage(
        items: null == items
            ? _self.items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<NotificationPreference>,
        nextCursor: freezed == nextCursor
            ? _self.nextCursor
            : nextCursor // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [NotificationPreferencePage].
extension NotificationPreferencePagePatterns on NotificationPreferencePage {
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

/// @nodoc
mixin _$NotificationPreferenceUpdate {
  /// Create a copy of NotificationPreferenceUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationPreferenceUpdateCopyWith<NotificationPreferenceUpdate>
  get copyWith =>
      _$NotificationPreferenceUpdateCopyWithImpl<NotificationPreferenceUpdate>(
        this as NotificationPreferenceUpdate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationPreferenceUpdate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationPreferenceUpdate &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.push, _this.push) || other.push == _this.push));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as NotificationPreferenceUpdate;
    return Object.hash(runtimeType, _this.type, _this.push);
  }

  @override
  String toString() {
    final _this = this as NotificationPreferenceUpdate;
    return 'NotificationPreferenceUpdate(type: ${_this.type}, push: ${_this.push})';
  }
}

/// @nodoc
abstract mixin class $NotificationPreferenceUpdateCopyWith<$Res> {
  factory $NotificationPreferenceUpdateCopyWith(
    NotificationPreferenceUpdate value,
    $Res Function(NotificationPreferenceUpdate) _then,
  ) = _$NotificationPreferenceUpdateCopyWithImpl;
  @useResult
  $Res call({String type, bool push});
}

/// @nodoc
class _$NotificationPreferenceUpdateCopyWithImpl<$Res>
    implements $NotificationPreferenceUpdateCopyWith<$Res> {
  _$NotificationPreferenceUpdateCopyWithImpl(this._self, this._then);

  final NotificationPreferenceUpdate _self;
  final $Res Function(NotificationPreferenceUpdate) _then;

  /// Create a copy of NotificationPreferenceUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? type = null, Object? push = null}) {
    return _then(
      NotificationPreferenceUpdate(
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        push: null == push
            ? _self.push
            : push // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [NotificationPreferenceUpdate].
extension NotificationPreferenceUpdatePatterns on NotificationPreferenceUpdate {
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

/// @nodoc
mixin _$NotificationsRead {
  /// Create a copy of NotificationsRead
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationsReadCopyWith<NotificationsRead> get copyWith =>
      _$NotificationsReadCopyWithImpl<NotificationsRead>(
        this as NotificationsRead,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationsRead;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationsRead &&
            const DeepCollectionEquality().equals(other.ids, _this.ids));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as NotificationsRead;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.ids),
    );
  }

  @override
  String toString() {
    final _this = this as NotificationsRead;
    return 'NotificationsRead(ids: ${_this.ids})';
  }
}

/// @nodoc
abstract mixin class $NotificationsReadCopyWith<$Res> {
  factory $NotificationsReadCopyWith(
    NotificationsRead value,
    $Res Function(NotificationsRead) _then,
  ) = _$NotificationsReadCopyWithImpl;
  @useResult
  $Res call({@JsonKey(includeIfNull: false) List<String>? ids});
}

/// @nodoc
class _$NotificationsReadCopyWithImpl<$Res>
    implements $NotificationsReadCopyWith<$Res> {
  _$NotificationsReadCopyWithImpl(this._self, this._then);

  final NotificationsRead _self;
  final $Res Function(NotificationsRead) _then;

  /// Create a copy of NotificationsRead
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? ids = freezed}) {
    return _then(
      NotificationsRead(
        ids: freezed == ids
            ? _self.ids
            : ids // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [NotificationsRead].
extension NotificationsReadPatterns on NotificationsRead {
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

/// @nodoc
mixin _$Parent {
  /// Create a copy of Parent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ParentCopyWith<Parent> get copyWith =>
      _$ParentCopyWithImpl<Parent>(this as Parent, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as Parent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Parent &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.firstName, _this.firstName) ||
                other.firstName == _this.firstName) &&
            (identical(other.lastName, _this.lastName) ||
                other.lastName == _this.lastName) &&
            (identical(other.imageUrl, _this.imageUrl) ||
                other.imageUrl == _this.imageUrl) &&
            (identical(other.email, _this.email) ||
                other.email == _this.email) &&
            (identical(other.phone, _this.phone) ||
                other.phone == _this.phone) &&
            const DeepCollectionEquality().equals(
              other.childLinks,
              _this.childLinks,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as Parent;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.firstName,
      _this.lastName,
      _this.imageUrl,
      _this.email,
      _this.phone,
      const DeepCollectionEquality().hash(_this.childLinks),
    );
  }

  @override
  String toString() {
    final _this = this as Parent;
    return 'Parent(id: ${_this.id}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, imageUrl: ${_this.imageUrl}, email: ${_this.email}, phone: ${_this.phone}, childLinks: ${_this.childLinks})';
  }
}

/// @nodoc
abstract mixin class $ParentCopyWith<$Res> {
  factory $ParentCopyWith(Parent value, $Res Function(Parent) _then) =
      _$ParentCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String? firstName,
    String? lastName,
    String? imageUrl,
    String email,
    String? phone,
    List<ChildLink> childLinks,
  });
}

/// @nodoc
class _$ParentCopyWithImpl<$Res> implements $ParentCopyWith<$Res> {
  _$ParentCopyWithImpl(this._self, this._then);

  final Parent _self;
  final $Res Function(Parent) _then;

  /// Create a copy of Parent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? imageUrl = freezed,
    Object? email = null,
    Object? phone = freezed,
    Object? childLinks = null,
  }) {
    return _then(
      Parent(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        firstName: freezed == firstName
            ? _self.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastName: freezed == lastName
            ? _self.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String?,
        imageUrl: freezed == imageUrl
            ? _self.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: null == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        childLinks: null == childLinks
            ? _self.childLinks
            : childLinks // ignore: cast_nullable_to_non_nullable
                  as List<ChildLink>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [Parent].
extension ParentPatterns on Parent {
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

/// @nodoc
mixin _$ParentContact {
  /// Create a copy of ParentContact
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ParentContactCopyWith<ParentContact> get copyWith =>
      _$ParentContactCopyWithImpl<ParentContact>(
        this as ParentContact,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ParentContact;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ParentContact &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.firstName, _this.firstName) ||
                other.firstName == _this.firstName) &&
            (identical(other.lastName, _this.lastName) ||
                other.lastName == _this.lastName) &&
            (identical(other.imageUrl, _this.imageUrl) ||
                other.imageUrl == _this.imageUrl) &&
            (identical(other.phone, _this.phone) ||
                other.phone == _this.phone));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ParentContact;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.firstName,
      _this.lastName,
      _this.imageUrl,
      _this.phone,
    );
  }

  @override
  String toString() {
    final _this = this as ParentContact;
    return 'ParentContact(id: ${_this.id}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, imageUrl: ${_this.imageUrl}, phone: ${_this.phone})';
  }
}

/// @nodoc
abstract mixin class $ParentContactCopyWith<$Res> {
  factory $ParentContactCopyWith(
    ParentContact value,
    $Res Function(ParentContact) _then,
  ) = _$ParentContactCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String? firstName,
    String? lastName,
    String? imageUrl,
    String? phone,
  });
}

/// @nodoc
class _$ParentContactCopyWithImpl<$Res>
    implements $ParentContactCopyWith<$Res> {
  _$ParentContactCopyWithImpl(this._self, this._then);

  final ParentContact _self;
  final $Res Function(ParentContact) _then;

  /// Create a copy of ParentContact
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? imageUrl = freezed,
    Object? phone = freezed,
  }) {
    return _then(
      ParentContact(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        firstName: freezed == firstName
            ? _self.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastName: freezed == lastName
            ? _self.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String?,
        imageUrl: freezed == imageUrl
            ? _self.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ParentContact].
extension ParentContactPatterns on ParentContact {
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

/// @nodoc
mixin _$ParentPage {
  /// Create a copy of ParentPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ParentPageCopyWith<ParentPage> get copyWith =>
      _$ParentPageCopyWithImpl<ParentPage>(this as ParentPage, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as ParentPage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ParentPage &&
            const DeepCollectionEquality().equals(other.items, _this.items) &&
            (identical(other.nextCursor, _this.nextCursor) ||
                other.nextCursor == _this.nextCursor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ParentPage;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.items),
      _this.nextCursor,
    );
  }

  @override
  String toString() {
    final _this = this as ParentPage;
    return 'ParentPage(items: ${_this.items}, nextCursor: ${_this.nextCursor})';
  }
}

/// @nodoc
abstract mixin class $ParentPageCopyWith<$Res> {
  factory $ParentPageCopyWith(
    ParentPage value,
    $Res Function(ParentPage) _then,
  ) = _$ParentPageCopyWithImpl;
  @useResult
  $Res call({List<Parent> items, String? nextCursor});
}

/// @nodoc
class _$ParentPageCopyWithImpl<$Res> implements $ParentPageCopyWith<$Res> {
  _$ParentPageCopyWithImpl(this._self, this._then);

  final ParentPage _self;
  final $Res Function(ParentPage) _then;

  /// Create a copy of ParentPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null, Object? nextCursor = freezed}) {
    return _then(
      ParentPage(
        items: null == items
            ? _self.items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<Parent>,
        nextCursor: freezed == nextCursor
            ? _self.nextCursor
            : nextCursor // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ParentPage].
extension ParentPagePatterns on ParentPage {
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

/// @nodoc
mixin _$PlanSummary {
  /// Create a copy of PlanSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PlanSummaryCopyWith<PlanSummary> get copyWith =>
      _$PlanSummaryCopyWithImpl<PlanSummary>(this as PlanSummary, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as PlanSummary;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PlanSummary &&
            (identical(other.code, _this.code) || other.code == _this.code) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.maxStudents, _this.maxStudents) ||
                other.maxStudents == _this.maxStudents) &&
            (identical(other.maxCourses, _this.maxCourses) ||
                other.maxCourses == _this.maxCourses) &&
            (identical(other.maxTutors, _this.maxTutors) ||
                other.maxTutors == _this.maxTutors));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as PlanSummary;
    return Object.hash(
      runtimeType,
      _this.code,
      _this.name,
      _this.maxStudents,
      _this.maxCourses,
      _this.maxTutors,
    );
  }

  @override
  String toString() {
    final _this = this as PlanSummary;
    return 'PlanSummary(code: ${_this.code}, name: ${_this.name}, maxStudents: ${_this.maxStudents}, maxCourses: ${_this.maxCourses}, maxTutors: ${_this.maxTutors})';
  }
}

/// @nodoc
abstract mixin class $PlanSummaryCopyWith<$Res> {
  factory $PlanSummaryCopyWith(
    PlanSummary value,
    $Res Function(PlanSummary) _then,
  ) = _$PlanSummaryCopyWithImpl;
  @useResult
  $Res call({
    String code,
    String name,
    int? maxStudents,
    int? maxCourses,
    int? maxTutors,
  });
}

/// @nodoc
class _$PlanSummaryCopyWithImpl<$Res> implements $PlanSummaryCopyWith<$Res> {
  _$PlanSummaryCopyWithImpl(this._self, this._then);

  final PlanSummary _self;
  final $Res Function(PlanSummary) _then;

  /// Create a copy of PlanSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? name = null,
    Object? maxStudents = freezed,
    Object? maxCourses = freezed,
    Object? maxTutors = freezed,
  }) {
    return _then(
      PlanSummary(
        code: null == code
            ? _self.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        maxStudents: freezed == maxStudents
            ? _self.maxStudents
            : maxStudents // ignore: cast_nullable_to_non_nullable
                  as int?,
        maxCourses: freezed == maxCourses
            ? _self.maxCourses
            : maxCourses // ignore: cast_nullable_to_non_nullable
                  as int?,
        maxTutors: freezed == maxTutors
            ? _self.maxTutors
            : maxTutors // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [PlanSummary].
extension PlanSummaryPatterns on PlanSummary {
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

/// @nodoc
mixin _$PlanUsage {
  /// Create a copy of PlanUsage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PlanUsageCopyWith<PlanUsage> get copyWith =>
      _$PlanUsageCopyWithImpl<PlanUsage>(this as PlanUsage, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as PlanUsage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PlanUsage &&
            (identical(other.maxStudents, _this.maxStudents) ||
                other.maxStudents == _this.maxStudents) &&
            (identical(other.maxCourses, _this.maxCourses) ||
                other.maxCourses == _this.maxCourses) &&
            (identical(other.maxTutors, _this.maxTutors) ||
                other.maxTutors == _this.maxTutors));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as PlanUsage;
    return Object.hash(
      runtimeType,
      _this.maxStudents,
      _this.maxCourses,
      _this.maxTutors,
    );
  }

  @override
  String toString() {
    final _this = this as PlanUsage;
    return 'PlanUsage(maxStudents: ${_this.maxStudents}, maxCourses: ${_this.maxCourses}, maxTutors: ${_this.maxTutors})';
  }
}

/// @nodoc
abstract mixin class $PlanUsageCopyWith<$Res> {
  factory $PlanUsageCopyWith(PlanUsage value, $Res Function(PlanUsage) _then) =
      _$PlanUsageCopyWithImpl;
  @useResult
  $Res call({int maxStudents, int maxCourses, int maxTutors});
}

/// @nodoc
class _$PlanUsageCopyWithImpl<$Res> implements $PlanUsageCopyWith<$Res> {
  _$PlanUsageCopyWithImpl(this._self, this._then);

  final PlanUsage _self;
  final $Res Function(PlanUsage) _then;

  /// Create a copy of PlanUsage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? maxStudents = null,
    Object? maxCourses = null,
    Object? maxTutors = null,
  }) {
    return _then(
      PlanUsage(
        maxStudents: null == maxStudents
            ? _self.maxStudents
            : maxStudents // ignore: cast_nullable_to_non_nullable
                  as int,
        maxCourses: null == maxCourses
            ? _self.maxCourses
            : maxCourses // ignore: cast_nullable_to_non_nullable
                  as int,
        maxTutors: null == maxTutors
            ? _self.maxTutors
            : maxTutors // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [PlanUsage].
extension PlanUsagePatterns on PlanUsage {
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

/// @nodoc
mixin _$ScheduleRule {
  /// Create a copy of ScheduleRule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ScheduleRuleCopyWith<ScheduleRule> get copyWith =>
      _$ScheduleRuleCopyWithImpl<ScheduleRule>(
        this as ScheduleRule,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ScheduleRule;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduleRule &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.markazId, _this.markazId) ||
                other.markazId == _this.markazId) &&
            (identical(other.classGroupId, _this.classGroupId) ||
                other.classGroupId == _this.classGroupId) &&
            (identical(other.weekday, _this.weekday) ||
                other.weekday == _this.weekday) &&
            (identical(other.startTime, _this.startTime) ||
                other.startTime == _this.startTime) &&
            (identical(other.durationMin, _this.durationMin) ||
                other.durationMin == _this.durationMin) &&
            (identical(other.mode, _this.mode) || other.mode == _this.mode) &&
            (identical(other.meetingUrl, _this.meetingUrl) ||
                other.meetingUrl == _this.meetingUrl) &&
            (identical(other.location, _this.location) ||
                other.location == _this.location) &&
            (identical(other.startsOn, _this.startsOn) ||
                other.startsOn == _this.startsOn) &&
            (identical(other.endsOn, _this.endsOn) ||
                other.endsOn == _this.endsOn) &&
            (identical(other.active, _this.active) ||
                other.active == _this.active));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ScheduleRule;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.markazId,
      _this.classGroupId,
      _this.weekday,
      _this.startTime,
      _this.durationMin,
      _this.mode,
      _this.meetingUrl,
      _this.location,
      _this.startsOn,
      _this.endsOn,
      _this.active,
    );
  }

  @override
  String toString() {
    final _this = this as ScheduleRule;
    return 'ScheduleRule(id: ${_this.id}, markazId: ${_this.markazId}, classGroupId: ${_this.classGroupId}, weekday: ${_this.weekday}, startTime: ${_this.startTime}, durationMin: ${_this.durationMin}, mode: ${_this.mode}, meetingUrl: ${_this.meetingUrl}, location: ${_this.location}, startsOn: ${_this.startsOn}, endsOn: ${_this.endsOn}, active: ${_this.active})';
  }
}

/// @nodoc
abstract mixin class $ScheduleRuleCopyWith<$Res> {
  factory $ScheduleRuleCopyWith(
    ScheduleRule value,
    $Res Function(ScheduleRule) _then,
  ) = _$ScheduleRuleCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String markazId,
    String classGroupId,
    int weekday,
    String startTime,
    int durationMin,
    ClassMode mode,
    String? meetingUrl,
    String? location,
    String startsOn,
    String? endsOn,
    bool active,
  });
}

/// @nodoc
class _$ScheduleRuleCopyWithImpl<$Res> implements $ScheduleRuleCopyWith<$Res> {
  _$ScheduleRuleCopyWithImpl(this._self, this._then);

  final ScheduleRule _self;
  final $Res Function(ScheduleRule) _then;

  /// Create a copy of ScheduleRule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? markazId = null,
    Object? classGroupId = null,
    Object? weekday = null,
    Object? startTime = null,
    Object? durationMin = null,
    Object? mode = null,
    Object? meetingUrl = freezed,
    Object? location = freezed,
    Object? startsOn = null,
    Object? endsOn = freezed,
    Object? active = null,
  }) {
    return _then(
      ScheduleRule(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        markazId: null == markazId
            ? _self.markazId
            : markazId // ignore: cast_nullable_to_non_nullable
                  as String,
        classGroupId: null == classGroupId
            ? _self.classGroupId
            : classGroupId // ignore: cast_nullable_to_non_nullable
                  as String,
        weekday: null == weekday
            ? _self.weekday
            : weekday // ignore: cast_nullable_to_non_nullable
                  as int,
        startTime: null == startTime
            ? _self.startTime
            : startTime // ignore: cast_nullable_to_non_nullable
                  as String,
        durationMin: null == durationMin
            ? _self.durationMin
            : durationMin // ignore: cast_nullable_to_non_nullable
                  as int,
        mode: null == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as ClassMode,
        meetingUrl: freezed == meetingUrl
            ? _self.meetingUrl
            : meetingUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _self.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        startsOn: null == startsOn
            ? _self.startsOn
            : startsOn // ignore: cast_nullable_to_non_nullable
                  as String,
        endsOn: freezed == endsOn
            ? _self.endsOn
            : endsOn // ignore: cast_nullable_to_non_nullable
                  as String?,
        active: null == active
            ? _self.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ScheduleRule].
extension ScheduleRulePatterns on ScheduleRule {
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

/// @nodoc
mixin _$ScheduleRuleCreate {
  /// Create a copy of ScheduleRuleCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ScheduleRuleCreateCopyWith<ScheduleRuleCreate> get copyWith =>
      _$ScheduleRuleCreateCopyWithImpl<ScheduleRuleCreate>(
        this as ScheduleRuleCreate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ScheduleRuleCreate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduleRuleCreate &&
            (identical(other.weekday, _this.weekday) ||
                other.weekday == _this.weekday) &&
            (identical(other.startTime, _this.startTime) ||
                other.startTime == _this.startTime) &&
            (identical(other.durationMin, _this.durationMin) ||
                other.durationMin == _this.durationMin) &&
            (identical(other.mode, _this.mode) || other.mode == _this.mode) &&
            (identical(other.meetingUrl, _this.meetingUrl) ||
                other.meetingUrl == _this.meetingUrl) &&
            (identical(other.location, _this.location) ||
                other.location == _this.location) &&
            (identical(other.startsOn, _this.startsOn) ||
                other.startsOn == _this.startsOn) &&
            (identical(other.endsOn, _this.endsOn) ||
                other.endsOn == _this.endsOn));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ScheduleRuleCreate;
    return Object.hash(
      runtimeType,
      _this.weekday,
      _this.startTime,
      _this.durationMin,
      _this.mode,
      _this.meetingUrl,
      _this.location,
      _this.startsOn,
      _this.endsOn,
    );
  }

  @override
  String toString() {
    final _this = this as ScheduleRuleCreate;
    return 'ScheduleRuleCreate(weekday: ${_this.weekday}, startTime: ${_this.startTime}, durationMin: ${_this.durationMin}, mode: ${_this.mode}, meetingUrl: ${_this.meetingUrl}, location: ${_this.location}, startsOn: ${_this.startsOn}, endsOn: ${_this.endsOn})';
  }
}

/// @nodoc
abstract mixin class $ScheduleRuleCreateCopyWith<$Res> {
  factory $ScheduleRuleCreateCopyWith(
    ScheduleRuleCreate value,
    $Res Function(ScheduleRuleCreate) _then,
  ) = _$ScheduleRuleCreateCopyWithImpl;
  @useResult
  $Res call({
    int weekday,
    String startTime,
    int durationMin,
    @JsonKey(includeIfNull: false) ClassMode? mode,
    @JsonKey(includeIfNull: false) String? meetingUrl,
    @JsonKey(includeIfNull: false) String? location,
    @JsonKey(includeIfNull: false) String? startsOn,
    @JsonKey(includeIfNull: false) String? endsOn,
  });
}

/// @nodoc
class _$ScheduleRuleCreateCopyWithImpl<$Res>
    implements $ScheduleRuleCreateCopyWith<$Res> {
  _$ScheduleRuleCreateCopyWithImpl(this._self, this._then);

  final ScheduleRuleCreate _self;
  final $Res Function(ScheduleRuleCreate) _then;

  /// Create a copy of ScheduleRuleCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weekday = null,
    Object? startTime = null,
    Object? durationMin = null,
    Object? mode = freezed,
    Object? meetingUrl = freezed,
    Object? location = freezed,
    Object? startsOn = freezed,
    Object? endsOn = freezed,
  }) {
    return _then(
      ScheduleRuleCreate(
        weekday: null == weekday
            ? _self.weekday
            : weekday // ignore: cast_nullable_to_non_nullable
                  as int,
        startTime: null == startTime
            ? _self.startTime
            : startTime // ignore: cast_nullable_to_non_nullable
                  as String,
        durationMin: null == durationMin
            ? _self.durationMin
            : durationMin // ignore: cast_nullable_to_non_nullable
                  as int,
        mode: freezed == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as ClassMode?,
        meetingUrl: freezed == meetingUrl
            ? _self.meetingUrl
            : meetingUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _self.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        startsOn: freezed == startsOn
            ? _self.startsOn
            : startsOn // ignore: cast_nullable_to_non_nullable
                  as String?,
        endsOn: freezed == endsOn
            ? _self.endsOn
            : endsOn // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ScheduleRuleCreate].
extension ScheduleRuleCreatePatterns on ScheduleRuleCreate {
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

/// @nodoc
mixin _$ScheduleRuleUpdate {
  /// Create a copy of ScheduleRuleUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ScheduleRuleUpdateCopyWith<ScheduleRuleUpdate> get copyWith =>
      _$ScheduleRuleUpdateCopyWithImpl<ScheduleRuleUpdate>(
        this as ScheduleRuleUpdate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ScheduleRuleUpdate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduleRuleUpdate &&
            (identical(other.weekday, _this.weekday) ||
                other.weekday == _this.weekday) &&
            (identical(other.startTime, _this.startTime) ||
                other.startTime == _this.startTime) &&
            (identical(other.durationMin, _this.durationMin) ||
                other.durationMin == _this.durationMin) &&
            (identical(other.mode, _this.mode) || other.mode == _this.mode) &&
            (identical(other.meetingUrl, _this.meetingUrl) ||
                other.meetingUrl == _this.meetingUrl) &&
            (identical(other.location, _this.location) ||
                other.location == _this.location) &&
            (identical(other.startsOn, _this.startsOn) ||
                other.startsOn == _this.startsOn) &&
            (identical(other.endsOn, _this.endsOn) ||
                other.endsOn == _this.endsOn));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ScheduleRuleUpdate;
    return Object.hash(
      runtimeType,
      _this.weekday,
      _this.startTime,
      _this.durationMin,
      _this.mode,
      _this.meetingUrl,
      _this.location,
      _this.startsOn,
      _this.endsOn,
    );
  }

  @override
  String toString() {
    final _this = this as ScheduleRuleUpdate;
    return 'ScheduleRuleUpdate(weekday: ${_this.weekday}, startTime: ${_this.startTime}, durationMin: ${_this.durationMin}, mode: ${_this.mode}, meetingUrl: ${_this.meetingUrl}, location: ${_this.location}, startsOn: ${_this.startsOn}, endsOn: ${_this.endsOn})';
  }
}

/// @nodoc
abstract mixin class $ScheduleRuleUpdateCopyWith<$Res> {
  factory $ScheduleRuleUpdateCopyWith(
    ScheduleRuleUpdate value,
    $Res Function(ScheduleRuleUpdate) _then,
  ) = _$ScheduleRuleUpdateCopyWithImpl;
  @useResult
  $Res call({
    @JsonKey(includeIfNull: false) int? weekday,
    @JsonKey(includeIfNull: false) String? startTime,
    @JsonKey(includeIfNull: false) int? durationMin,
    @JsonKey(includeIfNull: false) ClassMode? mode,
    @JsonKey(includeIfNull: false) String? meetingUrl,
    @JsonKey(includeIfNull: false) String? location,
    @JsonKey(includeIfNull: false) String? startsOn,
    @JsonKey(includeIfNull: false) String? endsOn,
  });
}

/// @nodoc
class _$ScheduleRuleUpdateCopyWithImpl<$Res>
    implements $ScheduleRuleUpdateCopyWith<$Res> {
  _$ScheduleRuleUpdateCopyWithImpl(this._self, this._then);

  final ScheduleRuleUpdate _self;
  final $Res Function(ScheduleRuleUpdate) _then;

  /// Create a copy of ScheduleRuleUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weekday = freezed,
    Object? startTime = freezed,
    Object? durationMin = freezed,
    Object? mode = freezed,
    Object? meetingUrl = freezed,
    Object? location = freezed,
    Object? startsOn = freezed,
    Object? endsOn = freezed,
  }) {
    return _then(
      ScheduleRuleUpdate(
        weekday: freezed == weekday
            ? _self.weekday
            : weekday // ignore: cast_nullable_to_non_nullable
                  as int?,
        startTime: freezed == startTime
            ? _self.startTime
            : startTime // ignore: cast_nullable_to_non_nullable
                  as String?,
        durationMin: freezed == durationMin
            ? _self.durationMin
            : durationMin // ignore: cast_nullable_to_non_nullable
                  as int?,
        mode: freezed == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as ClassMode?,
        meetingUrl: freezed == meetingUrl
            ? _self.meetingUrl
            : meetingUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _self.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        startsOn: freezed == startsOn
            ? _self.startsOn
            : startsOn // ignore: cast_nullable_to_non_nullable
                  as String?,
        endsOn: freezed == endsOn
            ? _self.endsOn
            : endsOn // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ScheduleRuleUpdate].
extension ScheduleRuleUpdatePatterns on ScheduleRuleUpdate {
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

/// @nodoc
mixin _$SessionCancel {
  /// Create a copy of SessionCancel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SessionCancelCopyWith<SessionCancel> get copyWith =>
      _$SessionCancelCopyWithImpl<SessionCancel>(
        this as SessionCancel,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as SessionCancel;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SessionCancel &&
            (identical(other.reason, _this.reason) ||
                other.reason == _this.reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as SessionCancel;
    return Object.hash(runtimeType, _this.reason);
  }

  @override
  String toString() {
    final _this = this as SessionCancel;
    return 'SessionCancel(reason: ${_this.reason})';
  }
}

/// @nodoc
abstract mixin class $SessionCancelCopyWith<$Res> {
  factory $SessionCancelCopyWith(
    SessionCancel value,
    $Res Function(SessionCancel) _then,
  ) = _$SessionCancelCopyWithImpl;
  @useResult
  $Res call({@JsonKey(includeIfNull: false) String? reason});
}

/// @nodoc
class _$SessionCancelCopyWithImpl<$Res>
    implements $SessionCancelCopyWith<$Res> {
  _$SessionCancelCopyWithImpl(this._self, this._then);

  final SessionCancel _self;
  final $Res Function(SessionCancel) _then;

  /// Create a copy of SessionCancel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? reason = freezed}) {
    return _then(
      SessionCancel(
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [SessionCancel].
extension SessionCancelPatterns on SessionCancel {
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

/// @nodoc
mixin _$SessionHifz {
  /// Create a copy of SessionHifz
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SessionHifzCopyWith<SessionHifz> get copyWith =>
      _$SessionHifzCopyWithImpl<SessionHifz>(this as SessionHifz, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as SessionHifz;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SessionHifz &&
            (identical(other.date, _this.date) || other.date == _this.date) &&
            (identical(other.canLog, _this.canLog) ||
                other.canLog == _this.canLog) &&
            const DeepCollectionEquality().equals(other.items, _this.items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as SessionHifz;
    return Object.hash(
      runtimeType,
      _this.date,
      _this.canLog,
      const DeepCollectionEquality().hash(_this.items),
    );
  }

  @override
  String toString() {
    final _this = this as SessionHifz;
    return 'SessionHifz(date: ${_this.date}, canLog: ${_this.canLog}, items: ${_this.items})';
  }
}

/// @nodoc
abstract mixin class $SessionHifzCopyWith<$Res> {
  factory $SessionHifzCopyWith(
    SessionHifz value,
    $Res Function(SessionHifz) _then,
  ) = _$SessionHifzCopyWithImpl;
  @useResult
  $Res call({String date, bool canLog, List<HifzRecord> items});
}

/// @nodoc
class _$SessionHifzCopyWithImpl<$Res> implements $SessionHifzCopyWith<$Res> {
  _$SessionHifzCopyWithImpl(this._self, this._then);

  final SessionHifz _self;
  final $Res Function(SessionHifz) _then;

  /// Create a copy of SessionHifz
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? canLog = null,
    Object? items = null,
  }) {
    return _then(
      SessionHifz(
        date: null == date
            ? _self.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String,
        canLog: null == canLog
            ? _self.canLog
            : canLog // ignore: cast_nullable_to_non_nullable
                  as bool,
        items: null == items
            ? _self.items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<HifzRecord>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [SessionHifz].
extension SessionHifzPatterns on SessionHifz {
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

/// @nodoc
mixin _$SessionsToday {
  /// Create a copy of SessionsToday
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SessionsTodayCopyWith<SessionsToday> get copyWith =>
      _$SessionsTodayCopyWithImpl<SessionsToday>(
        this as SessionsToday,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as SessionsToday;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SessionsToday &&
            (identical(other.scheduled, _this.scheduled) ||
                other.scheduled == _this.scheduled) &&
            (identical(other.live, _this.live) || other.live == _this.live) &&
            (identical(other.done, _this.done) || other.done == _this.done) &&
            (identical(other.cancelled, _this.cancelled) ||
                other.cancelled == _this.cancelled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as SessionsToday;
    return Object.hash(
      runtimeType,
      _this.scheduled,
      _this.live,
      _this.done,
      _this.cancelled,
    );
  }

  @override
  String toString() {
    final _this = this as SessionsToday;
    return 'SessionsToday(scheduled: ${_this.scheduled}, live: ${_this.live}, done: ${_this.done}, cancelled: ${_this.cancelled})';
  }
}

/// @nodoc
abstract mixin class $SessionsTodayCopyWith<$Res> {
  factory $SessionsTodayCopyWith(
    SessionsToday value,
    $Res Function(SessionsToday) _then,
  ) = _$SessionsTodayCopyWithImpl;
  @useResult
  $Res call({int scheduled, int live, int done, int cancelled});
}

/// @nodoc
class _$SessionsTodayCopyWithImpl<$Res>
    implements $SessionsTodayCopyWith<$Res> {
  _$SessionsTodayCopyWithImpl(this._self, this._then);

  final SessionsToday _self;
  final $Res Function(SessionsToday) _then;

  /// Create a copy of SessionsToday
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? scheduled = null,
    Object? live = null,
    Object? done = null,
    Object? cancelled = null,
  }) {
    return _then(
      SessionsToday(
        scheduled: null == scheduled
            ? _self.scheduled
            : scheduled // ignore: cast_nullable_to_non_nullable
                  as int,
        live: null == live
            ? _self.live
            : live // ignore: cast_nullable_to_non_nullable
                  as int,
        done: null == done
            ? _self.done
            : done // ignore: cast_nullable_to_non_nullable
                  as int,
        cancelled: null == cancelled
            ? _self.cancelled
            : cancelled // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [SessionsToday].
extension SessionsTodayPatterns on SessionsToday {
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

/// @nodoc
mixin _$SessionUpdate {
  /// Create a copy of SessionUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SessionUpdateCopyWith<SessionUpdate> get copyWith =>
      _$SessionUpdateCopyWithImpl<SessionUpdate>(
        this as SessionUpdate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as SessionUpdate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SessionUpdate &&
            (identical(other.startsAt, _this.startsAt) ||
                other.startsAt == _this.startsAt) &&
            (identical(other.durationMin, _this.durationMin) ||
                other.durationMin == _this.durationMin) &&
            (identical(other.tutorId, _this.tutorId) ||
                other.tutorId == _this.tutorId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as SessionUpdate;
    return Object.hash(
      runtimeType,
      _this.startsAt,
      _this.durationMin,
      _this.tutorId,
    );
  }

  @override
  String toString() {
    final _this = this as SessionUpdate;
    return 'SessionUpdate(startsAt: ${_this.startsAt}, durationMin: ${_this.durationMin}, tutorId: ${_this.tutorId})';
  }
}

/// @nodoc
abstract mixin class $SessionUpdateCopyWith<$Res> {
  factory $SessionUpdateCopyWith(
    SessionUpdate value,
    $Res Function(SessionUpdate) _then,
  ) = _$SessionUpdateCopyWithImpl;
  @useResult
  $Res call({
    @JsonKey(includeIfNull: false) DateTime? startsAt,
    @JsonKey(includeIfNull: false) int? durationMin,
    @JsonKey(includeIfNull: false) String? tutorId,
  });
}

/// @nodoc
class _$SessionUpdateCopyWithImpl<$Res>
    implements $SessionUpdateCopyWith<$Res> {
  _$SessionUpdateCopyWithImpl(this._self, this._then);

  final SessionUpdate _self;
  final $Res Function(SessionUpdate) _then;

  /// Create a copy of SessionUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startsAt = freezed,
    Object? durationMin = freezed,
    Object? tutorId = freezed,
  }) {
    return _then(
      SessionUpdate(
        startsAt: freezed == startsAt
            ? _self.startsAt
            : startsAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        durationMin: freezed == durationMin
            ? _self.durationMin
            : durationMin // ignore: cast_nullable_to_non_nullable
                  as int?,
        tutorId: freezed == tutorId
            ? _self.tutorId
            : tutorId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [SessionUpdate].
extension SessionUpdatePatterns on SessionUpdate {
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

/// @nodoc
mixin _$Student {
  /// Create a copy of Student
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StudentCopyWith<Student> get copyWith =>
      _$StudentCopyWithImpl<Student>(this as Student, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as Student;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Student &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.firstName, _this.firstName) ||
                other.firstName == _this.firstName) &&
            (identical(other.lastName, _this.lastName) ||
                other.lastName == _this.lastName) &&
            (identical(other.imageUrl, _this.imageUrl) ||
                other.imageUrl == _this.imageUrl) &&
            const DeepCollectionEquality().equals(
              other.enrollments,
              _this.enrollments,
            ) &&
            const DeepCollectionEquality().equals(
              other.progress,
              _this.progress,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as Student;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.firstName,
      _this.lastName,
      _this.imageUrl,
      const DeepCollectionEquality().hash(_this.enrollments),
      const DeepCollectionEquality().hash(_this.progress),
    );
  }

  @override
  String toString() {
    final _this = this as Student;
    return 'Student(id: ${_this.id}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, imageUrl: ${_this.imageUrl}, enrollments: ${_this.enrollments}, progress: ${_this.progress})';
  }
}

/// @nodoc
abstract mixin class $StudentCopyWith<$Res> {
  factory $StudentCopyWith(Student value, $Res Function(Student) _then) =
      _$StudentCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String? firstName,
    String? lastName,
    String? imageUrl,
    List<StudentEnrollment> enrollments,
    List<StudentProgress> progress,
  });
}

/// @nodoc
class _$StudentCopyWithImpl<$Res> implements $StudentCopyWith<$Res> {
  _$StudentCopyWithImpl(this._self, this._then);

  final Student _self;
  final $Res Function(Student) _then;

  /// Create a copy of Student
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? imageUrl = freezed,
    Object? enrollments = null,
    Object? progress = null,
  }) {
    return _then(
      Student(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        firstName: freezed == firstName
            ? _self.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastName: freezed == lastName
            ? _self.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String?,
        imageUrl: freezed == imageUrl
            ? _self.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        enrollments: null == enrollments
            ? _self.enrollments
            : enrollments // ignore: cast_nullable_to_non_nullable
                  as List<StudentEnrollment>,
        progress: null == progress
            ? _self.progress
            : progress // ignore: cast_nullable_to_non_nullable
                  as List<StudentProgress>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [Student].
extension StudentPatterns on Student {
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

/// @nodoc
mixin _$StudentDetail {
  /// Create a copy of StudentDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StudentDetailCopyWith<StudentDetail> get copyWith =>
      _$StudentDetailCopyWithImpl<StudentDetail>(
        this as StudentDetail,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as StudentDetail;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StudentDetail &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.firstName, _this.firstName) ||
                other.firstName == _this.firstName) &&
            (identical(other.lastName, _this.lastName) ||
                other.lastName == _this.lastName) &&
            (identical(other.imageUrl, _this.imageUrl) ||
                other.imageUrl == _this.imageUrl) &&
            const DeepCollectionEquality().equals(
              other.enrollments,
              _this.enrollments,
            ) &&
            const DeepCollectionEquality().equals(
              other.progress,
              _this.progress,
            ) &&
            const DeepCollectionEquality().equals(
              other.parentLinks,
              _this.parentLinks,
            ) &&
            (identical(other.attendedLast30Days, _this.attendedLast30Days) ||
                other.attendedLast30Days == _this.attendedLast30Days) &&
            (identical(other.markedLast30Days, _this.markedLast30Days) ||
                other.markedLast30Days == _this.markedLast30Days));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as StudentDetail;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.firstName,
      _this.lastName,
      _this.imageUrl,
      const DeepCollectionEquality().hash(_this.enrollments),
      const DeepCollectionEquality().hash(_this.progress),
      const DeepCollectionEquality().hash(_this.parentLinks),
      _this.attendedLast30Days,
      _this.markedLast30Days,
    );
  }

  @override
  String toString() {
    final _this = this as StudentDetail;
    return 'StudentDetail(id: ${_this.id}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, imageUrl: ${_this.imageUrl}, enrollments: ${_this.enrollments}, progress: ${_this.progress}, parentLinks: ${_this.parentLinks}, attendedLast30Days: ${_this.attendedLast30Days}, markedLast30Days: ${_this.markedLast30Days})';
  }
}

/// @nodoc
abstract mixin class $StudentDetailCopyWith<$Res> {
  factory $StudentDetailCopyWith(
    StudentDetail value,
    $Res Function(StudentDetail) _then,
  ) = _$StudentDetailCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String? firstName,
    String? lastName,
    String? imageUrl,
    List<StudentEnrollment> enrollments,
    List<StudentProgress> progress,
    List<Guardian> parentLinks,
    int attendedLast30Days,
    int markedLast30Days,
  });
}

/// @nodoc
class _$StudentDetailCopyWithImpl<$Res>
    implements $StudentDetailCopyWith<$Res> {
  _$StudentDetailCopyWithImpl(this._self, this._then);

  final StudentDetail _self;
  final $Res Function(StudentDetail) _then;

  /// Create a copy of StudentDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? imageUrl = freezed,
    Object? enrollments = null,
    Object? progress = null,
    Object? parentLinks = null,
    Object? attendedLast30Days = null,
    Object? markedLast30Days = null,
  }) {
    return _then(
      StudentDetail(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        firstName: freezed == firstName
            ? _self.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastName: freezed == lastName
            ? _self.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String?,
        imageUrl: freezed == imageUrl
            ? _self.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        enrollments: null == enrollments
            ? _self.enrollments
            : enrollments // ignore: cast_nullable_to_non_nullable
                  as List<StudentEnrollment>,
        progress: null == progress
            ? _self.progress
            : progress // ignore: cast_nullable_to_non_nullable
                  as List<StudentProgress>,
        parentLinks: null == parentLinks
            ? _self.parentLinks
            : parentLinks // ignore: cast_nullable_to_non_nullable
                  as List<Guardian>,
        attendedLast30Days: null == attendedLast30Days
            ? _self.attendedLast30Days
            : attendedLast30Days // ignore: cast_nullable_to_non_nullable
                  as int,
        markedLast30Days: null == markedLast30Days
            ? _self.markedLast30Days
            : markedLast30Days // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [StudentDetail].
extension StudentDetailPatterns on StudentDetail {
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

/// @nodoc
mixin _$StudentEnrollment {
  /// Create a copy of StudentEnrollment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StudentEnrollmentCopyWith<StudentEnrollment> get copyWith =>
      _$StudentEnrollmentCopyWithImpl<StudentEnrollment>(
        this as StudentEnrollment,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as StudentEnrollment;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StudentEnrollment &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.classGroupId, _this.classGroupId) ||
                other.classGroupId == _this.classGroupId) &&
            (identical(other.active, _this.active) ||
                other.active == _this.active) &&
            (identical(other.enrolledAt, _this.enrolledAt) ||
                other.enrolledAt == _this.enrolledAt) &&
            (identical(other.endedAt, _this.endedAt) ||
                other.endedAt == _this.endedAt) &&
            (identical(other.classGroup, _this.classGroup) ||
                other.classGroup == _this.classGroup));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as StudentEnrollment;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.classGroupId,
      _this.active,
      _this.enrolledAt,
      _this.endedAt,
      _this.classGroup,
    );
  }

  @override
  String toString() {
    final _this = this as StudentEnrollment;
    return 'StudentEnrollment(id: ${_this.id}, classGroupId: ${_this.classGroupId}, active: ${_this.active}, enrolledAt: ${_this.enrolledAt}, endedAt: ${_this.endedAt}, classGroup: ${_this.classGroup})';
  }
}

/// @nodoc
abstract mixin class $StudentEnrollmentCopyWith<$Res> {
  factory $StudentEnrollmentCopyWith(
    StudentEnrollment value,
    $Res Function(StudentEnrollment) _then,
  ) = _$StudentEnrollmentCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String classGroupId,
    bool active,
    DateTime enrolledAt,
    DateTime? endedAt,
    ClassGroupSummary classGroup,
  });

  $ClassGroupSummaryCopyWith<$Res> get classGroup;
}

/// @nodoc
class _$StudentEnrollmentCopyWithImpl<$Res>
    implements $StudentEnrollmentCopyWith<$Res> {
  _$StudentEnrollmentCopyWithImpl(this._self, this._then);

  final StudentEnrollment _self;
  final $Res Function(StudentEnrollment) _then;

  /// Create a copy of StudentEnrollment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? classGroupId = null,
    Object? active = null,
    Object? enrolledAt = null,
    Object? endedAt = freezed,
    Object? classGroup = null,
  }) {
    return _then(
      StudentEnrollment(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        classGroupId: null == classGroupId
            ? _self.classGroupId
            : classGroupId // ignore: cast_nullable_to_non_nullable
                  as String,
        active: null == active
            ? _self.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool,
        enrolledAt: null == enrolledAt
            ? _self.enrolledAt
            : enrolledAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        endedAt: freezed == endedAt
            ? _self.endedAt
            : endedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        classGroup: null == classGroup
            ? _self.classGroup
            : classGroup // ignore: cast_nullable_to_non_nullable
                  as ClassGroupSummary,
      ),
    );
  }

  /// Create a copy of StudentEnrollment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ClassGroupSummaryCopyWith<$Res> get classGroup {
    return $ClassGroupSummaryCopyWith<$Res>(_self.classGroup, (value) {
      return _then(_self.copyWith(classGroup: value));
    });
  }
}

/// Adds pattern-matching-related methods to [StudentEnrollment].
extension StudentEnrollmentPatterns on StudentEnrollment {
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

/// @nodoc
mixin _$StudentPage {
  /// Create a copy of StudentPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StudentPageCopyWith<StudentPage> get copyWith =>
      _$StudentPageCopyWithImpl<StudentPage>(this as StudentPage, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as StudentPage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StudentPage &&
            const DeepCollectionEquality().equals(other.items, _this.items) &&
            (identical(other.nextCursor, _this.nextCursor) ||
                other.nextCursor == _this.nextCursor) &&
            (identical(other.total, _this.total) ||
                other.total == _this.total));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as StudentPage;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.items),
      _this.nextCursor,
      _this.total,
    );
  }

  @override
  String toString() {
    final _this = this as StudentPage;
    return 'StudentPage(items: ${_this.items}, nextCursor: ${_this.nextCursor}, total: ${_this.total})';
  }
}

/// @nodoc
abstract mixin class $StudentPageCopyWith<$Res> {
  factory $StudentPageCopyWith(
    StudentPage value,
    $Res Function(StudentPage) _then,
  ) = _$StudentPageCopyWithImpl;
  @useResult
  $Res call({List<Student> items, String? nextCursor, int total});
}

/// @nodoc
class _$StudentPageCopyWithImpl<$Res> implements $StudentPageCopyWith<$Res> {
  _$StudentPageCopyWithImpl(this._self, this._then);

  final StudentPage _self;
  final $Res Function(StudentPage) _then;

  /// Create a copy of StudentPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? nextCursor = freezed,
    Object? total = null,
  }) {
    return _then(
      StudentPage(
        items: null == items
            ? _self.items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<Student>,
        nextCursor: freezed == nextCursor
            ? _self.nextCursor
            : nextCursor // ignore: cast_nullable_to_non_nullable
                  as String?,
        total: null == total
            ? _self.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [StudentPage].
extension StudentPagePatterns on StudentPage {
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

/// @nodoc
mixin _$StudentProgress {
  /// Create a copy of StudentProgress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StudentProgressCopyWith<StudentProgress> get copyWith =>
      _$StudentProgressCopyWithImpl<StudentProgress>(
        this as StudentProgress,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as StudentProgress;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StudentProgress &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.markazId, _this.markazId) ||
                other.markazId == _this.markazId) &&
            (identical(other.studentId, _this.studentId) ||
                other.studentId == _this.studentId) &&
            (identical(other.courseId, _this.courseId) ||
                other.courseId == _this.courseId) &&
            (identical(other.percent, _this.percent) ||
                other.percent == _this.percent) &&
            (identical(other.currentSurah, _this.currentSurah) ||
                other.currentSurah == _this.currentSurah) &&
            (identical(other.currentAyah, _this.currentAyah) ||
                other.currentAyah == _this.currentAyah) &&
            (identical(other.juzCompleted, _this.juzCompleted) ||
                other.juzCompleted == _this.juzCompleted) &&
            (identical(other.attendanceRate, _this.attendanceRate) ||
                other.attendanceRate == _this.attendanceRate) &&
            (identical(other.updatedAt, _this.updatedAt) ||
                other.updatedAt == _this.updatedAt) &&
            (identical(other.course, _this.course) ||
                other.course == _this.course));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as StudentProgress;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.markazId,
      _this.studentId,
      _this.courseId,
      _this.percent,
      _this.currentSurah,
      _this.currentAyah,
      _this.juzCompleted,
      _this.attendanceRate,
      _this.updatedAt,
      _this.course,
    );
  }

  @override
  String toString() {
    final _this = this as StudentProgress;
    return 'StudentProgress(id: ${_this.id}, markazId: ${_this.markazId}, studentId: ${_this.studentId}, courseId: ${_this.courseId}, percent: ${_this.percent}, currentSurah: ${_this.currentSurah}, currentAyah: ${_this.currentAyah}, juzCompleted: ${_this.juzCompleted}, attendanceRate: ${_this.attendanceRate}, updatedAt: ${_this.updatedAt}, course: ${_this.course})';
  }
}

/// @nodoc
abstract mixin class $StudentProgressCopyWith<$Res> {
  factory $StudentProgressCopyWith(
    StudentProgress value,
    $Res Function(StudentProgress) _then,
  ) = _$StudentProgressCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String markazId,
    String studentId,
    String courseId,
    int percent,
    int? currentSurah,
    int? currentAyah,
    int juzCompleted,
    int? attendanceRate,
    DateTime updatedAt,
    CourseSummary course,
  });

  $CourseSummaryCopyWith<$Res> get course;
}

/// @nodoc
class _$StudentProgressCopyWithImpl<$Res>
    implements $StudentProgressCopyWith<$Res> {
  _$StudentProgressCopyWithImpl(this._self, this._then);

  final StudentProgress _self;
  final $Res Function(StudentProgress) _then;

  /// Create a copy of StudentProgress
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? markazId = null,
    Object? studentId = null,
    Object? courseId = null,
    Object? percent = null,
    Object? currentSurah = freezed,
    Object? currentAyah = freezed,
    Object? juzCompleted = null,
    Object? attendanceRate = freezed,
    Object? updatedAt = null,
    Object? course = null,
  }) {
    return _then(
      StudentProgress(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        markazId: null == markazId
            ? _self.markazId
            : markazId // ignore: cast_nullable_to_non_nullable
                  as String,
        studentId: null == studentId
            ? _self.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as String,
        courseId: null == courseId
            ? _self.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as String,
        percent: null == percent
            ? _self.percent
            : percent // ignore: cast_nullable_to_non_nullable
                  as int,
        currentSurah: freezed == currentSurah
            ? _self.currentSurah
            : currentSurah // ignore: cast_nullable_to_non_nullable
                  as int?,
        currentAyah: freezed == currentAyah
            ? _self.currentAyah
            : currentAyah // ignore: cast_nullable_to_non_nullable
                  as int?,
        juzCompleted: null == juzCompleted
            ? _self.juzCompleted
            : juzCompleted // ignore: cast_nullable_to_non_nullable
                  as int,
        attendanceRate: freezed == attendanceRate
            ? _self.attendanceRate
            : attendanceRate // ignore: cast_nullable_to_non_nullable
                  as int?,
        updatedAt: null == updatedAt
            ? _self.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        course: null == course
            ? _self.course
            : course // ignore: cast_nullable_to_non_nullable
                  as CourseSummary,
      ),
    );
  }

  /// Create a copy of StudentProgress
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CourseSummaryCopyWith<$Res> get course {
    return $CourseSummaryCopyWith<$Res>(_self.course, (value) {
      return _then(_self.copyWith(course: value));
    });
  }
}

/// Adds pattern-matching-related methods to [StudentProgress].
extension StudentProgressPatterns on StudentProgress {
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

/// @nodoc
mixin _$StudentProgressPage {
  /// Create a copy of StudentProgressPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StudentProgressPageCopyWith<StudentProgressPage> get copyWith =>
      _$StudentProgressPageCopyWithImpl<StudentProgressPage>(
        this as StudentProgressPage,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as StudentProgressPage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StudentProgressPage &&
            const DeepCollectionEquality().equals(other.items, _this.items) &&
            (identical(other.nextCursor, _this.nextCursor) ||
                other.nextCursor == _this.nextCursor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as StudentProgressPage;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.items),
      _this.nextCursor,
    );
  }

  @override
  String toString() {
    final _this = this as StudentProgressPage;
    return 'StudentProgressPage(items: ${_this.items}, nextCursor: ${_this.nextCursor})';
  }
}

/// @nodoc
abstract mixin class $StudentProgressPageCopyWith<$Res> {
  factory $StudentProgressPageCopyWith(
    StudentProgressPage value,
    $Res Function(StudentProgressPage) _then,
  ) = _$StudentProgressPageCopyWithImpl;
  @useResult
  $Res call({List<StudentProgress> items, String? nextCursor});
}

/// @nodoc
class _$StudentProgressPageCopyWithImpl<$Res>
    implements $StudentProgressPageCopyWith<$Res> {
  _$StudentProgressPageCopyWithImpl(this._self, this._then);

  final StudentProgressPage _self;
  final $Res Function(StudentProgressPage) _then;

  /// Create a copy of StudentProgressPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null, Object? nextCursor = freezed}) {
    return _then(
      StudentProgressPage(
        items: null == items
            ? _self.items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<StudentProgress>,
        nextCursor: freezed == nextCursor
            ? _self.nextCursor
            : nextCursor // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [StudentProgressPage].
extension StudentProgressPagePatterns on StudentProgressPage {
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

/// @nodoc
mixin _$Subscription {
  /// Create a copy of Subscription
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubscriptionCopyWith<Subscription> get copyWith =>
      _$SubscriptionCopyWithImpl<Subscription>(
        this as Subscription,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as Subscription;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Subscription &&
            (identical(other.status, _this.status) ||
                other.status == _this.status) &&
            (identical(other.trialEndsAt, _this.trialEndsAt) ||
                other.trialEndsAt == _this.trialEndsAt) &&
            (identical(other.currentPeriodEnd, _this.currentPeriodEnd) ||
                other.currentPeriodEnd == _this.currentPeriodEnd) &&
            (identical(other.pastDueSince, _this.pastDueSince) ||
                other.pastDueSince == _this.pastDueSince) &&
            (identical(other.cancelAtPeriodEnd, _this.cancelAtPeriodEnd) ||
                other.cancelAtPeriodEnd == _this.cancelAtPeriodEnd) &&
            (identical(other.plan, _this.plan) || other.plan == _this.plan));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as Subscription;
    return Object.hash(
      runtimeType,
      _this.status,
      _this.trialEndsAt,
      _this.currentPeriodEnd,
      _this.pastDueSince,
      _this.cancelAtPeriodEnd,
      _this.plan,
    );
  }

  @override
  String toString() {
    final _this = this as Subscription;
    return 'Subscription(status: ${_this.status}, trialEndsAt: ${_this.trialEndsAt}, currentPeriodEnd: ${_this.currentPeriodEnd}, pastDueSince: ${_this.pastDueSince}, cancelAtPeriodEnd: ${_this.cancelAtPeriodEnd}, plan: ${_this.plan})';
  }
}

/// @nodoc
abstract mixin class $SubscriptionCopyWith<$Res> {
  factory $SubscriptionCopyWith(
    Subscription value,
    $Res Function(Subscription) _then,
  ) = _$SubscriptionCopyWithImpl;
  @useResult
  $Res call({
    SubscriptionStatus status,
    DateTime? trialEndsAt,
    DateTime? currentPeriodEnd,
    DateTime? pastDueSince,
    bool cancelAtPeriodEnd,
    PlanSummary plan,
  });

  $PlanSummaryCopyWith<$Res> get plan;
}

/// @nodoc
class _$SubscriptionCopyWithImpl<$Res> implements $SubscriptionCopyWith<$Res> {
  _$SubscriptionCopyWithImpl(this._self, this._then);

  final Subscription _self;
  final $Res Function(Subscription) _then;

  /// Create a copy of Subscription
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? trialEndsAt = freezed,
    Object? currentPeriodEnd = freezed,
    Object? pastDueSince = freezed,
    Object? cancelAtPeriodEnd = null,
    Object? plan = null,
  }) {
    return _then(
      Subscription(
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as SubscriptionStatus,
        trialEndsAt: freezed == trialEndsAt
            ? _self.trialEndsAt
            : trialEndsAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        currentPeriodEnd: freezed == currentPeriodEnd
            ? _self.currentPeriodEnd
            : currentPeriodEnd // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        pastDueSince: freezed == pastDueSince
            ? _self.pastDueSince
            : pastDueSince // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        cancelAtPeriodEnd: null == cancelAtPeriodEnd
            ? _self.cancelAtPeriodEnd
            : cancelAtPeriodEnd // ignore: cast_nullable_to_non_nullable
                  as bool,
        plan: null == plan
            ? _self.plan
            : plan // ignore: cast_nullable_to_non_nullable
                  as PlanSummary,
      ),
    );
  }

  /// Create a copy of Subscription
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PlanSummaryCopyWith<$Res> get plan {
    return $PlanSummaryCopyWith<$Res>(_self.plan, (value) {
      return _then(_self.copyWith(plan: value));
    });
  }
}

/// Adds pattern-matching-related methods to [Subscription].
extension SubscriptionPatterns on Subscription {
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

/// @nodoc
mixin _$SubscriptionUsage {
  /// Create a copy of SubscriptionUsage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubscriptionUsageCopyWith<SubscriptionUsage> get copyWith =>
      _$SubscriptionUsageCopyWithImpl<SubscriptionUsage>(
        this as SubscriptionUsage,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as SubscriptionUsage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubscriptionUsage &&
            (identical(other.status, _this.status) ||
                other.status == _this.status) &&
            (identical(other.trialEndsAt, _this.trialEndsAt) ||
                other.trialEndsAt == _this.trialEndsAt) &&
            (identical(other.plan, _this.plan) || other.plan == _this.plan) &&
            (identical(other.used, _this.used) || other.used == _this.used));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as SubscriptionUsage;
    return Object.hash(
      runtimeType,
      _this.status,
      _this.trialEndsAt,
      _this.plan,
      _this.used,
    );
  }

  @override
  String toString() {
    final _this = this as SubscriptionUsage;
    return 'SubscriptionUsage(status: ${_this.status}, trialEndsAt: ${_this.trialEndsAt}, plan: ${_this.plan}, used: ${_this.used})';
  }
}

/// @nodoc
abstract mixin class $SubscriptionUsageCopyWith<$Res> {
  factory $SubscriptionUsageCopyWith(
    SubscriptionUsage value,
    $Res Function(SubscriptionUsage) _then,
  ) = _$SubscriptionUsageCopyWithImpl;
  @useResult
  $Res call({
    SubscriptionStatus status,
    DateTime? trialEndsAt,
    PlanSummary plan,
    PlanUsage used,
  });

  $PlanSummaryCopyWith<$Res> get plan;
  $PlanUsageCopyWith<$Res> get used;
}

/// @nodoc
class _$SubscriptionUsageCopyWithImpl<$Res>
    implements $SubscriptionUsageCopyWith<$Res> {
  _$SubscriptionUsageCopyWithImpl(this._self, this._then);

  final SubscriptionUsage _self;
  final $Res Function(SubscriptionUsage) _then;

  /// Create a copy of SubscriptionUsage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? trialEndsAt = freezed,
    Object? plan = null,
    Object? used = null,
  }) {
    return _then(
      SubscriptionUsage(
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as SubscriptionStatus,
        trialEndsAt: freezed == trialEndsAt
            ? _self.trialEndsAt
            : trialEndsAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        plan: null == plan
            ? _self.plan
            : plan // ignore: cast_nullable_to_non_nullable
                  as PlanSummary,
        used: null == used
            ? _self.used
            : used // ignore: cast_nullable_to_non_nullable
                  as PlanUsage,
      ),
    );
  }

  /// Create a copy of SubscriptionUsage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PlanSummaryCopyWith<$Res> get plan {
    return $PlanSummaryCopyWith<$Res>(_self.plan, (value) {
      return _then(_self.copyWith(plan: value));
    });
  }

  /// Create a copy of SubscriptionUsage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PlanUsageCopyWith<$Res> get used {
    return $PlanUsageCopyWith<$Res>(_self.used, (value) {
      return _then(_self.copyWith(used: value));
    });
  }
}

/// Adds pattern-matching-related methods to [SubscriptionUsage].
extension SubscriptionUsagePatterns on SubscriptionUsage {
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

/// @nodoc
mixin _$SupportTicket {
  /// Create a copy of SupportTicket
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SupportTicketCopyWith<SupportTicket> get copyWith =>
      _$SupportTicketCopyWithImpl<SupportTicket>(
        this as SupportTicket,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as SupportTicket;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SupportTicket &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.markazId, _this.markazId) ||
                other.markazId == _this.markazId) &&
            (identical(other.userId, _this.userId) ||
                other.userId == _this.userId) &&
            (identical(other.subject, _this.subject) ||
                other.subject == _this.subject) &&
            (identical(other.status, _this.status) ||
                other.status == _this.status) &&
            (identical(other.priority, _this.priority) ||
                other.priority == _this.priority) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) ||
                other.updatedAt == _this.updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as SupportTicket;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.markazId,
      _this.userId,
      _this.subject,
      _this.status,
      _this.priority,
      _this.createdAt,
      _this.updatedAt,
    );
  }

  @override
  String toString() {
    final _this = this as SupportTicket;
    return 'SupportTicket(id: ${_this.id}, markazId: ${_this.markazId}, userId: ${_this.userId}, subject: ${_this.subject}, status: ${_this.status}, priority: ${_this.priority}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
  }
}

/// @nodoc
abstract mixin class $SupportTicketCopyWith<$Res> {
  factory $SupportTicketCopyWith(
    SupportTicket value,
    $Res Function(SupportTicket) _then,
  ) = _$SupportTicketCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String? markazId,
    String userId,
    String subject,
    TicketStatus status,
    TicketPriority priority,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class _$SupportTicketCopyWithImpl<$Res>
    implements $SupportTicketCopyWith<$Res> {
  _$SupportTicketCopyWithImpl(this._self, this._then);

  final SupportTicket _self;
  final $Res Function(SupportTicket) _then;

  /// Create a copy of SupportTicket
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? markazId = freezed,
    Object? userId = null,
    Object? subject = null,
    Object? status = null,
    Object? priority = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      SupportTicket(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        markazId: freezed == markazId
            ? _self.markazId
            : markazId // ignore: cast_nullable_to_non_nullable
                  as String?,
        userId: null == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        subject: null == subject
            ? _self.subject
            : subject // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as TicketStatus,
        priority: null == priority
            ? _self.priority
            : priority // ignore: cast_nullable_to_non_nullable
                  as TicketPriority,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _self.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [SupportTicket].
extension SupportTicketPatterns on SupportTicket {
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

/// @nodoc
mixin _$SupportTicketCreate {
  /// Create a copy of SupportTicketCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SupportTicketCreateCopyWith<SupportTicketCreate> get copyWith =>
      _$SupportTicketCreateCopyWithImpl<SupportTicketCreate>(
        this as SupportTicketCreate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as SupportTicketCreate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SupportTicketCreate &&
            (identical(other.subject, _this.subject) ||
                other.subject == _this.subject) &&
            (identical(other.body, _this.body) || other.body == _this.body));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as SupportTicketCreate;
    return Object.hash(runtimeType, _this.subject, _this.body);
  }

  @override
  String toString() {
    final _this = this as SupportTicketCreate;
    return 'SupportTicketCreate(subject: ${_this.subject}, body: ${_this.body})';
  }
}

/// @nodoc
abstract mixin class $SupportTicketCreateCopyWith<$Res> {
  factory $SupportTicketCreateCopyWith(
    SupportTicketCreate value,
    $Res Function(SupportTicketCreate) _then,
  ) = _$SupportTicketCreateCopyWithImpl;
  @useResult
  $Res call({String subject, String body});
}

/// @nodoc
class _$SupportTicketCreateCopyWithImpl<$Res>
    implements $SupportTicketCreateCopyWith<$Res> {
  _$SupportTicketCreateCopyWithImpl(this._self, this._then);

  final SupportTicketCreate _self;
  final $Res Function(SupportTicketCreate) _then;

  /// Create a copy of SupportTicketCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? subject = null, Object? body = null}) {
    return _then(
      SupportTicketCreate(
        subject: null == subject
            ? _self.subject
            : subject // ignore: cast_nullable_to_non_nullable
                  as String,
        body: null == body
            ? _self.body
            : body // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [SupportTicketCreate].
extension SupportTicketCreatePatterns on SupportTicketCreate {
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

/// @nodoc
mixin _$Tutor {
  /// Create a copy of Tutor
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TutorCopyWith<Tutor> get copyWith =>
      _$TutorCopyWithImpl<Tutor>(this as Tutor, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as Tutor;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Tutor &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.firstName, _this.firstName) ||
                other.firstName == _this.firstName) &&
            (identical(other.lastName, _this.lastName) ||
                other.lastName == _this.lastName) &&
            (identical(other.imageUrl, _this.imageUrl) ||
                other.imageUrl == _this.imageUrl) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.email, _this.email) ||
                other.email == _this.email) &&
            (identical(other.phone, _this.phone) ||
                other.phone == _this.phone) &&
            (identical(other.role, _this.role) || other.role == _this.role) &&
            (identical(other.classCount, _this.classCount) ||
                other.classCount == _this.classCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as Tutor;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.firstName,
      _this.lastName,
      _this.imageUrl,
      _this.title,
      _this.email,
      _this.phone,
      _this.role,
      _this.classCount,
    );
  }

  @override
  String toString() {
    final _this = this as Tutor;
    return 'Tutor(id: ${_this.id}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, imageUrl: ${_this.imageUrl}, title: ${_this.title}, email: ${_this.email}, phone: ${_this.phone}, role: ${_this.role}, classCount: ${_this.classCount})';
  }
}

/// @nodoc
abstract mixin class $TutorCopyWith<$Res> {
  factory $TutorCopyWith(Tutor value, $Res Function(Tutor) _then) =
      _$TutorCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String? firstName,
    String? lastName,
    String? imageUrl,
    UserTitle? title,
    String email,
    String? phone,
    MemberRole role,
    int classCount,
  });
}

/// @nodoc
class _$TutorCopyWithImpl<$Res> implements $TutorCopyWith<$Res> {
  _$TutorCopyWithImpl(this._self, this._then);

  final Tutor _self;
  final $Res Function(Tutor) _then;

  /// Create a copy of Tutor
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? imageUrl = freezed,
    Object? title = freezed,
    Object? email = null,
    Object? phone = freezed,
    Object? role = null,
    Object? classCount = null,
  }) {
    return _then(
      Tutor(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        firstName: freezed == firstName
            ? _self.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastName: freezed == lastName
            ? _self.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String?,
        imageUrl: freezed == imageUrl
            ? _self.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        title: freezed == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as UserTitle?,
        email: null == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        role: null == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as MemberRole,
        classCount: null == classCount
            ? _self.classCount
            : classCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [Tutor].
extension TutorPatterns on Tutor {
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

/// @nodoc
mixin _$TutorPage {
  /// Create a copy of TutorPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TutorPageCopyWith<TutorPage> get copyWith =>
      _$TutorPageCopyWithImpl<TutorPage>(this as TutorPage, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as TutorPage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TutorPage &&
            const DeepCollectionEquality().equals(other.items, _this.items) &&
            (identical(other.nextCursor, _this.nextCursor) ||
                other.nextCursor == _this.nextCursor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as TutorPage;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.items),
      _this.nextCursor,
    );
  }

  @override
  String toString() {
    final _this = this as TutorPage;
    return 'TutorPage(items: ${_this.items}, nextCursor: ${_this.nextCursor})';
  }
}

/// @nodoc
abstract mixin class $TutorPageCopyWith<$Res> {
  factory $TutorPageCopyWith(TutorPage value, $Res Function(TutorPage) _then) =
      _$TutorPageCopyWithImpl;
  @useResult
  $Res call({List<Tutor> items, String? nextCursor});
}

/// @nodoc
class _$TutorPageCopyWithImpl<$Res> implements $TutorPageCopyWith<$Res> {
  _$TutorPageCopyWithImpl(this._self, this._then);

  final TutorPage _self;
  final $Res Function(TutorPage) _then;

  /// Create a copy of TutorPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null, Object? nextCursor = freezed}) {
    return _then(
      TutorPage(
        items: null == items
            ? _self.items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<Tutor>,
        nextCursor: freezed == nextCursor
            ? _self.nextCursor
            : nextCursor // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [TutorPage].
extension TutorPagePatterns on TutorPage {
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

/// @nodoc
mixin _$UnreadCount {
  /// Create a copy of UnreadCount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UnreadCountCopyWith<UnreadCount> get copyWith =>
      _$UnreadCountCopyWithImpl<UnreadCount>(this as UnreadCount, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as UnreadCount;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UnreadCount &&
            (identical(other.count, _this.count) ||
                other.count == _this.count));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as UnreadCount;
    return Object.hash(runtimeType, _this.count);
  }

  @override
  String toString() {
    final _this = this as UnreadCount;
    return 'UnreadCount(count: ${_this.count})';
  }
}

/// @nodoc
abstract mixin class $UnreadCountCopyWith<$Res> {
  factory $UnreadCountCopyWith(
    UnreadCount value,
    $Res Function(UnreadCount) _then,
  ) = _$UnreadCountCopyWithImpl;
  @useResult
  $Res call({int count});
}

/// @nodoc
class _$UnreadCountCopyWithImpl<$Res> implements $UnreadCountCopyWith<$Res> {
  _$UnreadCountCopyWithImpl(this._self, this._then);

  final UnreadCount _self;
  final $Res Function(UnreadCount) _then;

  /// Create a copy of UnreadCount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = null}) {
    return _then(
      UnreadCount(
        count: null == count
            ? _self.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [UnreadCount].
extension UnreadCountPatterns on UnreadCount {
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

/// @nodoc
mixin _$User {
  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserCopyWith<User> get copyWith =>
      _$UserCopyWithImpl<User>(this as User, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as User;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is User &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.email, _this.email) ||
                other.email == _this.email) &&
            (identical(other.firstName, _this.firstName) ||
                other.firstName == _this.firstName) &&
            (identical(other.lastName, _this.lastName) ||
                other.lastName == _this.lastName) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.phone, _this.phone) ||
                other.phone == _this.phone) &&
            (identical(other.imageUrl, _this.imageUrl) ||
                other.imageUrl == _this.imageUrl) &&
            (identical(other.locale, _this.locale) ||
                other.locale == _this.locale) &&
            (identical(other.platformAdmin, _this.platformAdmin) ||
                other.platformAdmin == _this.platformAdmin) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) ||
                other.updatedAt == _this.updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as User;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.email,
      _this.firstName,
      _this.lastName,
      _this.title,
      _this.phone,
      _this.imageUrl,
      _this.locale,
      _this.platformAdmin,
      _this.createdAt,
      _this.updatedAt,
    );
  }

  @override
  String toString() {
    final _this = this as User;
    return 'User(id: ${_this.id}, email: ${_this.email}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, title: ${_this.title}, phone: ${_this.phone}, imageUrl: ${_this.imageUrl}, locale: ${_this.locale}, platformAdmin: ${_this.platformAdmin}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
  }
}

/// @nodoc
abstract mixin class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) _then) =
      _$UserCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String email,
    String? firstName,
    String? lastName,
    UserTitle? title,
    String? phone,
    String? imageUrl,
    String locale,
    bool platformAdmin,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class _$UserCopyWithImpl<$Res> implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._self, this._then);

  final User _self;
  final $Res Function(User) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? title = freezed,
    Object? phone = freezed,
    Object? imageUrl = freezed,
    Object? locale = null,
    Object? platformAdmin = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      User(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        firstName: freezed == firstName
            ? _self.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastName: freezed == lastName
            ? _self.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String?,
        title: freezed == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as UserTitle?,
        phone: freezed == phone
            ? _self.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        imageUrl: freezed == imageUrl
            ? _self.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        locale: null == locale
            ? _self.locale
            : locale // ignore: cast_nullable_to_non_nullable
                  as String,
        platformAdmin: null == platformAdmin
            ? _self.platformAdmin
            : platformAdmin // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _self.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [User].
extension UserPatterns on User {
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

/// @nodoc
mixin _$UserSummary {
  /// Create a copy of UserSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserSummaryCopyWith<UserSummary> get copyWith =>
      _$UserSummaryCopyWithImpl<UserSummary>(this as UserSummary, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as UserSummary;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserSummary &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.firstName, _this.firstName) ||
                other.firstName == _this.firstName) &&
            (identical(other.lastName, _this.lastName) ||
                other.lastName == _this.lastName) &&
            (identical(other.imageUrl, _this.imageUrl) ||
                other.imageUrl == _this.imageUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as UserSummary;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.firstName,
      _this.lastName,
      _this.imageUrl,
    );
  }

  @override
  String toString() {
    final _this = this as UserSummary;
    return 'UserSummary(id: ${_this.id}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, imageUrl: ${_this.imageUrl})';
  }
}

/// @nodoc
abstract mixin class $UserSummaryCopyWith<$Res> {
  factory $UserSummaryCopyWith(
    UserSummary value,
    $Res Function(UserSummary) _then,
  ) = _$UserSummaryCopyWithImpl;
  @useResult
  $Res call({String id, String? firstName, String? lastName, String? imageUrl});
}

/// @nodoc
class _$UserSummaryCopyWithImpl<$Res> implements $UserSummaryCopyWith<$Res> {
  _$UserSummaryCopyWithImpl(this._self, this._then);

  final UserSummary _self;
  final $Res Function(UserSummary) _then;

  /// Create a copy of UserSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? imageUrl = freezed,
  }) {
    return _then(
      UserSummary(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        firstName: freezed == firstName
            ? _self.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastName: freezed == lastName
            ? _self.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String?,
        imageUrl: freezed == imageUrl
            ? _self.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [UserSummary].
extension UserSummaryPatterns on UserSummary {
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
