import 'package:cupertino_ui/cupertino_ui.dart';

class ContactsListPage extends StatelessWidget {
  const ContactsListPage({super.key, required this.listId});

  final int listId;

  @override
  Widget build(BuildContext context) {
    return const CupertinoPageScaffold(
      backgroundColor: CupertinoColors.extraLightBackgroundGray,
      child: Center(
        child: Text('Lists of contacts will go here'),
      ), 
    );
  }
}