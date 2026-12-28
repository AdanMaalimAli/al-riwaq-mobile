import 'dart:math';

import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Small, quick animations. All are off when the device asks for less motion.
bool _still(BuildContext context) => MediaQuery.disableAnimationsOf(context);

/// Shrinks its child a little while a finger is on it.
class Pressable extends StatefulWidget {
  const new({required this.child, this.enabled = true, super.key});

  final Widget child;
  final bool enabled;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _down = false;

  void _set(bool down) {
    if (down != _down) setState(() => _down = down);
  }

  @override
  Widget build(BuildContext context) => Listener(
    onPointerDown: widget.enabled ? (_) => _set(true) : null,
    onPointerUp: (_) => _set(false),
    onPointerCancel: (_) => _set(false),
    child: AnimatedScale(
      scale: _down && !_still(context) ? 0.97 : 1,
      duration: const Duration(milliseconds: 110),
      curve: Curves.easeOut,
      child: widget.child,
    ),
  );
}

/// Fades and slides its child in when it first appears, and again when
/// [replay] changes. In a list, [index] makes each one follow the last.
class EaseIn extends StatefulWidget {
  const new({required this.child, this.index = 0, this.replay, super.key});

  final Widget child;
  final int index;
  final Object? replay;

  @override
  State<EaseIn> createState() => _EaseInState();
}

class _EaseInState extends State<EaseIn> with SingleTickerProviderStateMixin {
  static const _move = 260;
  static const _step = 40;

  late final int _delay = min(widget.index, 6) * _step;
  late final _controller = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: _move + _delay),
  );
  late final _shown = CurvedAnimation(
    parent: _controller,
    curve: Interval(_delay / (_move + _delay), 1, curve: Curves.easeOutCubic),
  );
  late final Animation<Offset> _position = Tween(
    begin: const Offset(0, 12),
    end: Offset.zero,
  ).animate(_shown);
  bool _started = false;

  void _play() =>
      _still(context) ? _controller.value = 1 : _controller.forward(from: 0);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    _play();
  }

  @override
  void didUpdateWidget(EaseIn old) {
    super.didUpdateWidget(old);
    if (old.replay != widget.replay) _play();
  }

  @override
  void dispose() {
    _shown.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: _shown,
    child: AnimatedBuilder(
      animation: _position,
      builder: (_, child) =>
          Transform.translate(offset: _position.value, child: child),
      child: widget.child,
    ),
  );
}

/// A progress bar that fills up to [value] (0 to 1). Say the number in text
/// too: screen readers skip the bar.
class AnimatedBar extends StatelessWidget {
  const new({
    required this.value,
    this.color = AppColors.emerald,
    this.height = 6,
    super.key,
  });

  final double value;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: value.clamp(0, 1)),
      duration: _still(context)
          ? Duration.zero
          : const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
      builder: (_, value, _) => LinearProgressIndicator(
        value: value,
        minHeight: height,
        borderRadius: BorderRadius.circular(height / 2),
        color: color,
        backgroundColor: AppColors.neutralBg,
      ),
    ),
  );
}

/// The surface of something to choose; its colours fade when it is chosen.
class ChoiceSurface extends StatelessWidget {
  const new({
    required this.color,
    required this.border,
    required this.child,
    this.radius = 12,
    super.key,
  });

  final Color color;
  final Color border;
  final double radius;
  final Widget child;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder(
    tween: ColorTween(end: color),
    duration: _still(context)
        ? Duration.zero
        : const Duration(milliseconds: 180),
    child: child,
    builder: (_, color, child) => Material(
      color: color,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
        side: BorderSide(color: border),
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    ),
  );
}
