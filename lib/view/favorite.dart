import 'package:cause_explorer/locator.dart';
import 'package:cause_explorer/core/function/navigation.dart';
import 'package:cause_explorer/view/widgets/kindred_widgets.dart';
import 'package:cause_explorer/view_model/kindred_causes_vm.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => locator<KindredCausesViewModel>(),
    child: const _FavoritesView(),
  );
}

class _FavoritesView extends StatelessWidget {
  const _FavoritesView();

  @override
  Widget build(BuildContext context) => Consumer<KindredCausesViewModel>(
    builder: (context, viewModel, _) {
      final saved = viewModel.savedCauses;
      return KindredPage(
        title: 'Saved causes',
        trailing: Text('${saved.length} saved'),
        child: saved.isEmpty
            ? KindredEmptyState(
                title: 'No saved causes yet',
                message:
                    'Tap the heart icon on any initiative to keep track of causes you care about.',
                actionLabel: 'Explore causes',
                onAction: () => context.pushNamed('explore'),
              )
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                itemCount: saved.length,
                separatorBuilder: (_, _) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final cause = saved[index];
                  return KindredCauseCard(
                    cause: cause,
                    onTap: () => openCause(context, cause),
                    onFavorite: () => viewModel.toggleFavorite(cause),
                  );
                },
              ),
      );
    },
  );
}
