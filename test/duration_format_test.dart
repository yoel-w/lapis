import 'package:flutter_test/flutter_test.dart';
import 'package:lapis/utils/duration_format.dart';

void main() {
  test('formats sub-minute durations as 0:ss', () {
    expect(formatDuration(0), '0:00');
    expect(formatDuration(5000), '0:05');
    expect(formatDuration(59000), '0:59');
  });

  test('formats minute-plus durations as m:ss', () {
    expect(formatDuration(60000), '1:00');
    expect(formatDuration(125000), '2:05');
  });

  test('rounds to the nearest second', () {
    expect(formatDuration(4600), '0:05');
    expect(formatDuration(4400), '0:04');
  });
}
