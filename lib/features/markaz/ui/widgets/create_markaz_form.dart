import 'package:al_riwaq/core/data/failure.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/core/widgets/busy_button.dart';
import 'package:al_riwaq/core/widgets/error_note.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/labeled_field.dart';
import 'package:al_riwaq/core/widgets/page_frame.dart';
import 'package:al_riwaq/core/widgets/picker_field.dart';
import 'package:al_riwaq/core/widgets/search_sheet.dart';
import 'package:al_riwaq/features/markaz/domain/countries.dart';
import 'package:al_riwaq/features/markaz/providers/start_notifier.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Name, country and time zone of a new Markaz. The currency follows the
/// country.
class CreateMarkazForm extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<CreateMarkazForm> createState() => _CreateMarkazFormState();
}

class _CreateMarkazFormState extends ConsumerState<CreateMarkazForm> {
  final _name = TextEditingController();

  /// Null: a country that isn't in the list.
  Country? _country = countries.first;
  String _timezone = countries.first.timezone;
  bool _busy = false;
  Failure? _failure;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _busy = true;
      _failure = null;
    });
    final failure = await ref
        .read(startProvider.notifier)
        .create(name: _name.text, country: _country, timezone: _timezone);
    // When it worked, the app restarts: stay busy until then.
    if (!mounted || failure == null) return;
    setState(() {
      _busy = false;
      _failure = failure;
    });
  }

  Future<void> _pickCountry() async {
    final l10n = context.l10n;
    final code = await showSearchSheet<String, String>(
      context,
      title: l10n.startCountry,
      hint: l10n.startCountrySearch,
      noMatches: l10n.startNoMatches,
      search: (query) => [
        for (final c in countries)
          if (_matches(l10n.countryName(c.code), query)) c.code,
        if (query.trim().isEmpty) '',
      ],
      tile: (code, pick) => ListTile(
        key: Key('country-${code.isEmpty ? 'other' : code}'),
        contentPadding: EdgeInsets.zero,
        title: Text(l10n.countryName(code)),
        onTap: () => pick(code),
      ),
    );
    if (code == null || !mounted) return;
    setState(() {
      _country = countries.where((c) => c.code == code).firstOrNull;
      _timezone = _country?.timezone ?? _timezone;
    });
  }

  Future<void> _pickTimezone() async {
    final l10n = context.l10n;
    final zones = timezoneNames();
    final zone = await showSearchSheet<String, String>(
      context,
      title: l10n.startTimezone,
      hint: l10n.startTimezoneSearch,
      noMatches: l10n.startNoMatches,
      search: (query) => [
        for (final z in zones)
          if (_matches(_zoneLabel(z), query)) z,
      ],
      tile: (zone, pick) => ListTile(
        key: Key('zone-$zone'),
        contentPadding: EdgeInsets.zero,
        title: Text(_zoneLabel(zone)),
        onTap: () => pick(zone),
      ),
    );
    if (zone != null && mounted) setState(() => _timezone = zone);
  }

  static bool _matches(String text, String query) =>
      text.toLowerCase().contains(query.trim().toLowerCase());

  /// Africa/Addis_Ababa → Africa/Addis Ababa
  static String _zoneLabel(String zone) => zone.replaceAll('_', ' ');

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        PageHero(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PageTitle(l10n.startTitle),
              const SizedBox(height: 6),
              Text(
                l10n.startInvited,
                style: const TextStyle(
                  color: AppColors.goldLight,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LabeledField(
                label: l10n.startName,
                child: TextField(
                  key: const Key('markaz-name'),
                  controller: _name,
                  enabled: !_busy,
                  maxLength: 100,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    counterText: '',
                    prefixIcon: Icon(Icons.mosque_outlined),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              LabeledField(
                label: l10n.startCountry,
                child: PickerField(
                  key: const Key('markaz-country'),
                  icon: Icons.public,
                  value: l10n.countryName(_country?.code ?? ''),
                  placeholder: '',
                  onTap: _busy ? null : _pickCountry,
                ),
              ),
              LabeledField(
                label: l10n.startTimezone,
                child: PickerField(
                  key: const Key('markaz-timezone'),
                  icon: Icons.schedule,
                  value: _zoneLabel(_timezone),
                  placeholder: '',
                  onTap: _busy ? null : _pickTimezone,
                ),
              ),
              if (_failure case final failure?)
                ErrorNote(failureMessage(l10n, failure)),
              BusyButton(
                key: const Key('markaz-create'),
                label: l10n.startCreate,
                busy: _busy,
                onPressed: _name.text.trim().isEmpty ? null : _create,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
