import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:premier_live_scores/src/core/l10n/app_localizations.dart';
import 'package:premier_live_scores/src/core/providers/core_providers.dart';
import 'package:premier_live_scores/src/features/live_scores/domain/entities/football_match.dart';
import 'package:premier_live_scores/src/features/live_scores/domain/entities/match_status.dart';
import 'package:premier_live_scores/src/features/live_scores/presentation/live_scores_controller.dart';
import 'package:premier_live_scores/src/features/live_scores/presentation/live_scores_state.dart';

class LiveScoresScreen extends ConsumerWidget {
  const LiveScoresScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(liveScoresControllerProvider);
    final controller = ref.read(liveScoresControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.tr('liveScores')),
        actions: [
          IconButton(
            tooltip: l10n.tr('settings'),
            onPressed: () => context.push('/settings'),
            icon: const Icon(Icons.settings),
          ),
          IconButton(
            tooltip: l10n.tr('refresh'),
            onPressed: controller.refresh,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: RefreshIndicator(
          onRefresh: controller.refresh,
          child: _buildBody(context, l10n, state, controller)),
    );
  }

  Widget _buildBody(
    BuildContext context,
    AppLocalizations l10n,
    LiveScoresState state,
    LiveScoresController controller,
  ) {
    if (state.isLoading && state.matches.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.errorMessage != null && state.matches.isEmpty) {
      return _ErrorView(
          message: state.errorMessage!, onRetry: controller.refresh);
    }
    if (state.matches.isEmpty) {
      return _EmptyView(message: l10n.tr('empty'));
    }
    return ListView(
      children: [
        if (state.lastUpdated != null)
          ListTile(
            title: Text(
              '${l10n.tr('lastUpdated')}: ${DateFormat.Hms().format(state.lastUpdated!.toLocal())}',
            ),
            subtitle: state.errorMessage == null
                ? null
                : Text(
                    state.errorMessage!,
                    style: const TextStyle(color: Colors.orange),
                  ),
          ),
        ...state.matches.map(
          (match) => _MatchTile(
            match: match,
            onTap: () => context.push('/match/${match.id}'),
          ),
        ),
      ],
    );
  }
}

class _EmptyView extends StatelessWidget {
  const _EmptyView({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * 0.25),
        Center(child: Text(message)),
      ],
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListView(
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * 0.25),
        Center(child: Text(message)),
        const SizedBox(height: 16),
        Center(
          child:
              ElevatedButton(onPressed: onRetry, child: Text(l10n.tr('retry'))),
        ),
      ],
    );
  }
}

class _MatchTile extends StatelessWidget {
  const _MatchTile({required this.match, required this.onTap});

  final FootballMatch match;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    String statusText;
    switch (match.status) {
      case MatchStatus.live:
        statusText = 'LIVE ${match.minute ?? ''}';
        break;
      case MatchStatus.finished:
        statusText = 'FT';
        break;
      case MatchStatus.scheduled:
        statusText = DateFormat.Hm().format(match.kickoffUtc.toLocal());
        break;
    }
    return Semantics(
      button: true,
      label: '${match.homeTeam} vs ${match.awayTeam}',
      child: ListTile(
        onTap: onTap,
        title: Text('${match.homeTeam} vs ${match.awayTeam}'),
        subtitle: Text(statusText),
        trailing: Text('${match.homeScore ?? '-'} : ${match.awayScore ?? '-'}'),
      ),
    );
  }
}
