import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/async_body.dart';
import 'package:al_riwaq/core/widgets/detail_app_bar.dart';
import 'package:al_riwaq/core/widgets/empty_state.dart';
import 'package:al_riwaq/core/widgets/filter_pill.dart';
import 'package:al_riwaq/core/widgets/initials_avatar.dart';
import 'package:al_riwaq/core/widgets/motion.dart';
import 'package:al_riwaq/core/widgets/stat_tile.dart';
import 'package:al_riwaq/features/me/providers/me_provider.dart';
import 'package:al_riwaq/features/people/providers/people.dart';
import 'package:al_riwaq/features/people/ui/parent_sheet.dart';
import 'package:al_riwaq/features/people/ui/people_labels.dart';
import 'package:al_riwaq/features/students/domain/student_list_item.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

enum PeopleTab { tutors, parents, invitations }

/// The owner's tutors and parents, and the invitations not accepted yet.
/// Students have their own tab in the app.
class PeopleScreen extends ConsumerStatefulWidget {
  const new({this.tab = PeopleTab.tutors, super.key});

  /// Shown at first.
  final PeopleTab tab;

  @override
  ConsumerState<PeopleScreen> createState() => _PeopleScreenState();
}

class _PeopleScreenState extends ConsumerState<PeopleScreen> {
  late PeopleTab _tab = widget.tab;

  Future<void> _invite() async {
    final role = _tab == PeopleTab.parents
        ? InvitedRole.parent
        : InvitedRole.tutor;
    final sent = await context.push<bool>(AppRoutes.invite(role));
    if (sent == true && mounted) {
      setState(() => _tab = PeopleTab.invitations);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: DetailAppBar(
        title: l10n.peopleTitle,
        actions: [
          IconButton(
            key: const Key('people-invite'),
            tooltip: l10n.inviteTitle,
            icon: const Icon(Icons.person_add_alt_outlined),
            onPressed: _invite,
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Wrap(
              spacing: 8,
              children: [
                for (final tab in PeopleTab.values)
                  FilterPill(
                    key: Key('people-${tab.name}'),
                    label: switch (tab) {
                      PeopleTab.tutors => l10n.ownerTutors,
                      PeopleTab.parents => l10n.peopleParents,
                      PeopleTab.invitations => l10n.peopleInvitations,
                    },
                    selected: _tab == tab,
                    onTap: () => setState(() => _tab = tab),
                  ),
              ],
            ),
          ),
          Expanded(
            child: switch (_tab) {
              PeopleTab.tutors => _PeopleList(
                key: const ValueKey(PeopleTab.tutors),
                value: ref.watch(tutorsProvider),
                provider: tutorsProvider,
                future: tutorsProvider.future,
                icon: Icons.school_outlined,
                empty: l10n.peopleNoTutors,
                card: _TutorCard.new,
              ),
              PeopleTab.parents => _PeopleList(
                key: const ValueKey(PeopleTab.parents),
                value: ref.watch(parentsProvider),
                provider: parentsProvider,
                future: parentsProvider.future,
                icon: Icons.family_restroom_outlined,
                empty: l10n.peopleNoParents,
                card: _ParentCard.new,
              ),
              PeopleTab.invitations => _PeopleList(
                key: const ValueKey(PeopleTab.invitations),
                value: ref.watch(invitationsProvider),
                provider: invitationsProvider,
                future: invitationsProvider.future,
                icon: Icons.mail_outline,
                empty: l10n.peopleNoInvitations,
                card: (i) => _InvitationCard(i, key: ValueKey(i.id)),
              ),
            },
          ),
        ],
      ),
    );
  }
}

class _PeopleList<T> extends ConsumerWidget {
  const new({
    required this.value,
    required this.provider,
    required this.future,
    required this.icon,
    required this.empty,
    required this.card,
    super.key,
  });

  final AsyncValue<List<T>> value;
  final ProviderOrFamily provider;
  final Refreshable<Future<List<T>>> future;
  final IconData icon;
  final String empty;
  final Widget Function(T item) card;

  @override
  Widget build(BuildContext context, WidgetRef ref) => AsyncBody(
    value: value,
    loadingLabel: context.l10n.peopleLoading,
    onRetry: () => ref.invalidate(provider),
    builder: (items) => PagedListView(
      itemCount: items.length,
      onRefresh: () async {
        ref.invalidate(provider);
        try {
          await ref.read(future);
        } on Object {
          // Shown by the error state.
        }
      },
      empty: EmptyState(icon: icon, label: empty),
      itemBuilder: (context, i) => card(items[i]),
    ),
  );
}

const _titleStyle = TextStyle(
  color: AppColors.text,
  fontSize: 16,
  fontWeight: FontWeight.w600,
);

class _TutorCard extends StatelessWidget {
  const new(this.tutor);

  final Tutor tutor;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final about = l10n.join([
      if (tutor.role == MemberRole.owner) roleLabel(l10n, tutor.role),
      l10n.scheduleClassCount(tutor.classCount),
    ]);
    return Card(
      child: ListTile(
        key: Key('tutor-${tutor.id}'),
        leading: InitialsAvatar(
          firstName: tutor.firstName,
          lastName: tutor.lastName,
          size: 40,
        ),
        title: Text(
          bidiText(personName(tutor.firstName, tutor.lastName)),
          style: _titleStyle,
        ),
        subtitle: Text('$about\n${tutor.email}'),
      ),
    );
  }
}

class _ParentCard extends StatelessWidget {
  const new(this.parent);

  final Parent parent;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final children = [
      for (final link in parent.childLinks)
        bidiText(personName(link.student.firstName, link.student.lastName)),
    ];
    return Pressable(
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          key: Key('parent-${parent.id}'),
          leading: InitialsAvatar(
            firstName: parent.firstName,
            lastName: parent.lastName,
            size: 40,
          ),
          title: Text(
            bidiText(personName(parent.firstName, parent.lastName)),
            style: _titleStyle,
          ),
          subtitle: Text(
            children.isEmpty ? l10n.parentNoChildren : l10n.join(children),
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => showParentSheet(context, parent.id),
        ),
      ),
    );
  }
}

enum _InvitationAction { resend, revoke }

class _InvitationCard extends ConsumerStatefulWidget {
  const new(this.invitation, {super.key});

  final Invitation invitation;

  @override
  ConsumerState<_InvitationCard> createState() => _InvitationCardState();
}

class _InvitationCardState extends ConsumerState<_InvitationCard> {
  bool _busy = false;

  Future<void> _run(_InvitationAction action) async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final Invitation(:id, :email) = widget.invitation;
    if (action == _InvitationAction.revoke && !await _confirmRevoke()) return;
    if (!mounted) return;
    setState(() => _busy = true);
    final invitations = ref.read(invitationsProvider.notifier);
    final Failure? failure;
    final String done;
    switch (action) {
      case _InvitationAction.resend:
        failure = await invitations.resend(id);
        done = l10n.inviteSent(email ?? '');
      case _InvitationAction.revoke:
        failure = await invitations.revoke(id);
        done = l10n.invitationRevoked;
    }
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          failure == null ? done : invitationFailureMessage(l10n, failure),
        ),
      ),
    );
    if (mounted) setState(() => _busy = false);
  }

  Future<bool> _confirmRevoke() async {
    final l10n = context.l10n;
    final revoke = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.invitationRevokeTitle),
        content: Text(l10n.invitationRevokeBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.actionCancel),
          ),
          FilledButton(
            key: const Key('revoke-confirm'),
            style: FilledButton.styleFrom(minimumSize: const Size(64, 48)),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.invitationRevoke),
          ),
        ],
      ),
    );
    return revoke ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final invitation = widget.invitation;
    final expired = invitation.status == InvitationStatus.expired;
    final timezone = ref.watch(meProvider).value?.activeMarkaz?.timezone;
    final date = MarkazDateFormat(
      Localizations.localeOf(context).toLanguageTag(),
    ).dayMonth(markazDate(invitation.expiresAt, timezone ?? 'Africa/Nairobi'));
    return Card(
      child: ListTile(
        key: Key('invitation-${invitation.id}'),
        contentPadding: const EdgeInsetsDirectional.only(start: 16, end: 4),
        leading: IconBadge(
          icon: Icons.mail_outline,
          size: 40,
          highlighted: expired,
        ),
        title: Text(invitation.email ?? '', style: _titleStyle),
        subtitle: Text(
          l10n.join([
            roleLabel(l10n, invitation.role),
            if (expired)
              l10n.invitationExpired(date)
            else
              l10n.invitationExpires(date),
          ]),
        ),
        trailing: _busy
            ? const SizedBox.square(
                dimension: 48,
                child: Padding(
                  padding: EdgeInsets.all(14),
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              )
            : PopupMenuButton<_InvitationAction>(
                key: Key('invitation-menu-${invitation.id}'),
                tooltip: l10n.invitationActions,
                onSelected: _run,
                itemBuilder: (context) => [
                  PopupMenuItem(
                    key: const Key('invitation-resend'),
                    value: _InvitationAction.resend,
                    child: Text(l10n.invitationResend),
                  ),
                  PopupMenuItem(
                    key: const Key('invitation-revoke'),
                    value: _InvitationAction.revoke,
                    child: Text(l10n.invitationRevoke),
                  ),
                ],
              ),
      ),
    );
  }
}
