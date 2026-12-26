import 'package:fl_select/fl_select.dart';
import 'package:fl_select/src/select/widgets/list_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  for (final mode in SelectionMode.values) {
    testWidgets('$mode list control placement and theme overrides', (
      tester,
    ) async {
      final entry = SelectTextEntry<dynamic>(id: 'a', name: 'Apple');
      final control = find.byType(
        mode == SelectionMode.single ? Radio<int> : Checkbox,
      );
      for (final affinity in [
        null,
        SelectControlAffinity.leading,
        SelectControlAffinity.trailing,
      ]) {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: SelectTheme(
                data: SelectThemeData(
                  listTileTheme: SelectListTileTheme(controlAffinity: affinity),
                ),
                child: SelectListView(
                  entries: [entry],
                  selectionMode: mode,
                  onChanged: (_, _) {},
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(
          tester.getCenter(control).dx <
              tester.getCenter(find.text('Apple')).dx,
          affinity != SelectControlAffinity.trailing,
        );
      }
    });
  }
}
