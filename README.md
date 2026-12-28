# Rolodex

An iOS-style contacts app built with Flutter, made while learning how to build
adaptive layouts with Cupertino widgets.

## Features

- **Contact groups.** The "Lists" page shows each group (All iPhone, Friends,
  Work) with an icon and how many contacts it holds.
- **Alphabetized contacts.** Each group's contacts are sorted by last name, then
  first and middle name. They are shown in sections by the first letter of the
  last name, with the last name in bold, like the iOS Contacts app.
- **Adaptive layout.**
  - On phones (600 px wide or less), tapping a group opens its contacts on a
    new page with an iOS-style slide transition.
  - On tablets and larger windows, a 320 px sidebar of groups sits next to a
    details panel. The selected group is highlighted.
- **Light and dark mode.** The app follows the device setting and uses
  Cupertino's dynamic colors, so it looks right in both.
- **Empty states.** A group with no contacts shows a "No Contacts" message.
- **Collapsing navigation bars.** Large titles shrink as you scroll, and the
  contacts page has a built-in search field. The search field is for show only:
  it does not filter contacts yet.

## Project structure

```
lib/
├── main.dart                   # App entry point: sets up CupertinoApp
├── data/
│   ├── contact.dart            # Contact model and sample contacts
│   └── contact_group.dart      # ContactGroup model, sorting, seed data and
│                               # ContactGroupsModel (shared app state)
└── screens/
    ├── adaptive_layout.dart    # Picks the phone or tablet layout by width
    ├── contact_groups.dart     # "Lists" page and tablet sidebar
    └── contacts.dart           # Contacts list for one group
```

## Concepts covered

- `CupertinoApp`, `CupertinoPageScaffold` and other iOS-style widgets from the
  `cupertino_ui` package
- `LayoutBuilder` for responsive layouts
- `StatefulWidget` and `setState` for tracking the selected group
- `ValueNotifier` and `ValueListenableBuilder` for shared state
- `CustomScrollView` with slivers (`CupertinoSliverNavigationBar`,
  `SliverList`, `SliverFillRemaining`)
- `Navigator` and `CupertinoPageRoute` for page transitions
- Dynamic colors with `resolveFrom(context)` for light and dark mode

## Getting started

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install)
installed (Dart SDK 3.13.2 or later).

```bash
cd rolodex
flutter pub get   # download the packages the app needs
flutter run       # build and launch on a connected device or simulator
```

To see both layouts, run the app on a phone and on a tablet, or run it on
desktop or web and resize the window past 600 px.

## Dependencies

- [`cupertino_ui`](https://pub.dev/packages/cupertino_ui): Cupertino (iOS-style)
  widgets
- [`cupertino_icons`](https://pub.dev/packages/cupertino_icons): iOS-style icons
