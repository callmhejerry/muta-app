class ChatListTileEntity {
  final String name;
  final String lastMessage;
  final DateTime time;
  final String? image;
  final bool isVerified;

  const ChatListTileEntity({
    required this.name,
    required this.lastMessage,
    required this.time,
    this.image,
    this.isVerified = false,
  });

  String get formattedTime {
    final now = DateTime.now();
    if (now.difference(time).inDays > 0) {
      return '${time.month}/${time.day}';
    } else if (now.difference(time).inHours > 0) {
      return '${now.difference(time).inHours}h ago';
    } else if (now.difference(time).inMinutes > 0) {
      return '${now.difference(time).inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }

  static List<ChatListTileEntity> sampleData() {
    return [
      ChatListTileEntity(
        name: 'Chinedu Jeremiah',
        lastMessage:
            'Usually 3, but sometimes I skip breakfast if I’m running late.',
        time: DateTime.now().subtract(Duration(minutes: 5)),
        image: 'assets/images/coach.png',
        isVerified: true,
      ),
      ChatListTileEntity(
        name: 'Jane Doe',
        lastMessage: 'Looking forward to our session tomorrow!',
        time: DateTime.now().subtract(Duration(hours: 1)),
        image: 'assets/images/coach.png',
      ),
    ];
  }
}
