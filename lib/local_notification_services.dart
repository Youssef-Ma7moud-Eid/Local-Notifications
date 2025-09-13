import 'dart:developer';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class LoalNotificationServices {
  static FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  static onTap(NotificationResponse notificationResponse) {}
  static Future<void> initialize() async {
    InitializationSettings settings = InitializationSettings(
      android: AndroidInitializationSettings("@mipmap/ic_launcher"),
    );
    flutterLocalNotificationsPlugin.initialize(
      settings,
      onDidReceiveNotificationResponse: onTap,
      onDidReceiveBackgroundNotificationResponse: onTap,
    );
  }

  static void showBasicNotification() async {
    NotificationDetails details = NotificationDetails(
      android: AndroidNotificationDetails(
        "id_1",
        "Bacic Notification",
        importance:
            Importance.max, // make notifiction appear on top  and in app
        priority: Priority.high, // make notifiction appear on top  and in app
        playSound: true,
      ),
    );
    await flutterLocalNotificationsPlugin.show(
      1,
      "Basic Local Notification",
      "Flutter Local Notification",
      details,
    );
  }

  static void showRepeatedNotification() async {
    NotificationDetails details = NotificationDetails(
      android: AndroidNotificationDetails(
        "id_2",
        "Repeated Notification",
        importance:
            Importance.max, // make notifiction appear on top  and in app
        priority: Priority.high, // make notifiction appear on top  and in app
        playSound: true,
      ),
    );
    await flutterLocalNotificationsPlugin.periodicallyShow(
      2,
      "Repeated  Notification",
      "My Repeated Notification",
      RepeatInterval.everyMinute,
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  static void showScheduledNotification(int second, int id) async {
    NotificationDetails details = NotificationDetails(
      android: AndroidNotificationDetails(
        "id_3",
        "Scheduled Notification",
        importance:
            Importance.max, // make notifiction appear on top  and in app
        priority: Priority.high, // make notifiction appear on top  and in app
        playSound: true,
      ),
    );
    tz.initializeTimeZones();
    log('Current Timezone: ${tz.local.name}');
    final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(currentTimeZone));
    log('Current Timezone: ${tz.local.name}');

    await flutterLocalNotificationsPlugin.zonedSchedule(
      id,
      "Scheduled Notification",
      "My Scheduled Notification",
      tz.TZDateTime.now(tz.local).add(Duration(seconds: second)),
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  static void cancelNotifications(int id) async {
    await flutterLocalNotificationsPlugin.cancel(id);
  }
}
