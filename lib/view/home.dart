import 'package:cause_explorer/locator.dart';
import 'package:cause_explorer/model/kindred_cause.dart';
import 'package:cause_explorer/core/function/navigation.dart';
import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:cause_explorer/view/widgets/kindred_widgets.dart';
import 'package:cause_explorer/view_model/kindred_causes_vm.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => locator<KindredCausesViewModel>(),
    child: const _HomeView(),
  );
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) => Consumer<KindredCausesViewModel>(
    builder: (context, viewModel, _) {
      final selectedCategory = viewModel.selectedCategory;
      final filtered = viewModel.causes
          .where(
            (cause) =>
                selectedCategory == 'All' || cause.category == selectedCategory,
          )
          .toList();
      final featured = filtered.where((cause) => cause.isFeatured).toList();
      final recent = filtered.where((cause) => !cause.isFeatured).toList();

      return KindredPage(
        title: 'Good morning, Maya',
        trailing: IconButton(
          tooltip: 'Notifications',
          onPressed: () => context.pushNamed('notifications'),
          icon: const Icon(Icons.notifications_none),
        ),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Text(
                    //   'Good morning, Maya',
                    //   style: Theme.of(context).textTheme.headlineLarge,
                    // ),
                    const SizedBox(height: 4),
                    Text(
                      'Small acts of support create lasting change.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 18),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 42,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: viewModel.getCategories().map((category) {
                    final label = category == 'All' ? 'All Causes' : category;
                    return KindredPill(
                      label: label,
                      active: selectedCategory == category,
                      onPressed: () =>
                          viewModel.updateSelectedCategory(category),
                    );
                  }).toList(),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 12),
                child: KindredSection(
                  title: 'Featured causes',
                  action: TextButton(
                    onPressed: () => context.pushNamed('explore'),
                    child: const Text('See all'),
                  ),
                ),
              ),
            ),
            if (featured.isEmpty)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text('No featured causes in this category yet.'),
                ),
              )
            else
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 390,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: featured.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 16),
                    itemBuilder: (context, index) {
                      final cause = featured[index];
                      return SizedBox(
                        width: 288,
                        child: KindredCauseCard(
                          cause: cause,
                          onTap: () => openCause(context, cause),
                          onFavorite: () => viewModel.toggleFavorite(cause),
                        ),
                      );
                    },
                  ),
                ),
              ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                child: KindredSection(
                  title: 'Recently added',
                  action: Text(
                    '${recent.length} active causes',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ),
            ),
            if (recent.isEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.volunteer_activism_outlined,
                        size: 44,
                        color: muted,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        selectedCategory == 'All'
                            ? 'No new causes right now'
                            : 'No causes in this category yet',
                        style: Theme.of(context).textTheme.titleLarge,
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        'Try another category or browse all verified initiatives.',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList.separated(
                  itemCount: recent.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final KindredCause cause = recent[index];
                    return KindredCauseCard(
                      cause: cause,
                      onTap: () => openCause(context, cause),
                      onFavorite: () => viewModel.toggleFavorite(cause),
                    );
                  },
                ),
              ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      );
    },
  );
}
