class NotificationModel {
  final String? title;
  final String? body;
  final Map<String, dynamic>? data;

  NotificationModel({this.title, this.body, this.data});

  factory NotificationModel.fromMessage(Map<String, dynamic> message) {
    return NotificationModel(
      title: message['title'] ?? '',
      body: message['body'] ?? '',
      data: message['data'] ?? {},
    );
  }
}
