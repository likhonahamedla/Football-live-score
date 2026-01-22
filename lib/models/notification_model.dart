class NotificationModel {
  String id;
  String title;
  String body;
  String? payload;
  Map<String, dynamic>? data;

  NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    this.payload,
    this.data,
  });
}
