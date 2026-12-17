import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:yes_no_app/presentation/screens/providers/chat_provider.dart';

class MessageFieldBox extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    //final size = MediaQuery.of(context).size;
    final colors = Theme.of(context).colorScheme;
    final chatProvider = context.watch<ChatProvider>();

    final outlineInputBorder = OutlineInputBorder(
      borderSide: BorderSide(color: colors.primary),
      borderRadius: BorderRadius.circular(20),
    );

    final textController = TextEditingController();

    final focusNode = FocusNode();

    final inputDecoration = InputDecoration(
      filled: true,
      suffixIcon: IconButton(
        onPressed: () {
          //print("enviado");
          final textValue = textController.value.text.trim();
          if (textValue.isEmpty) return;
          chatProvider.sendMessage(textValue);
          textController.clear();
        }, ////voidColbor
        icon: Icon(Icons.send_outlined),
      ),
      enabledBorder: outlineInputBorder,
      focusedBorder: outlineInputBorder,
    );

    /* return Container(
      color: Colors.red,
      height: 30,
      width: size.width* 0.90,
    );
    */
    return TextFormField(
      controller: textController,
      decoration: inputDecoration,
      focusNode: focusNode,
      onFieldSubmitted: (value) {
        final textValue = value.trim();
        if (textValue.isEmpty) return;
        print('OnFieldSubmitted $textValue');
        chatProvider.sendMessage(textValue);
        textController.clear();
        focusNode.requestFocus();
      },
    );
  }
}
