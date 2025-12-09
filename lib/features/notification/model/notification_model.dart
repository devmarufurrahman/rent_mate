class NotificationModel {
  final String id;
  final String title;
  final String content;
  final String type; // 'meditation', 'reminder', 'achievement'
  final DateTime timestamp;
  final bool isRead;
  final String? meditationId;
  final int? duration; // in minutes

  NotificationModel({
    required this.id,
    required this.title,
    required this.content,
    required this.type,
    required this.timestamp,
    this.isRead = false,
    this.meditationId,
    this.duration,
  });

  NotificationModel copyWith({
    String? id,
    String? title,
    String? content,
    String? type,
    DateTime? timestamp,
    bool? isRead,
    String? meditationId,
    int? duration,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      type: type ?? this.type,
      timestamp: timestamp ?? this.timestamp,
      isRead: isRead ?? this.isRead,
      meditationId: meditationId ?? this.meditationId,
      duration: duration ?? this.duration,
    );
  }
}
