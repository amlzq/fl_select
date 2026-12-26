import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../select_theme.dart';
import 'constants.dart';

/// Position of the selection control relative to the label.
enum SelectControlAffinity {
  /// Before the label in reading order.
  leading,

  /// After the label in reading order.
  trailing,
}

/// Theme configuration for the list tile, including toggle builders.
@immutable
class SelectListTileTheme with Diagnosticable {
  const SelectListTileTheme({
    this.selectedColor,
    this.textColor,
    this.tileColor,
    this.selectedTileColor,
    this.labelStyle,
    this.sublabelStyle,
    this.controlAffinity,
    this.radioBuilder,
    this.checkboxBuilder,
  });

  /// Overrides the default value of the selected color.
  final Color? selectedColor;

  /// Overrides the default value of the text color.
  final Color? textColor;

  /// Overrides the default value of the tile color.
  final Color? tileColor;

  /// Overrides the default value of the selected tile color.
  final Color? selectedTileColor;

  /// Overrides the default value of the label style.
  final TextStyle? labelStyle;

  /// Overrides the default value of the sublabel style.
  final TextStyle? sublabelStyle;

  /// Overrides the default placement (leading for standard lists and
  /// trailing for cascading lists). Null inherits the surrounding theme.
  final SelectControlAffinity? controlAffinity;

  /// Overrides the default value of the radio builder.
  final ToggleWidgetBuilder? radioBuilder;

  /// Overrides the default value of the checkbox builder.
  final ToggleWidgetBuilder? checkboxBuilder;

  /// Returns a copy of this theme with the given fields replaced.
  SelectListTileTheme copyWith({
    Color? selectedColor,
    Color? textColor,
    Color? tileColor,
    Color? selectedTileColor,
    TextStyle? labelStyle,
    TextStyle? sublabelStyle,
    SelectControlAffinity? controlAffinity,
    ToggleWidgetBuilder? radioBuilder,
    ToggleWidgetBuilder? checkboxBuilder,
  }) {
    return SelectListTileTheme(
      selectedColor: selectedColor ?? this.selectedColor,
      textColor: textColor ?? this.textColor,
      tileColor: tileColor ?? this.tileColor,
      selectedTileColor: selectedTileColor ?? this.selectedTileColor,
      labelStyle: labelStyle ?? this.labelStyle,
      sublabelStyle: sublabelStyle ?? this.sublabelStyle,
      controlAffinity: controlAffinity ?? this.controlAffinity,
      radioBuilder: radioBuilder ?? this.radioBuilder,
      checkboxBuilder: checkboxBuilder ?? this.checkboxBuilder,
    );
  }

  /// Returns a new theme where non-null fields from [other] override the
  /// corresponding fields of this theme.
  SelectListTileTheme merge(SelectListTileTheme? other) {
    if (other == null) {
      return this;
    }
    return SelectListTileTheme(
      selectedColor: other.selectedColor ?? selectedColor,
      textColor: other.textColor ?? textColor,
      tileColor: other.tileColor ?? tileColor,
      selectedTileColor: other.selectedTileColor ?? selectedTileColor,
      labelStyle: other.labelStyle ?? labelStyle,
      sublabelStyle: other.sublabelStyle ?? sublabelStyle,
      controlAffinity: other.controlAffinity ?? controlAffinity,
      radioBuilder: other.radioBuilder ?? radioBuilder,
      checkboxBuilder: other.checkboxBuilder ?? checkboxBuilder,
    );
  }

  static SelectListTileTheme of(BuildContext context) {
    return SelectTheme.of(context).listTileTheme;
  }

  /// Linearly interpolates between two list tile themes.
  static SelectListTileTheme lerp(
    SelectListTileTheme? a,
    SelectListTileTheme? b,
    double t,
  ) {
    if (identical(a, b) && a != null) {
      return a;
    }
    return SelectListTileTheme(
      selectedColor: Color.lerp(a?.selectedColor, b?.selectedColor, t),
      textColor: Color.lerp(a?.textColor, b?.textColor, t),
      tileColor: Color.lerp(a?.tileColor, b?.tileColor, t),
      selectedTileColor: Color.lerp(
        a?.selectedTileColor,
        b?.selectedTileColor,
        t,
      ),
      labelStyle: TextStyle.lerp(a?.labelStyle, b?.labelStyle, t),
      sublabelStyle: TextStyle.lerp(a?.sublabelStyle, b?.sublabelStyle, t),
      controlAffinity: t < 0.5 ? a?.controlAffinity : b?.controlAffinity,
      radioBuilder: t < 0.5 ? a?.radioBuilder : b?.radioBuilder,
      checkboxBuilder: t < 0.5 ? a?.checkboxBuilder : b?.checkboxBuilder,
    );
  }

  @override
  int get hashCode => Object.hash(
    selectedColor,
    textColor,
    tileColor,
    selectedTileColor,
    labelStyle,
    sublabelStyle,
    controlAffinity,
    radioBuilder,
    checkboxBuilder,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is SelectListTileTheme &&
        other.selectedColor == selectedColor &&
        other.textColor == textColor &&
        other.tileColor == tileColor &&
        other.selectedTileColor == selectedTileColor &&
        other.labelStyle == labelStyle &&
        other.sublabelStyle == sublabelStyle &&
        other.controlAffinity == controlAffinity &&
        other.radioBuilder == radioBuilder &&
        other.checkboxBuilder == checkboxBuilder;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
      EnumProperty<SelectControlAffinity>(
        'controlAffinity',
        controlAffinity,
        defaultValue: null,
      ),
    );
  }
}
