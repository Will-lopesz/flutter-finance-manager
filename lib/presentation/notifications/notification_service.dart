import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../../domain/notification_scheduler.dart';

/// Casca fina sobre o flutter_local_notifications: pede permissão (iOS),
/// agenda/cancela. Toda a lógica de QUANDO/O QUE notificar é pura
/// (buildCycleReminder) e testada sem este plugin.
class NotificationService {
  final _plugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<bool> _ensureInitialized() async {
    if (_initialized) return true;
    tz_data.initializeTimeZones();
    try {
      final name = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(name.identifier));
    } catch (_) {
      // mantém tz.local default; pior caso o horário desloca, não quebra
    }
    final ok = await _plugin.initialize(
      settings: const InitializationSettings(
        iOS: DarwinInitializationSettings(
          requestAlertPermission: true,
          requestBadgePermission: true,
          requestSoundPermission: true,
        ),
      ),
    );
    _initialized = ok ?? false;
    return _initialized;
  }

  /// Substitui TODOS os lembretes agendados pelos [reminders] atuais.
  /// Chamado a cada mudança de dados relevante (reagendamento automático).
  Future<void> sync(List<CycleReminder> reminders) async {
    if (!await _ensureInitialized()) return;
    await _plugin.cancelAll();
    for (final reminder in reminders) {
      await _plugin.zonedSchedule(
        // id estável por ciclo (ano*100+mês cabe em int32)
        id: reminder.cycle.year * 100 + reminder.cycle.month,
        title: reminder.title,
        body: reminder.body,
        scheduledDate: tz.TZDateTime.from(reminder.fireAt, tz.local),
        notificationDetails: const NotificationDetails(
          iOS: DarwinNotificationDetails(
              presentAlert: true, presentSound: true),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
    }
  }
}
