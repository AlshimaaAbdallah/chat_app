import 'package:chat_app/models/message_model.dart';
import 'package:flutter/material.dart';

class FriendChatBubble extends StatelessWidget {
  const FriendChatBubble({super.key, required this.messageModel});
  final MessageModel messageModel;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: EdgeInsets.only(left: 15, top: 15, right: 15),
        decoration: BoxDecoration(
          color: Color(0xff2F90BA),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32),
            topRight: Radius.circular(32),
            bottomLeft: Radius.circular(32),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
          child: Text(
            messageModel.theMessage,
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
