/// Where a one-time code comes from.
enum CodeChannel { email, phone, authenticatorApp }

/// What signing in or up needs next.
sealed class AuthStep {
  const new();
}

/// Finished: the user is signed in.
final class AuthSignedIn extends AuthStep {
  const new();
}

/// Waiting for a one-time code.
final class AuthCodeNeeded extends AuthStep {
  const new(this.channel, {this.sentTo});

  final CodeChannel channel;

  /// The address or number; null for an authenticator app.
  final String? sentTo;
}

/// What a new account must have besides a name and an email, as set in the
/// Clerk dashboard. `passwordLength` is the shortest password it accepts.
typedef SignUpFields = ({bool phone, bool password, int passwordLength});

/// What the sign-up form sends.
typedef NewAccount = ({
  String firstName,
  String lastName,
  String email,
  String? phone,
  String? password,
});

/// An email as is; a phone number in the international form Clerk needs.
/// A local Kenyan number (0712 345 678) gets +254.
String normalizeIdentifier(String input) {
  final text = input.trim();
  if (text.contains('@')) return text;
  final digits = text.replaceAll(RegExp(r'[\s\-().]'), '');
  if (RegExp(r'^0[17]\d{8}$').hasMatch(digits)) {
    return '+254${digits.substring(1)}';
  }
  if (digits.startsWith('00')) return '+${digits.substring(2)}';
  if (RegExp(r'^254\d{9}$').hasMatch(digits)) return '+$digits';
  return digits;
}
