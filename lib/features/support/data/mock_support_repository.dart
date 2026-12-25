import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/mock/mock_repository.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/support/data/support_repository.dart';

class MockSupportRepository extends MockRepository
    implements SupportRepository {
  new(this.db, {super.latency});

  final MockDb db;

  @override
  Future<Result<SupportTicket>> createTicket(SupportTicketCreate body) =>
      run(() {
        if (body.subject.trim().isEmpty || body.body.trim().isEmpty) {
          throw validationFailure('subject and body are required');
        }
        final ticket = SupportTicket(
          id: db.newId('ticket'),
          markazId: db.markaz.id,
          userId: MockDb.tutorId,
          subject: body.subject.trim(),
          status: TicketStatus.open,
          priority: TicketPriority.normal,
          createdAt: db.clock(),
          updatedAt: db.clock(),
        );
        return db.tickets[ticket.id] = ticket;
      });
}
