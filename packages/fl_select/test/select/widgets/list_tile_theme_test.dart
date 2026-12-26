import 'package:fl_select/fl_select.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('control affinity participates in theme operations', () {
    const a = SelectListTileTheme(
      controlAffinity: SelectControlAffinity.leading,
    );
    const b = SelectListTileTheme(
      controlAffinity: SelectControlAffinity.trailing,
    );
    expect(a, isNot(b));
    expect(a.copyWith(controlAffinity: SelectControlAffinity.trailing), b);
    expect(a.copyWith().hashCode, a.hashCode);
    expect(a.merge(const SelectListTileTheme()), a);
    expect(a.merge(b), b);
    expect(SelectListTileTheme.lerp(a, b, .49), a);
    expect(SelectListTileTheme.lerp(a, b, .5), b);
  });
}
