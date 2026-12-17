import 'package:material_ui/material_ui.dart';
import 'package:yes_no_app/domain/entities/message.dart';

class MyMessageBurbble extends StatelessWidget {
  final Message message;

  const new({super.key, required this.message});

  

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: colors.primary,
          ),
          //height: 30,
          //width: 200,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(message.text, style: TextStyle(color: Colors.white),),
          ),
        ),
        SizedBox(height: 10),
      ],
    );
  }
}
