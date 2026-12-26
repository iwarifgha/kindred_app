import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:material_ui/material_ui.dart';

class KindredPill extends StatelessWidget {
  const KindredPill({
    required this.label,
    this.active = false,
    this.onPressed,
    super.key,
  });

  final String label;
  final bool active;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ActionChip(
        label: Text(label),
        onPressed: onPressed,
        backgroundColor: active ? forest : Colors.white,
        side: BorderSide(color: active ? forest : line),
        labelStyle: TextStyle(
          color: active ? Colors.white : ink,
          fontWeight: FontWeight.w600,
        ),
        shape: const StadiumBorder(),
      ),
    );
}
