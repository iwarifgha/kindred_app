import 'package:cause_explorer/locator.dart';
import 'package:cause_explorer/model/kindred_cause.dart';
import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:cause_explorer/view/widgets/kindred_widgets.dart';
import 'package:cause_explorer/view_model/kindred_causes_vm.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class CauseDetailsScreen extends StatelessWidget {
  const CauseDetailsScreen({required this.cause, super.key});

  final KindredCause cause;

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => locator<KindredCausesViewModel>(),
    child: Consumer<KindredCausesViewModel>(
      builder: (context, viewModel, _) {
        final currentCause = viewModel.getCause(cause.title) ?? cause;
        final remaining = (parseUsd(currentCause.goal) -
                parseUsd(currentCause.raised))
            .clamp(0, parseUsd(currentCause.goal));
        final description = currentCause.fullDescription.isEmpty
            ? currentCause.description
            : currentCause.fullDescription;

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 280,
                pinned: true,
                backgroundColor: canvas,
                leading: Padding(
                  padding: const EdgeInsets.all(8),
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      tooltip: 'Back',
                      onPressed: () => context.pop(),
                      icon: const Icon(Icons.arrow_back, color: ink),
                    ),
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        tooltip: currentCause.favorite
                            ? 'Remove from saved causes'
                            : 'Save cause',
                        onPressed: () =>
                            viewModel.toggleFavorite(currentCause),
                        icon: Icon(
                          currentCause.favorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: terracotta,
                        ),
                      ),
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      KindredPhoto(
                        currentCause.image,
                        height: 280,
                        radius: BorderRadius.zero,
                      ),
                      Positioned(
                        bottom: 16,
                        left: 20,
                        child: KindredPill(
                          label: '${currentCause.category} • Verified',
                          active: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(20),
                sliver: SliverList.list(
                  children: [
                    Text(
                      currentCause.title,
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${currentCause.location} • ${currentCause.daysRemaining} days remaining',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: _cardDecoration(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text.rich(
                                  TextSpan(
                                    text:
                                        '${formatUsd(parseUsd(currentCause.raised))} ',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.headlineMedium,
                                    children: [
                                      TextSpan(
                                        text:
                                            'raised of ${formatUsd(parseUsd(currentCause.goal))}',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Text(
                                '${currentCause.progress}%',
                                style: Theme.of(context).textTheme.labelLarge
                                    ?.copyWith(color: forest),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(999),
                            child: LinearProgressIndicator(
                              value: currentCause.progress / 100,
                              minHeight: 10,
                              color: forest,
                              backgroundColor: surfaceLow,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _Metric(
                                value: '${currentCause.supportersCount}',
                                label: 'Supporters',
                              ),
                              _Metric(
                                value: '${currentCause.familiesServed}',
                                label: 'Families served',
                              ),
                              const _Metric(
                                value: '98%',
                                label: 'Direct to field',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: _cardDecoration(),
                      child: Row(
                        children: [
                          const CircleAvatar(
                            backgroundColor: surfaceLow,
                            child: Icon(
                              Icons.volunteer_activism,
                              color: forest,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  currentCause.organizerName,
                                  style: Theme.of(context).textTheme.titleMedium,
                                ),
                                Text(
                                  currentCause.organizerLead,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.verified, color: forest),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    const KindredSection(title: 'About this cause'),
                    Text(
                      description,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 24),
                    const KindredSection(title: 'Field gallery'),
                    SizedBox(
                      height: 128,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: currentCause.gallery.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 12),
                        itemBuilder: (context, index) => KindredPhoto(
                          currentCause.gallery[index],
                          width: 192,
                          height: 128,
                        ),
                      ),
                    ),
                    const SizedBox(height: 90),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(color: line.withValues(alpha: 0.6)),
              ),
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Target remaining',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                      Text(
                        formatUsd(remaining),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () => context.pushNamed(
                        'support',
                        pathParameters: {'id': currentCause.title},
                        extra: currentCause,
                      ),
                      icon: const Icon(Icons.volunteer_activism, size: 18),
                      label: const Text('Support this Cause'),
                      style: FilledButton.styleFrom(
                        backgroundColor: forest,
                        foregroundColor: Colors.white,
                        shape: const StadiumBorder(),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}

class _Metric extends StatelessWidget {
  const _Metric({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        value,
        style: Theme.of(
          context,
        ).textTheme.titleLarge?.copyWith(color: forest),
      ),
      Text(label, style: Theme.of(context).textTheme.bodySmall),
    ],
  );
}

BoxDecoration _cardDecoration() => BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(20),
  border: Border.all(color: line.withValues(alpha: 0.6)),
);
