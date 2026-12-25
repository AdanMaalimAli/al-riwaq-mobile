import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/features/chats/data/mock_chat_repository.dart';
import 'package:al_riwaq/features/chats/data/pending_message_store.dart';
import 'package:al_riwaq/features/chats/providers/chat_sync.dart';
import 'package:al_riwaq/features/chats/ui/conversation_screen.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/app_overrides.dart';
import '../../../helpers/golden.dart';
import '../../../helpers/pump_app.dart';
import '../chat_fakes.dart';

const _ali = 'chat_user_ali_hassan';
const _amina = 'chat_user_amina_mohamed';
const _tajweed = 'chat_class_tajweed_a';

// Now is Monday 14 Dec 2026, 16:05. The tutor starts with 6 unread messages:
// Ali 2, Amina 1, Tajweed Group A 3.
void main() {
  late MockDb db;
  late ControlledChats repo;
  late InMemoryPendingMessageStore store;

  setUp(() {
    db = MockDb.seed(now: mondayNow);
    repo = ControlledChats(db);
    store = InMemoryPendingMessageStore();
  });

  Finder key(String k) => find.byKey(Key(k));
  Finder within(String k, Finder f) => find.descendant(of: key(k), matching: f);

  ProviderContainer container(WidgetTester tester) =>
      ProviderScope.containerOf(tester.element(find.byType(AlRiwaqApp)));

  Future<void> start(WidgetTester tester, {Locale? locale}) async {
    tester.usePhoneSize();
    await tester.pumpFullApp(
      mockOverrides(db, chats: repo, pendingMessages: store),
      locale: locale,
    );
  }

  Future<void> openChats(WidgetTester tester, {Locale? locale}) async {
    await start(tester, locale: locale);
    container(tester).read(routerProvider).go(AppRoutes.chats);
    await tester.pumpAndSettle();
  }

  Future<void> openChat(
    WidgetTester tester,
    String id, {
    Locale? locale,
  }) async {
    await openChats(tester, locale: locale);
    container(tester)
        .read(routerProvider)
        .push<void>(AppRoutes.conversation(id))
        .ignore();
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, String k) async {
    await tester.tap(key(k));
    await tester.pumpAndSettle();
  }

  Future<void> send(WidgetTester tester, String text) async {
    await tester.enterText(key('chat-input'), text);
    await tester.pumpAndSettle();
    await tap(tester, 'chat-send');
  }

  Future<void> back(WidgetTester tester) async {
    await tester.pageBack();
    await tester.pumpAndSettle();
  }

  /// Ids of the rows on screen, top to bottom.
  List<String> rows(WidgetTester tester) => [
    for (final w in tester.widgetList<Text>(
      find.byWidgetPredicate((w) => '${w.key}'.startsWith("[<'chat-preview-")),
    ))
      (w.key! as ValueKey<String>).value.substring('chat-preview-'.length),
  ];

  /// Nothing cut off but the previews in the list (also behind a chat).
  void expectWrapped(WidgetTester tester) => expectNoTruncatedText(
    tester,
    except: find.descendant(
      of: find.byWidgetPredicate(
        (w) => '${w.key}'.startsWith("[<'chat-preview-"),
        skipOffstage: false,
      ),
      matching: find.byType(RichText, skipOffstage: false),
      skipOffstage: false,
    ),
  );

  String unreadIn(WidgetTester tester, String k) {
    final badge = tester.widget<Badge>(
      find.descendant(of: key(k), matching: find.byType(Badge)).first,
    );
    return badge.isLabelVisible ? (badge.label! as Text).data! : '0';
  }

  Finder status(String text, String status) => find.descendant(
    of: find.ancestor(of: findText(text), matching: find.byType(Column)).first,
    matching: key('chat-status-$status'),
  );

  group('list', () {
    testWidgets('segments, latest first, with previews and unread', (
      tester,
    ) async {
      await openChats(tester);
      expect(rows(tester), [
        _ali,
        _amina,
        'chat_user_halima_omar',
        'chat_user_fatuma_abdi',
        'chat_user_hussein_adan',
      ]);
      expect(within(_ali, findText('Ali Hassan')), findsOneWidget);
      expect(within(_ali, findText('He is still at school.')), findsOneWidget);
      expect(within(_ali, find.textContaining('3:53')), findsOneWidget);
      expect(unreadIn(tester, 'chat-unread-$_ali'), '2');
      expect(
        within(
          'chat_user_halima_omar',
          findText('You: Yes, I will send the link.'),
        ),
        findsOneWidget,
      );
      expect(
        within('chat_user_halima_omar', findText('Yesterday')),
        findsOneWidget,
      );
      expect(
        within('chat_user_fatuma_abdi', findText('12 Dec')),
        findsOneWidget,
      );
      expect(key('chat-unread-chat_user_halima_omar'), findsNothing);

      // Safeguarding: no direct chats with students.
      expect(findText('Students'), findsOneWidget); // The tab only.
      expect(key('chats-students'), findsNothing);

      await tap(tester, 'chats-groups');
      expect(rows(tester), [
        _tajweed,
        'chat_class_hifz_a',
        'chat_class_hifz_b',
      ]);
      expect(
        within(_tajweed, findText('Tajweed Level 2 · Group A')),
        findsOneWidget,
      );
      expect(
        within(_tajweed, findText('Yusuf: I will be a little late.')),
        findsOneWidget,
      );
      expect(
        within('chat_class_hifz_b', findText('No messages yet')),
        findsOneWidget,
      );
    });

    testWidgets('search, nothing found, and clear', (tester) async {
      await openChats(tester);
      await tester.enterText(key('chats-search'), 'amina');
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pumpAndSettle();
      expect(rows(tester), [_amina]);

      await tester.enterText(key('chats-search'), 'zzz');
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pumpAndSettle();
      expect(findText('No chats found'), findsOneWidget);

      await tap(tester, 'chats-search-clear');
      expect(rows(tester), hasLength(5));
    });

    testWidgets('loads further pages', (tester) async {
      repo.pageSize = 2;
      await openChats(tester);
      expect(rows(tester), hasLength(5));
      expect(rows(tester).toSet(), hasLength(5));
    });

    testWidgets('loading, error, retry', (tester) async {
      tester.usePhoneSize();
      repo.listFailure = const ForbiddenFailure();
      await tester.pumpFullApp(
        mockOverrides(
          db,
          chats: repo,
          pendingMessages: store,
          latency: const Duration(milliseconds: 100),
        ),
      );
      container(tester).read(routerProvider).go(AppRoutes.chats);
      await tester.pump();
      await tester.pump();
      expect(key('chats-skeleton'), findsOneWidget);
      await tester.pumpAndSettle();
      expect(key('chats-skeleton'), findsNothing);
      expect(findText('Try again'), findsOneWidget);

      repo.listFailure = null;
      await tester.tap(findText('Try again'));
      await tester.pumpAndSettle();
      expect(rows(tester), hasLength(5));
    });

    testWidgets('empty', (tester) async {
      db.chats.conversations.clear();
      await openChats(tester);
      expect(findText('Conversations will appear here'), findsOneWidget);
      expect(unreadIn(tester, 'tab-chats-badge'), '0');
    });
  });

  group('unread', () {
    testWidgets('opening a chat reads it: tab, bell and row', (tester) async {
      // Only message notifications, so reading the chats empties the bell.
      db.notifications.items.removeWhere((n) => n.type != 'message.new');
      await start(tester);
      Badge bell() => tester.widget(key('home-bell-dot'));
      expect(bell().isLabelVisible, isTrue);
      expect(unreadIn(tester, 'tab-chats-badge'), '6');

      container(tester).read(routerProvider).go(AppRoutes.chats);
      await tester.pumpAndSettle();
      await tap(tester, _ali);
      await back(tester);
      expect(unreadIn(tester, 'tab-chats-badge'), '4');
      expect(key('chat-unread-$_ali'), findsNothing);

      for (final id in [_amina, _tajweed]) {
        container(tester)
            .read(routerProvider)
            .push<void>(AppRoutes.conversation(id))
            .ignore();
        await tester.pumpAndSettle();
        await back(tester);
      }
      expect(unreadIn(tester, 'tab-chats-badge'), '0');
      container(tester).read(routerProvider).go(AppRoutes.home);
      await tester.pumpAndSettle();
      expect(bell().isLabelVisible, isFalse);
    });

    testWidgets('a message arriving moves its chat up and counts', (
      tester,
    ) async {
      await openChats(tester);
      repo.receive(
        'chat_user_fatuma_abdi',
        'user_fatuma_abdi',
        'Is there class today?',
      );
      await tester.pumpAndSettle();
      expect(rows(tester).first, 'chat_user_fatuma_abdi');
      expect(findText('Is there class today?'), findsOneWidget);
      expect(unreadIn(tester, 'chat-unread-chat_user_fatuma_abdi'), '1');
      expect(unreadIn(tester, 'tab-chats-badge'), '7');
    });

    testWidgets('in the background, an open chat stays unread', (tester) async {
      await openChat(tester, _ali);
      final setState = tester.binding.handleAppLifecycleStateChanged;
      [
        AppLifecycleState.inactive,
        AppLifecycleState.hidden,
        AppLifecycleState.paused,
      ].forEach(setState);
      repo.receive(_ali, 'user_ali_hassan', 'Are you there?');
      await tester.idle();
      expect(db.chats.unread(db.chats.conversations[_ali]!), 1);

      [
        AppLifecycleState.hidden,
        AppLifecycleState.inactive,
        AppLifecycleState.resumed,
      ].forEach(setState);
      await tester.pumpAndSettle();
      expect(db.chats.unread(db.chats.conversations[_ali]!), 0);
    });
  });

  group('conversation', () {
    testWidgets('by day, theirs on the left, mine on the right', (
      tester,
    ) async {
      await openChat(tester, _ali);
      double y(String text) => tester.getTopLeft(findText(text)).dy;
      expect(y('Yesterday'), lessThan(y('Today')));
      expect(
        y('Alhamdulillah, thank you Ustadh.'),
        inInclusiveRange(y('Yesterday'), y('Today')),
      );
      expect(y('Today'), lessThan(y('He is still at school.')));

      expect(tester.getTopLeft(findText('He is still at school.')).dx, 29);
      final mine = find
          .ancestor(
            of: findText('Yusuf finished his page today, ma sha Allah.'),
            matching: find.byType(Container),
          )
          .first;
      expect(tester.getTopRight(mine).dx, 390 - 16);

      // Older messages load on the way up.
      await tester.dragUntilVisible(
        findText('Wednesday 4 Nov'),
        key('chat-messages'),
        const Offset(0, 600),
        maxIteration: 80,
      );
    });

    testWidgets('a class chat names who wrote', (tester) async {
      await openChat(tester, _tajweed);
      expect(findText('Tajweed Level 2 · Group A'), findsOneWidget);
      expect(findText('Maryam Abdi'), findsOneWidget);
      expect(findText('Ahmed Hassan'), findsNothing);
    });

    testWidgets('sends: one tick, read: two, then the parent answers', (
      tester,
    ) async {
      await openChat(tester, _ali);
      final button = tester.widget<IconButton>(key('chat-send'));
      expect(button.onPressed, isNull);
      await send(tester, '  No problem.  ');
      expect(repo.sent, ['No problem.']);
      expect(
        tester.widget<TextField>(key('chat-input')).controller!.text,
        isEmpty,
      );
      expect(status('No problem.', 'sent'), findsOneWidget);

      await tester.pump(MockChatRepository.readDelay);
      await tester.pumpAndSettle();
      expect(status('No problem.', 'read'), findsOneWidget);

      const reply = 'Wa alaykum as-salam, thank you Ustadh.';
      expect(findText(reply), findsNothing);
      await tester.pump(MockChatRepository.replyDelay);
      await tester.pumpAndSettle();
      expect(findText(reply), findsOneWidget);
      // Read at once, as the chat is open.
      await back(tester);
      expect(unreadIn(tester, 'tab-chats-badge'), '4');
      expect(within(_ali, findText(reply)), findsOneWidget);
    });

    testWidgets('a long message wraps', (tester) async {
      await openChat(tester, 'chat_user_halima_omar');
      final long = 'Revise the whole page before class. ' * 8;
      await send(tester, long);
      final text = findText(long.trim());
      expect(tester.getSize(text).width, lessThanOrEqualTo(390 * 0.8));
      expect(tester.getSize(text).height, greaterThan(100));
      expect(tester.takeException(), isNull);
      expectWrapped(tester);
    });

    testWidgets('offline: waits with a clock, sent in order later', (
      tester,
    ) async {
      repo.offline = true;
      await openChat(tester, _ali);
      await send(tester, 'First');
      await send(tester, 'Second');
      expect(status('First', 'pending'), findsOneWidget);
      expect(status('Second', 'pending'), findsOneWidget);
      expect(await store.all(), hasLength(2));
      await back(tester);
      expect(within(_ali, findText('You: Second')), findsOneWidget);
      expect(within(_ali, find.byIcon(Icons.schedule)), findsOneWidget);

      repo.offline = false;
      await tester.pump(ChatSync.retryEvery);
      await tester.pumpAndSettle();
      expect(repo.sent, ['First', 'Second']);
      expect(await store.all(), isEmpty);
      expect(within(_ali, find.byIcon(Icons.schedule)), findsNothing);
    });

    testWidgets('messages queued before a restart are sent on start', (
      tester,
    ) async {
      await store.add(
        PendingMessage(
          key: 'k1',
          conversationId: _ali,
          body: 'From before',
          queuedAt: mondayNow,
        ),
      );
      await start(tester);
      expect(repo.sent, ['From before']);
    });

    testWidgets('refused: says so and gives the text back', (tester) async {
      repo.sendFailure = const NotFoundFailure();
      await openChat(tester, _ali);
      await send(tester, 'Hello');
      expect(find.textContaining("Couldn't send the message."), findsOneWidget);
      expect(
        tester.widget<TextField>(key('chat-input')).controller!.text,
        'Hello',
      );
      expect(key('chat-status-pending'), findsNothing);
      expect(await store.all(), isEmpty);
    });
  });

  group('Message parent', () {
    testWidgets('creates the chat; listed once something is sent', (
      tester,
    ) async {
      await start(tester);
      container(tester)
          .read(routerProvider)
          .push<void>(AppRoutes.studentProfile('user_khadija'))
          .ignore();
      await tester.pumpAndSettle();
      await tap(tester, 'student-message-parent');
      expect(find.byType(ConversationScreen), findsOneWidget);
      expect(findText('Sahra Farah'), findsOneWidget);
      expect(findText('No messages yet'), findsOneWidget);

      await send(tester, 'As-salamu alaykum');
      container(tester).read(routerProvider).go(AppRoutes.chats);
      await tester.pumpAndSettle();
      expect(rows(tester).first, 'chat_user_sahra_farah');
    });

    testWidgets('a chat out of reach is not found', (tester) async {
      await openChat(tester, 'chat_class_hifz_c');
      expect(key('chat-input'), findsNothing);
      expect(findText('Try again'), findsOneWidget);
    });
  });

  group('Arabic: translated, left to right, nothing cut off', () {
    testWidgets('list', (tester) async {
      await openChats(tester, locale: ar);
      expect(findText('أولياء الأمور'), findsWidgets);
      expectWrapped(tester);
    });

    testWidgets('conversation: Arabic isolated, on every line', (tester) async {
      await openChat(tester, _amina, locale: ar);
      const text = 'السلام عليكم، هل الحصة غدًا في نفس الوقت؟';
      expect(find.text(isolateRtl(text)), findsOneWidget);
      await send(tester, 'نعم.\nOK 4:30');
      expect(find.text('${isolateRtl('نعم.')}\nOK 4:30'), findsOneWidget);
      // Mine stays on the right.
      expect(tester.getTopLeft(findText(text)).dx, 29);
      expect(tester.takeException(), isNull);
      expectWrapped(tester);
    });
  });

  testWidgets('golden, English: list', (tester) async {
    await openChats(tester);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile(golden('chats_en')),
    );
  });

  testWidgets('golden, English: conversation', (tester) async {
    await openChat(tester, _ali);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile(golden('conversation_en')),
    );
  });
}
