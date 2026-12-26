import 'package:cause_explorer/locator.dart';
import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:cause_explorer/view/widgets/kindred_widgets.dart';
import 'package:cause_explorer/view_model/profile_vm.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => locator<ProfileViewModel>()..load(),
    child: const _ProfileView(),
  );
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  @override
  Widget build(BuildContext context) => Consumer<ProfileViewModel>(
    builder: (context, viewModel, _) {
      final profile = viewModel.profile;
      if (viewModel.isLoading) {
        return const Center(child: CircularProgressIndicator());
      }
      if (viewModel.error != null) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(viewModel.error!, textAlign: TextAlign.center),
                TextButton(
                  onPressed: viewModel.load,
                  child: const Text('Try again'),
                ),
              ],
            ),
          ),
        );
      }
      if (profile == null) {
        return const Center(child: CircularProgressIndicator());
      }

      return KindredPage(
        title: 'Profile',
        trailing: OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(shape: const StadiumBorder()),
          child: const Text('Edit profile'),
        ),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: _profileCardDecoration(),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: const Color(0xFFDCECE1),
                    child: Text(
                      profile.initials,
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(color: forest),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profile.name,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        Text(
                          profile.email,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _ProfileStat(
                    value: formatUsd(profile.totalContributed),
                    label: 'Contributed',
                    highlighted: true,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ProfileStat(
                    value: '${profile.causesSupported}',
                    label: 'Supported',
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ProfileStat(
                    value: '${profile.favorites}',
                    label: 'Favorites',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const KindredSection(title: 'Activity & Preferences'),
            _SettingsGroup(
              children: [
                _SettingsTile(
                  icon: Icons.receipt_long,
                  title: 'Contribution history',
                  onTap: () => context.pushNamed('history'),
                ),
                _SettingsTile(
                  icon: Icons.notifications_active_outlined,
                  title: 'Notification preferences',
                  onTap: () => context.pushNamed('notifications'),
                ),
                _SettingsTile(
                  icon: Icons.lock_outline,
                  title: 'Privacy settings',
                  onTap: () => context.pushNamed('notifications'),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const KindredSection(title: 'Support'),
            _SettingsGroup(
              children: [
                _SettingsTile(
                  icon: Icons.help_outline,
                  title: 'Help & support',
                  onTap: () => context.pushNamed('notifications'),
                ),
                _SettingsTile(
                  icon: Icons.info_outline,
                  title: 'About Kindred',
                  trailing: Text(profile.appVersion),
                ),
              ],
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.logout),
              label: const Text('Log out'),
              style: FilledButton.styleFrom(
                backgroundColor: errorContainer,
                foregroundColor: const Color(0xFF900D18),
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ],
        ),
      );
    },
  );
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({
    required this.value,
    required this.label,
    this.highlighted = false,
  });

  final String value;
  final String label;
  final bool highlighted;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: _profileCardDecoration(),
    child: Column(
      children: [
        Text(
          value,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(color: highlighted ? forest : ink),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text(label, style: Theme.of(context).textTheme.bodySmall, maxLines: 1),
      ],
    ),
  );
}

class _SettingsGroup extends StatelessWidget {
  const _SettingsGroup({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
      side: BorderSide(color: line.withValues(alpha: 0.6)),
    ),
    clipBehavior: Clip.antiAlias,
    child: Column(children: children),
  );
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    this.onTap,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => ListTile(
    leading: Icon(icon, color: forest),
    title: Text(title),
    trailing: trailing ?? const Icon(Icons.chevron_right),
    onTap: onTap,
  );
}

BoxDecoration _profileCardDecoration() => BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(20),
  border: Border.all(color: line.withValues(alpha: 0.6)),
);
