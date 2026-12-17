import 'package:material_ui/material_ui.dart';
import 'package:yes_no_app/domain/entities/message.dart';

class ChatProvider extends ChangeNotifier {
  List<Message> messageList = [
    Message(text: "holaa", fromWho: FromWho.mine),
    Message(text: "Como estas?", fromWho: FromWho.mine),
  ];

  Future<void> sendMessage(String text) async {
    final newMessage = Message(text: text, fromWho: FromWho.mine);
    messageList.add(newMessage);
    notifyListeners();
  }
}
