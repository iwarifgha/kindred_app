import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          children: [
            const Spacer(),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 280),
              child: Image.asset(
                'assets/images/logo_flutter_splash_screen.png',
                width: double.infinity,
                semanticLabel: 'Kindred',
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Small acts of support create lasting change.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 17, color: muted, height: 1.5),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: FilledButton.icon(
                onPressed: () => context.goNamed('home'),
                icon: const Icon(Icons.arrow_forward),
                label: const Text(
                  'Get started',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: forest,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
