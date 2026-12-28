import 'package:cupertino_ui/cupertino_ui.dart';
import 'data/contact_group.dart';
import 'screens/adaptive_layout.dart';

final contactGroupsModel = ContactGroupsModel();

void main() {
  runApp(const RolodexApp());
}

class RolodexApp extends StatelessWidget {
  const RolodexApp({super.key});

  @override
  Widget build(BuildContext context) {
    // No custom theme colors and no `brightness` here: CupertinoApp follows the
    // device's light/dark setting by default, and the built-in nav bar colors
    // already adapt to it.
    return const CupertinoApp(
      title: 'Rolodex',
      home: AdaptiveLayout(),
    );
  }
}
