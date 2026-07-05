import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:voro_ai/models/notification_model.dart';
import 'package:voro_ai/services/mock_data_service.dart';

class NotificationsNotifier extends StateNotifier<List<NotificationModel>> {
  final MockDataService _dataService;

  NotificationsNotifier(this._dataService) : super([]);

  Future<void> loadNotifications() async {
    final notifications = await _dataService.getNotifications();
    state = notifications;
  }

  void markAsRead(String id) {
    state = [
      for (final n in state)
        if (n.id == id) n.copyWith(isRead: true) else n,
    ];
  }

  void markAllAsRead() {
    state = [for (final n in state) n.copyWith(isRead: true)];
  }

  int get unreadCount => state.where((n) => !n.isRead).length;
}

final notificationsProvider =
    StateNotifierProvider<NotificationsNotifier, List<NotificationModel>>((ref) {
  final notifier = NotificationsNotifier(MockDataService());
  notifier.loadNotifications();
  return notifier;
});




