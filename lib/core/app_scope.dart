import 'package:al_riwaq/core/data/retry.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

/// The app's `ProviderScope`, which can start over: [AppScopeState.restart]
/// drops every provider (what was fetched, saved in this run, the router).
/// Used when the user or the Markaz changes, so nothing of the old one stays
/// on screen or is sent as the new one.
class AppScope extends StatefulWidget {
  const new({required this.overrides, required this.child, super.key});

  final List<Override> overrides;
  final Widget child;

  static AppScopeState of(BuildContext context) =>
      context.findAncestorStateOfType<AppScopeState>()!;

  @override
  State<AppScope> createState() => AppScopeState();
}

class AppScopeState extends State<AppScope> {
  Key _run = UniqueKey();

  void restart() => setState(() => _run = UniqueKey());

  @override
  Widget build(BuildContext context) => ProviderScope(
    key: _run,
    retry: appRetry,
    overrides: widget.overrides,
    child: widget.child,
  );
}
