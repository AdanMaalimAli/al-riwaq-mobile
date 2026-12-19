import 'dart:io';

/// Golden files are per platform: text anti-aliasing differs between
/// Windows (local) and Linux (CI) by 1–2%, more than any tolerance that
/// would still catch real changes. Update with
///   `flutter test --update-goldens <test>` (this machine's set)
/// and the Linux set with the "Update goldens" GitHub workflow.
String golden(String name) => 'goldens/${Platform.operatingSystem}/$name.png';
