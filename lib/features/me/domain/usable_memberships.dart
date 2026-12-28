import 'package:al_riwaq/core/api/api_models.dart';

/// Memberships this app has screens for (students and parents: phase 3).
List<Membership> usableMemberships(MeResponse me) => [
  for (final m in me.memberships)
    if (m.active && (m.role == MemberRole.tutor || m.role == MemberRole.owner))
      m,
];
