// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiError _$ApiErrorFromJson(Map<String, dynamic> json) => ApiError(
  code: json['code'] as String,
  message: json['message'] as String,
  details: (json['details'] as List<dynamic>?)
      ?.map((e) => ApiErrorDetail.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ApiErrorToJson(ApiError instance) => <String, dynamic>{
  'code': instance.code,
  'message': instance.message,
  'details': ?instance.details?.map((e) => e.toJson()).toList(),
};

ApiErrorDetail _$ApiErrorDetailFromJson(Map<String, dynamic> json) =>
    ApiErrorDetail(
      field: json['field'] as String,
      message: json['message'] as String,
    );

Map<String, dynamic> _$ApiErrorDetailToJson(ApiErrorDetail instance) =>
    <String, dynamic>{'field': instance.field, 'message': instance.message};

Assessment _$AssessmentFromJson(Map<String, dynamic> json) => Assessment(
  id: json['id'] as String,
  markazId: json['markazId'] as String,
  studentId: json['studentId'] as String,
  tutorId: json['tutorId'] as String,
  courseId: json['courseId'] as String?,
  sessionId: json['sessionId'] as String?,
  type: $enumDecode(_$AssessmentTypeEnumMap, json['type']),
  title: json['title'] as String?,
  surah: (json['surah'] as num?)?.toInt(),
  ayahFrom: (json['ayahFrom'] as num?)?.toInt(),
  ayahTo: (json['ayahTo'] as num?)?.toInt(),
  grade: $enumDecodeNullable(_$GradeEnumMap, json['grade']),
  notes: json['notes'] as String?,
  sharedWithParent: json['sharedWithParent'] as bool,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  student: UserSummary.fromJson(json['student'] as Map<String, dynamic>),
  tutor: UserSummary.fromJson(json['tutor'] as Map<String, dynamic>),
  scores: (json['scores'] as List<dynamic>)
      .map((e) => AssessmentScore.fromJson(e as Map<String, dynamic>))
      .toList(),
  canEdit: json['canEdit'] as bool,
);

Map<String, dynamic> _$AssessmentToJson(Assessment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'markazId': instance.markazId,
      'studentId': instance.studentId,
      'tutorId': instance.tutorId,
      'courseId': instance.courseId,
      'sessionId': instance.sessionId,
      'type': _$AssessmentTypeEnumMap[instance.type]!,
      'title': instance.title,
      'surah': instance.surah,
      'ayahFrom': instance.ayahFrom,
      'ayahTo': instance.ayahTo,
      'grade': _$GradeEnumMap[instance.grade],
      'notes': instance.notes,
      'sharedWithParent': instance.sharedWithParent,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'student': instance.student.toJson(),
      'tutor': instance.tutor.toJson(),
      'scores': instance.scores.map((e) => e.toJson()).toList(),
      'canEdit': instance.canEdit,
    };

const _$AssessmentTypeEnumMap = {
  AssessmentType.recitation: 'RECITATION',
  AssessmentType.memorisation: 'MEMORISATION',
  AssessmentType.written: 'WRITTEN',
  AssessmentType.oral: 'ORAL',
};

const _$GradeEnumMap = {
  Grade.excellent: 'EXCELLENT',
  Grade.good: 'GOOD',
  Grade.needsWork: 'NEEDS_WORK',
};

AssessmentCreate _$AssessmentCreateFromJson(Map<String, dynamic> json) =>
    AssessmentCreate(
      studentId: json['studentId'] as String,
      type: $enumDecode(_$AssessmentTypeEnumMap, json['type']),
      courseId: json['courseId'] as String?,
      sessionId: json['sessionId'] as String?,
      title: json['title'] as String?,
      surah: (json['surah'] as num?)?.toInt(),
      ayahFrom: (json['ayahFrom'] as num?)?.toInt(),
      ayahTo: (json['ayahTo'] as num?)?.toInt(),
      grade: $enumDecodeNullable(_$GradeEnumMap, json['grade']),
      notes: json['notes'] as String?,
      sharedWithParent: json['sharedWithParent'] as bool? ?? false,
      scores: (json['scores'] as List<dynamic>?)
          ?.map((e) => AssessmentScoreInput.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AssessmentCreateToJson(AssessmentCreate instance) =>
    <String, dynamic>{
      'studentId': instance.studentId,
      'type': _$AssessmentTypeEnumMap[instance.type]!,
      'courseId': ?instance.courseId,
      'sessionId': ?instance.sessionId,
      'title': ?instance.title,
      'surah': ?instance.surah,
      'ayahFrom': ?instance.ayahFrom,
      'ayahTo': ?instance.ayahTo,
      'grade': ?_$GradeEnumMap[instance.grade],
      'notes': ?instance.notes,
      'sharedWithParent': instance.sharedWithParent,
      'scores': ?instance.scores?.map((e) => e.toJson()).toList(),
    };

AssessmentPage _$AssessmentPageFromJson(Map<String, dynamic> json) =>
    AssessmentPage(
      items: (json['items'] as List<dynamic>)
          .map((e) => Assessment.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$AssessmentPageToJson(AssessmentPage instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': instance.nextCursor,
    };

AssessmentScore _$AssessmentScoreFromJson(Map<String, dynamic> json) =>
    AssessmentScore(
      id: json['id'] as String,
      assessmentId: json['assessmentId'] as String,
      criterion: json['criterion'] as String,
      score: (json['score'] as num).toInt(),
    );

Map<String, dynamic> _$AssessmentScoreToJson(AssessmentScore instance) =>
    <String, dynamic>{
      'id': instance.id,
      'assessmentId': instance.assessmentId,
      'criterion': instance.criterion,
      'score': instance.score,
    };

AssessmentScoreInput _$AssessmentScoreInputFromJson(
  Map<String, dynamic> json,
) => AssessmentScoreInput(
  criterion: json['criterion'] as String,
  score: (json['score'] as num).toInt(),
);

Map<String, dynamic> _$AssessmentScoreInputToJson(
  AssessmentScoreInput instance,
) => <String, dynamic>{
  'criterion': instance.criterion,
  'score': instance.score,
};

AssessmentUpdate _$AssessmentUpdateFromJson(Map<String, dynamic> json) =>
    AssessmentUpdate(
      courseId: json['courseId'] as String?,
      sessionId: json['sessionId'] as String?,
      type: $enumDecodeNullable(_$AssessmentTypeEnumMap, json['type']),
      title: json['title'] as String?,
      surah: (json['surah'] as num?)?.toInt(),
      ayahFrom: (json['ayahFrom'] as num?)?.toInt(),
      ayahTo: (json['ayahTo'] as num?)?.toInt(),
      grade: $enumDecodeNullable(_$GradeEnumMap, json['grade']),
      notes: json['notes'] as String?,
      sharedWithParent: json['sharedWithParent'] as bool?,
      scores: (json['scores'] as List<dynamic>?)
          ?.map((e) => AssessmentScoreInput.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AssessmentUpdateToJson(AssessmentUpdate instance) =>
    <String, dynamic>{
      'courseId': ?instance.courseId,
      'sessionId': ?instance.sessionId,
      'type': ?_$AssessmentTypeEnumMap[instance.type],
      'title': ?instance.title,
      'surah': ?instance.surah,
      'ayahFrom': ?instance.ayahFrom,
      'ayahTo': ?instance.ayahTo,
      'grade': ?_$GradeEnumMap[instance.grade],
      'notes': ?instance.notes,
      'sharedWithParent': ?instance.sharedWithParent,
      'scores': ?instance.scores?.map((e) => e.toJson()).toList(),
    };

Attendance _$AttendanceFromJson(Map<String, dynamic> json) => Attendance(
  id: json['id'] as String,
  markazId: json['markazId'] as String,
  sessionId: json['sessionId'] as String,
  studentId: json['studentId'] as String,
  status: $enumDecode(_$AttendanceStatusEnumMap, json['status']),
  note: json['note'] as String?,
  markedById: json['markedById'] as String,
  markedAt: DateTime.parse(json['markedAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$AttendanceToJson(Attendance instance) =>
    <String, dynamic>{
      'id': instance.id,
      'markazId': instance.markazId,
      'sessionId': instance.sessionId,
      'studentId': instance.studentId,
      'status': _$AttendanceStatusEnumMap[instance.status]!,
      'note': instance.note,
      'markedById': instance.markedById,
      'markedAt': instance.markedAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$AttendanceStatusEnumMap = {
  AttendanceStatus.present: 'PRESENT',
  AttendanceStatus.absent: 'ABSENT',
  AttendanceStatus.late: 'LATE',
  AttendanceStatus.excused: 'EXCUSED',
};

AttendanceBulkUpsert _$AttendanceBulkUpsertFromJson(
  Map<String, dynamic> json,
) => AttendanceBulkUpsert(
  items: (json['items'] as List<dynamic>)
      .map((e) => AttendanceUpsertItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$AttendanceBulkUpsertToJson(
  AttendanceBulkUpsert instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

AttendanceRosterEntry _$AttendanceRosterEntryFromJson(
  Map<String, dynamic> json,
) => AttendanceRosterEntry(
  studentId: json['studentId'] as String,
  student: UserSummary.fromJson(json['student'] as Map<String, dynamic>),
  attendance: json['attendance'] == null
      ? null
      : Attendance.fromJson(json['attendance'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AttendanceRosterEntryToJson(
  AttendanceRosterEntry instance,
) => <String, dynamic>{
  'studentId': instance.studentId,
  'student': instance.student.toJson(),
  'attendance': instance.attendance?.toJson(),
};

AttendanceRosterPage _$AttendanceRosterPageFromJson(
  Map<String, dynamic> json,
) => AttendanceRosterPage(
  items: (json['items'] as List<dynamic>)
      .map((e) => AttendanceRosterEntry.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$AttendanceRosterPageToJson(
  AttendanceRosterPage instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'nextCursor': instance.nextCursor,
};

AttendanceUpsertItem _$AttendanceUpsertItemFromJson(
  Map<String, dynamic> json,
) => AttendanceUpsertItem(
  studentId: json['studentId'] as String,
  status: $enumDecode(_$AttendanceStatusEnumMap, json['status']),
  note: json['note'] as String?,
);

Map<String, dynamic> _$AttendanceUpsertItemToJson(
  AttendanceUpsertItem instance,
) => <String, dynamic>{
  'studentId': instance.studentId,
  'status': _$AttendanceStatusEnumMap[instance.status]!,
  'note': ?instance.note,
};

ChildLink _$ChildLinkFromJson(Map<String, dynamic> json) => ChildLink(
  id: json['id'] as String,
  studentId: json['studentId'] as String,
  relation: json['relation'] as String?,
  student: UserSummary.fromJson(json['student'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ChildLinkToJson(ChildLink instance) => <String, dynamic>{
  'id': instance.id,
  'studentId': instance.studentId,
  'relation': instance.relation,
  'student': instance.student.toJson(),
};

ClassGroup _$ClassGroupFromJson(Map<String, dynamic> json) => ClassGroup(
  id: json['id'] as String,
  markazId: json['markazId'] as String,
  courseId: json['courseId'] as String,
  tutorId: json['tutorId'] as String,
  name: json['name'] as String,
  capacity: (json['capacity'] as num?)?.toInt(),
  active: json['active'] as bool,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  course: CourseSummary.fromJson(json['course'] as Map<String, dynamic>),
  tutor: UserSummary.fromJson(json['tutor'] as Map<String, dynamic>),
  studentCount: (json['studentCount'] as num).toInt(),
);

Map<String, dynamic> _$ClassGroupToJson(ClassGroup instance) =>
    <String, dynamic>{
      'id': instance.id,
      'markazId': instance.markazId,
      'courseId': instance.courseId,
      'tutorId': instance.tutorId,
      'name': instance.name,
      'capacity': instance.capacity,
      'active': instance.active,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'course': instance.course.toJson(),
      'tutor': instance.tutor.toJson(),
      'studentCount': instance.studentCount,
    };

ClassGroupCreate _$ClassGroupCreateFromJson(Map<String, dynamic> json) =>
    ClassGroupCreate(
      courseId: json['courseId'] as String,
      name: json['name'] as String,
      tutorId: json['tutorId'] as String,
      capacity: (json['capacity'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ClassGroupCreateToJson(ClassGroupCreate instance) =>
    <String, dynamic>{
      'courseId': instance.courseId,
      'name': instance.name,
      'tutorId': instance.tutorId,
      'capacity': ?instance.capacity,
    };

ClassGroupDetail _$ClassGroupDetailFromJson(Map<String, dynamic> json) =>
    ClassGroupDetail(
      id: json['id'] as String,
      markazId: json['markazId'] as String,
      courseId: json['courseId'] as String,
      tutorId: json['tutorId'] as String,
      name: json['name'] as String,
      capacity: (json['capacity'] as num?)?.toInt(),
      active: json['active'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      course: CourseSummary.fromJson(json['course'] as Map<String, dynamic>),
      tutor: UserSummary.fromJson(json['tutor'] as Map<String, dynamic>),
      studentCount: (json['studentCount'] as num).toInt(),
      scheduleRules: (json['scheduleRules'] as List<dynamic>)
          .map((e) => ScheduleRule.fromJson(e as Map<String, dynamic>))
          .toList(),
      enrollments: (json['enrollments'] as List<dynamic>)
          .map((e) => Enrollment.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ClassGroupDetailToJson(ClassGroupDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'markazId': instance.markazId,
      'courseId': instance.courseId,
      'tutorId': instance.tutorId,
      'name': instance.name,
      'capacity': instance.capacity,
      'active': instance.active,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'course': instance.course.toJson(),
      'tutor': instance.tutor.toJson(),
      'studentCount': instance.studentCount,
      'scheduleRules': instance.scheduleRules.map((e) => e.toJson()).toList(),
      'enrollments': instance.enrollments.map((e) => e.toJson()).toList(),
    };

ClassGroupPage _$ClassGroupPageFromJson(Map<String, dynamic> json) =>
    ClassGroupPage(
      items: (json['items'] as List<dynamic>)
          .map((e) => ClassGroup.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$ClassGroupPageToJson(ClassGroupPage instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': instance.nextCursor,
    };

ClassGroupSummary _$ClassGroupSummaryFromJson(Map<String, dynamic> json) =>
    ClassGroupSummary(
      id: json['id'] as String,
      name: json['name'] as String,
      courseId: json['courseId'] as String,
      course: CourseSummary.fromJson(json['course'] as Map<String, dynamic>),
      studentCount: (json['studentCount'] as num).toInt(),
    );

Map<String, dynamic> _$ClassGroupSummaryToJson(ClassGroupSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'courseId': instance.courseId,
      'course': instance.course.toJson(),
      'studentCount': instance.studentCount,
    };

ClassGroupUpdate _$ClassGroupUpdateFromJson(Map<String, dynamic> json) =>
    ClassGroupUpdate(
      name: json['name'] as String?,
      tutorId: json['tutorId'] as String?,
      capacity: (json['capacity'] as num?)?.toInt(),
      active: json['active'] as bool?,
    );

Map<String, dynamic> _$ClassGroupUpdateToJson(ClassGroupUpdate instance) =>
    <String, dynamic>{
      'name': ?instance.name,
      'tutorId': ?instance.tutorId,
      'capacity': ?instance.capacity,
      'active': ?instance.active,
    };

ClassSession _$ClassSessionFromJson(Map<String, dynamic> json) => ClassSession(
  id: json['id'] as String,
  markazId: json['markazId'] as String,
  classGroupId: json['classGroupId'] as String,
  tutorId: json['tutorId'] as String,
  scheduleRuleId: json['scheduleRuleId'] as String?,
  lessonId: json['lessonId'] as String?,
  topic: json['topic'] as String?,
  startsAt: DateTime.parse(json['startsAt'] as String),
  endsAt: DateTime.parse(json['endsAt'] as String),
  mode: $enumDecode(_$ClassModeEnumMap, json['mode']),
  status: $enumDecode(_$ClassStatusEnumMap, json['status']),
  meetingUrl: json['meetingUrl'] as String?,
  location: json['location'] as String?,
  startedAt: json['startedAt'] == null
      ? null
      : DateTime.parse(json['startedAt'] as String),
  endedAt: json['endedAt'] == null
      ? null
      : DateTime.parse(json['endedAt'] as String),
  cancelReason: json['cancelReason'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  classGroup: ClassGroupSummary.fromJson(
    json['classGroup'] as Map<String, dynamic>,
  ),
  lesson: json['lesson'] == null
      ? null
      : LessonSummary.fromJson(json['lesson'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ClassSessionToJson(ClassSession instance) =>
    <String, dynamic>{
      'id': instance.id,
      'markazId': instance.markazId,
      'classGroupId': instance.classGroupId,
      'tutorId': instance.tutorId,
      'scheduleRuleId': instance.scheduleRuleId,
      'lessonId': instance.lessonId,
      'topic': instance.topic,
      'startsAt': instance.startsAt.toIso8601String(),
      'endsAt': instance.endsAt.toIso8601String(),
      'mode': _$ClassModeEnumMap[instance.mode]!,
      'status': _$ClassStatusEnumMap[instance.status]!,
      'meetingUrl': instance.meetingUrl,
      'location': instance.location,
      'startedAt': instance.startedAt?.toIso8601String(),
      'endedAt': instance.endedAt?.toIso8601String(),
      'cancelReason': instance.cancelReason,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'classGroup': instance.classGroup.toJson(),
      'lesson': instance.lesson?.toJson(),
    };

const _$ClassModeEnumMap = {
  ClassMode.online: 'ONLINE',
  ClassMode.inPerson: 'IN_PERSON',
};

const _$ClassStatusEnumMap = {
  ClassStatus.scheduled: 'SCHEDULED',
  ClassStatus.live: 'LIVE',
  ClassStatus.done: 'DONE',
  ClassStatus.cancelled: 'CANCELLED',
};

ClassSessionDetail _$ClassSessionDetailFromJson(Map<String, dynamic> json) =>
    ClassSessionDetail(
      id: json['id'] as String,
      markazId: json['markazId'] as String,
      classGroupId: json['classGroupId'] as String,
      tutorId: json['tutorId'] as String,
      scheduleRuleId: json['scheduleRuleId'] as String?,
      lessonId: json['lessonId'] as String?,
      topic: json['topic'] as String?,
      startsAt: DateTime.parse(json['startsAt'] as String),
      endsAt: DateTime.parse(json['endsAt'] as String),
      mode: $enumDecode(_$ClassModeEnumMap, json['mode']),
      status: $enumDecode(_$ClassStatusEnumMap, json['status']),
      meetingUrl: json['meetingUrl'] as String?,
      location: json['location'] as String?,
      startedAt: json['startedAt'] == null
          ? null
          : DateTime.parse(json['startedAt'] as String),
      endedAt: json['endedAt'] == null
          ? null
          : DateTime.parse(json['endedAt'] as String),
      cancelReason: json['cancelReason'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      classGroup: ClassGroupDetail.fromJson(
        json['classGroup'] as Map<String, dynamic>,
      ),
      tutor: UserSummary.fromJson(json['tutor'] as Map<String, dynamic>),
      lesson: json['lesson'] == null
          ? null
          : LessonDetail.fromJson(json['lesson'] as Map<String, dynamic>),
      canManage: json['canManage'] as bool,
    );

Map<String, dynamic> _$ClassSessionDetailToJson(ClassSessionDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'markazId': instance.markazId,
      'classGroupId': instance.classGroupId,
      'tutorId': instance.tutorId,
      'scheduleRuleId': instance.scheduleRuleId,
      'lessonId': instance.lessonId,
      'topic': instance.topic,
      'startsAt': instance.startsAt.toIso8601String(),
      'endsAt': instance.endsAt.toIso8601String(),
      'mode': _$ClassModeEnumMap[instance.mode]!,
      'status': _$ClassStatusEnumMap[instance.status]!,
      'meetingUrl': instance.meetingUrl,
      'location': instance.location,
      'startedAt': instance.startedAt?.toIso8601String(),
      'endedAt': instance.endedAt?.toIso8601String(),
      'cancelReason': instance.cancelReason,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'classGroup': instance.classGroup.toJson(),
      'tutor': instance.tutor.toJson(),
      'lesson': instance.lesson?.toJson(),
      'canManage': instance.canManage,
    };

ClassSessionPage _$ClassSessionPageFromJson(Map<String, dynamic> json) =>
    ClassSessionPage(
      items: (json['items'] as List<dynamic>)
          .map((e) => ClassSession.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$ClassSessionPageToJson(ClassSessionPage instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': instance.nextCursor,
    };

Conversation _$ConversationFromJson(Map<String, dynamic> json) => Conversation(
  id: json['id'] as String,
  markazId: json['markazId'] as String,
  type: $enumDecode(_$ConversationTypeEnumMap, json['type']),
  classGroupId: json['classGroupId'] as String?,
  lastMessageAt: json['lastMessageAt'] == null
      ? null
      : DateTime.parse(json['lastMessageAt'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
  classGroup: json['classGroup'] == null
      ? null
      : ClassGroupSummary.fromJson(json['classGroup'] as Map<String, dynamic>),
  segment: $enumDecode(_$ConversationSegmentEnumMap, json['segment']),
  otherUser: json['otherUser'] == null
      ? null
      : UserSummary.fromJson(json['otherUser'] as Map<String, dynamic>),
  lastMessage: json['lastMessage'] == null
      ? null
      : Message.fromJson(json['lastMessage'] as Map<String, dynamic>),
  unreadCount: (json['unreadCount'] as num).toInt(),
  readUpTo: json['readUpTo'] == null
      ? null
      : DateTime.parse(json['readUpTo'] as String),
);

Map<String, dynamic> _$ConversationToJson(Conversation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'markazId': instance.markazId,
      'type': _$ConversationTypeEnumMap[instance.type]!,
      'classGroupId': instance.classGroupId,
      'lastMessageAt': instance.lastMessageAt?.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
      'classGroup': instance.classGroup?.toJson(),
      'segment': _$ConversationSegmentEnumMap[instance.segment]!,
      'otherUser': instance.otherUser?.toJson(),
      'lastMessage': instance.lastMessage?.toJson(),
      'unreadCount': instance.unreadCount,
      'readUpTo': instance.readUpTo?.toIso8601String(),
    };

const _$ConversationTypeEnumMap = {
  ConversationType.direct: 'DIRECT',
  ConversationType.group: 'GROUP',
  ConversationType.classGroup: 'CLASS',
};

const _$ConversationSegmentEnumMap = {
  ConversationSegment.parents: 'PARENTS',
  ConversationSegment.groups: 'GROUPS',
};

ConversationCreate _$ConversationCreateFromJson(Map<String, dynamic> json) =>
    ConversationCreate(userId: json['userId'] as String);

Map<String, dynamic> _$ConversationCreateToJson(ConversationCreate instance) =>
    <String, dynamic>{'userId': instance.userId};

ConversationPage _$ConversationPageFromJson(Map<String, dynamic> json) =>
    ConversationPage(
      items: (json['items'] as List<dynamic>)
          .map((e) => Conversation.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$ConversationPageToJson(ConversationPage instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': instance.nextCursor,
    };

Course _$CourseFromJson(Map<String, dynamic> json) => Course(
  id: json['id'] as String,
  markazId: json['markazId'] as String,
  title: json['title'] as String,
  category: $enumDecode(_$CourseCategoryEnumMap, json['category']),
  level: json['level'] as String?,
  description: json['description'] as String?,
  coverUrl: json['coverUrl'] as String?,
  capacity: (json['capacity'] as num?)?.toInt(),
  active: json['active'] as bool,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$CourseToJson(Course instance) => <String, dynamic>{
  'id': instance.id,
  'markazId': instance.markazId,
  'title': instance.title,
  'category': _$CourseCategoryEnumMap[instance.category]!,
  'level': instance.level,
  'description': instance.description,
  'coverUrl': instance.coverUrl,
  'capacity': instance.capacity,
  'active': instance.active,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};

const _$CourseCategoryEnumMap = {
  CourseCategory.hifz: 'HIFZ',
  CourseCategory.tajweed: 'TAJWEED',
  CourseCategory.arabic: 'ARABIC',
  CourseCategory.qaida: 'QAIDA',
  CourseCategory.fiqh: 'FIQH',
  CourseCategory.aqidah: 'AQIDAH',
  CourseCategory.seerah: 'SEERAH',
  CourseCategory.other: 'OTHER',
};

CourseCreate _$CourseCreateFromJson(Map<String, dynamic> json) => CourseCreate(
  title: json['title'] as String,
  category: $enumDecode(_$CourseCategoryEnumMap, json['category']),
  level: json['level'] as String?,
  description: json['description'] as String?,
  capacity: (json['capacity'] as num?)?.toInt(),
);

Map<String, dynamic> _$CourseCreateToJson(CourseCreate instance) =>
    <String, dynamic>{
      'title': instance.title,
      'category': _$CourseCategoryEnumMap[instance.category]!,
      'level': ?instance.level,
      'description': ?instance.description,
      'capacity': ?instance.capacity,
    };

CourseDetail _$CourseDetailFromJson(Map<String, dynamic> json) => CourseDetail(
  id: json['id'] as String,
  markazId: json['markazId'] as String,
  title: json['title'] as String,
  category: $enumDecode(_$CourseCategoryEnumMap, json['category']),
  level: json['level'] as String?,
  description: json['description'] as String?,
  coverUrl: json['coverUrl'] as String?,
  capacity: (json['capacity'] as num?)?.toInt(),
  active: json['active'] as bool,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  lessons: (json['lessons'] as List<dynamic>)
      .map((e) => LessonDetail.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CourseDetailToJson(CourseDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'markazId': instance.markazId,
      'title': instance.title,
      'category': _$CourseCategoryEnumMap[instance.category]!,
      'level': instance.level,
      'description': instance.description,
      'coverUrl': instance.coverUrl,
      'capacity': instance.capacity,
      'active': instance.active,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'lessons': instance.lessons.map((e) => e.toJson()).toList(),
    };

CoursePage _$CoursePageFromJson(Map<String, dynamic> json) => CoursePage(
  items: (json['items'] as List<dynamic>)
      .map((e) => Course.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$CoursePageToJson(CoursePage instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': instance.nextCursor,
    };

CourseSummary _$CourseSummaryFromJson(Map<String, dynamic> json) =>
    CourseSummary(
      id: json['id'] as String,
      title: json['title'] as String,
      category: $enumDecode(_$CourseCategoryEnumMap, json['category']),
      level: json['level'] as String?,
    );

Map<String, dynamic> _$CourseSummaryToJson(CourseSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'category': _$CourseCategoryEnumMap[instance.category]!,
      'level': instance.level,
    };

CourseUpdate _$CourseUpdateFromJson(Map<String, dynamic> json) => CourseUpdate(
  title: json['title'] as String?,
  category: $enumDecodeNullable(_$CourseCategoryEnumMap, json['category']),
  level: json['level'] as String?,
  description: json['description'] as String?,
  capacity: (json['capacity'] as num?)?.toInt(),
  active: json['active'] as bool?,
);

Map<String, dynamic> _$CourseUpdateToJson(CourseUpdate instance) =>
    <String, dynamic>{
      'title': ?instance.title,
      'category': ?_$CourseCategoryEnumMap[instance.category],
      'level': ?instance.level,
      'description': ?instance.description,
      'capacity': ?instance.capacity,
      'active': ?instance.active,
    };

Enrollment _$EnrollmentFromJson(Map<String, dynamic> json) => Enrollment(
  id: json['id'] as String,
  markazId: json['markazId'] as String,
  classGroupId: json['classGroupId'] as String,
  studentId: json['studentId'] as String,
  active: json['active'] as bool,
  enrolledAt: DateTime.parse(json['enrolledAt'] as String),
  endedAt: json['endedAt'] == null
      ? null
      : DateTime.parse(json['endedAt'] as String),
  student: UserSummary.fromJson(json['student'] as Map<String, dynamic>),
);

Map<String, dynamic> _$EnrollmentToJson(Enrollment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'markazId': instance.markazId,
      'classGroupId': instance.classGroupId,
      'studentId': instance.studentId,
      'active': instance.active,
      'enrolledAt': instance.enrolledAt.toIso8601String(),
      'endedAt': instance.endedAt?.toIso8601String(),
      'student': instance.student.toJson(),
    };

EnrollmentCreate _$EnrollmentCreateFromJson(Map<String, dynamic> json) =>
    EnrollmentCreate(
      studentIds: (json['studentIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$EnrollmentCreateToJson(EnrollmentCreate instance) =>
    <String, dynamic>{'studentIds': instance.studentIds};

ErrorResponse _$ErrorResponseFromJson(Map<String, dynamic> json) =>
    ErrorResponse(
      error: ApiError.fromJson(json['error'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ErrorResponseToJson(ErrorResponse instance) =>
    <String, dynamic>{'error': instance.error.toJson()};

Guardian _$GuardianFromJson(Map<String, dynamic> json) => Guardian(
  id: json['id'] as String,
  parentId: json['parentId'] as String,
  studentId: json['studentId'] as String,
  relation: json['relation'] as String?,
  parent: ParentContact.fromJson(json['parent'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GuardianToJson(Guardian instance) => <String, dynamic>{
  'id': instance.id,
  'parentId': instance.parentId,
  'studentId': instance.studentId,
  'relation': instance.relation,
  'parent': instance.parent.toJson(),
};

GuardianCreate _$GuardianCreateFromJson(Map<String, dynamic> json) =>
    GuardianCreate(
      parentId: json['parentId'] as String,
      studentId: json['studentId'] as String,
      relation: json['relation'] as String?,
    );

Map<String, dynamic> _$GuardianCreateToJson(GuardianCreate instance) =>
    <String, dynamic>{
      'parentId': instance.parentId,
      'studentId': instance.studentId,
      'relation': ?instance.relation,
    };

HifzChange _$HifzChangeFromJson(Map<String, dynamic> json) => HifzChange(
  record: HifzRecord.fromJson(json['record'] as Map<String, dynamic>),
  progress: json['progress'] == null
      ? null
      : StudentProgress.fromJson(json['progress'] as Map<String, dynamic>),
);

Map<String, dynamic> _$HifzChangeToJson(HifzChange instance) =>
    <String, dynamic>{
      'record': instance.record.toJson(),
      'progress': instance.progress?.toJson(),
    };

HifzRecord _$HifzRecordFromJson(Map<String, dynamic> json) => HifzRecord(
  id: json['id'] as String,
  markazId: json['markazId'] as String,
  studentId: json['studentId'] as String,
  tutorId: json['tutorId'] as String,
  date: json['date'] as String,
  type: $enumDecode(_$HifzTypeEnumMap, json['type']),
  surah: (json['surah'] as num).toInt(),
  ayahFrom: (json['ayahFrom'] as num).toInt(),
  ayahTo: (json['ayahTo'] as num).toInt(),
  mistakes: (json['mistakes'] as num?)?.toInt(),
  quality: $enumDecodeNullable(_$GradeEnumMap, json['quality']),
  notes: json['notes'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  canEdit: json['canEdit'] as bool,
);

Map<String, dynamic> _$HifzRecordToJson(HifzRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'markazId': instance.markazId,
      'studentId': instance.studentId,
      'tutorId': instance.tutorId,
      'date': instance.date,
      'type': _$HifzTypeEnumMap[instance.type]!,
      'surah': instance.surah,
      'ayahFrom': instance.ayahFrom,
      'ayahTo': instance.ayahTo,
      'mistakes': instance.mistakes,
      'quality': _$GradeEnumMap[instance.quality],
      'notes': instance.notes,
      'createdAt': instance.createdAt.toIso8601String(),
      'canEdit': instance.canEdit,
    };

const _$HifzTypeEnumMap = {
  HifzType.newPassage: 'NEW',
  HifzType.recentRevision: 'RECENT_REVISION',
  HifzType.oldRevision: 'OLD_REVISION',
};

HifzRecordCreate _$HifzRecordCreateFromJson(Map<String, dynamic> json) =>
    HifzRecordCreate(
      date: json['date'] as String,
      type: $enumDecode(_$HifzTypeEnumMap, json['type']),
      surah: (json['surah'] as num).toInt(),
      ayahFrom: (json['ayahFrom'] as num).toInt(),
      ayahTo: (json['ayahTo'] as num).toInt(),
      mistakes: (json['mistakes'] as num?)?.toInt(),
      quality: $enumDecodeNullable(_$GradeEnumMap, json['quality']),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$HifzRecordCreateToJson(HifzRecordCreate instance) =>
    <String, dynamic>{
      'date': instance.date,
      'type': _$HifzTypeEnumMap[instance.type]!,
      'surah': instance.surah,
      'ayahFrom': instance.ayahFrom,
      'ayahTo': instance.ayahTo,
      'mistakes': ?instance.mistakes,
      'quality': ?_$GradeEnumMap[instance.quality],
      'notes': ?instance.notes,
    };

HifzRecordPage _$HifzRecordPageFromJson(Map<String, dynamic> json) =>
    HifzRecordPage(
      items: (json['items'] as List<dynamic>)
          .map((e) => HifzRecord.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$HifzRecordPageToJson(HifzRecordPage instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': instance.nextCursor,
    };

HifzRecordUpdate _$HifzRecordUpdateFromJson(Map<String, dynamic> json) =>
    HifzRecordUpdate(
      date: json['date'] as String?,
      type: $enumDecodeNullable(_$HifzTypeEnumMap, json['type']),
      surah: (json['surah'] as num?)?.toInt(),
      ayahFrom: (json['ayahFrom'] as num?)?.toInt(),
      ayahTo: (json['ayahTo'] as num?)?.toInt(),
      mistakes: (json['mistakes'] as num?)?.toInt(),
      quality: $enumDecodeNullable(_$GradeEnumMap, json['quality']),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$HifzRecordUpdateToJson(HifzRecordUpdate instance) =>
    <String, dynamic>{
      'date': ?instance.date,
      'type': ?_$HifzTypeEnumMap[instance.type],
      'surah': ?instance.surah,
      'ayahFrom': ?instance.ayahFrom,
      'ayahTo': ?instance.ayahTo,
      'mistakes': ?instance.mistakes,
      'quality': ?_$GradeEnumMap[instance.quality],
      'notes': ?instance.notes,
    };

Invitation _$InvitationFromJson(Map<String, dynamic> json) => Invitation(
  id: json['id'] as String,
  email: json['email'] as String?,
  role: $enumDecode(_$MemberRoleEnumMap, json['role']),
  studentId: json['studentId'] as String?,
  status: $enumDecode(_$InvitationStatusEnumMap, json['status']),
  invitedById: json['invitedById'] as String,
  expiresAt: DateTime.parse(json['expiresAt'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$InvitationToJson(Invitation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'role': _$MemberRoleEnumMap[instance.role]!,
      'studentId': instance.studentId,
      'status': _$InvitationStatusEnumMap[instance.status]!,
      'invitedById': instance.invitedById,
      'expiresAt': instance.expiresAt.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
    };

const _$MemberRoleEnumMap = {
  MemberRole.owner: 'OWNER',
  MemberRole.tutor: 'TUTOR',
  MemberRole.student: 'STUDENT',
  MemberRole.parent: 'PARENT',
};

const _$InvitationStatusEnumMap = {
  InvitationStatus.pending: 'PENDING',
  InvitationStatus.accepted: 'ACCEPTED',
  InvitationStatus.revoked: 'REVOKED',
  InvitationStatus.expired: 'EXPIRED',
};

InvitationCreate _$InvitationCreateFromJson(Map<String, dynamic> json) =>
    InvitationCreate(
      email: json['email'] as String,
      role: $enumDecode(_$InvitedRoleEnumMap, json['role']),
      studentId: json['studentId'] as String?,
    );

Map<String, dynamic> _$InvitationCreateToJson(InvitationCreate instance) =>
    <String, dynamic>{
      'email': instance.email,
      'role': _$InvitedRoleEnumMap[instance.role]!,
      'studentId': ?instance.studentId,
    };

const _$InvitedRoleEnumMap = {
  InvitedRole.tutor: 'TUTOR',
  InvitedRole.student: 'STUDENT',
  InvitedRole.parent: 'PARENT',
};

InvitationPage _$InvitationPageFromJson(Map<String, dynamic> json) =>
    InvitationPage(
      items: (json['items'] as List<dynamic>)
          .map((e) => Invitation.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$InvitationPageToJson(InvitationPage instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': instance.nextCursor,
    };

LessonCreate _$LessonCreateFromJson(Map<String, dynamic> json) => LessonCreate(
  title: json['title'] as String,
  content: json['content'] as String?,
);

Map<String, dynamic> _$LessonCreateToJson(LessonCreate instance) =>
    <String, dynamic>{'title': instance.title, 'content': ?instance.content};

LessonDetail _$LessonDetailFromJson(Map<String, dynamic> json) => LessonDetail(
  id: json['id'] as String,
  courseId: json['courseId'] as String,
  position: (json['position'] as num).toInt(),
  title: json['title'] as String,
  content: json['content'] as String?,
  libraryItem: json['libraryItem'] == null
      ? null
      : LibraryItemSummary.fromJson(
          json['libraryItem'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$LessonDetailToJson(LessonDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'courseId': instance.courseId,
      'position': instance.position,
      'title': instance.title,
      'content': instance.content,
      'libraryItem': instance.libraryItem?.toJson(),
    };

LessonOrder _$LessonOrderFromJson(Map<String, dynamic> json) => LessonOrder(
  lessonIds: (json['lessonIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$LessonOrderToJson(LessonOrder instance) =>
    <String, dynamic>{'lessonIds': instance.lessonIds};

LessonSummary _$LessonSummaryFromJson(Map<String, dynamic> json) =>
    LessonSummary(
      id: json['id'] as String,
      position: (json['position'] as num).toInt(),
      title: json['title'] as String,
    );

Map<String, dynamic> _$LessonSummaryToJson(LessonSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'position': instance.position,
      'title': instance.title,
    };

LessonUpdate _$LessonUpdateFromJson(Map<String, dynamic> json) => LessonUpdate(
  title: json['title'] as String?,
  content: json['content'] as String?,
);

Map<String, dynamic> _$LessonUpdateToJson(LessonUpdate instance) =>
    <String, dynamic>{'title': ?instance.title, 'content': ?instance.content};

LibraryItem _$LibraryItemFromJson(Map<String, dynamic> json) => LibraryItem(
  id: json['id'] as String,
  markazId: json['markazId'] as String,
  title: json['title'] as String,
  description: json['description'] as String?,
  type: $enumDecode(_$LibraryItemTypeEnumMap, json['type']),
  url: json['url'] as String?,
  sizeBytes: (json['sizeBytes'] as num?)?.toInt(),
  language: json['language'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$LibraryItemToJson(LibraryItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'markazId': instance.markazId,
      'title': instance.title,
      'description': instance.description,
      'type': _$LibraryItemTypeEnumMap[instance.type]!,
      'url': instance.url,
      'sizeBytes': instance.sizeBytes,
      'language': instance.language,
      'createdAt': instance.createdAt.toIso8601String(),
    };

const _$LibraryItemTypeEnumMap = {
  LibraryItemType.pdf: 'PDF',
  LibraryItemType.audio: 'AUDIO',
  LibraryItemType.video: 'VIDEO',
  LibraryItemType.image: 'IMAGE',
  LibraryItemType.link: 'LINK',
};

LibraryItemPage _$LibraryItemPageFromJson(Map<String, dynamic> json) =>
    LibraryItemPage(
      items: (json['items'] as List<dynamic>)
          .map((e) => LibraryItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$LibraryItemPageToJson(LibraryItemPage instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': instance.nextCursor,
    };

LibraryItemSummary _$LibraryItemSummaryFromJson(Map<String, dynamic> json) =>
    LibraryItemSummary(
      id: json['id'] as String,
      title: json['title'] as String,
      type: $enumDecode(_$LibraryItemTypeEnumMap, json['type']),
      url: json['url'] as String?,
    );

Map<String, dynamic> _$LibraryItemSummaryToJson(LibraryItemSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': _$LibraryItemTypeEnumMap[instance.type]!,
      'url': instance.url,
    };

Markaz _$MarkazFromJson(Map<String, dynamic> json) => Markaz(
  id: json['id'] as String,
  name: json['name'] as String,
  slug: json['slug'] as String,
  logoUrl: json['logoUrl'] as String?,
  description: json['description'] as String?,
  country: json['country'] as String?,
  timezone: json['timezone'] as String,
  currency: json['currency'] as String,
  status: $enumDecode(_$MarkazStatusEnumMap, json['status']),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$MarkazToJson(Markaz instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'slug': instance.slug,
  'logoUrl': instance.logoUrl,
  'description': instance.description,
  'country': instance.country,
  'timezone': instance.timezone,
  'currency': instance.currency,
  'status': _$MarkazStatusEnumMap[instance.status]!,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};

const _$MarkazStatusEnumMap = {
  MarkazStatus.pending: 'PENDING',
  MarkazStatus.active: 'ACTIVE',
  MarkazStatus.suspended: 'SUSPENDED',
};

MarkazCreate _$MarkazCreateFromJson(Map<String, dynamic> json) => MarkazCreate(
  owner: MarkazOwner.fromJson(json['owner'] as Map<String, dynamic>),
  name: json['name'] as String,
  description: json['description'] as String?,
  country: json['country'] as String?,
  timezone: json['timezone'] as String?,
  currency: json['currency'] as String?,
);

Map<String, dynamic> _$MarkazCreateToJson(MarkazCreate instance) =>
    <String, dynamic>{
      'owner': instance.owner.toJson(),
      'name': instance.name,
      'description': ?instance.description,
      'country': ?instance.country,
      'timezone': ?instance.timezone,
      'currency': ?instance.currency,
    };

MarkazDashboard _$MarkazDashboardFromJson(Map<String, dynamic> json) =>
    MarkazDashboard(
      students: (json['students'] as num).toInt(),
      tutors: (json['tutors'] as num).toInt(),
      parents: (json['parents'] as num).toInt(),
      courses: (json['courses'] as num).toInt(),
      classes: (json['classes'] as num).toInt(),
      pendingInvitations: (json['pendingInvitations'] as num).toInt(),
      sessionsToday: SessionsToday.fromJson(
        json['sessionsToday'] as Map<String, dynamic>,
      ),
      attendedLast30Days: (json['attendedLast30Days'] as num).toInt(),
      markedLast30Days: (json['markedLast30Days'] as num).toInt(),
      subscription: json['subscription'] == null
          ? null
          : SubscriptionUsage.fromJson(
              json['subscription'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$MarkazDashboardToJson(MarkazDashboard instance) =>
    <String, dynamic>{
      'students': instance.students,
      'tutors': instance.tutors,
      'parents': instance.parents,
      'courses': instance.courses,
      'classes': instance.classes,
      'pendingInvitations': instance.pendingInvitations,
      'sessionsToday': instance.sessionsToday.toJson(),
      'attendedLast30Days': instance.attendedLast30Days,
      'markedLast30Days': instance.markedLast30Days,
      'subscription': instance.subscription?.toJson(),
    };

MarkazDetail _$MarkazDetailFromJson(Map<String, dynamic> json) => MarkazDetail(
  id: json['id'] as String,
  name: json['name'] as String,
  slug: json['slug'] as String,
  logoUrl: json['logoUrl'] as String?,
  description: json['description'] as String?,
  country: json['country'] as String?,
  timezone: json['timezone'] as String,
  currency: json['currency'] as String,
  status: $enumDecode(_$MarkazStatusEnumMap, json['status']),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  subscription: json['subscription'] == null
      ? null
      : Subscription.fromJson(json['subscription'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MarkazDetailToJson(MarkazDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'slug': instance.slug,
      'logoUrl': instance.logoUrl,
      'description': instance.description,
      'country': instance.country,
      'timezone': instance.timezone,
      'currency': instance.currency,
      'status': _$MarkazStatusEnumMap[instance.status]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'subscription': instance.subscription?.toJson(),
    };

MarkazOwner _$MarkazOwnerFromJson(Map<String, dynamic> json) => MarkazOwner(
  email: json['email'] as String,
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
);

Map<String, dynamic> _$MarkazOwnerToJson(MarkazOwner instance) =>
    <String, dynamic>{
      'email': instance.email,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
    };

MarkazSummary _$MarkazSummaryFromJson(Map<String, dynamic> json) =>
    MarkazSummary(
      id: json['id'] as String,
      name: json['name'] as String,
      slug: json['slug'] as String,
      logoUrl: json['logoUrl'] as String?,
      timezone: json['timezone'] as String,
    );

Map<String, dynamic> _$MarkazSummaryToJson(MarkazSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'slug': instance.slug,
      'logoUrl': instance.logoUrl,
      'timezone': instance.timezone,
    };

MarkazUpdate _$MarkazUpdateFromJson(Map<String, dynamic> json) => MarkazUpdate(
  name: json['name'] as String?,
  description: json['description'] as String?,
  country: json['country'] as String?,
  timezone: json['timezone'] as String?,
  currency: json['currency'] as String?,
);

Map<String, dynamic> _$MarkazUpdateToJson(MarkazUpdate instance) =>
    <String, dynamic>{
      'name': ?instance.name,
      'description': ?instance.description,
      'country': ?instance.country,
      'timezone': ?instance.timezone,
      'currency': ?instance.currency,
    };

Membership _$MembershipFromJson(Map<String, dynamic> json) => Membership(
  id: json['id'] as String,
  markazId: json['markazId'] as String,
  userId: json['userId'] as String,
  role: $enumDecode(_$MemberRoleEnumMap, json['role']),
  active: json['active'] as bool,
  joinedAt: DateTime.parse(json['joinedAt'] as String),
  markaz: MarkazSummary.fromJson(json['markaz'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MembershipToJson(Membership instance) =>
    <String, dynamic>{
      'id': instance.id,
      'markazId': instance.markazId,
      'userId': instance.userId,
      'role': _$MemberRoleEnumMap[instance.role]!,
      'active': instance.active,
      'joinedAt': instance.joinedAt.toIso8601String(),
      'markaz': instance.markaz.toJson(),
    };

MeResponse _$MeResponseFromJson(Map<String, dynamic> json) => MeResponse(
  user: User.fromJson(json['user'] as Map<String, dynamic>),
  memberships: (json['memberships'] as List<dynamic>)
      .map((e) => Membership.fromJson(e as Map<String, dynamic>))
      .toList(),
  activeMarkaz: json['activeMarkaz'] == null
      ? null
      : Markaz.fromJson(json['activeMarkaz'] as Map<String, dynamic>),
  role: $enumDecodeNullable(_$MemberRoleEnumMap, json['role']),
  restriction: $enumDecodeNullable(
    _$MarkazRestrictionEnumMap,
    json['restriction'],
  ),
);

Map<String, dynamic> _$MeResponseToJson(MeResponse instance) =>
    <String, dynamic>{
      'user': instance.user.toJson(),
      'memberships': instance.memberships.map((e) => e.toJson()).toList(),
      'activeMarkaz': instance.activeMarkaz?.toJson(),
      'role': _$MemberRoleEnumMap[instance.role],
      'restriction': _$MarkazRestrictionEnumMap[instance.restriction],
    };

const _$MarkazRestrictionEnumMap = {
  MarkazRestriction.markazPending: 'MARKAZ_PENDING',
  MarkazRestriction.markazSuspended: 'MARKAZ_SUSPENDED',
  MarkazRestriction.subscriptionPastDue: 'SUBSCRIPTION_PAST_DUE',
};

Message _$MessageFromJson(Map<String, dynamic> json) => Message(
  id: json['id'] as String,
  conversationId: json['conversationId'] as String,
  senderId: json['senderId'] as String,
  body: json['body'] as String?,
  fileKey: json['fileKey'] as String?,
  fileType: json['fileType'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  editedAt: json['editedAt'] == null
      ? null
      : DateTime.parse(json['editedAt'] as String),
  deletedAt: json['deletedAt'] == null
      ? null
      : DateTime.parse(json['deletedAt'] as String),
  sender: UserSummary.fromJson(json['sender'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MessageToJson(Message instance) => <String, dynamic>{
  'id': instance.id,
  'conversationId': instance.conversationId,
  'senderId': instance.senderId,
  'body': instance.body,
  'fileKey': instance.fileKey,
  'fileType': instance.fileType,
  'createdAt': instance.createdAt.toIso8601String(),
  'editedAt': instance.editedAt?.toIso8601String(),
  'deletedAt': instance.deletedAt?.toIso8601String(),
  'sender': instance.sender.toJson(),
};

MessageCreate _$MessageCreateFromJson(Map<String, dynamic> json) =>
    MessageCreate(body: json['body'] as String);

Map<String, dynamic> _$MessageCreateToJson(MessageCreate instance) =>
    <String, dynamic>{'body': instance.body};

MessagePage _$MessagePageFromJson(Map<String, dynamic> json) => MessagePage(
  items: (json['items'] as List<dynamic>)
      .map((e) => Message.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$MessagePageToJson(MessagePage instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': instance.nextCursor,
    };

Notification _$NotificationFromJson(Map<String, dynamic> json) => Notification(
  id: json['id'] as String,
  type: json['type'] as String,
  title: json['title'] as String,
  body: json['body'] as String?,
  data: json['data'] == null
      ? null
      : NotificationData.fromJson(json['data'] as Map<String, dynamic>),
  readAt: json['readAt'] == null
      ? null
      : DateTime.parse(json['readAt'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$NotificationToJson(Notification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'title': instance.title,
      'body': instance.body,
      'data': instance.data?.toJson(),
      'readAt': instance.readAt?.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
    };

NotificationData _$NotificationDataFromJson(Map<String, dynamic> json) =>
    NotificationData(
      sessionId: json['sessionId'] as String?,
      conversationId: json['conversationId'] as String?,
      studentId: json['studentId'] as String?,
    );

Map<String, dynamic> _$NotificationDataToJson(NotificationData instance) =>
    <String, dynamic>{
      'sessionId': ?instance.sessionId,
      'conversationId': ?instance.conversationId,
      'studentId': ?instance.studentId,
    };

NotificationPage _$NotificationPageFromJson(Map<String, dynamic> json) =>
    NotificationPage(
      items: (json['items'] as List<dynamic>)
          .map((e) => Notification.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$NotificationPageToJson(NotificationPage instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': instance.nextCursor,
    };

NotificationPreference _$NotificationPreferenceFromJson(
  Map<String, dynamic> json,
) => NotificationPreference(
  type: json['type'] as String,
  push: json['push'] as bool,
  email: json['email'] as bool,
);

Map<String, dynamic> _$NotificationPreferenceToJson(
  NotificationPreference instance,
) => <String, dynamic>{
  'type': instance.type,
  'push': instance.push,
  'email': instance.email,
};

NotificationPreferencePage _$NotificationPreferencePageFromJson(
  Map<String, dynamic> json,
) => NotificationPreferencePage(
  items: (json['items'] as List<dynamic>)
      .map((e) => NotificationPreference.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$NotificationPreferencePageToJson(
  NotificationPreferencePage instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'nextCursor': instance.nextCursor,
};

NotificationPreferenceUpdate _$NotificationPreferenceUpdateFromJson(
  Map<String, dynamic> json,
) => NotificationPreferenceUpdate(
  type: json['type'] as String,
  push: json['push'] as bool,
);

Map<String, dynamic> _$NotificationPreferenceUpdateToJson(
  NotificationPreferenceUpdate instance,
) => <String, dynamic>{'type': instance.type, 'push': instance.push};

NotificationsRead _$NotificationsReadFromJson(Map<String, dynamic> json) =>
    NotificationsRead(
      ids: (json['ids'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$NotificationsReadToJson(NotificationsRead instance) =>
    <String, dynamic>{'ids': ?instance.ids};

Parent _$ParentFromJson(Map<String, dynamic> json) => Parent(
  id: json['id'] as String,
  firstName: json['firstName'] as String?,
  lastName: json['lastName'] as String?,
  imageUrl: json['imageUrl'] as String?,
  email: json['email'] as String,
  phone: json['phone'] as String?,
  childLinks: (json['childLinks'] as List<dynamic>)
      .map((e) => ChildLink.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ParentToJson(Parent instance) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'imageUrl': instance.imageUrl,
  'email': instance.email,
  'phone': instance.phone,
  'childLinks': instance.childLinks.map((e) => e.toJson()).toList(),
};

ParentContact _$ParentContactFromJson(Map<String, dynamic> json) =>
    ParentContact(
      id: json['id'] as String,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      imageUrl: json['imageUrl'] as String?,
      phone: json['phone'] as String?,
    );

Map<String, dynamic> _$ParentContactToJson(ParentContact instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'imageUrl': instance.imageUrl,
      'phone': instance.phone,
    };

ParentPage _$ParentPageFromJson(Map<String, dynamic> json) => ParentPage(
  items: (json['items'] as List<dynamic>)
      .map((e) => Parent.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$ParentPageToJson(ParentPage instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': instance.nextCursor,
    };

PlanSummary _$PlanSummaryFromJson(Map<String, dynamic> json) => PlanSummary(
  code: json['code'] as String,
  name: json['name'] as String,
  maxStudents: (json['maxStudents'] as num?)?.toInt(),
  maxCourses: (json['maxCourses'] as num?)?.toInt(),
  maxTutors: (json['maxTutors'] as num?)?.toInt(),
);

Map<String, dynamic> _$PlanSummaryToJson(PlanSummary instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'maxStudents': instance.maxStudents,
      'maxCourses': instance.maxCourses,
      'maxTutors': instance.maxTutors,
    };

PlanUsage _$PlanUsageFromJson(Map<String, dynamic> json) => PlanUsage(
  maxStudents: (json['maxStudents'] as num).toInt(),
  maxCourses: (json['maxCourses'] as num).toInt(),
  maxTutors: (json['maxTutors'] as num).toInt(),
);

Map<String, dynamic> _$PlanUsageToJson(PlanUsage instance) => <String, dynamic>{
  'maxStudents': instance.maxStudents,
  'maxCourses': instance.maxCourses,
  'maxTutors': instance.maxTutors,
};

ScheduleRule _$ScheduleRuleFromJson(Map<String, dynamic> json) => ScheduleRule(
  id: json['id'] as String,
  markazId: json['markazId'] as String,
  classGroupId: json['classGroupId'] as String,
  weekday: (json['weekday'] as num).toInt(),
  startTime: json['startTime'] as String,
  durationMin: (json['durationMin'] as num).toInt(),
  mode: $enumDecode(_$ClassModeEnumMap, json['mode']),
  meetingUrl: json['meetingUrl'] as String?,
  location: json['location'] as String?,
  startsOn: json['startsOn'] as String,
  endsOn: json['endsOn'] as String?,
  active: json['active'] as bool,
);

Map<String, dynamic> _$ScheduleRuleToJson(ScheduleRule instance) =>
    <String, dynamic>{
      'id': instance.id,
      'markazId': instance.markazId,
      'classGroupId': instance.classGroupId,
      'weekday': instance.weekday,
      'startTime': instance.startTime,
      'durationMin': instance.durationMin,
      'mode': _$ClassModeEnumMap[instance.mode]!,
      'meetingUrl': instance.meetingUrl,
      'location': instance.location,
      'startsOn': instance.startsOn,
      'endsOn': instance.endsOn,
      'active': instance.active,
    };

ScheduleRuleCreate _$ScheduleRuleCreateFromJson(Map<String, dynamic> json) =>
    ScheduleRuleCreate(
      weekday: (json['weekday'] as num).toInt(),
      startTime: json['startTime'] as String,
      durationMin: (json['durationMin'] as num).toInt(),
      mode: $enumDecodeNullable(_$ClassModeEnumMap, json['mode']),
      meetingUrl: json['meetingUrl'] as String?,
      location: json['location'] as String?,
      startsOn: json['startsOn'] as String?,
      endsOn: json['endsOn'] as String?,
    );

Map<String, dynamic> _$ScheduleRuleCreateToJson(ScheduleRuleCreate instance) =>
    <String, dynamic>{
      'weekday': instance.weekday,
      'startTime': instance.startTime,
      'durationMin': instance.durationMin,
      'mode': ?_$ClassModeEnumMap[instance.mode],
      'meetingUrl': ?instance.meetingUrl,
      'location': ?instance.location,
      'startsOn': ?instance.startsOn,
      'endsOn': ?instance.endsOn,
    };

ScheduleRuleUpdate _$ScheduleRuleUpdateFromJson(Map<String, dynamic> json) =>
    ScheduleRuleUpdate(
      weekday: (json['weekday'] as num?)?.toInt(),
      startTime: json['startTime'] as String?,
      durationMin: (json['durationMin'] as num?)?.toInt(),
      mode: $enumDecodeNullable(_$ClassModeEnumMap, json['mode']),
      meetingUrl: json['meetingUrl'] as String?,
      location: json['location'] as String?,
      startsOn: json['startsOn'] as String?,
      endsOn: json['endsOn'] as String?,
    );

Map<String, dynamic> _$ScheduleRuleUpdateToJson(ScheduleRuleUpdate instance) =>
    <String, dynamic>{
      'weekday': ?instance.weekday,
      'startTime': ?instance.startTime,
      'durationMin': ?instance.durationMin,
      'mode': ?_$ClassModeEnumMap[instance.mode],
      'meetingUrl': ?instance.meetingUrl,
      'location': ?instance.location,
      'startsOn': ?instance.startsOn,
      'endsOn': ?instance.endsOn,
    };

SessionCancel _$SessionCancelFromJson(Map<String, dynamic> json) =>
    SessionCancel(reason: json['reason'] as String?);

Map<String, dynamic> _$SessionCancelToJson(SessionCancel instance) =>
    <String, dynamic>{'reason': ?instance.reason};

SessionHifz _$SessionHifzFromJson(Map<String, dynamic> json) => SessionHifz(
  date: json['date'] as String,
  canLog: json['canLog'] as bool,
  items: (json['items'] as List<dynamic>)
      .map((e) => HifzRecord.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SessionHifzToJson(SessionHifz instance) =>
    <String, dynamic>{
      'date': instance.date,
      'canLog': instance.canLog,
      'items': instance.items.map((e) => e.toJson()).toList(),
    };

SessionsToday _$SessionsTodayFromJson(Map<String, dynamic> json) =>
    SessionsToday(
      scheduled: (json['scheduled'] as num).toInt(),
      live: (json['live'] as num).toInt(),
      done: (json['done'] as num).toInt(),
      cancelled: (json['cancelled'] as num).toInt(),
    );

Map<String, dynamic> _$SessionsTodayToJson(SessionsToday instance) =>
    <String, dynamic>{
      'scheduled': instance.scheduled,
      'live': instance.live,
      'done': instance.done,
      'cancelled': instance.cancelled,
    };

SessionUpdate _$SessionUpdateFromJson(Map<String, dynamic> json) =>
    SessionUpdate(
      startsAt: json['startsAt'] == null
          ? null
          : DateTime.parse(json['startsAt'] as String),
      durationMin: (json['durationMin'] as num?)?.toInt(),
      tutorId: json['tutorId'] as String?,
    );

Map<String, dynamic> _$SessionUpdateToJson(SessionUpdate instance) =>
    <String, dynamic>{
      'startsAt': ?instance.startsAt?.toIso8601String(),
      'durationMin': ?instance.durationMin,
      'tutorId': ?instance.tutorId,
    };

Student _$StudentFromJson(Map<String, dynamic> json) => Student(
  id: json['id'] as String,
  firstName: json['firstName'] as String?,
  lastName: json['lastName'] as String?,
  imageUrl: json['imageUrl'] as String?,
  enrollments: (json['enrollments'] as List<dynamic>)
      .map((e) => StudentEnrollment.fromJson(e as Map<String, dynamic>))
      .toList(),
  progress: (json['progress'] as List<dynamic>)
      .map((e) => StudentProgress.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$StudentToJson(Student instance) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'imageUrl': instance.imageUrl,
  'enrollments': instance.enrollments.map((e) => e.toJson()).toList(),
  'progress': instance.progress.map((e) => e.toJson()).toList(),
};

StudentDetail _$StudentDetailFromJson(Map<String, dynamic> json) =>
    StudentDetail(
      id: json['id'] as String,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      imageUrl: json['imageUrl'] as String?,
      enrollments: (json['enrollments'] as List<dynamic>)
          .map((e) => StudentEnrollment.fromJson(e as Map<String, dynamic>))
          .toList(),
      progress: (json['progress'] as List<dynamic>)
          .map((e) => StudentProgress.fromJson(e as Map<String, dynamic>))
          .toList(),
      parentLinks: (json['parentLinks'] as List<dynamic>)
          .map((e) => Guardian.fromJson(e as Map<String, dynamic>))
          .toList(),
      attendedLast30Days: (json['attendedLast30Days'] as num).toInt(),
      markedLast30Days: (json['markedLast30Days'] as num).toInt(),
    );

Map<String, dynamic> _$StudentDetailToJson(StudentDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'imageUrl': instance.imageUrl,
      'enrollments': instance.enrollments.map((e) => e.toJson()).toList(),
      'progress': instance.progress.map((e) => e.toJson()).toList(),
      'parentLinks': instance.parentLinks.map((e) => e.toJson()).toList(),
      'attendedLast30Days': instance.attendedLast30Days,
      'markedLast30Days': instance.markedLast30Days,
    };

StudentEnrollment _$StudentEnrollmentFromJson(Map<String, dynamic> json) =>
    StudentEnrollment(
      id: json['id'] as String,
      classGroupId: json['classGroupId'] as String,
      active: json['active'] as bool,
      enrolledAt: DateTime.parse(json['enrolledAt'] as String),
      endedAt: json['endedAt'] == null
          ? null
          : DateTime.parse(json['endedAt'] as String),
      classGroup: ClassGroupSummary.fromJson(
        json['classGroup'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$StudentEnrollmentToJson(StudentEnrollment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'classGroupId': instance.classGroupId,
      'active': instance.active,
      'enrolledAt': instance.enrolledAt.toIso8601String(),
      'endedAt': instance.endedAt?.toIso8601String(),
      'classGroup': instance.classGroup.toJson(),
    };

StudentPage _$StudentPageFromJson(Map<String, dynamic> json) => StudentPage(
  items: (json['items'] as List<dynamic>)
      .map((e) => Student.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextCursor: json['nextCursor'] as String?,
  total: (json['total'] as num).toInt(),
);

Map<String, dynamic> _$StudentPageToJson(StudentPage instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': instance.nextCursor,
      'total': instance.total,
    };

StudentProgress _$StudentProgressFromJson(Map<String, dynamic> json) =>
    StudentProgress(
      id: json['id'] as String,
      markazId: json['markazId'] as String,
      studentId: json['studentId'] as String,
      courseId: json['courseId'] as String,
      percent: (json['percent'] as num).toInt(),
      currentSurah: (json['currentSurah'] as num?)?.toInt(),
      currentAyah: (json['currentAyah'] as num?)?.toInt(),
      juzCompleted: (json['juzCompleted'] as num).toInt(),
      attendanceRate: (json['attendanceRate'] as num?)?.toInt(),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      course: CourseSummary.fromJson(json['course'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StudentProgressToJson(StudentProgress instance) =>
    <String, dynamic>{
      'id': instance.id,
      'markazId': instance.markazId,
      'studentId': instance.studentId,
      'courseId': instance.courseId,
      'percent': instance.percent,
      'currentSurah': instance.currentSurah,
      'currentAyah': instance.currentAyah,
      'juzCompleted': instance.juzCompleted,
      'attendanceRate': instance.attendanceRate,
      'updatedAt': instance.updatedAt.toIso8601String(),
      'course': instance.course.toJson(),
    };

StudentProgressPage _$StudentProgressPageFromJson(Map<String, dynamic> json) =>
    StudentProgressPage(
      items: (json['items'] as List<dynamic>)
          .map((e) => StudentProgress.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$StudentProgressPageToJson(
  StudentProgressPage instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'nextCursor': instance.nextCursor,
};

Subscription _$SubscriptionFromJson(Map<String, dynamic> json) => Subscription(
  status: $enumDecode(_$SubscriptionStatusEnumMap, json['status']),
  trialEndsAt: json['trialEndsAt'] == null
      ? null
      : DateTime.parse(json['trialEndsAt'] as String),
  currentPeriodEnd: json['currentPeriodEnd'] == null
      ? null
      : DateTime.parse(json['currentPeriodEnd'] as String),
  pastDueSince: json['pastDueSince'] == null
      ? null
      : DateTime.parse(json['pastDueSince'] as String),
  cancelAtPeriodEnd: json['cancelAtPeriodEnd'] as bool,
  plan: PlanSummary.fromJson(json['plan'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SubscriptionToJson(Subscription instance) =>
    <String, dynamic>{
      'status': _$SubscriptionStatusEnumMap[instance.status]!,
      'trialEndsAt': instance.trialEndsAt?.toIso8601String(),
      'currentPeriodEnd': instance.currentPeriodEnd?.toIso8601String(),
      'pastDueSince': instance.pastDueSince?.toIso8601String(),
      'cancelAtPeriodEnd': instance.cancelAtPeriodEnd,
      'plan': instance.plan.toJson(),
    };

const _$SubscriptionStatusEnumMap = {
  SubscriptionStatus.trialing: 'TRIALING',
  SubscriptionStatus.active: 'ACTIVE',
  SubscriptionStatus.pastDue: 'PAST_DUE',
  SubscriptionStatus.cancelled: 'CANCELLED',
};

SubscriptionUsage _$SubscriptionUsageFromJson(Map<String, dynamic> json) =>
    SubscriptionUsage(
      status: $enumDecode(_$SubscriptionStatusEnumMap, json['status']),
      trialEndsAt: json['trialEndsAt'] == null
          ? null
          : DateTime.parse(json['trialEndsAt'] as String),
      plan: PlanSummary.fromJson(json['plan'] as Map<String, dynamic>),
      used: PlanUsage.fromJson(json['used'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SubscriptionUsageToJson(SubscriptionUsage instance) =>
    <String, dynamic>{
      'status': _$SubscriptionStatusEnumMap[instance.status]!,
      'trialEndsAt': instance.trialEndsAt?.toIso8601String(),
      'plan': instance.plan.toJson(),
      'used': instance.used.toJson(),
    };

SupportTicket _$SupportTicketFromJson(Map<String, dynamic> json) =>
    SupportTicket(
      id: json['id'] as String,
      markazId: json['markazId'] as String?,
      userId: json['userId'] as String,
      subject: json['subject'] as String,
      status: $enumDecode(_$TicketStatusEnumMap, json['status']),
      priority: $enumDecode(_$TicketPriorityEnumMap, json['priority']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$SupportTicketToJson(SupportTicket instance) =>
    <String, dynamic>{
      'id': instance.id,
      'markazId': instance.markazId,
      'userId': instance.userId,
      'subject': instance.subject,
      'status': _$TicketStatusEnumMap[instance.status]!,
      'priority': _$TicketPriorityEnumMap[instance.priority]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$TicketStatusEnumMap = {
  TicketStatus.open: 'OPEN',
  TicketStatus.pending: 'PENDING',
  TicketStatus.resolved: 'RESOLVED',
  TicketStatus.closed: 'CLOSED',
};

const _$TicketPriorityEnumMap = {
  TicketPriority.low: 'LOW',
  TicketPriority.normal: 'NORMAL',
  TicketPriority.high: 'HIGH',
};

SupportTicketCreate _$SupportTicketCreateFromJson(Map<String, dynamic> json) =>
    SupportTicketCreate(
      subject: json['subject'] as String,
      body: json['body'] as String,
    );

Map<String, dynamic> _$SupportTicketCreateToJson(
  SupportTicketCreate instance,
) => <String, dynamic>{'subject': instance.subject, 'body': instance.body};

Tutor _$TutorFromJson(Map<String, dynamic> json) => Tutor(
  id: json['id'] as String,
  firstName: json['firstName'] as String?,
  lastName: json['lastName'] as String?,
  imageUrl: json['imageUrl'] as String?,
  title: $enumDecodeNullable(_$UserTitleEnumMap, json['title']),
  email: json['email'] as String,
  phone: json['phone'] as String?,
  role: $enumDecode(_$MemberRoleEnumMap, json['role']),
  classCount: (json['classCount'] as num).toInt(),
);

Map<String, dynamic> _$TutorToJson(Tutor instance) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'imageUrl': instance.imageUrl,
  'title': _$UserTitleEnumMap[instance.title],
  'email': instance.email,
  'phone': instance.phone,
  'role': _$MemberRoleEnumMap[instance.role]!,
  'classCount': instance.classCount,
};

const _$UserTitleEnumMap = {
  UserTitle.ustadh: 'USTADH',
  UserTitle.ustadha: 'USTADHA',
  UserTitle.sheikh: 'SHEIKH',
  UserTitle.shaykha: 'SHAYKHA',
};

TutorPage _$TutorPageFromJson(Map<String, dynamic> json) => TutorPage(
  items: (json['items'] as List<dynamic>)
      .map((e) => Tutor.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$TutorPageToJson(TutorPage instance) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'nextCursor': instance.nextCursor,
};

UnreadCount _$UnreadCountFromJson(Map<String, dynamic> json) =>
    UnreadCount(count: (json['count'] as num).toInt());

Map<String, dynamic> _$UnreadCountToJson(UnreadCount instance) =>
    <String, dynamic>{'count': instance.count};

User _$UserFromJson(Map<String, dynamic> json) => User(
  id: json['id'] as String,
  email: json['email'] as String,
  firstName: json['firstName'] as String?,
  lastName: json['lastName'] as String?,
  title: $enumDecodeNullable(_$UserTitleEnumMap, json['title']),
  phone: json['phone'] as String?,
  imageUrl: json['imageUrl'] as String?,
  locale: json['locale'] as String,
  platformAdmin: json['platformAdmin'] as bool,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'title': _$UserTitleEnumMap[instance.title],
  'phone': instance.phone,
  'imageUrl': instance.imageUrl,
  'locale': instance.locale,
  'platformAdmin': instance.platformAdmin,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};

UserSummary _$UserSummaryFromJson(Map<String, dynamic> json) => UserSummary(
  id: json['id'] as String,
  firstName: json['firstName'] as String?,
  lastName: json['lastName'] as String?,
  imageUrl: json['imageUrl'] as String?,
);

Map<String, dynamic> _$UserSummaryToJson(UserSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'imageUrl': instance.imageUrl,
    };
