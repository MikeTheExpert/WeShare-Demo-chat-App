import 'package:flutter/material.dart';

class ChatBubbles extends StatelessWidget{
  final Color chatColor;
  final String messageText;


  const ChatBubbles({super.key, required this.chatColor, required this.messageText});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 12,
      width: 8,
      child: Card(
        color: chatColor,
        surfaceTintColor: Colors.white70,
        child: Text(messageText),
      ),
    );
  }

}