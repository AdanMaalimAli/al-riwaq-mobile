import 'dart:convert';

import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/quran/quran.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'hifz_draft.freezed.dart';

/// What is filled in on the Hifz form.
@freezed
class HifzDraft({
  /// Markaz date (date-only UTC).
  required final DateTime date,
  final HifzType type = HifzType.newPassage,
  final int? surah,
  final int? ayahFrom,
  final int? ayahTo,
  final int mistakes = 0,
  final Grade? quality,
  final String notes = '',
}) with _$HifzDraft {
  factory of(HifzRecord r) => HifzDraft(
    date: parseIsoDate(r.date),
    type: r.type,
    surah: r.surah,
    ayahFrom: r.ayahFrom,
    ayahTo: r.ayahTo,
    mistakes: r.mistakes ?? 0,
    quality: r.quality,
    notes: r.notes ?? '',
  );

  /// The surah and both ends are set and fit.
  bool get isValid =>
      surah != null &&
      ayahFrom != null &&
      ayahTo != null &&
      checkAyahRange(surah, ayahFrom, ayahTo) == (from: null, to: null);

  /// The `POST` body; only for a valid draft.
  HifzRecordCreate toCreate() => HifzRecordCreate(
    date: isoDate(date),
    type: type,
    surah: surah!,
    ayahFrom: ayahFrom!,
    ayahTo: ayahTo!,
    mistakes: mistakes,
    quality: quality,
    notes: notes.trim().isEmpty ? null : notes.trim(),
  );

  /// The `PATCH` body: what differs from [before].
  HifzPatch patchFrom(HifzDraft before) {
    T? changed<T>(T? now, T? then) => now == then ? null : now;
    final note = notes.trim();
    return HifzPatch(
      HifzRecordUpdate(
        date: changed(isoDate(date), isoDate(before.date)),
        type: changed(type, before.type),
        surah: changed(surah, before.surah),
        ayahFrom: changed(ayahFrom, before.ayahFrom),
        ayahTo: changed(ayahTo, before.ayahTo),
        mistakes: changed(mistakes, before.mistakes),
        quality: changed(quality, before.quality),
        notes: note.isEmpty ? null : changed(note, before.notes.trim()),
      ),
      clear: {
        if (quality == null && before.quality != null) HifzField.quality,
        if (note.isEmpty && before.notes.trim().isNotEmpty) HifzField.notes,
      },
    );
  }
}

/// Nullable fields a PATCH can empty; names are the JSON keys.
enum HifzField { mistakes, quality, notes }

/// A `PATCH /hifz/:id` body: [HifzRecordUpdate] leaves null fields out
/// ("unchanged"), so the fields to set to null are listed in [clear].
class HifzPatch {
  const new(this.body, {this.clear = const {}});

  factory fromJson(Map<String, dynamic> json) => HifzPatch(
    HifzRecordUpdate.fromJson(json),
    clear: {
      for (final f in HifzField.values)
        if (json.containsKey(f.name) && json[f.name] == null) f,
    },
  );

  final HifzRecordUpdate body;
  final Set<HifzField> clear;

  bool get isEmpty => toJson().isEmpty;

  /// Plain JSON, with explicit nulls for [clear].
  Map<String, dynamic> toJson() => {
    ...jsonDecode(jsonEncode(body.toJson())) as Map<String, dynamic>,
    for (final f in clear) f.name: null,
  };

  /// This patch, then [later] on top.
  HifzPatch merge(HifzPatch later) =>
      HifzPatch.fromJson({...toJson(), ...later.toJson()});

  /// [r] as it is after this patch.
  HifzRecord applyTo(HifzRecord r) => r.copyWith(
    date: body.date ?? r.date,
    type: body.type ?? r.type,
    surah: body.surah ?? r.surah,
    ayahFrom: body.ayahFrom ?? r.ayahFrom,
    ayahTo: body.ayahTo ?? r.ayahTo,
    mistakes: clear.contains(HifzField.mistakes)
        ? null
        : body.mistakes ?? r.mistakes,
    quality: clear.contains(HifzField.quality)
        ? null
        : body.quality ?? r.quality,
    notes: clear.contains(HifzField.notes) ? null : body.notes ?? r.notes,
  );
}
