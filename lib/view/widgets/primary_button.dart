import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:material_ui/material_ui.dart';

class KindredPrimaryButton extends StatelessWidget {
  const KindredPrimaryButton({
    required this.label,
    required this.onPressed,
    this.icon,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton.icon(
        onPressed: onPressed,
        icon: Icon(icon ?? Icons.volunteer_activism_outlined),
        label: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
        style: FilledButton.styleFrom(
          backgroundColor: forest,
          foregroundColor: Colors.white,
          shape: const StadiumBorder(),
        ),
      ),
    );
}
