import 'package:chat_app/widgets/constants.dart';

class MessageModel {
  final String theMessage;
  final String id;

  MessageModel({required this.theMessage, required this.id});
  factory MessageModel.fromJson(jsonData) {
    return MessageModel(theMessage: jsonData[kMessageText], id: jsonData["id"]);
  }
}
