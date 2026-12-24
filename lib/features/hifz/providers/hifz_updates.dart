import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/features/hifz/domain/hifz_rules.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const _pendingPrefix = 'pending:';

/// Local id of a new record queued under [key], until the API gives it one.
String pendingHifzId(String key) => '$_pendingPrefix$key';

/// Created offline and not sent yet, so it can't be edited.
bool isPendingHifz(HifzRecord r) => r.id.startsWith(_pendingPrefix);

/// Records saved in this app run (to the API, or queued offline), by id;
/// null for deleted ones. The profile, history and class list lay these over
/// what they fetched.
class HifzUpdates extends Notifier<Map<String, HifzRecord?>> {
  @override
  Map<String, HifzRecord?> build() => const {};

  /// Adds [record]; [replaces] is the pending id it was queued under.
  void put(HifzRecord record, {String? replaces}) =>
      state = {...state, record.id: record}..remove(replaces);

  void markDeleted(String id) => state = {...state, id: null};

  /// The API refused the change: back to what was fetched.
  void forget(String id) => state = {...state}..remove(id);
}

final hifzUpdatesProvider =
    NotifierProvider<HifzUpdates, Map<String, HifzRecord?>>(HifzUpdates.new);

/// [fetched] with this run's [updates], limited to records matching [where]
/// (what the list was fetched for), newest first.
List<HifzRecord> applyHifzUpdates(
  List<HifzRecord> fetched,
  Map<String, HifzRecord?> updates, {
  required bool Function(HifzRecord record) where,
}) {
  final byId = {for (final r in fetched) r.id: r};
  for (final MapEntry(:key, :value) in updates.entries) {
    if (value != null && where(value)) {
      byId[key] = value;
    } else {
      byId.remove(key);
    }
  }
  return byId.values.toList()..sort(compareHifz);
}
