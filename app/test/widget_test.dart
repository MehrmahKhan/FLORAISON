import 'package:flutter_test/flutter_test.dart';

import 'package:floraison/data/sample_data.dart';

void main() {
  test('Sample garden has four plants', () {
    expect(gardenPlants.length, 4);
  });

  test('Every cross has three results between 0 and 100', () {
    for (int i = 0; i < crossResults.length; i++) {
      CrossResult cross = crossResults[i];
      expect(cross.germinated >= 0 && cross.germinated <= 100, true);
      expect(cross.survived >= 0 && cross.survived <= 100, true);
      expect(cross.flowered >= 0 && cross.flowered <= 100, true);
    }
  });
}
