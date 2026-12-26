import 'package:flutter/foundation.dart';
import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/model/notification_item.dart';
import 'package:cause_explorer/repositories/notification_repository.dart';

class NotificationsViewModel extends ChangeNotifier {
  NotificationsViewModel({required NotificationRepository repository})
    : _repository = repository;

  final NotificationRepository _repository;

  bool isLoading = false;
  List<NotificationItem> notifications = const [];
  String? error;

  void markRead(String id) {
    notifications = [
      for (final item in notifications)
        if (item.id == id) item.copyWith(isUnread: false) else item,
    ];
    notifyListeners();
  }

  void markAllRead() {
    notifications = notifications
        .map((item) => item.copyWith(isUnread: false))
        .toList(growable: false);
    notifyListeners();
  }

  Future<void> load() async {
    isLoading = true;
    error = null;
    notifyListeners();
    final result = await _repository.fetchNotifications();
    isLoading = false;
    switch (result) {
      case Success<List<NotificationItem>>(:final data):
        notifications = data;
      case Failure<List<NotificationItem>>(:final message):
        error = message;
    }
    notifyListeners();
  }
}
