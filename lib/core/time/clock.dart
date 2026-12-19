import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The current time. Override in tests for a fixed "now".
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);
