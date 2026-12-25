import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';

/// Notification types a tutor gets.
abstract final class NotificationType {
  static const classStarting = 'class.starting';
  static const classCancelled = 'class.cancelled';
  static const messageNew = 'message.new';
  static const studentJoined = 'student.joined';

  static const List<String> values = [
    classStarting,
    classCancelled,
    messageNew,
    studentJoined,
  ];
}

/// The notification part of [MockDb]. Seeded with the next class, a cancelled
/// one, a new student, one per conversation with unread messages, and
/// reminders of past classes (read).
class MockNotifications {
  new(this.db) {
    _seed();
  }

  final MockDb db;
  final List<Notification> items = [];
  final Map<String, NotificationPreference> preferences = {
    for (final type in NotificationType.values)
      type: NotificationPreference(type: type, push: true, email: false),
  };

  /// Newest first.
  List<Notification> get sorted => [...items]
    ..sort((a, b) {
      final byTime = b.createdAt.compareTo(a.createdAt);
      return byTime != 0 ? byTime : b.id.compareTo(a.id);
    });

  int get unread => items.where((n) => n.readAt == null).length;

  /// Marks [ids] (null: all) as read.
  void read(List<String>? ids) =>
      _readWhere((n) => ids == null || ids.contains(n.id));

  void conversationRead(String conversationId) => _readWhere(
    (n) =>
        n.type == NotificationType.messageNew &&
        n.data?.conversationId == conversationId,
  );

  void _readWhere(bool Function(Notification n) test) {
    for (final (i, n) in items.indexed) {
      if (n.readAt == null && test(n)) {
        items[i] = n.copyWith(readAt: db.clock());
      }
    }
  }

  /// One unread notification per conversation, about its latest message.
  void messageArrived(Message message) {
    if (!preferences[NotificationType.messageNew]!.push) return;
    items.removeWhere(
      (n) =>
          n.readAt == null &&
          n.type == NotificationType.messageNew &&
          n.data?.conversationId == message.conversationId,
    );
    final sender = message.sender;
    _add(
      NotificationType.messageNew,
      [sender.firstName, sender.lastName].nonNulls.join(' '),
      message.body,
      NotificationData(conversationId: message.conversationId),
      message.createdAt,
      read: false,
    );
  }

  void _add(
    String type,
    String title,
    String? body,
    NotificationData? data,
    DateTime at, {
    required bool read,
  }) => items.add(
    Notification(
      id: db.newId('notification'),
      type: type,
      title: title,
      body: body,
      data: data,
      readAt: read ? at : null,
      createdAt: at,
    ),
  );

  void _seed() {
    final now = db.now;
    String name(ClassSession s) {
      final g = db.classGroups[s.classGroupId]!;
      return '${g.course.title} · ${g.name}';
    }

    final mine =
        db.sessions.values.where((s) => s.tutorId == MockDb.tutorId).toList()
          ..sort((a, b) => a.startsAt.compareTo(b.startsAt));
    for (final s in mine) {
      final data = NotificationData(sessionId: s.id);
      if (s.status == ClassStatus.cancelled) {
        _add(
          NotificationType.classCancelled,
          'Class cancelled',
          name(s),
          data,
          now.subtract(const Duration(hours: 20)),
          read: true,
        );
      } else if (s.startsAt.isBefore(now)) {
        _add(
          NotificationType.classStarting,
          'Class starts in 15 minutes',
          name(s),
          data,
          s.startsAt.subtract(const Duration(minutes: 15)),
          read: true,
        );
      }
    }
    final next = mine
        .where(
          (s) => s.startsAt.isAfter(now) && s.status == ClassStatus.scheduled,
        )
        .firstOrNull;
    if (next != null) {
      _add(
        NotificationType.classStarting,
        'Next class',
        name(next),
        NotificationData(sessionId: next.id),
        now.subtract(const Duration(minutes: 5)),
        read: false,
      );
    }
    if (db.users.containsKey('user_khadija')) {
      _add(
        NotificationType.studentJoined,
        'New student',
        'Khadija Farah · Hifz Juz 30 · Group A',
        NotificationData(studentId: 'user_khadija'),
        now.subtract(const Duration(days: 2)),
        read: true,
      );
    }
    for (final c in db.chats.conversations.values) {
      if (db.chats.canSee(c) && db.chats.unread(c) > 0) {
        messageArrived(c.messages.last);
      }
    }
  }
}
