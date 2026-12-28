import 'dart:async';

import 'package:al_riwaq/core/data/local/device_settings.dart';
import 'package:al_riwaq/core/data/result.dart';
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

  /// After signing in. What is still queued belongs to whoever was signed in
  /// before: it is kept when they are back (their session may have run out),
  /// in the Markaz they were in, and deleted for anyone else.
  Future<void> signedIn() async {
    final auth = _ref.read(authRepositoryProvider);
    final settings = _ref.read(deviceSettingsProvider);
    final lastMarkaz = settings[SettingKey.activeMarkaz];
    if (settings[SettingKey.lastUser] != auth.userId) {
      await _deleteQueues();
      await settings.set(SettingKey.lastUser, auth.userId);
    } else if (lastMarkaz != null && lastMarkaz != auth.activeMarkazId) {
      await auth.switchMarkaz(lastMarkaz);
    }
    await settings.set(SettingKey.activeMarkaz, auth.activeMarkazId);
  }

  /// Signs out and deletes the user's data on this device, queues included:
  /// ask first when [unsynced] isn't 0. The language stays.
  Future<void> signOut() async {
    final auth = _ref.read(authRepositoryProvider);
    final settings = _ref.read(deviceSettingsProvider);
    await _deleteQueues();
    await auth.signOut();
    await settings.set(SettingKey.activeMarkaz, null);
    await settings.set(SettingKey.lastUser, null);
  }

  Future<Result<void>> switchMarkaz(String markazId) async {
    final settings = _ref.read(deviceSettingsProvider);
    final result = await _ref
        .read(authRepositoryProvider)
        .switchMarkaz(markazId);
    if (result is Ok) await settings.set(SettingKey.activeMarkaz, markazId);
    return result;
  }

  Future<void> _deleteQueues() async {
    final attendance = _ref.read(pendingAttendanceStoreProvider);
    final assessments = _ref.read(pendingAssessmentStoreProvider);
    final hifz = _ref.read(pendingHifzStoreProvider);
    final messages = _ref.read(pendingMessageStoreProvider);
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
  }
}

final sessionControllerProvider = Provider<SessionController>(
  SessionController.new,
);
