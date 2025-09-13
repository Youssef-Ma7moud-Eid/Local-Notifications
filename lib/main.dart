import 'package:flutter/material.dart';
import 'package:local_notification/local_notification_services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LoalNotificationServices.initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen());
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 20,
          children: [
            Row(
              spacing: 50,

              children: [
                SizedBox(width: 20),

                ElevatedButton(
                  onPressed: () {
                    LoalNotificationServices.showBasicNotification();
                  },
                  child: const Text("Show Notification"),
                ),
                IconButton(
                  onPressed: () {
                    LoalNotificationServices.cancelNotifications(
                      1,
                    ); // cancel repeated notif
                  },
                  icon: const Icon(Icons.cancel),
                ),
              ],
            ),
            Row(
              spacing: 50,
              children: [
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () {
                    LoalNotificationServices.showRepeatedNotification();
                  },
                  child: const Text("Show Repeated Notification"),
                ),
                IconButton(
                  onPressed: () {
                    LoalNotificationServices.cancelNotifications(
                      2,
                    ); // cancel repeated notif
                  },
                  icon: const Icon(Icons.cancel),
                ),
              ],
            ),
            Row(
              spacing: 20,
              children: [
                ElevatedButton(
                  onPressed: () {
                    LoalNotificationServices.showScheduledNotification(5, 3);
                  },
                  child: const Text(
                    "Show Scheduled Notification after 5 seconds",
                  ),
                ),
                IconButton(
                  onPressed: () {
                    LoalNotificationServices.cancelNotifications(
                      3,
                    ); // cancel scheduled notif
                  },
                  icon: const Icon(Icons.cancel),
                ),
              ],
            ),
            SizedBox(height: 20),

            Row(
              spacing: 20,
              children: [
                ElevatedButton(
                  onPressed: () {
                    LoalNotificationServices.showScheduledNotification(15, 4);
                  },
                  child: const Text(
                    "Show Scheduled Notification after 15 seconds",
                  ),
                ),
                IconButton(
                  onPressed: () {
                    LoalNotificationServices.cancelNotifications(
                      4,
                    ); // cancel scheduled notif
                  },
                  icon: const Icon(Icons.cancel),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
