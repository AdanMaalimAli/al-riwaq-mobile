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
typedef SignUpFields = ({bool password, int passwordLength});

/// What the sign-up form sends.
typedef NewAccount = ({
  String firstName,
  String lastName,
  String email,
  String? password,
});
