import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:rolodex/data/contact_group.dart';
import 'package:rolodex/data/contact.dart';
import 'package:rolodex/main.dart';

class ContactsListPage extends StatelessWidget {
  const ContactsListPage({super.key, required this.listId});

  final int listId;

  @override
  Widget build(BuildContext context) {
    return _ContactListView(listId: listId);
  }

}

class _ContactListView extends StatelessWidget {
  const _ContactListView({required this.listId, this.automaticallyImplyLeading = true});

  final int listId;
  // Whether the nav bar may show a back button. Off for the tablet detail pane.
  final bool automaticallyImplyLeading;

  @override
  Widget build(BuildContext context) {
    // CupertinoPageScaffold gives the page a themed background, matching the
    // Lists page so both screens look like one app.
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      child: ValueListenableBuilder<List<ContactGroup>>(
        valueListenable: contactGroupsModel.listNotifier,
        builder: (context, contactGroups, child) {

          final contactList = contactGroupsModel.findContactList(listId);
          final contacts = contactList.alphabetizedContactMap;

          return CustomScrollView(
            slivers: [
              /// CupertinoSliverNavigationBar.search constructor provides integrated search functionality.
              /// As you scroll down, the search field smoothly transitions into the collapsed navigation bar.
              CupertinoSliverNavigationBar.search(
                largeTitle: Text(contactList.title ?? ''),
                automaticallyImplyLeading: automaticallyImplyLeading,
                searchField: const CupertinoSearchTextField(
                  suffixIcon: Icon(CupertinoIcons.mic_fill),
                  suffixMode: OverlayVisibilityMode.always,
                ),
              ),
              if (contacts.isEmpty)
                // An empty group gets a friendly message instead of a blank page.
                // SliverFillRemaining fills the leftover space so the text can
                // be centered.
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Text(
                      'No Contacts',
                      style: TextStyle(
                        color: CupertinoColors.secondaryLabel.resolveFrom(context),
                        fontSize: 17,
                      ),
                    ),
                  ),
                )
              else
                SliverList.list(
                  children: [
                    ...contacts.keys.map(
                      (initial) => ContactListSection(lastInitial: initial, contacts: contacts[initial]!)
                    ),
                    const SizedBox(height: 20), // space below the last section
                  ]
                ),
            ]
          );
        }
      ),
    );
  }
}

class ContactListSection extends StatelessWidget {
  const ContactListSection({
    super.key,
    required this.lastInitial,
    required this.contacts
  });

  final String lastInitial;
  final List<Contact> contacts;

  @override
  Widget build(BuildContext context) {
    // insetGrouped draws rounded "cards" with built-in side margins, the same
    // style as the Lists page. Its background color is already theme-aware.
    return CupertinoListSection.insetGrouped(
      // The section header is the letter the last names start with.
      // secondaryLabel gives it good contrast in both light and dark mode.
      header: Text(
        lastInitial,
        style: TextStyle(
          color: CupertinoColors.secondaryLabel.resolveFrom(context),
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
      children: [
        for (final Contact contact in contacts)
          CupertinoListTile(
            // Text.rich lets one line mix styles: the last name is bold,
            // just like the iOS Contacts app.
            title: Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: '${contact.firstName} '),
                  TextSpan(
                    text: contact.lastName,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class ContactListDetails extends StatelessWidget {
  const ContactListDetails({
    super.key,
    required this.listId
  });

  final int listId;

  @override
  Widget build(BuildContext context) {
    return _ContactListView(listId: listId, automaticallyImplyLeading: false);
  }
}
