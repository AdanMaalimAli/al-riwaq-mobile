import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/support/data/mock_support_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// `POST /support/tickets`.
abstract interface class SupportRepository {
  Future<Result<SupportTicket>> createTicket(SupportTicketCreate body);
}

final supportRepositoryProvider = Provider<SupportRepository>(
  (ref) => MockSupportRepository(ref.watch(mockDbProvider)),
);
