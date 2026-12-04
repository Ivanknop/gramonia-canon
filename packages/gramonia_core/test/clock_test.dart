import 'package:flutter_test/flutter_test.dart';
import 'package:gramonia_core/gramonia_core.dart';

/// Un reloj fijo, como el que usa cada juego en sus tests.
class _FixedClock implements Clock {
  _FixedClock(this.time);

  DateTime time;

  @override
  DateTime now() => time;
}

void main() {
  test('dateKey: aaaa-mm-dd, con ceros', () {
    expect(dateKey(DateTime(2026, 3, 7)), '2026-03-07');
  });

  test('dateKey usa la hora local: un minuto después de medianoche ya es '
      'el día siguiente', () {
    expect(dateKey(DateTime(2026, 12, 31, 23, 59)), '2026-12-31');
    expect(dateKey(DateTime(2027, 1, 1, 0, 1)), '2027-01-01');
  });

  test('el reloj se puede cambiar en los tests', () {
    final clock = _FixedClock(DateTime(2026, 11, 23, 10));
    expect(dateKey(clock.now()), '2026-11-23');
    clock.time = clock.time.add(const Duration(days: 1));
    expect(dateKey(clock.now()), '2026-11-24');
  });

  test('SystemClock da la hora de ahora', () {
    final before = DateTime.now();
    final now = const SystemClock().now();
    expect(now.isBefore(before), isFalse);
  });
}
