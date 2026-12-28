import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/mock/mock_repository.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/markaz/data/markaz_repository.dart';

/// Answers with Ahmed's empty second Markaz under the chosen name, so there
/// is something to switch to.
class MockMarkazRepository extends MockRepository implements MarkazRepository {
  const new(this.db, {super.latency});

  final MockDb db;

  @override
  Future<Result<MarkazDetail>> createMarkaz(
    MarkazCreate body, {
    required String idempotencyKey,
  }) => run(() {
    final name = body.name.trim();
    if (name.isEmpty || name.length > 100) {
      throw validationFailure('name must be 1 to 100 characters');
    }
    return MarkazDetail(
      id: MockDb.secondMarkazId,
      name: name,
      slug: 'new-markaz',
      logoUrl: null,
      description: body.description,
      country: body.country,
      timezone: body.timezone ?? MockDb.timezone,
      currency: body.currency ?? 'KES',
      status: MarkazStatus.pending,
      createdAt: db.now,
      updatedAt: db.now,
      subscription: null,
    );
  });
}
