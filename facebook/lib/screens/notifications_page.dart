import 'package:flutter/material.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  final List<NotificationItem> notifications = [
    NotificationItem(
      type: NotificationType.like,
      userName: 'John Doe',
      action: 'liked your post',
      time: '5m',
      isRead: false,
      postContent: 'Beautiful sunset today! 🌅',
    ),
    NotificationItem(
      type: NotificationType.comment,
      userName: 'Sarah Wilson',
      action: 'commented on your post',
      time: '12m',
      isRead: false,
      postContent: 'Amazing photo!',
    ),
    NotificationItem(
      type: NotificationType.friendRequest,
      userName: 'Mike Johnson',
      action: 'sent you a friend request',
      time: '1h',
      isRead: false,
    ),
    NotificationItem(
      type: NotificationType.share,
      userName: 'Emma Davis',
      action: 'shared your post',
      time: '2h',
      isRead: true,
      postContent: 'Coffee and coding ☕💻',
    ),
    NotificationItem(
      type: NotificationType.like,
      userName: 'Alex Brown',
      action: 'liked your comment',
      time: '3h',
      isRead: true,
      postContent: 'Great work on the project!',
    ),
    NotificationItem(
      type: NotificationType.birthday,
      userName: 'Lisa Garcia',
      action: 'has a birthday today',
      time: '4h',
      isRead: true,
    ),
    NotificationItem(
      type: NotificationType.tag,
      userName: 'David Miller',
      action: 'tagged you in a post',
      time: '6h',
      isRead: true,
      postContent: 'Team lunch was amazing!',
    ),
    NotificationItem(
      type: NotificationType.comment,
      userName: 'Jennifer Lee',
      action: 'replied to your comment',
      time: '8h',
      isRead: true,
      postContent: 'Thanks for the feedback!',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.search,
                color: Colors.black87,
                size: 20,
              ),
            ),
            onPressed: () {},
          ),
          PopupMenuButton<String>(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.more_vert,
                color: Colors.black87,
                size: 20,
              ),
            ),
            onSelected: (value) {
              switch (value) {
                case 'mark_all_read':
                  setState(() {
                    for (var notification in notifications) {
                      notification.isRead = true;
                    }
                  });
                  break;
                case 'settings':
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Notification settings')),
                  );
                  break;
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'mark_all_read',
                child: Text('Mark all as read'),
              ),
              const PopupMenuItem(
                value: 'settings',
                child: Text('Notification settings'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter tabs
          Container(
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: _buildFilterTab('All', true),
                ),
                Expanded(
                  child: _buildFilterTab('Unread', false),
                ),
              ],
            ),
          ),
          // Notifications list
          Expanded(
            child: ListView.builder(
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                return _buildNotificationItem(notifications[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTab(String title, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isSelected ? const Color(0xFF1877F2) : Colors.transparent,
            width: 2,
          ),
        ),
      ),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: isSelected ? const Color(0xFF1877F2) : Colors.grey[600],
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          fontSize: 16,
        ),
      ),
    );
  }

  Widget _buildNotificationItem(NotificationItem notification) {
    return Container(
      color: notification.isRead ? Colors.white : Colors.blue[50],
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Stack(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: const Color(0xFF1877F2),
              child: Text(
                notification.userName[0],
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: _getNotificationColor(notification.type),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Icon(
                  _getNotificationIcon(notification.type),
                  size: 12,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        title: RichText(
          text: TextSpan(
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 15,
              height: 1.3,
            ),
            children: [
              TextSpan(
                text: notification.userName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              TextSpan(text: ' ${notification.action}'),
              if (notification.postContent != null)
                TextSpan(
                  text: ': "${notification.postContent}"',
                  style: TextStyle(color: Colors.grey[600]),
                ),
            ],
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            notification.time,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 13,
            ),
          ),
        ),
        trailing: notification.type == NotificationType.friendRequest
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Accepted ${notification.userName}\'s friend request'),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1877F2),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text('Accept', style: TextStyle(fontSize: 12)),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Declined ${notification.userName}\'s friend request'),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.grey[600],
                      side: BorderSide(color: Colors.grey[400]!),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text('Decline', style: TextStyle(fontSize: 12)),
                  ),
                ],
              )
            : !notification.isRead
                ? Container(
                    width: 12,
                    height: 12,
                    decoration: const BoxDecoration(
                      color: Color(0xFF1877F2),
                      shape: BoxShape.circle,
                    ),
                  )
                : null,
        onTap: () {
          setState(() {
            notification.isRead = true;
          });
          // Handle notification tap
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Opened notification from ${notification.userName}'),
            ),
          );
        },
      ),
    );
  }

  IconData _getNotificationIcon(NotificationType type) {
    switch (type) {
      case NotificationType.like:
        return Icons.thumb_up;
      case NotificationType.comment:
        return Icons.comment;
      case NotificationType.share:
        return Icons.share;
      case NotificationType.friendRequest:
        return Icons.person_add;
      case NotificationType.birthday:
        return Icons.cake;
      case NotificationType.tag:
        return Icons.local_offer;
    }
  }

  Color _getNotificationColor(NotificationType type) {
    switch (type) {
      case NotificationType.like:
        return const Color(0xFF1877F2);
      case NotificationType.comment:
        return Colors.green;
      case NotificationType.share:
        return Colors.orange;
      case NotificationType.friendRequest:
        return const Color(0xFF1877F2);
      case NotificationType.birthday:
        return Colors.pink;
      case NotificationType.tag:
        return Colors.purple;
    }
  }
}

enum NotificationType {
  like,
  comment,
  share,
  friendRequest,
  birthday,
  tag,
}

class NotificationItem {
  final NotificationType type;
  final String userName;
  final String action;
  final String time;
  bool isRead;
  final String? postContent;

  NotificationItem({
    required this.type,
    required this.userName,
    required this.action,
    required this.time,
    required this.isRead,
    this.postContent,
  });
}