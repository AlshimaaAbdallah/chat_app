import 'package:chat_app/models/message_model.dart';
import 'package:chat_app/widgets/chat_bubble.dart';
import 'package:chat_app/widgets/constants.dart';
import 'package:chat_app/widgets/friend_chat_bubble.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatPage extends StatefulWidget {
  ChatPage({super.key});
  static String id = "ChatPage";

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final ScrollController scrollController = ScrollController();

  final TextEditingController textController = TextEditingController();

  void scrollDown() {
    scrollController.animateTo(
      0,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeIn,
    );
  }

  @override
  Widget build(BuildContext context) {
    final email = ModalRoute.of(context)!.settings.arguments;
    CollectionReference messages = FirebaseFirestore.instance.collection(
      kMessagesCollection,
    );

    return StreamBuilder(
      stream: messages.orderBy(kCreatesAt, descending: true).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          List<MessageModel> messageList = [];

          for (int i = 0; i < snapshot.data!.docs.length; i++) {
            messageList.add(MessageModel.fromJson(snapshot.data!.docs[i]));
          }
          return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              automaticallyImplyLeading: false,
              backgroundColor: kPrimaryColor,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(height: 65, width: 65, child: Image.asset(kLogo)),
                  Text(
                    "Chat",
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: kFontFamilyPacifico,
                    ),
                  ),
                ],
              ),
            ),
            body: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    reverse: true,
                    controller: scrollController,
                    itemCount: messageList.length,
                    itemBuilder: (context, index) {
                      if (email == messageList[index].id) {
                        return ChatBubble(messageModel: messageList[index]);
                      } else {
                        return FriendChatBubble(
                          messageModel: messageList[index],
                        );
                      }
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: TextField(
                    controller: textController,
                    onSubmitted: (value) {
                      messages.add({
                        "messageText": value,
                        "createsAt": FieldValue.serverTimestamp(),
                        "id": email,
                      });

                      textController.clear();
                      scrollDown();
                    },
                    decoration: InputDecoration(
                      suffixIcon: Icon(Icons.send, color: kPrimaryColor),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: kPrimaryColor),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      hintText: "Send Message ",
                      hintStyle: TextStyle(color: kPrimaryColor),
                    ),
                  ),
                ),
              ],
            ),
          );
        } else {
          return Center(
            child: Text(
              "Loading....",
              style: TextStyle(color: Colors.lightBlue),
            ),
          );
        }
      },
    );
  }
}
