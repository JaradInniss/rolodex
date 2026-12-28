import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:rolodex/data/contact.dart';
import 'package:rolodex/data/contact_group.dart';
import 'contacts.dart';
import 'package:rolodex/main.dart';

class ContactGroupsPage extends StatelessWidget {
  const ContactGroupsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _ContactGroupsView(
      selectedListId: 0,
      // On phones, tapping a list opens a new page, so there's no need to
      // highlight the "selected" one.
      showSelection: false,
      onListSelected: (list) => Navigator.of(context).push(
        CupertinoPageRoute<void>( //CupertinoPageRoute<void>, which provides an iOS-style transition
          // Show the selected list's title in the page's navigation bar.
          title: list.title,
          // Pass the selected list's ID so the page can load its contacts.
          builder: (context) => ContactsListPage(listId: list.id)
        )
      )
    );
  }
}


class _ContactGroupsView extends StatelessWidget {
  const _ContactGroupsView({
    required this.onListSelected,
    this.selectedListId,
    this.showSelection = false,
  });

  final int? selectedListId;
  final void Function(ContactGroup) onListSelected;
  // When true (the tablet sidebar), the selected list gets a highlight.
  final bool showSelection;

  @override
  Widget build(BuildContext context) {
    // The app's accent color (system blue). Using the theme instead of a fixed
    // color means it adapts to light and dark mode.
    final Color iconColor = CupertinoTheme.of(context).primaryColor;

    return CupertinoPageScaffold(
      // systemGroupedBackground is a "dynamic" color: it has a light and a dark
      // version, and the scaffold picks the right one for the current mode.
      backgroundColor: CupertinoColors.systemGroupedBackground,
      child: CustomScrollView(
        slivers: [
          const CupertinoSliverNavigationBar(largeTitle: Text('Lists')), // CupertinoSliverNavigationBar: An opinionated navigation bar that collapses as the page scrolls.
          // SliverToBoxAdapter wraps a normal (non-sliver) widget so it can sit
          // in a CustomScrollView and scroll along with everything else.
          SliverToBoxAdapter(
            child: ValueListenableBuilder<List<ContactGroup>>(
              valueListenable: contactGroupsModel.listNotifier,
              builder: (context, contactLists, child) {
                return CupertinoListSection.insetGrouped(
                  header: const Text('iPhone'),
                  children: [
                    for (final ContactGroup contactList in contactLists)
                      CupertinoListTile(
                        // Same size and color for every icon keeps the list tidy.
                        leading: Icon(
                          contactList.id == 0
                              ? CupertinoIcons.group
                              : CupertinoIcons.person_2,
                          color: iconColor,
                          size: 28,
                        ),
                        title: Text(contactList.label),
                        trailing: _buildTrailing(contactList.contacts, context),
                        // Highlight the selected list in the sidebar.
                        // resolveFrom(context) turns a dynamic color into the
                        // light or dark version that matches the current mode.
                        backgroundColor: showSelection && contactList.id == selectedListId
                            ? CupertinoColors.systemFill.resolveFrom(context)
                            : null,
                        onTap: () => onListSelected(contactList), // takes the callback function onListSelected to handle taps, which makes it adaptable for both navigation and sidebar selection.
                      )
                  ]
                );
              }),
          )
        ],
      )
    );
  }


  Widget _buildTrailing(List<Contact> contacts, BuildContext context) {
    // secondaryLabel is the iOS color for less important text. It stays
    // readable in both light and dark mode.
    final TextStyle style = CupertinoTheme.of(context).textTheme.textStyle.copyWith(
      color: CupertinoColors.secondaryLabel.resolveFrom(context),
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(contacts.length.toString(), style: style),
        const SizedBox(width: 4), // a little breathing room before the arrow
        Icon(
          CupertinoIcons.forward,
          color: CupertinoColors.tertiaryLabel.resolveFrom(context),
          size: 18,
        )
      ],
    );
  }

}

class ContactGroupSidebar extends StatelessWidget {
  const ContactGroupSidebar({
    super.key,
    required this.selectedListId,
    required this.onListSelected
  });

  final int selectedListId;
  final void Function(int) onListSelected;

  @override
  Widget build(BuildContext context) {
    return _ContactGroupsView(
      selectedListId: selectedListId,
      showSelection: true,
      onListSelected: (list) => onListSelected(list.id)
    );
  }
}
