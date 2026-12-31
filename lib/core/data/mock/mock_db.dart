import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/failure.dart';
import 'package:al_riwaq/core/data/local/device_settings.dart';
import 'package:al_riwaq/core/data/mock/mock_chats.dart';
import 'package:al_riwaq/core/data/mock/mock_notifications.dart';
import 'package:al_riwaq/core/quran/quran.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/hifz/domain/hifz_rules.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// In-memory data behind every mock repository, shaped like the API.
///
/// Seeded with Al-Noor Islamic Academy: tutor Ahmed Hassan (signed in),
/// tutor Omar Farah, 2 courses, 4 class groups (3 Ahmed's, Hifz Group C
/// Omar's), 10 students, 9 parents (Sumaya has none), and three weeks
/// (last, this, next; Mon–Sun, Markaz time) of sessions around [now].
/// Each week Ahmed has 13 sessions;
/// Monday has a morning Hifz, Tajweed at 16:30 and Hifz at 18:00.
/// This week, Ahmed substitutes for Omar on Thursday (Group C, 10:00) and
/// Friday's Tajweed is CANCELLED. Sessions that have ended are DONE with
/// attendance; later ones are SCHEDULED. Repositories mutate it, so a
/// started session or saved attendance shows up everywhere.
class MockDb {
  new seed({DateTime? now, this.activeMarkazId = markazId})
    : now = (now ?? DateTime.now()).toUtc() {
    initTimeZones();
    _seed();
  }

  /// The moment the data was seeded for, in UTC.
  final DateTime now;

  static const markazId = 'org_alnoor';

  /// Ahmed's own new Markaz, still empty, where he is OWNER.
  static const secondMarkazId = 'org_daralhuda';

  /// The Markaz in the token: what this database holds the data of.
  final String activeMarkazId;
  static const tutorId = 'user_ahmed';

  /// Teaches Hifz Group C; Ahmed covers one of his sessions this week.
  static const otherTutorId = 'user_omar';
  static const timezone = 'Africa/Nairobi';

  late final Markaz markaz;
  late Membership membership;

  /// What the API would say limits the caller, for the banner; set in tests.
  MarkazRestriction? restriction;

  /// Every invitation, by id.
  final invitations = <String, Invitation>{};

  /// Nothing runs when an invitation expires, so it is worked out.
  InvitationStatus invitationStatus(Invitation i) =>
      i.status == InvitationStatus.pending && !i.expiresAt.isAfter(clock())
      ? InvitationStatus.expired
      : i.status;

  Iterable<Invitation> get pendingInvitations => invitations.values.where(
    (i) => invitationStatus(i) == InvitationStatus.pending,
  );

  /// Members with the parent role, linked to a student or not.
  final parentIds = <String>{};

  /// The caller's memberships in other Markaz.
  final List<Membership> otherMemberships = [];
  final List<LibraryItem> library = [];
  final Map<String, SupportTicket> tickets = {};
  final users = <String, User>{};
  final courses = <String, CourseSummary>{};

  /// Archived ones too. Change them with [saveCourse].
  final courseDetails = <String, CourseDetail>{};

  /// Active courses the plan allows.
  static const maxCourses = 5;

  /// Tutors and pending tutor invitations the plan allows.
  static const maxTutors = 3;
  final lessons = <String, LessonSummary>{};

  /// Lesson notes and materials, by lesson id.
  final lessonDetails = <String, LessonDetail>{};
  final classGroups = <String, ClassGroup>{};
  final scheduleRules = <ScheduleRule>[];
  final enrollments = <Enrollment>[];
  final sessions = <String, ClassSession>{};

  /// sessionId → studentId → row.
  final attendance = <String, Map<String, Attendance>>{};
  final progress = <StudentProgress>[];
  final guardians = <Guardian>[];
  final hifzRecords = <String, HifzRecord>{};
  final assessments = <String, Assessment>{};

  /// Conversations and messages, with the chat permission rule.
  late final MockChats chats = MockChats(this);

  /// The tutor's notifications (the bell on Home).
  late final MockNotifications notifications = MockNotifications(this);

  /// Idempotency-Key → id of the assessment it created.
  final idempotencyKeys = <String, String>{};

  int _nextId = 1;

  /// A fresh id, like the API's cuid().
  String newId(String prefix) => '${prefix}_${_nextId++}';

  /// "Now" for the repositories: the seed time, fixed so results are
  /// deterministic (a started class is stamped with it).
  DateTime clock() => now;

  /// Adds or changes a course, also where its classes and progress show it.
  void saveCourse(CourseDetail course) {
    final CourseDetail(:id, :title, :category, :level) = course;
    final summary = CourseSummary(
      id: id,
      title: title,
      category: category,
      level: level,
    );
    courseDetails[id] = course;
    courses[id] = summary;
    classGroups.updateAll(
      (_, g) => g.courseId == id ? g.copyWith(course: summary) : g,
    );
    for (final (i, p) in progress.indexed) {
      if (p.courseId == id) progress[i] = p.copyWith(course: summary);
    }
  }

  // ── Views ────────────────────────────────────────────────────────────

  UserSummary userSummary(String id) {
    final u = users[id]!;
    return UserSummary(
      id: u.id,
      firstName: u.firstName,
      lastName: u.lastName,
      imageUrl: u.imageUrl,
    );
  }

  ClassGroupSummary classGroupSummary(String id) {
    final g = classGroups[id]!;
    return ClassGroupSummary(
      id: g.id,
      name: g.name,
      courseId: g.courseId,
      course: g.course,
      studentCount: g.studentCount,
    );
  }

  /// The class group with its course, tutor, active rules and enrollments.
  ClassGroupDetail classGroupDetail(String id) {
    final g = classGroups[id]!;
    return ClassGroupDetail(
      id: g.id,
      markazId: g.markazId,
      courseId: g.courseId,
      tutorId: g.tutorId,
      name: g.name,
      capacity: g.capacity,
      active: g.active,
      createdAt: g.createdAt,
      updatedAt: g.updatedAt,
      course: g.course,
      tutor: g.tutor,
      studentCount: g.studentCount,
      scheduleRules: scheduleRules
          .where((r) => r.classGroupId == g.id && r.active)
          .toList(),
      enrollments: enrollmentsOf(g.id),
    );
  }

  // ── Access (the API's rules for the signed-in tutor) ─────────────────

  bool get isOwner => membership.role == MemberRole.owner;

  /// A session its tutor (a substitute too), its class group's tutor or an
  /// owner may see; for anyone else it doesn't exist (404).
  ClassSession visibleSession(String id) {
    final s = sessions[id];
    if (s == null) throw const NotFoundFailure();
    final groupTutor = classGroups[s.classGroupId]!.tutorId;
    final visible = isOwner || s.tutorId == tutorId || groupTutor == tutorId;
    if (!visible) throw const NotFoundFailure();
    return s;
  }

  /// Start, end and mark attendance: the session's tutor or an owner.
  bool canManage(ClassSession s) => isOwner || s.tutorId == tutorId;

  /// [visibleSession], and 403 unless the caller [canManage] it.
  ClassSession manageableSession(String id) {
    final s = visibleSession(id);
    if (!canManage(s)) throw const ForbiddenFailure();
    return s;
  }

  /// Active enrollments in [classGroupId].
  List<Enrollment> enrollmentsOf(String classGroupId) => enrollments
      .where((e) => e.classGroupId == classGroupId && e.active)
      .toList();

  /// Class groups taught by [tutorId].
  Iterable<ClassGroup> classGroupsOf(String tutorId) =>
      classGroups.values.where((g) => g.tutorId == tutorId);

  /// Students actively enrolled in any class group of [tutorId].
  Set<String> studentIdsOf(String tutorId) {
    final groups = classGroupsOf(tutorId).map((g) => g.id).toSet();
    return {
      for (final e in enrollments)
        if (e.active && groups.contains(e.classGroupId)) e.studentId,
    };
  }

  /// Whether the caller teaches [studentId] ([courseId], when given) or is
  /// an owner: who may assess the student.
  bool canAssess(String studentId, {String? courseId}) =>
      isOwner ||
      enrollments.any((e) {
        final group = classGroups[e.classGroupId]!;
        return e.active &&
            e.studentId == studentId &&
            group.tutorId == tutorId &&
            (courseId == null || group.courseId == courseId);
      });

  /// Whether the caller may log Hifz for [studentId] on [date] (a Markaz day):
  /// their Hifz tutor, an owner, or whoever teaches a session of their class
  /// that day (a substitute).
  bool canLogHifz(String studentId, String date) => enrollments.any((e) {
    final group = classGroups[e.classGroupId]!;
    return e.active &&
        e.studentId == studentId &&
        group.course.category == CourseCategory.hifz &&
        (isOwner ||
            group.tutorId == tutorId ||
            sessions.values.any(
              (s) =>
                  s.classGroupId == group.id &&
                  s.tutorId == tutorId &&
                  s.status != ClassStatus.cancelled &&
                  sessionDay(s) == date,
            ));
  });

  /// The Markaz day of [s], "2026-12-14".
  String sessionDay(ClassSession s) =>
      isoDate(markazDate(s.startsAt, timezone));

  /// Today in the Markaz.
  DateTime get today => markazDate(clock(), timezone);

  /// Recalculates the student's Hifz progress from their NEW records, as the
  /// API does on every write; null without a Hifz progress row.
  StudentProgress? refreshHifzProgress(String studentId) {
    final i = progress.indexWhere(
      (p) =>
          p.studentId == studentId && p.course.category == CourseCategory.hifz,
    );
    if (i < 0) return null;
    final now = hifzProgress(
      hifzRecords.values.where((r) => r.studentId == studentId),
    );
    return progress[i] = progress[i].copyWith(
      percent: now.percent,
      currentSurah: now.surah,
      currentAyah: now.ayah,
      juzCompleted: now.juzCompleted,
      updatedAt: clock(),
    );
  }

  // ── Seed ─────────────────────────────────────────────────────────────

  DateTime get _created => DateTime.utc(2026, 3);

  void _seed() {
    final alNoor = Markaz(
      id: markazId,
      name: 'Al-Noor Islamic Academy',
      slug: 'al-noor',
      logoUrl: null,
      description:
          'Qur’an, Tajweed and Arabic for all ages, in Garissa '
          'and online.',
      country: 'KE',
      timezone: timezone,
      currency: 'KES',
      status: MarkazStatus.active,
      createdAt: DateTime.utc(2026, 2),
      updatedAt: DateTime.utc(2026, 2),
    );
    final darAlHuda = alNoor.copyWith(
      id: secondMarkazId,
      name: 'Dar Al-Huda Institute',
      slug: 'dar-al-huda',
      description: null,
      createdAt: DateTime.utc(2026, 11),
      updatedAt: DateTime.utc(2026, 11),
    );
    final teaching = _membership('mem_ahmed', alNoor, MemberRole.tutor);
    final owning = _membership('mem_ahmed_2', darAlHuda, MemberRole.owner);
    final second = activeMarkazId == secondMarkazId;
    markaz = second ? darAlHuda : alNoor;
    membership = second ? owning : teaching;
    otherMemberships.add(second ? teaching : owning);

    _person(
      tutorId,
      'Ahmed',
      'Hassan',
      '+254 700 100 001',
      title: UserTitle.ustadh,
    );
    if (second) return;
    _person(
      otherTutorId,
      'Omar',
      'Farah',
      '+254 700 100 002',
      title: UserTitle.ustadh,
    );
    const students = [
      ('user_yusuf', 'Yusuf', 'Ali'),
      ('user_maryam', 'Maryam', 'Abdi'),
      ('user_ibrahim', 'Ibrahim', 'Noor'),
      ('user_hafsa', 'Hafsa', 'Omar'),
      ('user_zakaria', 'Zakaria', 'Hussein'),
      ('user_aisha', 'Aisha', 'Mohamed'),
      ('user_bilal', 'Bilal', 'Yusuf'),
      ('user_khadija', 'Khadija', 'Farah'),
      ('user_abdirahman', 'Abdirahman', 'Said'),
      ('user_sumaya', 'Sumaya', 'Ahmed'),
    ];
    for (final (id, first, last) in students) {
      _person(id, first, last, null);
    }
    const parents = [
      ('user_ali_hassan', 'Ali', 'Hassan', 'user_yusuf', 'father'),
      ('user_fatuma_abdi', 'Fatuma', 'Abdi', 'user_maryam', 'mother'),
      ('user_noor_ibrahim', 'Noor', 'Ibrahim', 'user_ibrahim', 'father'),
      ('user_halima_omar', 'Halima', 'Omar', 'user_hafsa', 'mother'),
      ('user_said_abdi', 'Said', 'Abdi', 'user_abdirahman', 'guardian'),
      ('user_hussein_adan', 'Hussein', 'Adan', 'user_zakaria', 'father'),
      ('user_amina_mohamed', 'Amina', 'Mohamed', 'user_aisha', 'mother'),
      ('user_yusuf_bilal', 'Yusuf', 'Bilal', 'user_bilal', 'father'),
      ('user_sahra_farah', 'Sahra', 'Farah', 'user_khadija', 'mother'),
    ];
    for (final (i, (id, first, last, studentId, relation)) in parents.indexed) {
      _person(id, first, last, '+254 711 200 0${i + 10}');
      parentIds.add(id);
      final parent = users[id]!;
      guardians.add(
        Guardian(
          id: 'guardian_${i + 1}',
          parentId: id,
          studentId: studentId,
          relation: relation,
          parent: ParentContact(
            id: id,
            firstName: parent.firstName,
            lastName: parent.lastName,
            imageUrl: null,
            phone: parent.phone,
          ),
        ),
      );
    }

    for (final (id, email, role, daysAgo) in [
      ('invitation_tutor', 'abdullahi.yusuf@example.com', MemberRole.tutor, 2),
      ('invitation_parent', 'mariam.ali@example.com', MemberRole.parent, 40),
    ]) {
      final sentAt = now.subtract(Duration(days: daysAgo));
      invitations[id] = Invitation(
        id: id,
        email: email,
        role: role,
        studentId: null,
        status: InvitationStatus.pending,
        invitedById: tutorId,
        expiresAt: sentAt.add(const Duration(days: 30)),
        createdAt: sentAt,
      );
    }

    const courseRows = [
      ('course_hifz30', 'Hifz Juz 30', CourseCategory.hifz, 'Juz 30'),
      ('course_tajweed2', 'Tajweed Level 2', CourseCategory.tajweed, 'Level 2'),
    ];
    for (final (id, title, category, level) in courseRows) {
      saveCourse(
        CourseDetail(
          id: id,
          markazId: markazId,
          title: title,
          category: category,
          level: level,
          description: null,
          coverUrl: null,
          capacity: 12,
          active: true,
          createdAt: _created,
          updatedAt: _created,
          lessons: const [],
        ),
      );
    }
    const tajweedLessons = [
      'Noon saakin and tanween: izhar',
      'Noon saakin and tanween: idgham',
      'Ikhfa and iqlab',
    ];
    // Notes and one material each, except lesson 3 (notes only).
    const tajweedMaterials = [
      (
        'Read each example aloud; stop on the letter after the noon. '
            'Throat letters: ء ه ع ح غ خ.',
        ('Izhar chart', LibraryItemType.pdf),
      ),
      (
        'Idgham with and without ghunnah. Practise Al-Baqarah 2:5 and 2:19.',
        ('Idgham recitation examples', LibraryItemType.audio),
      ),
      ('Ikhfa: 15 letters. Iqlab: noon before baa becomes meem.', null),
    ];
    for (final (i, title) in tajweedLessons.indexed) {
      final id = 'lesson_tajweed_${i + 1}';
      lessons[id] = LessonSummary(id: id, position: i + 1, title: title);
      final (notes, material) = tajweedMaterials[i];
      lessonDetails[id] = LessonDetail(
        id: id,
        courseId: 'course_tajweed2',
        position: i + 1,
        title: title,
        content: notes,
        libraryItem: material == null
            ? null
            : LibraryItemSummary(
                id: 'library_tajweed_${i + 1}',
                title: material.$1,
                type: material.$2,
                url: null,
              ),
      );
    }

    // name (the short group name: the UI adds the course), course,
    // students, weekly slots (Prisma weekday 0 = Sun, "HH:mm" Markaz time),
    // minutes, mode, tutor
    const groups = [
      (
        'class_tajweed_a',
        'Group A',
        'course_tajweed2',
        [
          'user_yusuf',
          'user_maryam',
          'user_ibrahim',
          'user_hafsa',
          'user_zakaria',
          'user_aisha',
        ],
        [1, 3, 5],
        '16:30',
        45,
        ClassMode.online,
        tutorId,
      ),
      (
        'class_hifz_a',
        'Group A',
        'course_hifz30',
        ['user_yusuf', 'user_bilal', 'user_khadija', 'user_abdirahman'],
        [0, 1, 2, 4, 6],
        '06:30',
        60,
        ClassMode.inPerson,
        tutorId,
      ),
      (
        'class_hifz_b',
        'Group B',
        'course_hifz30',
        ['user_sumaya', 'user_aisha', 'user_maryam', 'user_zakaria'],
        [0, 1, 2, 3, 4],
        '18:00',
        45,
        ClassMode.online,
        tutorId,
      ),
      (
        'class_hifz_c',
        'Group C',
        'course_hifz30',
        ['user_bilal', 'user_ibrahim', 'user_hafsa'],
        [2, 4],
        '10:00',
        60,
        ClassMode.inPerson,
        otherTutorId,
      ),
    ];

    for (final (id, name, courseId, members, days, time, minutes, mode, tutor)
        in groups) {
      classGroups[id] = ClassGroup(
        id: id,
        markazId: markazId,
        courseId: courseId,
        tutorId: tutor,
        name: name,
        capacity: 12,
        active: true,
        createdAt: _created,
        updatedAt: _created,
        course: courses[courseId]!,
        tutor: userSummary(tutor),
        studentCount: members.length,
      );
      for (final studentId in members) {
        enrollments.add(
          Enrollment(
            id: 'enr_${id}_$studentId',
            markazId: markazId,
            classGroupId: id,
            studentId: studentId,
            active: true,
            enrolledAt: _created,
            endedAt: null,
            student: userSummary(studentId),
          ),
        );
      }
      for (final day in days) {
        scheduleRules.add(
          ScheduleRule(
            id: 'rule_${id}_$day',
            markazId: markazId,
            classGroupId: id,
            weekday: day,
            startTime: time,
            durationMin: minutes,
            mode: mode,
            meetingUrl: mode == ClassMode.online
                ? 'https://meet.example.com/${id.replaceAll('_', '-')}'
                : null,
            location: mode == ClassMode.inPerson
                ? 'Al-Noor Centre, Garissa'
                : null,
            startsOn: '2026-03-01',
            endsOn: null,
            active: true,
          ),
        );
      }
    }

    _seedSessions();
    _seedProgress();
    _seedAssessments();
    _seedLibrary();
  }

  Membership _membership(String id, Markaz markaz, MemberRole role) =>
      Membership(
        id: id,
        markazId: markaz.id,
        userId: tutorId,
        role: role,
        active: true,
        joinedAt: _created,
        markaz: MarkazSummary(
          id: markaz.id,
          name: markaz.name,
          slug: markaz.slug,
          logoUrl: markaz.logoUrl,
          timezone: markaz.timezone,
        ),
      );

  /// Newest first. The first two are the materials of Tajweed lessons 1–2.
  void _seedLibrary() {
    const mb = 1024 * 1024;
    const items = [
      (
        'library_tajweed_1',
        'Izhar chart',
        'The six throat letters with examples.',
        LibraryItemType.pdf,
        2 * mb,
        'ar',
      ),
      (
        'library_tajweed_2',
        'Idgham recitation examples',
        'Listen and repeat: with and without ghunnah.',
        LibraryItemType.audio,
        8 * mb,
        'ar',
      ),
      (
        'library_juz30',
        'Juz 30 with large print',
        'For memorisation at home.',
        LibraryItemType.pdf,
        14 * mb,
        'ar',
      ),
      (
        'library_naba',
        'سورة النبأ: تلاوة معلّم',
        null,
        LibraryItemType.audio,
        11 * mb,
        'ar',
      ),
      (
        'library_plan',
        'Weekly revision plan',
        'One page to print for parents.',
        LibraryItemType.pdf,
        400 * 1024,
        'en',
      ),
    ];
    for (final (i, (id, title, description, type, size, language))
        in items.indexed) {
      library.add(
        LibraryItem(
          id: id,
          markazId: markazId,
          title: title,
          description: description,
          type: type,
          url: null,
          sizeBytes: size,
          language: language,
          createdAt: now.subtract(Duration(days: 3 + i * 9)),
        ),
      );
    }
  }

  void _person(
    String id,
    String first,
    String last,
    String? phone, {
    UserTitle? title,
  }) {
    users[id] = User(
      id: id,
      email: '${first.toLowerCase()}.${last.toLowerCase()}@example.com',
      firstName: first,
      lastName: last,
      title: title,
      phone: phone,
      imageUrl: null,
      locale: 'en',
      platformAdmin: false,
      createdAt: _created,
      updatedAt: _created,
    );
  }

  /// Last, this and next week. This week also gets a substitution (Ahmed
  /// covers Omar's Thursday class) and a cancellation (Friday's Tajweed).
  void _seedSessions() {
    final local = markazTime(now, timezone);
    // Monday of this week, Markaz time.
    final thisMonday = DateTime(
      local.year,
      local.month,
      local.day,
    ).subtract(Duration(days: local.weekday - DateTime.monday));
    const hifzTopics = [
      'An-Naba 1–20',
      'An-Naba 21–40',
      "An-Nazi'at 1–26",
      "An-Nazi'at 27–46",
      'Abasa 1–42',
    ];
    var tajweedLesson = 0;
    var hifzTopic = 0;

    for (var d = -7; d < 14; d++) {
      final thisWeek = d >= 0 && d < 7;
      final day = DateTime(
        thisMonday.year,
        thisMonday.month,
        thisMonday.day + d,
      );
      final prismaWeekday = day.weekday % 7; // Dart Mon=1..Sun=7 → Sun=0
      final rules = scheduleRules.where((r) => r.weekday == prismaWeekday);
      for (final rule in rules) {
        final [hh, mm] = rule.startTime.split(':').map(int.parse).toList();
        final startsAt = markazToUtc(
          timezone,
          day.year,
          day.month,
          day.day,
          hh,
          mm,
        );
        final endsAt = startsAt.add(Duration(minutes: rule.durationMin));
        final isTajweed = rule.classGroupId == 'class_tajweed_a';
        final lesson = isTajweed
            ? lessons['lesson_tajweed_${tajweedLesson++ % 3 + 1}']
            : null;
        final topic =
            lesson?.title ?? hifzTopics[hifzTopic++ % hifzTopics.length];
        final group = classGroups[rule.classGroupId]!;
        // This week: Ahmed covers Omar's Thursday class; Friday's Tajweed
        // is called off.
        final substitute =
            thisWeek &&
            group.tutorId == otherTutorId &&
            day.weekday == DateTime.thursday;
        final cancelled =
            thisWeek && isTajweed && day.weekday == DateTime.friday;
        final done = !cancelled && !endsAt.isAfter(now);
        final id =
            'session_${rule.classGroupId}_'
            '${day.year}${_two(day.month)}${_two(day.day)}';
        sessions[id] = ClassSession(
          id: id,
          markazId: markazId,
          classGroupId: rule.classGroupId,
          tutorId: substitute ? tutorId : group.tutorId,
          scheduleRuleId: rule.id,
          lessonId: lesson?.id,
          topic: topic,
          startsAt: startsAt,
          endsAt: endsAt,
          mode: rule.mode,
          status: cancelled
              ? ClassStatus.cancelled
              : done
              ? ClassStatus.done
              : ClassStatus.scheduled,
          meetingUrl: rule.meetingUrl,
          location: rule.location,
          startedAt: done ? startsAt.add(const Duration(minutes: 2)) : null,
          endedAt: done ? endsAt : null,
          cancelReason: cancelled ? 'Tutor travelling' : null,
          createdAt: _created,
          updatedAt: done ? endsAt : _created,
          classGroup: classGroupSummary(rule.classGroupId),
          lesson: lesson,
        );
        if (done) _seedAttendance(sessions[id]!);
      }
    }
  }

  void _seedAttendance(ClassSession session) {
    final rows = <String, Attendance>{};
    for (final (i, e) in enrollmentsOf(session.classGroupId).indexed) {
      // Deterministic mix: mostly present, some late, the odd absence.
      final pick = (session.startsAt.day + i) % 9;
      final status = switch (pick) {
        0 => AttendanceStatus.absent,
        4 => AttendanceStatus.late,
        _ => AttendanceStatus.present,
      };
      rows[e.studentId] = Attendance(
        id: 'att_${session.id}_${e.studentId}',
        markazId: markazId,
        sessionId: session.id,
        studentId: e.studentId,
        status: status,
        note: status == AttendanceStatus.late ? 'Joined 10 minutes late' : null,
        markedById: tutorId,
        markedAt: session.endsAt,
        updatedAt: session.endsAt,
      );
    }
    attendance[session.id] = rows;
  }

  void _seedProgress() {
    // studentId: (surah, ayah, attendanceRate). Position, percent and juz
    // come from the Hifz log seeded up to that ayah.
    const hifz = {
      'user_yusuf': (74, 20, 92), // Juz 29, the others in Juz 30
      'user_bilal': (86, 5, 88),
      'user_khadija': (79, 30, 100),
      'user_abdirahman': (89, 14, 75),
      'user_sumaya': (83, 20, 95),
      'user_aisha': (87, 9, 90),
      'user_maryam': (80, 1, 96),
      'user_zakaria': (90, 7, 70),
    };
    const tajweed = {
      'user_yusuf': (60, 92),
      'user_maryam': (75, 96),
      'user_ibrahim': (45, 83),
      'user_hafsa': (80, 100),
      'user_zakaria': (30, 70),
      'user_aisha': (50, 90),
    };
    for (final MapEntry(key: id, value: (surah, ayah, rate)) in hifz.entries) {
      _seedHifz(id, surah, ayah);
      progress.add(
        StudentProgress(
          id: 'progress_${id}_hifz30',
          markazId: markazId,
          studentId: id,
          courseId: 'course_hifz30',
          percent: 0,
          currentSurah: null,
          currentAyah: null,
          juzCompleted: 0,
          attendanceRate: rate,
          updatedAt: now,
          course: courses['course_hifz30']!,
        ),
      );
      refreshHifzProgress(id);
    }
    for (final MapEntry(key: id, value: (pct, rate)) in tajweed.entries) {
      progress.add(
        StudentProgress(
          id: 'progress_${id}_tajweed2',
          markazId: markazId,
          studentId: id,
          courseId: 'course_tajweed2',
          percent: pct,
          currentSurah: null,
          currentAyah: null,
          juzCompleted: 0,
          attendanceRate: rate,
          updatedAt: now,
          course: courses['course_tajweed2']!,
        ),
      );
    }
  }

  /// The log that brings a student to [surah]:[ayah]: Juz 30 from An-Nas
  /// back, then Juz 29 from Al-Mulk on, one NEW passage a day up to yesterday
  /// (Yusuf: today), with revision of earlier passages in between.
  void _seedHifz(String studentId, int surah, int ayah) {
    final inJuz29 = surah < 78;
    final passages = [
      for (var s = 114; s >= (inJuz29 ? 78 : surah + 1); s--)
        ..._chunks(s, ayahCount(s)),
      if (inJuz29)
        for (var s = 67; s < surah; s++) ..._chunks(s, ayahCount(s)),
      ..._chunks(surah, ayah),
    ];
    final lastDay = studentId == 'user_yusuf' ? 0 : 1;
    void add(int daysAgo, HifzType type, (int, int, int) passage, int minute) {
      final id = newId('hifz');
      hifzRecords[id] = HifzRecord(
        id: id,
        markazId: markazId,
        studentId: studentId,
        tutorId: tutorId,
        date: isoDate(addDays(today, -daysAgo)),
        type: type,
        surah: passage.$1,
        ayahFrom: passage.$2,
        ayahTo: passage.$3,
        mistakes: daysAgo % 4,
        quality: daysAgo % 4 == 3 ? Grade.needsWork : Grade.good,
        notes: null,
        createdAt: now
            .subtract(Duration(days: daysAgo, hours: 1))
            .add(Duration(minutes: minute)),
        canEdit: true,
      );
    }

    for (final (i, passage) in passages.indexed) {
      final fromEnd = passages.length - 1 - i;
      final daysAgo = lastDay + fromEnd;
      add(daysAgo, HifzType.newPassage, passage, 0);
      if (fromEnd.isEven && i >= 1) {
        add(daysAgo, HifzType.recentRevision, passages[i - 1], 5);
      }
      if (fromEnd % 5 == 1 && i >= 10) {
        add(daysAgo, HifzType.oldRevision, passages[i - 10], 10);
      }
    }
  }

  /// [surah] up to [last], at most 20 ayat at a time.
  static List<(int, int, int)> _chunks(int surah, int last) => [
    for (var from = 1; from <= last; from += 20)
      (surah, from, from + 19 < last ? from + 19 : last),
  ];

  // Short names for the assessment table below.
  static const String _hifz = 'course_hifz30';
  static const String _tajweed = 'course_tajweed2';
  static const AssessmentType _memorisation = AssessmentType.memorisation;
  static const AssessmentType _recitation = AssessmentType.recitation;
  static const AssessmentType _written = AssessmentType.written;
  static const Grade _excellent = Grade.excellent;
  static const Grade _good = Grade.good;
  static const Grade _needsWork = Grade.needsWork;

  void _seedAssessments() {
    // student, course, type, title, surah, from, to, grade, scores, shared,
    // days ago
    const rows = [
      (
        'user_yusuf',
        'course_hifz30',
        AssessmentType.memorisation,
        'An-Naba revision',
        78,
        1,
        40,
        Grade.excellent,
        {'accuracy': 5, 'fluency': 4},
        true,
        2,
      ),
      (
        'user_yusuf',
        'course_tajweed2',
        AssessmentType.recitation,
        'Izhar halqi',
        78,
        1,
        16,
        Grade.good,
        {'tajweed': 4, 'makharij': 4, 'fluency': 4},
        true,
        6,
      ),
      (
        'user_maryam',
        'course_tajweed2',
        AssessmentType.recitation,
        'Idgham with ghunnah',
        79,
        1,
        14,
        Grade.excellent,
        {'tajweed': 5, 'makharij': 5, 'fluency': 4},
        false,
        3,
      ),
      (
        'user_bilal',
        'course_hifz30',
        AssessmentType.memorisation,
        "An-Nazi'at 1–26",
        79,
        1,
        26,
        Grade.needsWork,
        {'accuracy': 2, 'fluency': 3},
        true,
        1,
      ),
      (
        'user_khadija',
        'course_hifz30',
        AssessmentType.memorisation,
        'Abasa',
        80,
        1,
        42,
        Grade.excellent,
        {'accuracy': 5, 'fluency': 5},
        true,
        4,
      ),
      (
        'user_hafsa',
        'course_tajweed2',
        AssessmentType.oral,
        'Rules of noon saakin',
        null,
        null,
        null,
        Grade.good,
        <String, int>{},
        false,
        5,
      ),
    ];
    // Older than a week, so Home's "To assess" still has students.
    const older = [
      ('user_yusuf', _hifz, _memorisation, 'Al-Mulk', 67, 1, 30, _good, 12),
      ('user_yusuf', _tajweed, _recitation, 'Idgham', 78, 17, 40, _good, 20),
      ('user_maryam', _hifz, _memorisation, 'Abasa', 80, 1, 42, _excellent, 10),
      ('user_maryam', _tajweed, _recitation, 'Izhar', 78, 1, 16, _good, 17),
      ('user_ibrahim', _tajweed, _recitation, 'Izhar', 78, 1, 16, _good, 9),
      (
        'user_ibrahim',
        _tajweed,
        _written,
        'Noon rules',
        null,
        null,
        null,
        _needsWork,
        16,
      ),
      (
        'user_hafsa',
        _tajweed,
        _recitation,
        'Idgham',
        79,
        1,
        14,
        _excellent,
        13,
      ),
      ('user_zakaria', _hifz, _memorisation, 'Al-Balad', 90, 1, 7, _good, 8),
      (
        'user_zakaria',
        _tajweed,
        _recitation,
        'Izhar',
        78,
        1,
        16,
        _needsWork,
        15,
      ),
      ('user_aisha', _hifz, _memorisation, "Al-A'la", 87, 1, 9, _good, 9),
      ('user_aisha', _tajweed, _recitation, 'Izhar', 78, 1, 16, _good, 14),
      ('user_aisha', _hifz, _memorisation, 'Al-Fajr', 89, 1, 30, _good, 21),
      ('user_bilal', _hifz, _memorisation, 'At-Tariq', 86, 1, 5, _good, 11),
      (
        'user_khadija',
        _hifz,
        _memorisation,
        'An-Naba',
        78,
        1,
        40,
        _excellent,
        12,
      ),
      ('user_khadija', _hifz, _recitation, 'At-Takwir', 81, 1, 29, _good, 19),
      (
        'user_abdirahman',
        _hifz,
        _memorisation,
        'Al-Fajr',
        89,
        1,
        14,
        _needsWork,
        8,
      ),
      (
        'user_abdirahman',
        _hifz,
        _memorisation,
        'Al-Balad',
        90,
        1,
        20,
        _good,
        18,
      ),
      (
        'user_sumaya',
        _hifz,
        _memorisation,
        'Al-Mutaffifin',
        83,
        1,
        20,
        _excellent,
        9,
      ),
      (
        'user_sumaya',
        _hifz,
        _memorisation,
        'Al-Inshiqaq',
        84,
        1,
        25,
        _good,
        16,
      ),
    ];
    for (final (
          student,
          course,
          type,
          title,
          surah,
          from,
          to,
          grade,
          scores,
          shared,
          daysAgo,
        )
        in [
          ...rows,
          for (final (s, c, type, title, surah, from, to, grade, days) in older)
            (
              s,
              c,
              type,
              title,
              surah,
              from,
              to,
              grade,
              const <String, int>{},
              true,
              days,
            ),
        ]) {
      final id = newId('assessment');
      final at = now.subtract(Duration(days: daysAgo));
      assessments[id] = Assessment(
        id: id,
        markazId: markazId,
        studentId: student,
        tutorId: tutorId,
        courseId: course,
        sessionId: null,
        type: type,
        title: title,
        surah: surah,
        ayahFrom: from,
        ayahTo: to,
        grade: grade,
        notes: null,
        sharedWithParent: shared,
        createdAt: at,
        updatedAt: at,
        student: userSummary(student),
        tutor: userSummary(tutorId),
        canEdit: true,
        scores: [
          for (final MapEntry(key: criterion, value: score) in scores.entries)
            AssessmentScore(
              id: newId('score'),
              assessmentId: id,
              criterion: criterion,
              score: score,
            ),
        ],
      );
    }
  }

  static String _two(int n) => n.toString().padLeft(2, '0');
}

/// The mock server: one database per Markaz, kept while the app runs, also
/// across signing out and switching Markaz.
final _servers = <String, MockDb>{};

/// The mock database of the active Markaz. Override in tests with a
/// fixed seed time: `mockDbProvider.overrideWithValue(MockDb.seed(now: …))`.
final mockDbProvider = Provider<MockDb>((ref) {
  final id =
      ref.watch(deviceSettingsProvider)[SettingKey.activeMarkaz] ??
      MockDb.markazId;
  return _servers[id] ??= MockDb.seed(activeMarkazId: id);
});
