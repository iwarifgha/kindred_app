import 'package:cause_explorer/locator.dart';
import 'package:cause_explorer/model/notification_item.dart';
import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:cause_explorer/view_model/notifications_vm.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => locator<NotificationsViewModel>()..load(),
    child: const _NotificationsView(),
  );
}

class _NotificationsView extends StatelessWidget {
  const _NotificationsView();

  @override
  Widget build(BuildContext context) => Consumer<NotificationsViewModel>(
    builder: (context, viewModel, _) => Scaffold(
      backgroundColor: canvas,
      appBar: AppBar(
        backgroundColor: canvas,
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: viewModel.markAllRead,
            child: const Text('Mark all read'),
          ),
        ],
      ),
      body: viewModel.isLoading
          ? const Center(child: CircularProgressIndicator())
          : viewModel.error != null
          ? Center(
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
            )
          : ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: viewModel.notifications.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final notification = viewModel.notifications[index];
                return _NotificationCard(
                  notification: notification,
                  onTap: () => viewModel.markRead(notification.id),
                );
              },
            ),
    ),
  );
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.notification,
    required this.onTap,
  });

  final NotificationItem notification;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final icon = switch (notification.type) {
      'milestone' => Icons.trending_up,
      'update' => Icons.campaign,
      'confirmed' => Icons.check_circle,
      _ => Icons.celebration,
    };
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
      side: BorderSide(
        color: notification.isUnread
            ? forest.withValues(alpha: 0.35)
            : line.withValues(alpha: 0.5),
      ),
    );

    return Material(
      color: notification.isUnread ? Colors.white : surfaceLow,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: const Color(0xFFC0FFD8),
                child: Icon(icon, color: forest),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            notification.title,
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(color: forest),
                          ),
                        ),
                        if (notification.isUnread)
                          const CircleAvatar(
                            radius: 4,
                            backgroundColor: terracotta,
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notification.body,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      notification.detail,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      notification.date,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
