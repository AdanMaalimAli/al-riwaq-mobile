import 'dart:io';

import 'package:al_riwaq/core/data/local/app_database.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// What each released version created. Frozen: never edit an old version;
/// when `schemaVersion` goes up, add what the previous version created.
const _attendance =
    'CREATE TABLE "pending_attendance_rows" ("session_id" TEXT NOT NULL, '
    '"items_json" TEXT NOT NULL, "queued_at" INTEGER NOT NULL, '
    'PRIMARY KEY ("session_id"))';
const _assessments =
    'CREATE TABLE "pending_assessment_rows" ("key" TEXT NOT NULL, '
    '"assessment_id" TEXT NULL, "body_json" TEXT NOT NULL, '
    '"queued_at" INTEGER NOT NULL, PRIMARY KEY ("key"))';
const _hifz =
    'CREATE TABLE "pending_hifz_rows" ("key" TEXT NOT NULL, '
    '"operation" TEXT NOT NULL, "student_id" TEXT NOT NULL, '
    '"record_id" TEXT NULL, "body_json" TEXT NOT NULL, '
    '"queued_at" INTEGER NOT NULL, PRIMARY KEY ("key"))';
const _messages =
    'CREATE TABLE "pending_message_rows" ("key" TEXT NOT NULL, '
    '"conversation_id" TEXT NOT NULL, "body" TEXT NOT NULL, '
    '"queued_at" INTEGER NOT NULL, PRIMARY KEY ("key"))';

const Map<int, List<String>> _versions = {
  1: [
    _attendance,
    "INSERT INTO pending_attendance_rows VALUES ('s1', '[]', 0)",
  ],
  2: [
    _attendance,
    _assessments,
    "INSERT INTO pending_attendance_rows VALUES ('s1', '[]', 0)",
    "INSERT INTO pending_assessment_rows VALUES ('k1', NULL, '{}', 0)",
  ],
  3: [
    _attendance,
    _assessments,
    _hifz,
    "INSERT INTO pending_attendance_rows VALUES ('s1', '[]', 0)",
    "INSERT INTO pending_assessment_rows VALUES ('k1', NULL, '{}', 0)",
    "INSERT INTO pending_hifz_rows VALUES ('h1', '', '', '', '', 0)",
  ],
  4: [
    _attendance,
    _assessments,
    _hifz,
    _messages,
    "INSERT INTO pending_attendance_rows VALUES ('s1', '[]', 0)",
    "INSERT INTO pending_assessment_rows VALUES ('k1', NULL, '{}', 0)",
    "INSERT INTO pending_hifz_rows VALUES ('h1', '', '', '', '', 0)",
    "INSERT INTO pending_message_rows VALUES ('m1', 'c1', 'Hi', 0)",
  ],
};

void main() {
  Future<Map<String, String>> tables(AppDatabase db) async => {
    for (final row
        in await db
            .customSelect(
              "SELECT name, sql FROM sqlite_master WHERE type = 'table' "
              "AND name NOT LIKE 'sqlite_%'",
            )
            .get())
      row.read<String>('name'): row.read<String>('sql'),
  };

  test('upgrading any old install gives the current tables and keeps what '
      'was queued', () async {
    final fresh = AppDatabase(NativeDatabase.memory());
    addTearDown(fresh.close);
    final current = await tables(fresh);
    expect(_versions.keys, [
      for (var v = 1; v < fresh.schemaVersion; v++) v,
    ], reason: 'every older version is covered');

    final dir = Directory.systemTemp.createTempSync('al_riwaq_db');
    addTearDown(() => dir.deleteSync(recursive: true));
    for (final MapEntry(key: version, value: statements) in _versions.entries) {
      final file = File('${dir.path}/v$version.sqlite');
      final db = AppDatabase(
        NativeDatabase(
          file,
          setup: (raw) {
            statements.forEach(raw.execute);
            raw.execute('PRAGMA user_version = $version');
          },
        ),
      );
      expect(await tables(db), current, reason: 'from version $version');
      final attendance = await db.select(db.pendingAttendanceRows).get();
      expect(attendance.single.sessionId, 's1');
      final assessments = await db.select(db.pendingAssessmentRows).get();
      expect(assessments.map((r) => r.key), [if (version >= 2) 'k1']);
      final hifz = await db.select(db.pendingHifzRows).get();
      expect(hifz.map((r) => r.key), [if (version >= 3) 'h1']);
      final messages = await db.select(db.pendingMessageRows).get();
      expect(messages.map((r) => r.key), [if (version >= 4) 'm1']);
      expect(await db.select(db.settingRows).get(), isEmpty);
      await db.close();

      // Opened again: already upgraded, nothing runs twice.
      final again = AppDatabase(NativeDatabase(file));
      expect(await tables(again), current);
      await again.close();
    }
  });
}
