import 'package:material_ui/material_ui.dart';
import 'package:yes_no_app/presentation/widgets/chat/her_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/chat/my_message_burbble.dart';
import 'package:yes_no_app/presentation/widgets/shared/message_field_box.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Text("Profesor "),
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              "data:image/jpeg;base64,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",
            ),
          ),
        ),
      ),
      body: const _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget {
  const _ChatView({super.key});

  static const List<String> herMessages = [
    "¡Hola! ¿Cómo va el proyecto?",
    "Qué bien suena, ¿ya lo probaste?",
    "Genial, cualquier cosa me dices.",
  ];

  static const List<String> myMessages = [
    "¡Hola! Bien, ya casi lo tengo.",
    "Sí, ya cambié la lista y las burbujas.",
    "¡Gracias! Ahora sigo con lo último.",
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: herMessages.length + myMessages.length,
                itemBuilder: (context, index) {
                  final int msgIndex = index ~/ 2;
                  return (index % 2 == 0)
                      ? HerMessageBubble(text: herMessages[msgIndex])
                      : MyMessageBurbble(text: myMessages[msgIndex]);
                },
              ),
            ),
            const MessageFieldBox(),
          ],
        ),
      ),
    );
  }
}