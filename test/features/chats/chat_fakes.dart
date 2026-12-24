import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/chats/data/mock_chat_repository.dart';

/// The mock, where requests can be made to fail: [offline] fails sending
/// with [NetworkFailure], [sendFailure] and [listFailure] with anything else.
class ControlledChats extends MockChatRepository {
  new(super.db) : super(latency: Duration.zero);

  bool offline = false;
  Failure? sendFailure;
  Failure? listFailure;

  /// Bodies that reached the mock.
  final sent = <String>[];

  /// How many conversations a page holds.
  int pageSize = 20;

  @override
  Future<Result<ConversationPage>> listConversations(
    ConversationSegment segment, {
    String? q,
    String? cursor,
    int limit = 20,
  }) async {
    if (listFailure case final f?) return Err(f);
    return await super.listConversations(
      segment,
      q: q,
      cursor: cursor,
      limit: pageSize,
    );
  }

  @override
  Future<Result<Message>> sendMessage(
    String conversationId,
    MessageCreate body, {
    required String idempotencyKey,
  }) async {
    if (offline) return const Err(NetworkFailure());
    if (sendFailure case final f?) return Err(f);
    sent.add(body.body);
    return await super.sendMessage(
      conversationId,
      body,
      idempotencyKey: idempotencyKey,
    );
  }
}
