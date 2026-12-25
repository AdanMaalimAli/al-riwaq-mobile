import 'dart:async';

import 'package:al_riwaq/features/assessments/data/pending_assessment_store.dart';
import 'package:al_riwaq/features/assessments/providers/assessment_sync.dart';
import 'package:al_riwaq/features/attendance/data/pending_attendance_store.dart';
import 'package:al_riwaq/features/attendance/providers/attendance_sync.dart';
import 'package:al_riwaq/features/auth/data/auth_repository.dart';
import 'package:al_riwaq/features/chats/data/pending_message_store.dart';
import 'package:al_riwaq/features/chats/providers/chat_sync.dart';
import 'package:al_riwaq/features/hifz/data/pending_hifz_store.dart';
import 'package:al_riwaq/features/hifz/providers/hifz_sync.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Signing out and switching Markaz, with care for what is still queued on
/// the device. A new offline queue must be added to all three lists here.
class SessionController {
  new(this._ref);

  final Ref _ref;

  /// How long to try sending before asking the user.
  static const flushTimeout = Duration(seconds: 5);

  /// Tries to send everything queued, then returns how many items are left.
  Future<int> flush() async {
    try {
      await Future.wait([
        _ref.read(attendanceSyncProvider.notifier).sync(),
        _ref.read(assessmentSyncProvider.notifier).sync(),
        _ref.read(hifzSyncProvider.notifier).sync(),
        _ref.read(chatSyncProvider.notifier).sync(),
      ]).timeout(flushTimeout);
    } on TimeoutException {
      // Counted below.
    }
    return await unsynced();
  }

  Future<int> unsynced() async {
    final counts = await Future.wait([
      _ref.read(pendingAttendanceStoreProvider).all().then((l) => l.length),
      _ref.read(pendingAssessmentStoreProvider).all().then((l) => l.length),
      _ref.read(pendingHifzStoreProvider).all().then((l) => l.length),
      _ref.read(pendingMessageStoreProvider).all().then((l) => l.length),
    ]);
    return counts.fold<int>(0, (sum, n) => sum + n);
  }

  /// Signs out and deletes the user's data on this device, queues included:
  /// ask first when [unsynced] isn't 0. The language stays.
  Future<void> signOut() async {
    final attendance = _ref.read(pendingAttendanceStoreProvider);
    final assessments = _ref.read(pendingAssessmentStoreProvider);
    final hifz = _ref.read(pendingHifzStoreProvider);
    final messages = _ref.read(pendingMessageStoreProvider);
    final auth = _ref.read(authRepositoryProvider);
    for (final p in await attendance.all()) {
      await attendance.remove(p.sessionId);
    }
    for (final p in await assessments.all()) {
      await assessments.remove(p.key);
    }
    for (final p in await hifz.all()) {
      await hifz.remove(p.key);
    }
    for (final p in await messages.all()) {
      await messages.remove(p.key);
    }
    await auth.signOut();
  }

  Future<void> switchMarkaz(String markazId) =>
      _ref.read(authRepositoryProvider).switchMarkaz(markazId);
}

final sessionControllerProvider = Provider<SessionController>(
  SessionController.new,
);
