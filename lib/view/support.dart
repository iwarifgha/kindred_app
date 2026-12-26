import 'package:cause_explorer/locator.dart';
import 'package:cause_explorer/model/kindred_cause.dart';
import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:cause_explorer/view/widgets/kindred_widgets.dart';
import 'package:cause_explorer/view_model/support_vm.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({required this.cause, super.key});

  final KindredCause cause;

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final custom = TextEditingController();

  @override
  void dispose() {
    custom.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => locator<SupportViewModel>(),
    child: Consumer<SupportViewModel>(
      builder: (context, viewModel, _) {
        if (viewModel.isSuccess) {
          return Scaffold(
            body: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircleAvatar(
                        radius: 36,
                        backgroundColor: successContainer,
                        child: Icon(
                          Icons.check_circle,
                          size: 40,
                          color: forest,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Thank you for your support',
                        style: Theme.of(context).textTheme.headlineMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.cause.title,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Reference  ${viewModel.reference}',
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          color: muted,
                        ),
                      ),
                      const SizedBox(height: 24),
                      KindredPrimaryButton(
                        label: 'Return to Cause',
                        onPressed: () => context.pop(),
                      ),
                      TextButton(
                        onPressed: () => context.goNamed('home'),
                        child: const Text('Explore causes'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('Support cause'),
            backgroundColor: canvas,
          ),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: _supportCardDecoration(),
                  child: Row(
                    children: [
                      KindredPhoto(
                        widget.cause.image,
                        width: 64,
                        height: 64,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.cause.category,
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(color: forest),
                            ),
                            Text(
                              widget.cause.title,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              widget.cause.organizerName,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const KindredSection(title: 'Choose an amount'),
                Row(
                  children: [15, 35, 75, 150]
                      .map(
                        (value) => Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            child: OutlinedButton(
                              onPressed: () {
                                viewModel.selectAmount(value);
                                custom.clear();
                              },
                              style: OutlinedButton.styleFrom(
                                backgroundColor:
                                    viewModel.amount == value &&
                                        viewModel.customAmount.isEmpty
                                    ? forest
                                    : Colors.white,
                                foregroundColor:
                                    viewModel.amount == value &&
                                        viewModel.customAmount.isEmpty
                                    ? Colors.white
                                    : ink,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                              ),
                              child: Text('\$$value'),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 18),
                TextField(
                  controller: custom,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: viewModel.updateCustomAmount,
                  decoration: InputDecoration(
                    prefixText: '\$ ',
                    labelText: 'Or enter a custom amount (USD)',
                    errorText: viewModel.error,
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: surfaceLow,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.verified_user_outlined,
                        color: forest,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Selected contribution',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            Text(
                              formatUsd(
                                viewModel.customAmount.isEmpty
                                    ? viewModel.amount
                                    : double.tryParse(viewModel.customAmount) ??
                                          0,
                                decimals: true,
                              ),
                              style: Theme.of(context).textTheme.headlineMedium
                                  ?.copyWith(color: forest),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                KindredPrimaryButton(
                  label: viewModel.isLoading ? 'Processing...' : 'Send Support',
                  onPressed: () async {
                    if (viewModel.isLoading) return;
                    final submitted = await viewModel.submit();
                    if (!submitted &&
                        context.mounted &&
                        viewModel.error != null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(viewModel.error!)),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}

BoxDecoration _supportCardDecoration() => BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(20),
  border: Border.all(color: line.withValues(alpha: 0.6)),
);
