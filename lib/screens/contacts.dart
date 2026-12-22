import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:rolodex/data/contact_group.dart';
import 'package:rolodex/data/contact.dart';
import 'package:rolodex/main.dart';
import 'contact_groups.dart';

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
  final bool automaticallyImplyLeading;

  @override
  Widget build(BuildContext context) {
      return ValueListenableBuilder<List<ContactGroup>>(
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
                searchField: const CupertinoSearchTextField(
                  suffixIcon: Icon(CupertinoIcons.mic_fill),
                  suffixMode: OverlayVisibilityMode.always,
                ),
              ),
              SliverList.list(
                children: [
                  const SizedBox(height: 20,),
                  ...contacts.keys.map(
                    (initial) => ContactListSection(lastInitial: initial, contacts: contacts[initial]!)
                  ),
                ]
              )
            ]
          );
        } 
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
    return  Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 0),
      child: Column(
        children: [
          const SizedBox(height: 15.0,),
          Align(
            alignment: AlignmentDirectional.bottomStart,
            child: Text(
              lastInitial,
              style: const TextStyle(
                color: CupertinoColors.systemGrey3,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          CupertinoListSection(
            backgroundColor: CupertinoColors.systemBackground,
            dividerMargin: 0,
            additionalDividerMargin: 0,
            topMargin: 4,
            children: [
              for (final Contact contact in contacts)
                CupertinoListTile(
                  padding: const EdgeInsets.all(5),
                  title: Text('${contact.firstName} ${contact.lastName}')
                ),
            ],
          )
        ],
      ),
    );
  }
}