import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:material_ui/material_ui.dart';

class KindredSection extends StatelessWidget {
  const KindredSection({required this.title, this.action, super.key});

  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontFamily: 'Plus Jakarta Sans',
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: ink,
            ),
          ),
        ),
        if (action != null) action!,
      ],
    ),
  );
}
