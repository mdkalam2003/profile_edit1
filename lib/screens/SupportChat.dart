import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:profile_edit/screens/LoginScreen.dart';
import 'package:profile_edit/widgets/custom_app_bar.dart';
import '../class/_messages.dart' as initial_messages; // Import with an alias
import '../class/buildUserInfo.dart'; // Assuming this is your custom app bar

// 1. Widget ko StatefulWidget mein badla gaya
class SupportChat extends StatefulWidget {
  const SupportChat({super.key});

  @override
  State<SupportChat> createState() => _SupportChatState();
}

class _SupportChatState extends State<SupportChat> {
  // 2. Messages ki list aur TextField controller ko state mein add kiya gaya
  late List<Map<String, dynamic>> _messages; // Declare _messages as a state variable
  final TextEditingController _messageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Initialize _messages with a mutable copy of the initial messages
    _messages = List.from(initial_messages.messages);
  }
  

  // 3. Naya message add karne ke liye function
  void _sendMessage() {
    final text = _messageController.text;
    if (text.trim().isEmpty) {
      return; // Kali message na bhejein
    }

    // Navigate to LoginScreen if the user types 'logout'
    if (text.trim().toLowerCase() == 'logout') {
      Get.offAll(() => const LoginScreen());
      return;
    }

    final bool isSender = !text.startsWith('!');
    // Agar "!" se shuru ho, to text se "!" hata dein.
    final String messageText = isSender ? text : text.substring(1);

    // `setState` UI ko rebuild karne ke liye zaroori hai
    setState(() {
      _messages.add({
        'text': messageText,
        'isSender': isSender, // User hamesha sender hoga
        'time': '${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}', // Current time
      });
    });

    // TextField ko clear karein
    _messageController.clear();
  }


  @override
  void dispose() {
    // Controller ko dispose karna acchi practice hai
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 29, 29, 29),
      body: Column(
        children: [
          CustomAppBar(
            title: 'Support Chat',
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Get.back();
              },
            ),
            actions: [
              Stack(
                alignment: Alignment.topRight,
                children: [
                  IconButton(
                    icon: const Icon(Icons.notifications, color: Colors.white),
                    onPressed: () {},
                  ),
                  Container(
                    margin: const EdgeInsets.only(right: 12, top: 12),
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
              ),
              child: Container(
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Support Chat',
                            style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.black),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Please wait our support team will reply you\nas soon as possible.',
                            style: TextStyle(
                                fontSize: 14, color: Colors.grey[600]),
                          ),
                          const SizedBox(height: 24),
                          buildUserInfo(),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                    Expanded(child: _buildChatMessages()), // Call without argument
                    _buildMessageComposer(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatMessages() { // Remove the parameter
    // 4. ListView ko `_messages` list se build kiya gaya
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      itemCount: _messages.length,
      itemBuilder: (context, index) {
        final message = _messages[index];
        return _MessageBubble(
          text: message['text'],
          isSender: message['isSender'],
          time: message['time'],
        );
      },
    );
  }

  Widget _buildMessageComposer() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.white,
      child: SafeArea(
        child: Row(
          children: [
            Icon(Icons.image_outlined, color: Colors.grey[600]),
            const SizedBox(width: 12),
            Icon(Icons.mic_none_outlined, color: Colors.grey[600]),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        // 5. Controller ko TextField se joda gaya
                        controller: _messageController,
                        decoration: const InputDecoration(
                          hintText: 'Aa',
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                    Icon(Icons.emoji_emotions_outlined, color: Colors.grey[700]),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            // 6. Icon ko IconButton se badla gaya aur `_sendMessage` ko call kiya gaya
            IconButton(
              icon: Icon(Icons.send, color: Theme.of(context).primaryColor),
              onPressed: _sendMessage,
            ),
          ],
        ),
      ),
    );
  }
}

// _MessageBubble class jaisa hai waisa hi rahega
class _MessageBubble extends StatelessWidget {
  final String text;
  final bool isSender;
  final String time;

  const _MessageBubble({
    required this.text,
    required this.isSender,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: isSender ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.65,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: isSender ? Colors.deepOrange : Colors.grey[200],
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(20),
              topRight: const Radius.circular(20),
              bottomLeft: isSender ? const Radius.circular(20) : const Radius.circular(4),
              bottomRight: isSender ? const Radius.circular(4) : const Radius.circular(20),
            ),
          ),
          child: Text(
            text,
            style: TextStyle(color: isSender ? Colors.white : Colors.black87),
          ),
        ),
        if (time.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4, right: 8, left: 8),
            child: Text(
              time,
              style: TextStyle(color: Colors.grey[500], fontSize: 12),
            ),
          ),
        const SizedBox(height: 16),
      ],
    );
  }
}
