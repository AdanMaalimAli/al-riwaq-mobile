import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/failure.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';

/// A conversation as the server stores it.
class MockConversation {
  new({
    required this.id,
    required this.type,
    required this.memberIds,
    required this.createdAt,
    this.classGroupId,
  });

  final String id;
  final ConversationType type;
  final List<String> memberIds;
  final DateTime createdAt;
  final String? classGroupId;

  /// Oldest first.
  final messages = <Message>[];

  /// userId → `ConversationMember.lastReadAt`.
  final lastReadAt = <String, DateTime>{};

  /// What the list is ordered by.
  DateTime get sortAt => messages.lastOrNull?.createdAt ?? createdAt;
}

/// The chat part of [MockDb]: conversations, messages and who may chat with
/// whom. Seeded with five parents, two students and every class group; the
/// other parents have no conversation until one is opened. The tutor starts
/// with 7 unread messages.
class MockChats {
  new(this.db) {
    _seed();
  }

  final MockDb db;
  final Map<String, MockConversation> conversations = {};

  static const String _me = MockDb.tutorId;

  /// A tutor chats only with students actively enrolled in their classes and
  /// those students' parents; an owner with anyone's.
  bool canChatWith(String userId) {
    final students = db.isOwner
        ? {
            for (final e in db.enrollments)
              if (e.active) e.studentId,
          }
        : db.studentIdsOf(_me);
    return students.contains(userId) ||
        db.guardians.any(
          (g) => g.parentId == userId && students.contains(g.studentId),
        );
  }

  bool canSee(MockConversation c) =>
      c.memberIds.contains(_me) &&
      switch (c.type) {
        ConversationType.direct => canChatWith(otherOf(c)),
        ConversationType.classGroup =>
          db.isOwner || db.classGroups[c.classGroupId]!.tutorId == _me,
        ConversationType.group => false,
      };

  /// 404 when it doesn't exist or is out of the caller's scope.
  MockConversation visible(String id) {
    final c = conversations[id];
    if (c == null || !canSee(c)) throw const NotFoundFailure();
    return c;
  }

  /// The other person in a DIRECT conversation.
  String otherOf(MockConversation c) =>
      c.memberIds.firstWhere((id) => id != _me);

  bool isParent(String userId) => db.guardians.any((g) => g.parentId == userId);

  MockConversation openDirect(String userId, {required DateTime at}) {
    if (!canChatWith(userId)) throw const NotFoundFailure();
    for (final c in conversations.values) {
      if (c.type == ConversationType.direct &&
          c.memberIds.contains(_me) &&
          c.memberIds.contains(userId)) {
        return c;
      }
    }
    return _direct(userId, at);
  }

  /// Adds a message; its sender has read up to it. Times always increase.
  Message add(
    MockConversation c,
    String senderId,
    String body, {
    required DateTime at,
  }) {
    final last = c.messages.lastOrNull?.createdAt;
    final time = last == null || at.isAfter(last)
        ? at
        : last.add(const Duration(milliseconds: 1));
    final message = Message(
      id: db.newId('message'),
      conversationId: c.id,
      senderId: senderId,
      body: body,
      fileKey: null,
      fileType: null,
      createdAt: time,
      editedAt: null,
      deletedAt: null,
      sender: db.userSummary(senderId),
    );
    c.messages.add(message);
    c.lastReadAt[senderId] = time;
    return message;
  }

  /// [userId] has read everything.
  void read(MockConversation c, String userId) =>
      c.lastReadAt[userId] = c.sortAt;

  int unread(MockConversation c) {
    final readAt = c.lastReadAt[_me];
    return c.messages
        .where(
          (m) =>
              m.senderId != _me &&
              (readAt == null || m.createdAt.isAfter(readAt)),
        )
        .length;
  }

  DateTime? readUpTo(MockConversation c) {
    DateTime? earliest;
    for (final id in c.memberIds) {
      if (id == _me) continue;
      final at = c.lastReadAt[id];
      if (at == null) return null;
      if (earliest == null || at.isBefore(earliest)) earliest = at;
    }
    return earliest;
  }

  /// [c] as the API returns it to the caller.
  Conversation view(MockConversation c) {
    final direct = c.type == ConversationType.direct;
    return Conversation(
      id: c.id,
      markazId: MockDb.markazId,
      type: c.type,
      classGroupId: c.classGroupId,
      lastMessageAt: c.messages.lastOrNull?.createdAt,
      createdAt: c.createdAt,
      classGroup: c.classGroupId == null
          ? null
          : db.classGroupSummary(c.classGroupId!),
      segment: !direct
          ? ConversationSegment.groups
          : isParent(otherOf(c))
          ? ConversationSegment.parents
          : ConversationSegment.students,
      otherUser: direct ? db.userSummary(otherOf(c)) : null,
      lastMessage: c.messages.lastOrNull,
      unreadCount: unread(c),
      readUpTo: readUpTo(c),
    );
  }

  MockConversation _direct(String userId, DateTime at) {
    final id = 'chat_$userId';
    return conversations[id] = MockConversation(
      id: id,
      type: ConversationType.direct,
      memberIds: [_me, userId],
      createdAt: at,
    );
  }

  void _seed() {
    final now = db.now;
    final created = DateTime.utc(2026, 3);

    for (final group in db.classGroups.values) {
      final id = 'chat_${group.id}';
      conversations[id] = MockConversation(
        id: id,
        type: ConversationType.classGroup,
        classGroupId: group.id,
        memberIds: [
          group.tutorId,
          for (final e in db.enrollmentsOf(group.id)) e.studentId,
        ],
        createdAt: created,
      );
    }

    /// Messages as (sender, minutes ago, text), oldest first; the last
    /// [unread] are new to the tutor. The others have read everything.
    void talk(
      MockConversation c,
      List<(String, int, String)> messages, {
      int unread = 0,
    }) {
      for (final (i, (sender, minutesAgo, text)) in messages.indexed) {
        add(c, sender, text, at: now.subtract(Duration(minutes: minutesAgo)));
        if (i == messages.length - 1 - unread) read(c, _me);
      }
      for (final id in c.memberIds) {
        if (id != _me) read(c, id);
      }
    }

    const day = 24 * 60;
    // Long enough for a second page: Ali asks every other day.
    const ali = 'user_ali_hassan';
    talk(_direct(ali, created), [
      for (var d = 40; d >= 4; d -= 2) ...[
        (ali, d * day + 60, 'As-salamu alaykum. How was the lesson today?'),
        (_me, d * day + 30, 'Wa alaykum as-salam. Good, he is improving.'),
      ],
      (_me, day + 90, 'Yusuf finished his page today, ma sha Allah.'),
      (ali, day + 60, 'Alhamdulillah, thank you Ustadh.'),
      (ali, 14, 'Yusuf will be 10 minutes late today.'),
      (ali, 12, 'He is still at school.'),
    ], unread: 2);
    const amina = 'user_amina_mohamed';
    talk(_direct(amina, created), [
      (_me, day + 200, 'Aisha needs a new mushaf for Juz 30.'),
      (amina, 130, 'السلام عليكم، هل الحصة غدًا في نفس الوقت؟'),
    ], unread: 1);
    talk(_direct('user_halima_omar', created), [
      ('user_halima_omar', day + 45, 'Can Hafsa join online on Friday?'),
      (_me, day + 40, 'Yes, I will send the link.'),
    ]);
    talk(_direct('user_fatuma_abdi', created), [
      ('user_fatuma_abdi', 2 * day, 'Jazak Allahu khayran for the report.'),
    ]);
    talk(_direct('user_hussein_adan', created), [
      (_me, 4 * day, 'Zakaria missed two classes this week.'),
      ('user_hussein_adan', 4 * day - 30, 'He was ill, he is better now.'),
    ]);

    talk(_direct('user_yusuf', created), [
      ('user_yusuf', 95, 'Ustadh, which ayat do I revise?'),
    ], unread: 1);
    talk(_direct('user_zakaria', created), [
      (_me, 3 * day, 'Read Surah An-Naba twice before class.'),
      ('user_zakaria', 3 * day - 20, 'In sha Allah.'),
    ]);

    talk(conversations['chat_class_tajweed_a']!, [
      (_me, 300, 'Lesson 3 today: ikhfa and iqlab.'),
      ('user_maryam', 200, 'Do we need the chart?'),
      ('user_hafsa', 190, 'Yes, page 12.'),
      ('user_yusuf', 20, 'I will be a little late.'),
    ], unread: 3);
    talk(conversations['chat_class_hifz_a']!, [
      (_me, day + 500, 'No class on Friday.'),
    ]);
    // Hifz Group B has no messages yet; Group C is Omar's.
  }
}
