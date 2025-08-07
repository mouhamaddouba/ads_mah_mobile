import 'package:hooks_riverpod/hooks_riverpod.dart';

final colorsProvider = Provider.autoDispose<List<String>>(
  (ref) => [
    '#FF15AAFE',
    '#FFE32636',
    '#FFE52B50',
    '#FFFFBF00',
    '#FF9966CC',
    '#FF008000',
    '#FF3B444B',
    '#FFA52A2A',
    '#FFFDEE00',
    '#FFFF2052',
    '#FF007FFF',
    '#FF1E4D2B',
    '#FF00CC99',
    '#FF2A52BE',
    '#FFE34234',
    '#FF002E63',
    '#FFFF8C00',
    '#FF560319',
    '#FFFFA812',
  ],
);
