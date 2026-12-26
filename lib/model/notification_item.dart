class NotificationItem {
  const NotificationItem({
    required this.type,
    required this.title,
    required this.body,
    required this.detail,
    required this.date,
    this.id = '',
    this.isUnread = true,
  });

  final String id;
  final String type;
  final String title;
  final String body;
  final String detail;
  final String date;
  final bool isUnread;

  NotificationItem copyWith({bool? isUnread}) => NotificationItem(
    id: id,
    type: type,
    title: title,
    body: body,
    detail: detail,
    date: date,
    isUnread: isUnread ?? this.isUnread,
  );
}
