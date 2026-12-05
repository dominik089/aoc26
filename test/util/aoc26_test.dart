import 'package:aoc26/util/aoc_file_reader.dart';
import 'package:test/test.dart';

void main() {
  test('AocFileReader.readIntList reads the day input as integers', () {
    expect(AocFileReader.readIntList(day: 1), [
      57,
      57,
      55,
      57,
      76,
      78,
      57,
      45,
      43,
      78,
      43,
      76,
      43,
      78,
      57,
      45,
      57,
      76,
      43,
      43,
      76,
    ]);
  });
}
