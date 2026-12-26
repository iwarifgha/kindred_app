import 'package:cause_explorer/locator.dart';
import 'package:cause_explorer/model/contribution.dart';
import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:cause_explorer/view/widgets/kindred_widgets.dart';
import 'package:cause_explorer/view_model/contribution_history_vm.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => locator<ContributionHistoryViewModel>()..load(),
    child: const _HistoryView(),
  );
}

class _HistoryView extends StatelessWidget {
  const _HistoryView();

  @override
  Widget build(BuildContext context) => Consumer<ContributionHistoryViewModel>(
    builder: (context, viewModel, _) => KindredPage(
      title: 'Contribution history',
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        children: [
          Text(
            'Track your support and transaction receipts',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _SummaryCard(
                  title: 'Total contributed',
                  value: formatUsd(viewModel.totalContributed),
                  primary: true,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _SummaryCard(
                  title: 'Causes supported',
                  value: '${viewModel.causesSupported}',
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['All', 'Successful', 'Pending', 'Failed']
                  .map(
                    (filter) => KindredPill(
                      label: filter,
                      active: viewModel.filter == filter,
                      onPressed: () => viewModel.updateFilter(filter),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 12),
          if (viewModel.isLoading)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (viewModel.error != null)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(viewModel.error!, textAlign: TextAlign.center),
                  TextButton(
                    onPressed: viewModel.load,
                    child: const Text('Try again'),
                  ),
                ],
              ),
            )
          else if (viewModel.filteredContributions.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: Text('No contributions in this filter.')),
            )
          else
            ...viewModel.filteredContributions.map(
              (contribution) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _ContributionCard(contribution: contribution),
              ),
            ),
        ],
      ),
    ),
  );
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.title,
    required this.value,
    this.primary = false,
  });

  final String title;
  final String value;
  final bool primary;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: primary ? forest : Colors.white,
      borderRadius: BorderRadius.circular(20),
      border: primary ? null : Border.all(color: line.withValues(alpha: 0.6)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: primary ? const Color(0xFFC0FFD8) : muted,
          ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: primary ? Colors.white : ink,
          ),
        ),
      ],
    ),
  );
}

class _ContributionCard extends StatelessWidget {
  const _ContributionCard({required this.contribution});

  final Contribution contribution;

  @override
  Widget build(BuildContext context) {
    final statusColor = switch (contribution.status) {
      'Pending' => const Color(0xFF8C5000),
      'Failed' => const Color(0xFFB22A2C),
      _ => forest,
    };
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: line.withValues(alpha: 0.6)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              KindredPhoto(
                contribution.causeImage,
                width: 56,
                height: 56,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      contribution.causeTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      contribution.date,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Text(
                formatUsd(contribution.amount, decimals: true),
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
          const Divider(height: 24),
          Row(
            children: [
              Expanded(
                child: Text(
                  'REF: ${contribution.reference}',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(fontFamily: 'monospace'),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  contribution.status,
                  style: Theme.of(
                    context,
                  ).textTheme.labelSmall?.copyWith(color: statusColor),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
