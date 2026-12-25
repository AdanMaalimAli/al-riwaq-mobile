import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/features/me/data/mock_me_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/mock_data.dart';

void main() {
  test('getMe returns tutor Ahmed Hassan at Al-Noor', () async {
    final repo = MockMeRepository(seededDb(), latency: Duration.zero);

    final me = ok(await repo.getMe());

    expect(me.user.firstName, 'Ahmed');
    expect(me.user.lastName, 'Hassan');
    expect(me.role, MemberRole.tutor);
    expect(me.activeMarkaz?.name, 'Al-Noor Islamic Academy');
    expect(me.activeMarkaz?.timezone, 'Africa/Nairobi');
    expect(me.memberships.map((m) => (m.markaz.name, m.role)), [
      ('Al-Noor Islamic Academy', MemberRole.tutor),
      ('Dar Al-Huda Institute', MemberRole.owner),
    ]);
  });

  test('getMe serialises to the API JSON shape', () async {
    final repo = MockMeRepository(seededDb(), latency: Duration.zero);
    final me = ok(await repo.getMe());

    final json = me.toJson();

    expect(json['role'], 'TUTOR');
    expect(MeResponse.fromJson(json), me);
  });
}
