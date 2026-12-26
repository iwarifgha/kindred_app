import 'package:flutter_test/flutter_test.dart';
import 'package:cause_explorer/repositories/notification_repository.dart';
import 'package:cause_explorer/view_model/notifications_vm.dart';

void main() {
  test('marks one notification or all notifications as read', () async {
    final viewModel = NotificationsViewModel(
      repository: NotificationRepository(),
    );
    addTearDown(viewModel.dispose);

    await viewModel.load();
    viewModel.markRead('milestone');

    expect(viewModel.notifications.first.isUnread, isFalse);
    expect(viewModel.notifications[1].isUnread, isTrue);

    viewModel.markAllRead();
    expect(viewModel.notifications.every((item) => !item.isUnread), isTrue);
  });
}
