import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsetsGeometry.all(8),
      child: Center(child: Text("Notification")),
    );
  }
}
