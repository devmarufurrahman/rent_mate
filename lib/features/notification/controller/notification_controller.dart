import 'package:get/get.dart';
import '../model/notification_model.dart';

class NotificationController extends GetxController {
  final notifications = <NotificationModel>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadNotifications();
  }

  void loadNotifications() {
    isLoading.value = true;
    // Simulate loading notifications
    Future.delayed(Duration(milliseconds: 500), () {
      notifications.value = [
        NotificationModel(
          id: '1',
          title: 'Morning Meditation Completed',
          content:
              'Great job! You\'ve completed your 10-minute morning meditation.',
          type: 'achievement',
          timestamp: DateTime.now().subtract(Duration(hours: 2)),
          isRead: true,
          meditationId: 'med_001',
          duration: 10,
        ),
        NotificationModel(
          id: '2',
          title: 'Evening Session Ready',
          content:
              'Your personalized evening meditation session is waiting for you.',
          type: 'meditation',
          timestamp: DateTime.now().subtract(Duration(hours: 5)),
          isRead: true,
          meditationId: 'med_002',
          duration: 20,
        ),
        NotificationModel(
          id: '3',
          title: 'Weekly Streak Achievement',
          content: 'Amazing! You\'ve maintained a 7-day meditation streak.',
          type: 'achievement',
          timestamp: DateTime.now().subtract(Duration(days: 1)),
          isRead: false,
        ),
        NotificationModel(
          id: '4',
          title: 'Sleep Stories Available',
          content: 'New sleep story collection is now available for you.',
          type: 'meditation',
          timestamp: DateTime.now().subtract(Duration(days: 2)),
          isRead: false,
          meditationId: 'med_003',
          duration: 45,
        ),
        NotificationModel(
          id: '5',
          title: 'Daily Reminder',
          content:
              'Time for your daily meditation practice. Start a session now.',
          type: 'reminder',
          timestamp: DateTime.now().subtract(Duration(days: 3)),
          isRead: true,
        ),
      ];
      isLoading.value = false;
    });
  }

  void markAsRead(String notificationId) {
    final index = notifications.indexWhere((n) => n.id == notificationId);
    if (index != -1) {
      notifications[index] = notifications[index].copyWith(isRead: true);
      notifications.refresh();
    }
  }

  void deleteNotification(String notificationId) {
    notifications.removeWhere((n) => n.id == notificationId);
  }

  int get unreadCount => notifications.where((n) => !n.isRead).length;

  @override
  void onClose() {
    notifications.close();
    isLoading.close();
    super.onClose();
  }
}
