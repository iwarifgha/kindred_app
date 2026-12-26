import 'package:cause_explorer/locator.dart';
import 'package:cause_explorer/core/function/navigation.dart';
import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:cause_explorer/view/widgets/kindred_widgets.dart';
import 'package:cause_explorer/view_model/kindred_causes_vm.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => locator<KindredCausesViewModel>(),
    child: const _ExploreView(),
  );
}

class _ExploreView extends StatefulWidget {
  const _ExploreView();

  @override
  State<_ExploreView> createState() => _ExploreViewState();
}

class _ExploreViewState extends State<_ExploreView> {
  final search = TextEditingController();

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  void _clear(KindredCausesViewModel viewModel) {
    search.clear();
    viewModel.clearFilters();
  }

  @override
  Widget build(BuildContext context) => Consumer<KindredCausesViewModel>(
    builder: (context, viewModel, _) {
      final filtered = viewModel.getFilteredCauses();
      return KindredPage(
        title: 'Explore causes',
        trailing: TextButton(
          onPressed: () => _clear(viewModel),
          child: const Text('Clear filters'),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Column(
                children: [
                  TextField(
                    controller: search,
                    onChanged: viewModel.updateSearchQuery,
                    decoration: InputDecoration(
                      hintText: 'Search water, solar, clinics...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: search.text.isEmpty
                          ? null
                          : IconButton(
                              tooltip: 'Clear search',
                              onPressed: () {
                                search.clear();
                                viewModel.updateSearchQuery('');
                                setState(() {});
                              },
                              icon: const Icon(Icons.close),
                            ),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(999),
                        borderSide: const BorderSide(color: line),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(999),
                        borderSide: const BorderSide(color: line),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Favorites only'),
                    value: viewModel.showOnlyFavorites,
                    activeTrackColor: forest,
                    onChanged: (value) {
                      if (value != viewModel.showOnlyFavorites) {
                        viewModel.toggleFavoritesOnly();
                      }
                    },
                  ),
                  SizedBox(
                    height: 42,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: viewModel.getCategories().map((category) {
                        final selected =
                            viewModel.selectedCategory == category;
                        return KindredPill(
                          label: category,
                          active: selected,
                          onPressed: () => viewModel.updateSelectedCategory(
                            selected ? 'All' : category,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Showing ${filtered.length} causes',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: viewModel.error != null
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          viewModel.error!,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  : filtered.isEmpty
                  ? KindredEmptyState(
                      title: 'No matching causes',
                      message:
                          'Try adjusting your search keywords or clearing active category filters.',
                      actionLabel: 'Reset filters',
                      onAction: () => _clear(viewModel),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                      itemCount: filtered.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        final cause = filtered[index];
                        return KindredCauseCard(
                          cause: cause,
                          onTap: () => openCause(context, cause),
                          onFavorite: () => viewModel.toggleFavorite(cause),
                        );
                      },
                    ),
            ),
          ],
        ),
      );
    },
  );
}
