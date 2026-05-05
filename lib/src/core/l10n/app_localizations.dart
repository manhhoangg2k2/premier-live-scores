import 'package:flutter/widgets.dart';

class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static const supportedLocales = [Locale('en'), Locale('vi')];

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static AppLocalizations of(BuildContext context) {
    final appLocalizations =
        Localizations.of<AppLocalizations>(context, AppLocalizations);
    assert(appLocalizations != null, 'AppLocalizations not found in context');
    return appLocalizations!;
  }

  static const _localizedValues = {
    'en': {
      'liveScores': 'Live Scores',
      'settings': 'Settings',
      'retry': 'Retry',
      'empty': 'No matches available.',
      'lastUpdated': 'Last updated',
      'refresh': 'Refresh',
      'refreshInterval': 'Refresh interval (seconds)',
      'timezone': 'Timezone',
      'save': 'Save',
      'saved': 'Preferences saved',
      'matchDetail': 'Match Detail',
      'failedLoad': 'Failed to load data.',
    },
    'vi': {
      'liveScores': 'Ty so truc tiep',
      'settings': 'Cai dat',
      'retry': 'Thu lai',
      'empty': 'Khong co tran dau.',
      'lastUpdated': 'Cap nhat lan cuoi',
      'refresh': 'Lam moi',
      'refreshInterval': 'Chu ky lam moi (giay)',
      'timezone': 'Mui gio',
      'save': 'Luu',
      'saved': 'Da luu tuy chon',
      'matchDetail': 'Chi tiet tran dau',
      'failedLoad': 'Tai du lieu that bai.',
    },
  };

  String tr(String key) => _localizedValues[locale.languageCode]![key] ?? key;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      AppLocalizations.supportedLocales.contains(Locale(locale.languageCode));

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
