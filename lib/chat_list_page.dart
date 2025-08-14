import 'package:flutter/material.dart';
import 'package:flutter_application_2/chat_detail_page.dart';

// Definisi model untuk chat, untuk mempermudah pengelolaan data
class Chat {
  final String sender;
  final String lastMessage;
  final String time;
  final bool hasUnread;
  final String avatar;

  Chat({
    required this.sender,
    required this.lastMessage,
    required this.time,
    this.hasUnread = false,
    required this.avatar,
  });
}

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data dummy untuk daftar obrolan
    final List<Chat> chats = [
      Chat(
        sender: 'Customer Service',
        lastMessage: 'Hello, how can I help you?',
        time: '1h ago',
        hasUnread: true,
        avatar: 'assets/images/shop.jpg',
      ),
      Chat(
        sender: 'Fashion Store 1',
        lastMessage: 'Your order has been shipped',
        time: '2h ago',
        avatar: 'assets/images/shop.jpg',
      ),
      Chat(
        sender: 'Fashion Store 2',
        lastMessage: 'Are you available to chat?',
        time: '3h ago',
        avatar: 'assets/images/shop.jpg',
      ),
      Chat(
        sender: 'Fashion Store 3',
        lastMessage: 'We have a new promotion!',
        time: '4h ago',
        avatar: 'assets/images/shop.jpg',
      ),
      Chat(
        sender: 'Fashion Store 4',
        lastMessage: 'Your payment was successful',
        time: '5h ago',
        avatar: 'assets/images/shop.jpg',
      ),
    ];

    const Color primaryGreen = Color(0xFF4CAF50);
    const Color lightGreen = Color(0xFFE8F5E9);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages'),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        color: lightGreen,
        child: ListView.builder(
          itemCount: chats.length,
          itemBuilder: (context, index) {
            final chat = chats[index];
            return ChatTile(
              chat: chat,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ChatDetailPage(),
                  ),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Implement logic for starting a new chat
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Starting a new chat...')),
          );
        },
        backgroundColor: primaryGreen,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

// Komponen tile obrolan yang dapat digunakan kembali
class ChatTile extends StatelessWidget {
  final Chat chat;
  final VoidCallback onTap;

  const ChatTile({super.key, required this.chat, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF4CAF50);

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Row(
          children: [
            CircleAvatar(radius: 28, backgroundImage: AssetImage(chat.avatar)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    chat.sender,
                    style: TextStyle(
                      fontWeight: chat.hasUnread
                          ? FontWeight.bold
                          : FontWeight.normal,
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    chat.lastMessage,
                    style: TextStyle(
                      color: chat.hasUnread ? Colors.black : Colors.grey,
                      fontWeight: chat.hasUnread
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  chat.time,
                  style: TextStyle(
                    color: chat.hasUnread ? primaryGreen : Colors.grey,
                    fontSize: 12,
                  ),
                ),
                if (chat.hasUnread)
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: primaryGreen,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
