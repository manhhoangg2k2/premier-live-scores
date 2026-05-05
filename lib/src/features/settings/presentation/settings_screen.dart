import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:premier_live_scores/src/core/l10n/app_localizations.dart';
import 'package:premier_live_scores/src/core/providers/core_providers.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  late int _refreshInterval;
  late String _timezone;
  late String _localeCode;

  @override
  void initState() {
    super.initState();
    final pref = ref.read(userPreferencesProvider);
    _refreshInterval = pref.refreshIntervalSeconds;
    _timezone = pref.timezone;
    _localeCode = pref.localeCode;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.tr('settings'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.tr('refreshInterval')),
          Slider(
            min: 10,
            max: 120,
            divisions: 11,
            value: _refreshInterval.toDouble(),
            label: '$_refreshInterval',
            onChanged: (value) {
              setState(() {
                _refreshInterval = value.toInt();
              });
            },
          ),
          const SizedBox(height: 16),
          Text(l10n.tr('timezone')),
          DropdownButton<String>(
            value: _timezone,
            isExpanded: true,
            items: const ['UTC', 'Asia/Ho_Chi_Minh']
                .map(
                  (zone) => DropdownMenuItem(
                    value: zone,
                    child: Text(zone),
                  ),
                )
                .toList(growable: false),
            onChanged: (value) {
              if (value == null) {
                return;
              }
              setState(() {
                _timezone = value;
              });
            },
          ),
          const SizedBox(height: 16),
          DropdownButton<String>(
            value: _localeCode,
            isExpanded: true,
            items: const ['en', 'vi']
                .map(
                  (code) => DropdownMenuItem(
                    value: code,
                    child: Text(code),
                  ),
                )
                .toList(growable: false),
            onChanged: (value) {
              if (value == null) {
                return;
              }
              setState(() {
                _localeCode = value;
              });
            },
          ),
          const SizedBox(height: 24),
          Semantics(
            button: true,
            child: ElevatedButton(
              onPressed: () async {
                await ref.read(settingsControllerProvider.notifier).save(
                      refreshIntervalSeconds: _refreshInterval,
                      timezone: _timezone,
                      localeCode: _localeCode,
                    );
                if (!mounted) {
                  return;
                }
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.tr('saved'))),
                );
              },
              child: Text(l10n.tr('save')),
            ),
          ),
        ],
      ),
    );
  }
}
