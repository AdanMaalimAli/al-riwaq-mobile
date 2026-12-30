import 'dart:async';

import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/failure.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/widgets/async_body.dart';
import 'package:al_riwaq/core/widgets/detail_app_bar.dart';
import 'package:al_riwaq/core/widgets/empty_state.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/features/notifications/providers/notifications_notifier.dart';
import 'package:al_riwaq/features/notifications/providers/unread_notifications.dart';
import 'package:al_riwaq/features/notifications/ui/widgets/notification_card.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart' hide Notification;

/// Notifications, newest first. Tapping one marks it as read and opens what
/// it is about.
class NotificationsScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final value = ref.watch(notificationsProvider);
    final notifier = ref.read(notificationsProvider.notifier);
    final unread = ref.watch(unreadNotificationsProvider).value ?? 0;

    Future<void> markRead({List<String>? ids}) async {
      final messenger = ScaffoldMessenger.of(context);
      final failure = await notifier.markRead(ids: ids);
      if (failure == null) return;
      messenger.showSnackBar(
        SnackBar(content: Text(_readFailedText(l10n, failure))),
      );
    }

    return Scaffold(
      appBar: DetailAppBar(title: l10n.homeNotifications),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (value.hasValue && unread > 0)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: TextButton(
                  key: const Key('notifications-mark-all'),
                  onPressed: markRead,
                  child: Text(l10n.notificationsMarkAll),
                ),
              ),
            ),
          Expanded(
            child: AsyncBody(
              value: value,
              loadingLabel: l10n.notificationsLoading,
              onRetry: () => ref.invalidate(notificationsProvider),
              builder: (state) => PagedListView(
                itemCount: state.items.length,
                itemBuilder: (context, i) {
                  final item = state.items[i];
                  return NotificationCard(
                    item: item,
                    timezone: state.timezone,
                    today: state.today,
                    onTap: () {
                      unawaited(markRead(ids: [item.id]));
                      if (_target(item) case final route?) {
                        unawaited(context.push(route));
                      }
                    },
                  );
                },
                empty: EmptyState(
                  icon: Icons.notifications_none,
                  label: l10n.notificationsEmpty,
                ),
                onRefresh: notifier.refresh,
                hasMore: state.nextCursor != null,
                loadMoreFailed: state.loadMoreFailed,
                loadMoreFailedText: l10n.notificationsLoadMoreFailed,
                onLoadMore: notifier.loadMore,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static String _readFailedText(AppLocalizations l10n, Failure failure) =>
      '${l10n.notificationsReadFailed} ${failureMessage(l10n, failure)}';

  static String? _target(Notification n) => switch (n.data) {
    NotificationData(:final sessionId?) => AppRoutes.classDetail(sessionId),
    NotificationData(:final conversationId?) => AppRoutes.conversation(
      conversationId,
    ),
    NotificationData(:final studentId?) => AppRoutes.studentProfile(studentId),
    _ => null,
  };
}
