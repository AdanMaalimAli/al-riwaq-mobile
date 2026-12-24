import 'package:al_riwaq/core/quran/quran.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/picker_field.dart';
import 'package:al_riwaq/core/widgets/search_sheet.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Surah, then the ayah range within it.
class PassageField extends StatelessWidget {
  const new({
    required this.surah,
    required this.ayahFrom,
    required this.ayahTo,
    required this.enabled,
    required this.onSurah,
    required this.onAyahFrom,
    required this.onAyahTo,
    required this.keyPrefix,
    this.required = false,
    super.key,
  });

  final int? surah;
  final int? ayahFrom;
  final int? ayahTo;
  final bool enabled;
  final ValueChanged<int?> onSurah;
  final ValueChanged<int?> onAyahFrom;
  final ValueChanged<int?> onAyahTo;

  /// Test keys: `$keyPrefix-surah`, `-ayah-from`, `-ayah-to`.
  final String keyPrefix;

  /// A surah must be chosen, so the sheet has no "No surah".
  final bool required;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final surah = this.surah;
    final errors = checkAyahRange(surah, ayahFrom, ayahTo);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PickerField(
          key: Key('$keyPrefix-surah'),
          value: surah == null ? null : _bothNames(surah),
          placeholder: l10n.assessmentChooseSurah,
          onTap: enabled ? () => _pickSurah(context) : null,
        ),
        if (surah != null) ...[
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _ayahField(
                  l10n,
                  key: Key('$keyPrefix-ayah-from'),
                  label: l10n.assessmentAyahFrom,
                  value: ayahFrom,
                  error: errors.from,
                  surah: surah,
                  onChanged: onAyahFrom,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ayahField(
                  l10n,
                  key: Key('$keyPrefix-ayah-to'),
                  label: l10n.assessmentAyahTo,
                  value: ayahTo,
                  error: errors.to,
                  surah: surah,
                  onChanged: onAyahTo,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _ayahField(
    AppLocalizations l10n, {
    required Key key,
    required String label,
    required int? value,
    required AyahError? error,
    required int surah,
    required ValueChanged<int?> onChanged,
  }) => MergeSemantics(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Above the field, not InputDecoration.labelText: that one is cut
        // off instead of wrapping.
        Text(
          label,
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
        ),
        const SizedBox(height: 6),
        TextFormField(
          key: key,
          initialValue: value?.toString(),
          enabled: enabled,
          keyboardType: TextInputType.number,
          inputFormatters: [
            _WesternDigits(),
            LengthLimitingTextInputFormatter(3),
          ],
          onChanged: (text) => onChanged(int.tryParse(text)),
          decoration: InputDecoration(
            errorMaxLines: 4,
            errorText: switch (error) {
              AyahError.outOfRange => l10n.assessmentAyahRange(
                ayahCount(surah),
              ),
              AyahError.needsFrom => l10n.assessmentAyahNeedsFrom,
              AyahError.beforeFrom => l10n.assessmentAyahOrder,
              null => null,
            },
          ),
        ),
      ],
    ),
  );

  static String _bothNames(int surah) =>
      '$surah. ${surahName(surah, 'en')} · '
      '${bidiText(surahName(surah, 'ar'))}';

  Future<void> _pickSurah(BuildContext context) async {
    final l10n = context.l10n;
    // 0 stands for "no surah": null means the sheet was dismissed.
    final picked = await showSearchSheet<int, int>(
      context,
      title: l10n.assessmentChooseSurah,
      hint: l10n.assessmentSearchSurah,
      noMatches: l10n.assessmentNoSurahMatches,
      search: searchSurahs,
      leading: surah == null || required
          ? null
          : (pick) => ListTile(
              key: const Key('surah-none'),
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.assessmentNoSurah),
              onTap: () => pick(0),
            ),
      tile: (surah, pick) => ListTile(
        key: Key('surah-$surah'),
        contentPadding: EdgeInsets.zero,
        leading: SizedBox(
          width: 32,
          child: Text(
            '$surah',
            style: const TextStyle(
              color: AppColors.goldDark,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        title: Row(
          children: [
            Expanded(child: Text(surahName(surah, 'en'))),
            const SizedBox(width: 12),
            Text(bidiText(surahName(surah, 'ar'))),
          ],
        ),
        onTap: () => pick(surah),
      ),
    );
    if (picked != null) onSurah(picked == 0 ? null : picked);
  }
}

/// Keeps digits only; Arabic keyboards' ٠–٩ and ۰–۹ become 0–9.
class _WesternDigits extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = String.fromCharCodes([
      for (final c in newValue.text.runes)
        if (c >= 0x30 && c <= 0x39)
          c
        else if (c >= 0x660 && c <= 0x669)
          c - 0x660 + 0x30
        else if (c >= 0x6F0 && c <= 0x6F9)
          c - 0x6F0 + 0x30,
    ]);
    return text == newValue.text
        ? newValue
        : text.length == newValue.text.length
        ? newValue.copyWith(text: text)
        : TextEditingValue(
            text: text,
            selection: TextSelection.collapsed(offset: text.length),
          );
  }
}
