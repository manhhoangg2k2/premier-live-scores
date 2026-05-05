import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:premier_live_scores/src/core/l10n/app_localizations.dart';
import 'package:premier_live_scores/src/core/providers/core_providers.dart';

class MatchDetailScreen extends ConsumerWidget {
  const MatchDetailScreen({super.key, required this.matchId});

  final int matchId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final detail = ref.watch(matchDetailProvider(matchId));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.tr('matchDetail'))),
      body: detail.when(
        data: (match) => ListView(
          children: [
            ListTile(title: Text('${match.homeTeam} vs ${match.awayTeam}')),
            ListTile(
              title:
                  Text('${match.homeScore ?? '-'} : ${match.awayScore ?? '-'}'),
              subtitle: Text('ID: ${match.id}'),
            ),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => Center(
          child: ElevatedButton(
            onPressed: () => ref.refresh(matchDetailProvider(matchId)),
            child: Text(l10n.tr('retry')),
          ),
        ),
      ),
    );
  }
}
