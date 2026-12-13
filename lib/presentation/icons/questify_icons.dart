/// Icon glyphs from the canvas, as 24×24 SVG path data.
///
/// Stroke glyphs are drawn with round caps/joins (see [QuestifyIcon]); `flame`,
/// `flameCore` and `home` are fill glyphs.
abstract final class QuestifyIcons {
  // UI
  static const check = 'M5 12.5 10 17 19 7';
  static const plus = 'M12 5v14M5 12h14';
  static const minus = 'M5 12h14';
  static const close = 'M6 6l12 12M18 6 6 18';
  static const back = 'm15 5-7 7 7 7';
  static const chevronRight = 'm9 5 7 7-7 7';
  static const chevronDown = 'm6 9 6 6 6-6';
  static const chevronUp = 'm6 15 6-6 6 6';
  static const search = 'M10.5 4a6.5 6.5 0 1 0 0 13 6.5 6.5 0 0 0 0-13zM15.5 15.5 21 21';
  static const edit = 'M4 20h4L19 9l-4-4L4 16zM13.5 6.5l4 4';
  static const info = 'M12 3a9 9 0 1 0 0 18 9 9 0 0 0 0-18zM12 11v6M12 7.5h.01';
  static const lock = 'M5 11h14v9H5zM8 11V8a4 4 0 0 1 8 0v3';
  static const upload = 'M12 15V3M7 8l5-5 5 5M4 15v4a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2v-4';
  static const download = 'M12 3v12M7 10l5 5 5-5M4 15v4a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2v-4';
  static const globe = 'M12 3a9 9 0 1 0 0 18 9 9 0 0 0 0-18zM3 12h18M12 3c2.5 2.6 3.8 5.6 3.8 9s-1.3 6.4-3.8 9c-2.5-2.6-3.8-5.6-3.8-9S9.5 5.6 12 3z';
  static const settings =
      'M12 9a3 3 0 1 0 0 6 3 3 0 0 0 0-6zM19.4 15a1.7 1.7 0 0 0 .3 1.8l.1.1a2 2 0 1 1-2.8 2.8l-.1-.1a1.7 1.7 0 0 0-1.8-.3 1.7 1.7 0 0 0-1 1.5V21a2 2 0 1 1-4 0v-.1a1.7 1.7 0 0 0-1.1-1.5 1.7 1.7 0 0 0-1.8.3l-.1.1a2 2 0 1 1-2.8-2.8l.1-.1a1.7 1.7 0 0 0 .3-1.8 1.7 1.7 0 0 0-1.5-1H3a2 2 0 1 1 0-4h.1a1.7 1.7 0 0 0 1.5-1.1 1.7 1.7 0 0 0-.3-1.8l-.1-.1a2 2 0 1 1 2.8-2.8l.1.1a1.7 1.7 0 0 0 1.8.3H9a1.7 1.7 0 0 0 1-1.5V3a2 2 0 1 1 4 0v.1a1.7 1.7 0 0 0 1 1.5 1.7 1.7 0 0 0 1.8-.3l.1-.1a2 2 0 1 1 2.8 2.8l-.1.1a1.7 1.7 0 0 0-.3 1.8V9a1.7 1.7 0 0 0 1.5 1H21a2 2 0 1 1 0 4h-.1a1.7 1.7 0 0 0-1.5 1z';
  static const sun = 'M12 4V2M12 22v-2M4 12H2M22 12h-2M6.3 6.3 4.9 4.9M19.1 19.1l-1.4-1.4M6.3 17.7l-1.4 1.4M19.1 4.9l-1.4 1.4M12 7a5 5 0 1 0 0 10 5 5 0 0 0 0-10z';
  static const moon = 'M20 14.5A8 8 0 1 1 9.5 4a6.5 6.5 0 0 0 10.5 10.5z';
  static const device = 'M7 2h10a2 2 0 0 1 2 2v16a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2zM11 18h2';
  static const home = 'M3 11 12 3l9 8v9a1 1 0 0 1-1 1h-5v-6H9v6H4a1 1 0 0 1-1-1z';

  // Fill glyphs
  static const flame = 'M12 1.5c1 4.2 6.5 7 6.5 13a6.5 6.5 0 0 1-13 0c0-3.3 1.8-5.2 3.3-6.7.3 2.2 1.3 3.4 2.6 3.9C10.6 8.3 11.2 4.6 12 1.5z';
  static const flameCore = 'M12 11c.6 2 3 3 3 5.5a3 3 0 0 1-6 0c0-1.6 1-2.4 1.7-3 .2.8.6 1.3 1 1.5.1-1.6-.2-2.8.3-4z';

  // Habit glyphs (Today)
  static const run = 'M3 12h4l3-8 4 16 3-8h4';
  static const water = 'M12 3c3 4 6 7 6 11a6 6 0 0 1-12 0c0-4 3-7 6-11z';
  static const meditate = 'M12 3v2M12 19v2M5 12H3M21 12h-2M7 7 5.6 5.6M18.4 18.4 17 17M7 17l-1.4 1.4M18.4 5.6 17 7M12 8a4 4 0 1 0 0 8 4 4 0 0 0 0-8z';
}

/// One searchable entry of the reward icon library.
class QuestifyLibraryIcon {
  const QuestifyLibraryIcon(this.id, this.label, this.tags, this.path);
  final String id;
  final String label;
  final String tags;
  final String path;

  bool matches(String query) {
    final q = query.trim().toLowerCase();
    return q.isEmpty || '$label $tags'.toLowerCase().contains(q);
  }
}

/// The 32-icon reward library behind "More" on New reward. The first 7 are
/// the presets shown in the grid.
abstract final class QuestifyIconLibrary {
  static const presetCount = 7;

  static const all = <QuestifyLibraryIcon>[
    QuestifyLibraryIcon('coffee', 'Coffee', 'drink cafe cup food', 'M4 8h12v6a5 5 0 0 1-5 5H9a5 5 0 0 1-5-5zM16 10h2a2 2 0 0 1 0 4h-2M8 3v2M12 3v2'),
    QuestifyLibraryIcon('tv', 'TV', 'show series watch stream fun', 'M3 7h18v12H3zM8 3l4 4 4-4'),
    QuestifyLibraryIcon('game', 'Games', 'gaming play console fun', 'M7 7h10a5 5 0 0 1 0 10H7A5 5 0 0 1 7 7zM8 10v4M6 12h4M15.5 11h.01M17.5 13h.01'),
    QuestifyLibraryIcon('book', 'Book', 'read reading study', 'M4 5h6a2 2 0 0 1 2 2v12H6a2 2 0 0 1-2-2zM20 5h-6a2 2 0 0 0-2 2v12h6a2 2 0 0 0 2-2z'),
    QuestifyLibraryIcon('food', 'Pizza', 'food eat meal treat snack', 'M4 6c5-2 11-2 16 0L12 21zM9 10h.01M14 12h.01M11 15h.01'),
    QuestifyLibraryIcon('music', 'Music', 'song concert listen fun', 'M9 18V5l11-2v13M9 18a3 3 0 1 1-6 0 3 3 0 0 1 6 0zM20 16a3 3 0 1 1-6 0 3 3 0 0 1 6 0z'),
    QuestifyLibraryIcon('trip', 'Trip', 'travel mountain hike outdoors vacation', 'M3 19l6-10 4 6 3-4 5 8z'),
    QuestifyLibraryIcon('gift', 'Gift', 'present surprise buy shopping', 'M3 9h18v3H3zM5 12v8h14v-8M12 9v11M12 9S10 3 7.5 4.5 9 9 12 9zM12 9s2-6 4.5-4.5S15 9 12 9z'),
    QuestifyLibraryIcon(
      'cake',
      'Cake',
      'food dessert sweet treat birthday',
      'M4 21h16v-8H4zM4 16c2 0 2-1.5 4-1.5s2 1.5 4 1.5 2-1.5 4-1.5 2 1.5 4 1.5M12 9v4M12 5.5c.8 0 1.5-.7 1.5-1.5 0-1-1.5-2.5-1.5-2.5S10.5 3 10.5 4c0 .8.7 1.5 1.5 1.5z',
    ),
    QuestifyLibraryIcon('icecream', 'Ice cream', 'food dessert sweet treat summer', 'M7 11a5 5 0 0 1 10 0zM7 11l5 11 5-11'),
    QuestifyLibraryIcon('beer', 'Drink', 'drink beer bar pub night out', 'M5 6h10v14H5zM15 9h2a2 2 0 0 1 2 2v4a2 2 0 0 1-2 2h-2M8 10v6M12 10v6'),
    QuestifyLibraryIcon('wine', 'Wine', 'drink dinner date night out', 'M8 3h8l-1 7a3 3 0 0 1-6 0zM12 13v8M8 21h8'),
    QuestifyLibraryIcon('movie', 'Movie', 'cinema film watch fun', 'M3 8h18v12H3zM3 8l3-5h4l-3 5M10 8l3-5h4l-3 5'),
    QuestifyLibraryIcon('headphones', 'Headphones', 'music podcast listen audio', 'M4 18v-6a8 8 0 0 1 16 0v6M4 15h3v6H4zM17 15h3v6h-3z'),
    QuestifyLibraryIcon('camera', 'Camera', 'photo hobby travel', 'M3 8h4l2-3h6l2 3h4v12H3zM12 10a4 4 0 1 0 0 8 4 4 0 0 0 0-8z'),
    QuestifyLibraryIcon('shirt', 'Clothes', 'shopping buy fashion shirt', 'M8 3 3 6l2 4 2-1v12h10V9l2 1 2-4-5-3a4 4 0 0 1-8 0z'),
    QuestifyLibraryIcon('bag', 'Shopping', 'buy shopping store bag', 'M5 8h14l-1.2 11.2a2 2 0 0 1-2 1.8H8.2a2 2 0 0 1-2-1.8zM9 8V6a3 3 0 0 1 6 0v2'),
    QuestifyLibraryIcon(
      'bike',
      'Bike',
      'ride cycling outdoors sport',
      'M2 17.5a3.5 3.5 0 1 0 7 0 3.5 3.5 0 1 0-7 0zM15 17.5a3.5 3.5 0 1 0 7 0 3.5 3.5 0 1 0-7 0zM5.5 17.5 9 9h6l3.5 8.5M12 17.5 9 9M14 6h3',
    ),
    QuestifyLibraryIcon('ball', 'Sport', 'sport ball game play', 'M12 3a9 9 0 1 0 0 18 9 9 0 0 0 0-18zM3 12h18M12 3c3 3 3 15 0 18M12 3c-3 3-3 15 0 18'),
    QuestifyLibraryIcon('spa', 'Self-care', 'relax spa leaf calm wellness', 'M5 19c0-9 5-14 14-14 0 9-5 14-14 14zM5 19l7-7'),
    QuestifyLibraryIcon('bed', 'Sleep in', 'sleep nap rest bed lazy', 'M3 18V7M3 14h18v4M21 14v-2a3 3 0 0 0-3-3h-7v5M5 11h3'),
    QuestifyLibraryIcon('moon', 'Night', 'night sleep rest evening', 'M20 14.5A8 8 0 1 1 9.5 4a6.5 6.5 0 0 0 10.5 10.5z'),
    QuestifyLibraryIcon('star', 'Star', 'special favorite award', 'M12 3l2.7 5.6 6.1.9-4.4 4.3 1 6.1L12 17l-5.4 2.9 1-6.1L3.2 9.5l6.1-.9z'),
    QuestifyLibraryIcon('heart', 'Heart', 'love date partner self-care', 'M12 20s-8-4.6-8-10.5A4.5 4.5 0 0 1 12 7a4.5 4.5 0 0 1 8 2.5C20 15.4 12 20 12 20z'),
    QuestifyLibraryIcon('phone', 'Phone', 'screen time scroll social app', 'M7 2h10v20H7zM11 18h2'),
    QuestifyLibraryIcon('laptop', 'Laptop', 'tech gadget computer buy', 'M5 5h14v10H5zM2 19h20'),
    QuestifyLibraryIcon(
      'palette',
      'Art',
      'art paint craft hobby creative',
      'M12 3a9 9 0 1 0 0 18c1 0 1.5-.8 1.5-1.5 0-1.2-1-1.5-1-2.5s.8-1.5 2-1.5H17a4 4 0 0 0 4-4c0-4.7-4-8.5-9-8.5zM7.5 11h.01M10 7.5h.01M14.5 7.5h.01',
    ),
    QuestifyLibraryIcon('plane', 'Flight', 'travel plane vacation trip', 'M10 14 3 12l1-2 7 1 4-6h3l-2 7 5 2-1 2-5-1-3 6H9l1-7z'),
    QuestifyLibraryIcon('car', 'Road trip', 'car drive travel trip', 'M4 16v-4l2-5h12l2 5v4zM4 16v3M20 16v3M7.5 13h.01M16.5 13h.01'),
    QuestifyLibraryIcon('tent', 'Camping', 'camp outdoors travel nature', 'M3 20 12 4l9 16zM12 4v16M9 20l3-6 3 6'),
    QuestifyLibraryIcon('clock', 'Free time', 'time off break hour rest', 'M12 3a9 9 0 1 0 0 18 9 9 0 0 0 0-18zM12 7v5l3 2'),
    QuestifyLibraryIcon('trophy', 'Trophy', 'goal win achievement award', 'M7 4h10v5a5 5 0 0 1-10 0zM7 6H4a3 3 0 0 0 3 4M17 6h3a3 3 0 0 1-3 4M12 14v4M8 21h8M9 18h6'),
  ];

  static List<QuestifyLibraryIcon> get presets => all.sublist(0, presetCount);

  static QuestifyLibraryIcon byId(String id) => all.firstWhere((i) => i.id == id, orElse: () => all.first);

  static List<QuestifyLibraryIcon> search(String query) => all.where((i) => i.matches(query)).toList(growable: false);
}
