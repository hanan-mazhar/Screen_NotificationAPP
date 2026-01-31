import 'package:flutter/material.dart';

void main() {
  runApp(NotificationScreen());
}

class NotificationScreen extends StatelessWidget {
  NotificationScreen({super.key});

  // Sample notifications
  final List<Map<String, dynamic>> notifications = [
    {
      'name': 'Ali',
      'message': 'Sent you a message',
      'time': '5 min ago',
      'unread': true,
      'image': 'assets/profile.jpeg',
    },
    {
      'name': 'Sara',
      'message': 'Liked your photo',
      'time': '20 min ago',
      'unread': false,
      'image': 'assets/profile.jpeg',
    },
    {
      'name': 'Usman',
      'message': 'Added you to a group',
      'time': 'Yesterday',
      'unread': true,
      'image': 'assets/profile.jpeg',
    },
    {
      'name': 'Mehwish',
      'message': 'Sent a voice message',
      'time': '2 days ago',
      'unread': false,
      'image': 'assets/profile.jpeg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.teal,
          elevation: 6,
          title: const Text(
            'Notifications',
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
          ],
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: notifications.length,
          physics: const BouncingScrollPhysics(),
          itemBuilder: (context, index) {
            final notification = notifications[index];
            return Card(
              elevation: 5,
              margin: const EdgeInsets.symmetric(vertical: 6),
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    notification['image'],
                    height: 50,
                    width: 50,
                    fit: BoxFit.cover,
                  ),
                ),
                title: Text(
                  notification['name'],
                  style: TextStyle(
                      fontWeight: notification['unread']
                          ? FontWeight.bold
                          : FontWeight.normal),
                ),
                subtitle: Text(notification['message']),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      notification['time'],
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    notification['unread']
                        ? Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              color: Colors.teal,
                              shape: BoxShape.circle,
                            ),
                          )
                        : const SizedBox(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
