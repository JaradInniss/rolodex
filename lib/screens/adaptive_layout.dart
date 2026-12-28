import 'package:cupertino_ui/cupertino_ui.dart';
import 'contact_groups.dart';
import 'contacts.dart';

int largeScreenMinWidth = 600;

// Class responsible for responsive screen layout
// Use a StatefulWidget because the adaptive layout eventually manages which contact group is currently selected.
class AdaptiveLayout extends StatefulWidget {
  const AdaptiveLayout ({super.key});

  @override
  State<AdaptiveLayout> createState() => _AdaptiveLayoutState();
}

class _AdaptiveLayoutState extends State<AdaptiveLayout> {

  int selectedListId = 0; // tracks the currently selected contact group

  // _onContatcListSelected updates selectedListId value when the user makes a choice
  void _onContactListSelected(int listId) {
    setState(() {
      selectedListId = listId;
    });
  }

  @override
  Widget build(BuildContext context) {
    /// The LayoutBuilder widget provides information about the parent's size constraints. In the builder callback, you receive a BoxConstraints object that tells you the maximum available width and height.
    /// By checking if constraints.maxWidth > largeScreenMinWidth, you can decide which layout to show. The 600-pixel threshold is a common breakpoint that separates phone-sized screens from tablet-sized screens.
    return LayoutBuilder(
      builder: (context, container) {
        // Check if the screen is large or not
        final isLargeScreen = container.maxWidth > largeScreenMinWidth;

        if (isLargeScreen) {
          // Is a large screen
          return _buildLargeScreenLayout(context);
        } else {
          // Is a small screen
          return const ContactGroupsPage();
        }
      }
    );
  }

  /// This layout uses a Row to place the sidebar and details side-by-side.
  Widget _buildLargeScreenLayout(BuildContext context) {
    return CupertinoPageScaffold(
      // Same theme-aware background as the other screens.
      backgroundColor: CupertinoColors.systemGroupedBackground,
      // SafeArea keeps content away from notches on the left/right edges.
      // Top/bottom are off because the nav bars already handle the status bar,
      // and this lets them stretch all the way to the top of the screen.
      child: SafeArea(
        top: false,
        bottom: false,
        child: Row(
          children: [
            SizedBox(
              width: 320,
              child: ContactGroupSidebar(selectedListId: selectedListId, onListSelected: _onContactListSelected)
            ),  // A fixed-width sidebar (320 pixels) for contact groups.
            // A 1-pixel divider between the panels. separator is a dynamic
            // color, so resolveFrom(context) picks its light or dark version.
            Container(width: 1, color: CupertinoColors.separator.resolveFrom(context)),
            Expanded(child: ContactListDetails(listId: selectedListId)),   // A details panel that uses an Expanded widget to take the remaining space.
          ],
        )
      )
    );
  }
}