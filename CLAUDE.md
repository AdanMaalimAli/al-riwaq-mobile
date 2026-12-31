# Al-Riwaq (الرواق) — Flutter mobile app

Multi-tenant SaaS for independent Islamic tutors. Each academy is a **Markaz**. This repo is the **Flutter mobile app**. It runs on **mock data** (`config/dev.json`) or signs in with Clerk and uses the **local API** (`config/dev-api.json`); screens are the same. The web app comes later.

Owner of the project: Adan (Garissa, Kenya). Prefers decisive output, minimal and functional UI, no decorative or explanatory clutter.

## Current state (Dec 2026)

- Flutter 3.50.3 stable, Dart 3.14, Windows 11, Android emulator `Pixel_8` (API 36).
- `android/app/build.gradle.kts` uses `ndkVersion = "30.0.16248370"` (NDK 28.2 auto-install fails on this machine).
- Android label is set per flavor in `android/app/build.gradle.kts` (`appLabel` placeholder). Project name `al_riwaq`, org `com.alriwaq`.
- Done: build steps 1–16 (theme and tabs, API contract and mocks, Home, Schedule, class screen with Start/End, Attendance, Students, assessments, Hifz log, Chats, More, sign in, owner dashboard, courses, people and invitations). Everything runs locally for now.
- Targets Android and iOS only: there are no `linux/`, `macos/`, `windows/` or `web/` folders. Don't recreate them (`flutter create` without `--platforms=android,ios` would).
- On GitHub: `AdanMaalimAli/al-riwaq-mobile` (`origin`). Work on a branch, merge to `main`, push.

## Commands

```powershell
flutter emulators --launch Pixel_8
flutter run --flavor dev --dart-define-from-file=config/dev.json          # daily work; r = hot reload, R = hot restart
flutter run --flavor dev --dart-define-from-file=config/dev-api.json      # Clerk sign-in and the local API (see Sign-in and the API)
flutter run --flavor staging --dart-define-from-file=config/staging.json
flutter run --flavor prod --dart-define-from-file=config/prod.json --release
flutter build appbundle --flavor prod --dart-define-from-file=config/prod.json
flutter pub get
flutter analyze                  # must be clean before finishing a task
flutter test
flutter test --update-goldens test/features/home   # Windows goldens, after an intended visual change; look at the PNGs
dart format lib test             # CI fails on unformatted code
node tool/generate_models.mjs && dart run build_runner build   # after editing docs/api/openapi.yaml
```

## Flavors and config

| Flavor | Android app id | Launcher label | Env file |
|---|---|---|---|
| dev | `com.alriwaq.al_riwaq.dev` | الرواق Dev | `config/dev.json` |
| staging | `com.alriwaq.al_riwaq.staging` | الرواق Staging | `config/staging.json` |
| prod | `com.alriwaq.al_riwaq` | الرواق | `config/prod.json` |

- `--flavor` and the env file must match; `AppConfig.fromEnvironment()` (`lib/core/config/app_config.dart`) throws at startup otherwise. Read config through `appConfigProvider`.
- Env files are compiled into the app: no secrets in them. Keys: `APP_ENV`, `API_BASE_URL`, `USE_MOCK_DATA`, `CLERK_PUBLISHABLE_KEY` (public by design; required when `USE_MOCK_DATA` is false), `SENTRY_DSN`. `config/dev-api.json` is the dev flavor on the local API.
- Staging/prod `API_BASE_URL` are placeholders until the API is deployed. Dev points at `10.0.2.2:3000` (the host machine from the Android emulator).
- iOS flavors (Xcode schemes) not set up yet; needs a Mac.
- Installing on a phone: `flutter run --flavor dev --dart-define-from-file=config/dev.json -d <device>` (`flutter devices` lists ids), or `flutter build apk --debug --flavor dev --dart-define-from-file=config/dev.json` and install `app-dev-debug.apk`. There are no `abiFilters`: built APKs carry arm64-v8a, armeabi-v7a and x86_64. `flutter run` builds only the target device's ABI, so an APK left over from an emulator run is x86_64-only and fails on a phone with `INSTALL_FAILED_NO_MATCHING_ABIS`. Never install an unflavored `app-debug.apk` (stale, pre-flavors). If `flutter clean` can't delete `build/`, a `flutter run` session or Gradle daemon is holding it: quit it (`q`) or use `flutter clean --stop-gradle`.

## Stack

| Concern | Choice |
|---|---|
| State | `flutter_riverpod` (providers, `AsyncNotifier` for screens that load data) |
| Routing | `go_router`, `StatefulShellRoute.indexedStack` for bottom tabs |
| Models | `freezed` 4 (primary constructors) + `json_serializable`, generated from the OpenAPI spec |
| HTTP | `dio`, only in `ApiClient` (`lib/core/api/api_client.dart`), which adds the Clerk token and turns errors into `Failure`s |
| Auth | Clerk through `clerk_auth`, the SDK under `clerk_flutter` (its ready-made screens, webview and image picker aren't needed). A beta, pinned exactly: only `lib/features/auth/data/clerk_auth_repository.dart` and `secure_persistor.dart` may import it. `http` is there for its types |
| Local database | `drift` (SQLite; `drift_flutter` opens the file, `drift_dev` generates code). `AppDatabase` in `lib/core/data/local/`; the offline attendance, assessment, Hifz and message queues and the device settings so far (schema version 5; a new table needs a version bump, an `onUpgrade` step, and the old version's tables added to `test/core/data/local/app_database_test.dart`) |
| Storage | `flutter_secure_storage` for the Clerk session |
| Push (later) | Firebase Cloud Messaging only (`firebase_messaging`); no other Firebase products |
| Realtime (later) | `socket_io_client` against the API's Socket.IO |
| Font | Inter, bundled in `assets/fonts/inter/` (400, 500, 600, 700). A weight without its own file is faked by Android and looks smeared: add the file before using another weight |
| App version | `package_info_plus` (Settings shows version and build), through `appVersionProvider` |
| Links | `url_launcher` (meeting links), called only through `openUrlProvider` (`lib/core/platform/open_url.dart`) so tests can replace it; Android needs the https `<queries>` entry in the manifest |

Backend (separate repo, in progress): folder `../al_riwaq_api`, GitHub `AdanMaalimAli/al-riwaq-api` (private); its own `CLAUDE.md` says what is done. Naming: folders use underscores, GitHub repos hyphens, so the web app will be folder `al_riwaq_web`, repo `al-riwaq-web`.

Stack: Node + Express + TypeScript, Prisma, PostgreSQL, Clerk, Socket.IO. REST under `/api/v1`. Hosted on AWS (decided Dec 2026, not built yet): ECS Fargate, Aurora PostgreSQL, S3 + CloudFront for files, all in Terraform; details under Hosting in the API repo's `CLAUDE.md`.

## Sign-in and the API

- Try it: in `../al_riwaq_api` set `AUTH_MODE=clerk` in `.env`, run `npm run db` and `npm run dev`, then run the app on the emulator with `config/dev-api.json`. Test accounts: an email containing `+clerk_test` gets no message; its code is 424242.
- `AuthRepository`: `ClerkAuthRepository` or `MockAuthRepository` (any 6-digit code but 000000). Sign-in is by a one-time code to an email address, without a password. No phone numbers (decided by Adan, Dec 2026): Clerk can't send codes to Kenyan numbers, so phone must not be required in the Clerk dashboard, or sign-up fails with `sign_up_incomplete`. The sign-up form asks for a password only when the dashboard requires one.
- Routing (`createRouter`): signed out → `/sign-in`; signed in without an active Markaz → `/start`, which opens the user's Markaz or says there is none yet (`StartScreen`, with Check again); else the tabs. `MainShell` goes to `/start` when `GET /me` says the token's Markaz isn't theirs any more.
- The platform admin creates each Markaz for its owner, never the owner (decided by Adan, Dec 2026), and does it outside this app. The owner signs in with that email and lands in it. The app has no create form and doesn't call `POST /markaz`.
- `apiOverrides` (`lib/core/api/api_overrides.dart`) swaps every mock for its `Api…Repository`; a new area must be added there and in its test. Chats, notifications, library and support aren't in the API yet: `Unavailable…Repository` gives empty lists and fails writes.
- After signing in, `SessionController.signedIn` deletes the offline queues unless the same user is back (`SettingKey.lastUser`).
- `Failure.keepsQueued` (offline, signed out, Markaz read-only or closed) decides whether a queued entry waits; other failures drop it.
- `Idempotency-Key` must be a UUID: `newUuid()`.

## Errors and monitoring

- Repositories return `Result<T>` (`lib/core/data/result.dart`): `Ok(value)` or `Err(failure)`. Wrap calls in `guard(() async => ...)`; unknown exceptions become `UnexpectedFailure` and go to Sentry.
- `Failure` is sealed: `NetworkFailure`, `UnauthorizedFailure` (401), `ForbiddenFailure` (403), `RestrictedFailure` (403 because the Markaz is closed or read-only), `NotFoundFailure` (404), `ServerFailure` (other API `{ error: { code, message } }`), `UnexpectedFailure`. No UI text in failures.
- Providers call `result.getOrThrow()` so the failure lands in `AsyncValue.error`; screens show `ErrorRetryView(error: e, onRetry: () => ref.invalidate(provider))`.
- Sentry (`lib/core/observability/error_reporting.dart`) starts only when `APP_ENV` is not dev and `SENTRY_DSN` is set in the env file. `sendDefaultPii` stays false (students are children).

## CI

`.github/workflows/ci.yml` on push to main and on PRs: generated l10n up to date, `dart format` check, `flutter analyze`, `flutter test`, then a prod release APK build. Keep the Flutter version there in step with local.

## Folder structure (feature-first)

```
lib/
  main.dart
  core/
    theme/        app_colors.dart, app_theme.dart
    router/       app_router.dart
    widgets/      shared widgets (MainShell, StatusChip, EmptyState…)
    data/         api client, mock clock, shared providers
  features/<area>/
    data/         models, repository interface + mock implementation
    providers/    Riverpod providers / notifiers
    ui/           screens and feature widgets
```

Rules:
- Screens never build data themselves. Screen → provider → repository.
- Every repository is an abstract class with a `Mock…Repository` and an `Api…Repository`, swapped with one provider override (`apiOverrides`).
- Models mirror the Prisma models in `docs/schema.prisma` (same field names, camelCase). Ids are strings.
- Dates: store/transport UTC ISO strings; display in the Markaz timezone (default `Africa/Nairobi`).
- Money: integer minor units + ISO currency code.
- Qur'an references: `surah` 1–114 and `ayahFrom`/`ayahTo` as ints; render names with `surahName()` and get the juz with `juzOf()`, ayah counts with `ayahCount()` and matches with `searchSurahs()` (`lib/core/quran/quran.dart`).
- No business logic or permission decisions in widgets. The API is the source of truth for permissions; the app only hides what a role cannot use.

## Design system

Palette (`lib/core/theme/app_colors.dart`):

| Token | Hex | Use |
|---|---|---|
| emerald | #064E3B | primary, buttons, active tab, highlighted cards |
| emeraldLight | #075B46 | secondary surfaces on dark green |
| deepGreen | #032F27 | hero cards, sign-in background |
| gold | #D6AD58 | accent CTA (e.g. "Start class" on emerald) |
| goldLight | #F3E5C3 | tab indicator, soft highlights |
| goldDark | #86641B | gold text/numbers on light surfaces (5.4:1) |
| goldTint | #FBF6E9 | highlighted row (next session) |
| background | #F7F5EF | scaffold |
| surface | #FFFFFF | cards |
| border | #E8E5DC | card and input borders |
| neutralBg | #F0EEE8 | neutral chips, skeletons |
| text | #1B2924 | body |
| textSecondary | #5F6B64 | secondary text (use this, not #77827B, which fails contrast) |
| success / successBg | #16A06A / #E3F3EA | present, active |
| danger / dangerBg | #D8483A / #FBE5E2 | absent, failed |
| dangerText | #B23A2E | small danger text on dangerBg (danger is only 3.5:1 there) |

Rules: cards = white, 1px border, radius 14; buttons radius 12, height 48; touch targets ≥ 44px; 16px screen padding; Inter; no gradients, shadows or emoji; icons are outline style.

Look of every page (asked for by Adan, Dec 2026):
- Tabs share one `TopBar` (`features/me/ui/top_bar.dart`), drawn by `MainShell` on the page background: Markaz badge and name (opens the switcher when there are several), a Dev/Staging pill outside prod, then bell and avatar (48 px targets; no search there, asked for by Adan, Dec 2026). Tab screens have no `Scaffold` or app bar of their own: they start with a `PageHeading` (24, w700, the screen's actions on its row) in the scrolling content; Home has `HomeHeading` (date, greeting).
- Banners (`StatusBanner`, goldTint with goldDark text) sit under the top bar: offline, the Markaz restriction, "Saved offline, will sync" (hidden while offline; chat messages aren't counted).
- Pushed screens use `DetailAppBar` (`core/widgets/detail_app_bar.dart`), never `AppBar`: white 44 px back button, title 18 w700 on two lines at most. `HeroCard` is the dark green card for what matters most (Home, class, student); on it text is white or goldLight and buttons are gold.
- Tab bar (asked for by Adan, Dec 2026): `NotchTabBar` (`core/widgets/notch_tab_bar.dart`). The active icon sits in an emerald circle above the bar, which dips around it; both slide to the next tab. The page shows behind the raised part (`MainShell`, `extendBody`), so lists on tabs need at least 24 px of bottom padding.
- Motion (`core/widgets/motion.dart`): `Pressable` around cards that open something, `EaseIn` for list items, `AnimatedBar` for progress, `ChoiceSurface` for things to select (with `HapticFeedback.selectionClick`). Short, never looping (`pumpAndSettle` would hang), and off when the device asks for less motion.
- Icons of rows and tiles sit in an `IconBadge`. `BrandMark` is the logo.

Arabic layout (decided by Adan, Dec 2026): Arabic translates the words only; the layout stays left-to-right as in English, so icons, the tab bar, arrows and the week strip don't move. One setting controls it: `mirrorLayoutForRtl` in `lib/core/config/layout_direction.dart` (default false). `AppLayoutDirection`, the `MaterialApp` builder, forces `TextDirection.ltr` app-wide when it is false; true gives the normal RTL mirror. Read direction from `Directionality.of(context)` and use start/end (`EdgeInsetsDirectional`, `AlignmentDirectional`), never the locale, so both settings work; one schedule test keeps the mirrored layout covered. Text must not be cut off: Arabic runs longer than English, so labels, names and paragraphs wrap (no `maxLines`/ellipsis on translated text or names, no fixed heights around text; the only exceptions are the Markaz name in the top bar and the two-line limit of `DetailAppBar`); Arabic screen tests call `expectNoTruncatedText`.

## Localization

- Every user-facing string lives in `lib/l10n/arb/app_en.arb` (template, with `@key` descriptions) and `app_ar.arb`. No string literals in widgets; use `context.l10n.key` (`import 'package:al_riwaq/l10n/l10n.dart'`).
- Classes are generated into `lib/l10n/gen/` by `flutter gen-l10n` (also runs on `flutter pub get` / `flutter run`). Generated files are committed.
- `test/l10n_test.dart` fails if `app_ar.arb` is missing a key or has extra ones.
- Bidi (because the layout stays LTR in Arabic): every `app_ar.arb` value is wrapped in `\u2067…\u2069` (a right-to-left isolate; `test/l10n_test.dart` fails otherwise), so numbers, names and punctuation read in the right order. In code (`lib/l10n/bidi.dart`): show API text (names, topics, notes, titles, places, reasons) through `bidiText()` (isolates it when its first letter is Arabic); join translated parts with `l10n.join([...])`, never `' · '` by hand; `MarkazTimeFormat`/`MarkazDateFormat` already isolate in Arabic. Tests match Arabic with `findText()` (`test/helpers/pump_app.dart`), which ignores the marks.
- Language is chosen in Settings (follow device, English, Arabic): `languageProvider`, kept in `DeviceSettings` and read before the first frame. It is per device; also send it as `User.locale` once the API exists, because the server writes notification texts (mock ones are English).
- Arabic copy is a first draft: have a native speaker review it before release. Somali/Swahili come later (add `app_so.arb`, `app_sw.arb`).

Reference screens (design canvas): https://claude.ai/artifact/3E3k6WjPRqNQvYDzegMDpy — see `docs/screens.md` for the specs in text.

## Screen conventions (from Home)

- Data: one `AsyncNotifier` per screen in `features/<area>/providers/` builds a ready-to-render state (statuses, counts, next item). Widgets only lay it out and call navigation. Watch every repository before the first `await` in `build()`.
- States: loading → skeleton (`SkeletonBox`), empty → `EmptyState`, error → `ErrorRetryView` with `ref.invalidate`, data → `RefreshIndicator` calling the notifier's `refresh()`.
- Retry: the app's `ProviderScope(retry: appRetry)` auto-retries only `NetworkFailure` (3×); other failures show the error state at once.
- "Now" comes from `clockProvider`; "today" is the Markaz day (`markazTime`), never the device's. Format times with `MarkazTimeFormat`.
- Digits are Western (0–9) in every locale for now; Arabic date data defaults to Arabic-Indic, which mixed both on one line. Confirmed by Adan.
- Navigation: tabs `context.go(AppRoutes.x)`, detail screens `context.push(AppRoutes.classDetail(id))` (no tab bar). Routes in `lib/core/router/app_router.dart`; the router is `routerProvider`.
- Two homes (decided by Adan, Dec 2026: owners do all setup on mobile, and have a different dashboard from tutors). `HomeScreen` picks by `meProvider`'s role: `_TutorHome` (`homeProvider`) or `OwnerHome` (`ownerHomeProvider`: `GET /markaz/dashboard`, every session today, tutor names from `GET /classes`). Both start with `HomeHeading` and a `HeroCard`. Dashboard parts: `SectionTitle`, `StatTile`, `StatRow`, `IconBadge` in `core/widgets/`.
- The mocks give an owner every session and class, like the API; `db.membership.role` decides.
- Home "To assess" = students in today's (not cancelled) classes with no assessment in the last 7 days (confirmed by Adan).
- Offline: `ApiClient` reports after every call whether the server answered (`offlineProvider`, `features/me/providers/offline.dart`); while offline `GET /me` is tried every 15 s. No connectivity package. Mocks never report.
- Search (`/search`, `features/search/`; nothing opens it since its top bar button was removed): students through the API (`q`); classes and the sessions from 7 days back to 14 ahead are matched on the device, since the API has no search for them. At most 10 sessions, coming ones first.
- Notifications: the top bar's bell and More open `/notifications`; both show `unreadNotificationsProvider`, which `ChatLive` refreshes when messages arrive or are read. A chat has at most one unread `message.new`, and reading the chat reads it. Tapping one marks it read and opens `data` (session, conversation or student). A preference that is off means none are created.
- Markaz status: `MeResponse.restriction` (rules in the contract's description) shows as `RestrictionBanner` under the top bar.
- App restart: `AppScope` (`lib/core/app_scope.dart`) holds the `ProviderScope`; `restart()` drops all state and is called after signing in, signing out and switching Markaz.
- Sign out and switching go through `SessionController`: it tries to send the queues (5 s), then counts what is left. Sign out warns, then deletes the queues and keeps the language; switching is refused until everything is sent, since queued items belong to the old Markaz. A new offline queue must be added there.
- More: owner rows show only for owners: Courses and People open, Subscription and Reports are "Coming soon". The library viewer is a placeholder until files are stored. Pushed list screens use `AsyncBody` and `PagedListView` (`core/widgets/async_body.dart`).
- Courses (`features/courses/`, owners only): `/courses` (active or archived, all fetched once by `coursesProvider`) and one form for `/courses/new` and `/courses/:id`, which also archives. Writes go through `CoursesNotifier`, which refreshes the other screens that show course names or counts. Not offline: they need a connection. `updateCourse(…, clear: {CourseField.level})` empties a field. 409 `PLAN_LIMIT_REACHED` has its own text (`courseFailureMessage`). Lessons have no screens yet, though the API has the endpoints.
- People (`features/people/`, owners only): `/people` (tutors, parents, invitations; `?tab=invitations`) and `/people/invite?role=`. One `PeopleRepository` covers `/tutors`, `/parents`, `/guardians` and `/invitations`. The invitations list shows pending and expired ones only. The invite form keeps its idempotency key while the same invitation is retried and takes a new one when it changes. A parent who is a member already can't be invited (409): link them to a child from their sheet. Not offline.
- Quick actions show only actions whose screens exist (Attendance, Assess, Parents); add Whiteboard later.
- Names with titles: `User.title` (USTADH, USTADHA, SHEIKH, SHAYKHA, or null) via `l10n.titledName(title, firstName)` (`lib/l10n/user_title.dart`); null shows the first name alone.
- Session status (done/live/next/later/not started/cancelled) comes from `classifySessions()` in `lib/features/sessions/domain/session_timeline.dart`, shared by Home and Schedule; page through lists with `collectPages()` / `fetchAllSessions()`.
- Calendar dates are date-only `DateTime.utc(y, m, d)` in the Markaz calendar: `markazDate`, `addDays`, `startOfWeek`, `markazDayStart` (`markaz_time.dart`); format with `MarkazDateFormat`.
- Schedule: weeks start on Monday (`ScheduleNotifier.firstWeekday`; per-Markaz setting later). Selecting a day in the loaded week is instant; another week reloads. "Next" is only marked in the current week. The owner-only + opens the stub `AppRoutes.newSession`; `MockMeRepository` returns `db.membership.role`, so tests can sign in as owner.
- Class screen (`/sessions/:id`, `SessionDetailScreen`, `sessionDetailProvider(id)`, a family): `GET /sessions/:id` returns `ClassSessionDetail` with group, enrollments, tutor, lesson and `canManage`. Who sees it: the session's tutor (a substitute too), the class group's tutor, owners; others get 404. Who starts/ends: the session's tutor or an owner; others who can see it get 403 and the screen is read-only (no tools, no button). Start opens `SessionDetailNotifier.startWindow` (15 min) before the start; the screen enables itself when it does. A cover label shows when `session.tutorId != classGroup.tutorId`.
- Start/End are optimistic: `sessionUpdatesProvider` (`features/sessions/providers/session_updates.dart`) holds sessions changed in this run; Home and Schedule lay them over what they fetched (`applySessionUpdates`) and recompute without refetching. A refused call rolls back everywhere and the screen shows a snackbar. Any new screen listing sessions must apply the same overlay.
- Attendance (`/sessions/:id/attendance`, `AttendanceScreen`, `attendanceProvider(id)`): loads the session, the roster and anything queued offline. Who edits: the session's tutor (a substitute too) or an owner, while the class isn't cancelled and up to `attendanceEditWindow` (7 days, `features/attendance/domain/attendance_rules.dart`) after `endsAt`; others who can see the session get it read-only with a notice (the class screen shows them the Attendance tile alone). Save sends only changed students in one `PUT`; an omitted `note` is unchanged, `""` clears it. A `NetworkFailure` queues the body in `PendingAttendanceStore` (drift on the device, `InMemoryPendingAttendanceStore` in tests; one merged entry per session) and `AttendanceSync` sends it on start, on resume, every 30 s and on `sync()`; any other failure drops the entry (the API refused it). Search shows above `AttendanceState.searchThreshold` (15) students. Leaving with unsaved changes asks first (`PopScope`).
- Attendance counts: `attendanceUpdatesProvider` holds counts saved in this run (to the API or queued); Home (today's started classes, "10 of 12 attended") and the class screen lay them over what they fetched, like `sessionUpdatesProvider`.
- Students (`StudentsScreen`, `studentsProvider`): `studentsFilterProvider` holds the search text (300 ms debounce, searched by the API) and course chip; changing it reloads the list. Pages of 20: the last list item loads the next page when it is built. "N students" is `StudentPage.total` (matches for the current filter). A student in several classes gets one row: the filtered course's class, else the memorisation one (`StudentListItem.from`).
- Student profile (`/students/:id`, `studentProfileProvider(id)`): attendance is `attendedLast30Days` (present or late) of `markedLast30Days`, not `StudentProgress.attendanceRate` (per course). "Message parent" opens (or creates) the chat with that parent, asking which one when there are several; "Call parent" opens `tel:` through `openUrlProvider` for the first parent with a phone. Buttons hide when there is no parent or phone. "See all" opens `/students/:id/assessments` (read-only list).
- Assessments (`AssessmentFormScreen`, `assessmentFormProvider(args)`): one form for `/assessments/new?studentId&sessionId` and `/assessments/:id`. Who creates and edits: the student's class tutor (for the assessment's course; any of them when it has none) or an owner, not a substitute; the API says so with `Assessment.canEdit`, and others get it read-only. `courseId` is the class's course, else the student's only course, else none. Scores are sent only for RECITATION and MEMORISATION.
- Assessments offline: `PendingAssessmentStore` and `AssessmentSync` work like the attendance ones; a new one is sent with its idempotency key, edits of one assessment merge into one PATCH. `assessmentUpdatesProvider` holds assessments saved in this run; Home ("To assess"), the profile and the student's list lay them over what they fetched (`applyAssessmentUpdates`). One created offline has a `pending:` id and can't be opened until sent.
- Hifz log (`features/hifz/`): form `/students/:id/hifz/new` and `/:recordId`, history `/students/:id/hifz` (`hifzHistoryProvider`, by day, 20 records a page), quick class list `/sessions/:id/hifz` (shows and logs the *class's* day; read-only more than 7 days after it, or before it, from `SessionHifz.canLog`). Who logs: a tutor of the student's Hifz class or an owner, for any day up to `hifzWindowDays` (7) back; a substitute only for the day of the session they cover. Opened from a class, the form gets `?sessionId=`: it takes the student from the class (a substitute can't open the profile), defaults to the class's day, and fixes the date for a substitute. Other tutors of the student don't see the profile card.
- Hifz writes go through `HifzWriter` (send, or queue in `PendingHifzStore` for `HifzSync`). `hifzUpdatesProvider` holds records saved in this run (null = deleted) and `progressUpdatesProvider` (`features/students/providers/`) the `StudentProgress` the API returned; the profile and Students list lay both over what they fetched. Offline entries have a `pending:` id and can't be edited until sent; progress waits for the API.
- Progress rule (`hifzProgress()`, used by the mock, for the API to copy): from NEW records only; surah/ayah = end of the latest, percent = share of that ayah's juz covered, juzCompleted = juz fully covered.
- Chats (`features/chats/`): `ChatRepository` is REST plus `events` (a stream of `ChatMessageReceived` and `ChatConversationRead`, Socket.IO `message.new` and `conversation.read` later). The Socket.IO version must also refetch after a reconnect: the mock never misses an event. `MockChatRepository` answers a direct message: read after 1.5 s, and a parent replies after 4 s; `receive()` simulates an incoming message in tests.
- Who can chat: direct chats only with parents of students actively enrolled in the tutor's classes, plus the chats of their own class groups (not as a substitute); else 404, also for older conversations. See Safeguarding. The rule is on `MockChats` (`db.chats`, `lib/core/data/mock/mock_chats.dart`). A direct chat is listed once it has a message; every class has one from the start.
- `ChatLive` (listened to in `main.dart`) turns events into `messageUpdatesProvider`, `conversationUpdatesProvider` and `unreadChatsProvider` (Chats tab badge, Home's bell), and marks the conversation on screen as read while the app is in the foreground. Read ticks: a message is read when `Conversation.readUpTo` (everyone else's earliest `lastReadAt`) reaches it.
- `ChatSync` sends every message, online or not, through `PendingMessageStore`, one at a time in the order written; its state is the queue, shown with a clock. A refused message gives its text back to the input. Show message text through `bidiLines()` (an isolate ends at a line break). Files are not supported yet ("Attachment").
- Shared pickers in `core/widgets/`: `PassageField`, `PickerField`, `OptionGrid`, `showSearchSheet`, `FilterPill`, `LoadMore`; ayah checks in `checkAyahRange()` (`quran.dart`).
- Leaving a form with unsaved changes: `PopScope` + `confirmDiscard()` (`lib/core/widgets/confirm_discard.dart`). Put field labels above inputs: `InputDecoration.labelText` truncates.
- Tests: `test/helpers/app_overrides.dart` (`mockOverrides`, `pumpFullApp`, `mondayNow` = Mon 14 Dec 2026 16:05 Nairobi). Goldens use the test font (boxes) and are per platform (`goldens/windows/`, `goldens/linux/`, via `golden()` in `test/helpers/golden.dart`): rendering differs 1–2% between them. CI compares the Linux set; after a visual change update both before merging: `--update-goldens` locally, and the Linux set by pushing the branch, `gh workflow run update-goldens.yml --ref <branch>`, then `gh run download <run id> -n linux-goldens -D test`, and committing. A failed CI run uploads diffs as `golden-failures`.

## Safeguarding (decided by Adan, Dec 2026)

- No direct chats between staff (tutors and owners) and students. Students are reached only in their class group's chat, where they can post; families through direct chats with parents.
- Never show a "Message student" action or a Students segment in Chats. The API (now `MockChats.canChatWith`) refuses it with 404, also for conversations that already exist.
- Parents are not members of class group chats, which are for teaching. They talk to the tutor in direct chats.
- Later, once `User` has a date of birth: the owner can allow direct chats with adult students (18+), per Markaz. Off by default; no date of birth means not allowed.

## Roles

| Role | Scope | Mobile app |
|---|---|---|
| Platform admin | Whole platform. Only creates each Markaz for its owner; approves nothing and does no work inside it (decided by Adan, Dec 2026) | Web only |
| Owner | Runs a Markaz the platform admin created for them, and creates everything in it: courses, classes, schedules, invites tutors/students/parents, assigns one tutor per class, billing, reports. Can teach by assigning themselves | Own dashboard, all setup and teaching tools (**building now**, steps 14+) |
| Tutor | Only classes assigned to them: start/end class, attendance, assessments, Hifz log, homework, chats with those classes and their parents. Cannot create courses/classes, invite, or see billing | Built (steps 1–13) |
| Student | Own classes, progress, homework, library, class group chats (no direct chat with the tutor) | Phase 3 |
| Parent | Linked children's schedule, attendance, progress, shared assessments; chat with tutor. Students and parents are never charged | Phase 3 |

A user can have different roles in different Markaz (one account, many `Membership` rows). Active Markaz comes from the Clerk token's org id.

## Domain glossary

- **Markaz** — one academy (tenant). `Markaz.id` = Clerk organization id.
- **Course** — subject the owner offers (e.g. Tajweed Level 2). Categories: HIFZ, TAJWEED, ARABIC, QAIDA, FIQH, AQIDAH, SEERAH, OTHER.
- **ClassGroup** — one teaching group of a course ("Group A") with exactly one assigned tutor and enrolled students. "My classes" for a tutor = ClassGroups where `tutorId` = me. `ClassGroup.name` holds only the short group name ("Group A"); the UI always shows "Course · Group" ("Tajweed Level 2 · Group A") through the one shared helper, `displayName` in `lib/features/classes/domain/class_group_name.dart` (cards, headers, Home). Never render `name` alone or build the string elsewhere.
- **ScheduleRule** — weekly slot (weekday 0=Sun…6=Sat, `startTime` "16:30" in Markaz timezone, `durationMin`).
- **ClassSession** — one dated occurrence generated from a rule. Status: SCHEDULED, LIVE, DONE, CANCELLED. `tutorId` may differ when substituting.
- **Attendance** — one row per student per session: PRESENT, ABSENT, LATE, EXCUSED.
- **Assessment** — type RECITATION, MEMORISATION, WRITTEN, ORAL; optional surah/ayah range; grade EXCELLENT, GOOD, NEEDS_WORK; criterion scores 1–5 (tajweed, makharij, fluency, accuracy); `sharedWithParent`.
- **HifzRecord** — daily memorisation log line. Type NEW (sabaq), RECENT_REVISION (sabqi), OLD_REVISION (manzil); surah, ayah range, mistakes, quality.
- **StudentProgress** — cached summary per student per course (percent, current surah/ayah, juz completed, attendance rate).

Full schema: `docs/schema.prisma` (39 tables), a copy: the API repo's `prisma/schema.prisma` is the source, copied here after each change. `docs/api/openapi.yaml` is a copy too since the owner endpoints: edit it in the API repo, run `npm run contract:copy` there (copies both files), then regenerate the models here. The generator needs named schemas: no inline enums or objects. System and database design doc: https://claude.ai/artifact/UjfsFCwk2VNJe7LNz88u4B

## API contract

`docs/api/openapi.yaml` (OpenAPI 3.1, a copy of the API repo's) is the contract for the tutor and owner endpoints; mock repositories and models must match it. Rules baked into it:
- Field names = Prisma field names. Schemas say which model they mirror with `x-prisma-model`; extra fields carry `x-computed: true` (`studentCount`, `canManage`, `canEdit`, `attendedLast30Days`, `markedLast30Days`).
- Tutor scope: out-of-scope ids return 404, not 403. Start/end session are idempotent. `POST /assessments` takes an optional `Idempotency-Key`.
- Checks (also in CI): `npx --yes @redocly/cli@2.96.0 lint` and `node tool/check_api_matches_prisma.mjs`.

## Models and repositories

- API models live in `lib/core/api/api_models.dart`, **generated** from `docs/api/openapi.yaml` by `tool/generate_models.mjs`. Never edit it (or its `.freezed.dart`/`.g.dart`) by hand: change the spec and regenerate. CI fails if they drift.
- Optional fields are omitted from JSON when null, so in PATCH bodies null means "leave unchanged". To clear a field, list it separately, as `updateAssessment(…, clear: {AssessmentField.notes})` does (`AssessmentPatch`).
- One repository per API area in `lib/features/<area>/data/`: an `abstract interface class …Repository` returning `Future<Result<T>>`, its Riverpod provider, and `Mock…Repository`. Areas: me, markaz, courses, people, classes, sessions, attendance, students, assessments, hifz, chats (`ChatRepository`), notifications, library, support; `AuthRepository` is separate (no `Result`).
- Mocks share one `MockDb` (`lib/core/data/mock/mock_db.dart`): Al-Noor Islamic Academy, tutor Ahmed Hassan (signed in) and tutor Omar Farah, 2 courses, 4 class groups with short names (Ahmed: Tajweed Level 2 Group A, Hifz Juz 30 Groups A and B; Omar: Hifz Juz 30 Group C), 10 students, 9 parents (Sumaya has none), three Mon–Sun weeks of sessions (last, current, next; Markaz time; 13 of Ahmed's a week), attendance for ended sessions, progress for every student, 25 assessments (2–4 each; the 19 added in step 7 are older than 7 days so Home's "To assess" keeps its students). The current week also has one CANCELLED session (Friday's Tajweed) and one substitution (Ahmed teaches Omar's Group C on Thursday 10:00), so every session state shows. Two weeks out is empty (use it for empty-state tests). Ahmed also owns a second, empty Markaz (`MockDb.secondMarkazId`); `mockDbProvider` keeps one `MockDb` per Markaz. Notifications are on `db.notifications`. Mocks mutate it, wait `MockRepository.defaultLatency` (350 ms), and enforce the spec's rules (scope 404s, 409s, validation, idempotency).
- Hifz records are seeded daily up to yesterday (Yusuf: today) and add up to each student's Hifz progress; Hifz progress is never set by hand.
- `MockDb.lessonDetails` holds notes and one material for Tajweed lessons 1–2 (lesson 3 notes only); Hifz sessions have a topic but no lesson. `MockDb.classGroupDetail(id)` builds `ClassGroupDetail` for both `GET /classes/:id` and `GET /sessions/:id`. Class-screen test helpers: `test/features/sessions/session_fakes.dart` (`GatedSessions` holds or fails start/end; `Sessions` ids; `coverBy`); attendance: `test/features/attendance/attendance_fakes.dart` (`ControlledAttendance`: `offline`, `failure`, `puts`). Session access rules for every mock live on `MockDb` (`visibleSession`, `canManage`, `manageableSession`).
- Tests: `MockDb.seed(now: seedNow)` from `test/helpers/mock_data.dart` (Wed 16 Dec 2026 13:00 Nairobi) and `latency: Duration.zero`.
- Times: `lib/core/time/markaz_time.dart` (`markazTime`, `markazToUtc`) over the IANA database from `package:timezone`.

## Planned API (mock repositories must match these shapes)

| Module | Endpoints |
|---|---|
| me | `GET /me` → user, memberships, active Markaz, role |
| classes | `GET /classes?mine=true`, `GET /classes/:id` |
| sessions | `GET /sessions?from&to`, `GET /sessions/:id`, `POST /sessions/:id/start`, `POST /sessions/:id/end` |
| attendance | `GET /sessions/:id/attendance`, `PUT /sessions/:id/attendance` (bulk upsert) |
| students | `GET /students` (tutor: only in own classes), `GET /students/:id`, `GET /students/:id/progress` |
| assessments | `GET/POST /assessments`, `GET/PATCH /assessments/:id` |
| hifz | `GET/POST /students/:id/hifz`, `GET /sessions/:id/hifz`, `GET/PATCH/DELETE /hifz/:id` (writes return `{ record, progress }`) |
| homework | `GET/POST /homework`, `PATCH /submissions/:id` |
| chats | `GET /conversations?segment&q`, `POST /conversations` (open the direct one), `GET /conversations/:id`, `GET/POST /conversations/:id/messages`, `POST /conversations/:id/read`, `GET /messages/unread-count` |
| notifications | `GET /notifications`, `GET /notifications/unread-count`, `POST /notifications/read`, `GET/PUT /notification-preferences`, `POST /devices` |
| library | `GET /library?type`, `GET /library/:id` |
| support | `POST /support/tickets` |

Lists return `{ items, nextCursor }`; errors return `{ error: { code, message } }`.

## Build order

This list is the source of truth for step numbers: refer to steps (in code comments, commits and conversation) by these numbers.

1. ✅ Theme, router, 5 tabs (Home, Schedule, Students, Chats, More)
2. ✅ API contract (`docs/api/openapi.yaml`) and mock data layer: models (User, ClassGroup, ClassSession, Enrollment, Attendance) + mock repositories with realistic sample data (Markaz "Al-Noor Islamic Academy", tutor "Ahmed Hassan", students Yusuf Ali, Maryam Abdi, Ibrahim Noor, Hafsa Omar, Zakaria Hussein, Aisha Mohamed…)
3. ✅ Home: greeting, next-class card (Start class / Attendance), today stats, today's schedule, quick actions
4. ✅ Schedule: week strip day picker, day's sessions, highlight next session
5. ✅ Class detail → Start class (status LIVE) → End class
6. ✅ Attendance: per-student Present/Absent/Late, counts, mark all present, save
7. ✅ Students list (search, course filter) → Student profile (progress, attendance rate, recent assessments, parent)
8. ✅ New assessment (student, type, surah/ayah, criterion ratings 1–5, grade, notes, share with parent)
9. ✅ Hifz log: entry form, quick class list, history, progress update
10. ✅ Chats list + conversation (mock; Socket.IO when the API exists)
11. ✅ More: profile, library, notifications, settings, help, sign out
12. ✅ Sign in and sign up (Clerk), API client and `Api…Repository` for every area the API has
13. ✅ Onboarding: signing in opens the Markaz the platform admin created (the create form was removed, Dec 2026)
14. ✅ Owner dashboard, and the redesign of Home
15. ✅ Owner: courses (list, create, edit, archive)
16. ✅ Owner: tutors and invitations (tutors, students, parents)
17. Owner: classes, weekly schedule and enrolments

## Open decisions (don't assume; ask Adan)

- AWS region, by measured latency: `af-south-1`, `eu-central-1` or `eu-west-1`
- Legal review of storing children's data under the Kenya Data Protection Act (DPA)
- Payment provider for Markaz subscriptions (Paystack / Flutterwave / Stripe; M-Pesa matters)
- One tutor per class (current) or allow two
- Live class: external meeting link (current) or built-in video (LiveKit/Agora)
- An optional announcement-only channel for the parents of a class ("Parents of Group A"); parents stay out of the class chat itself
- Launch languages: English, Arabic, Somali, Swahili

## Speed rules

- Plan briefly (max 5 bullets), then build. Don't explore files you don't need.
- While working, run only the tests for the files you changed. Run the full `flutter test` once, at the end.
- Update goldens only for screens whose UI changed. At the end of every step that changes UI, generate the Linux goldens too (see Tests), so CI stays green.
- Don't run scratch experiments or layout probes unless something is actually broken.
- One commit per step. Merge to `main` and push; never wait for CI.
- If a command runs longer than 5 minutes, stop it and tell Adan why.
- Keep the final summary short (max 10 lines): what changed, what to check, any decision needed.

## Working agreements

- Run `flutter analyze` and fix every issue before saying a task is done.
- Small, reviewable steps; one feature per commit.
- Explain new Flutter concepts briefly when introducing them (Adan is new to Flutter, strong in React/Node/SQL).
- Don't add packages without saying why.
- After pushing, don't wait for CI: report the push and move on. Check the run only when asked.
