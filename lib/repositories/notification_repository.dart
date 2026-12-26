import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/model/notification_item.dart';

class NotificationRepository {
  Future<ApiResult<List<NotificationItem>>> fetchNotifications() async =>
      const Success<List<NotificationItem>>([
        NotificationItem(
          id: 'milestone',
          type: 'milestone',
          title: 'Milestone reached',
          body: 'Clean Water for Turkana',
          detail:
              'Your support helped the cause reach 50% of its fundraising target thanks to 312 supporters.',
          date: '2 hours ago',
        ),
        NotificationItem(
          id: 'update',
          type: 'update',
          title: 'Cause update',
          body: 'Reforest Amazonia',
          detail:
              'The local team shared a new field update: 12,000 saplings planted this month.',
          date: 'Yesterday',
        ),
        NotificationItem(
          id: 'confirmed',
          type: 'confirmed',
          title: 'Contribution confirmed',
          body: 'Payment update',
          detail: 'Your contribution was successful.',
          date: 'Dec 18, 2026',
          isUnread: false,
        ),
        NotificationItem(
          id: 'goal',
          type: 'goal',
          title: 'Goal reached',
          body: 'Community update',
          detail: 'A cause you support reached its goal.',
          date: 'Dec 10, 2026',
          isUnread: false,
        ),
      ]);
}
