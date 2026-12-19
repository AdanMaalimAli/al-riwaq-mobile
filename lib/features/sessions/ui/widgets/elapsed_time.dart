import 'dart:async';

import 'package:al_riwaq/core/time/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Time since [since] as "12:05" or "1:02:05", ticking every second.
class ElapsedTime extends ConsumerStatefulWidget {
  const new({required this.since, required this.builder, super.key});

  final DateTime since;
  final Widget Function(BuildContext context, String elapsed) builder;

  @override
  ConsumerState<ElapsedTime> createState() => _ElapsedTimeState();
}

class _ElapsedTimeState extends ConsumerState<ElapsedTime> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final now = ref.watch(clockProvider)().toUtc();
    final d = now.difference(widget.since);
    final total = d.isNegative ? 0 : d.inSeconds;
    final (h, m, s) = (total ~/ 3600, total % 3600 ~/ 60, total % 60);
    String two(int n) => n.toString().padLeft(2, '0');
    final text = h > 0 ? '$h:${two(m)}:${two(s)}' : '${two(m)}:${two(s)}';
    return widget.builder(context, text);
  }
}
