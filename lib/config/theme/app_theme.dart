import 'package:material_ui/material_ui.dart';

const Color _customColor = Color(0x033B32BE);

List<Color> _colorThemes = [
  _customColor,
  Colors.blue,
  Colors.teal,
  Colors.yellow,
  Colors.green,
  Colors.orange,
];

class AppTheme {
  final int selectedColor;

  new({this.selectedColor = 0})
  :assert(selectedColor >= 0 && selectedColor<= _colorThemes.length-1, "El color debe estar entre 0 y ${_colorThemes.length}");

  ThemeData theme() {
    return ThemeData(
      //useMaterial3: false,
      colorSchemeSeed: _colorThemes[selectedColor],
      //brightness: Brightness.dark
    );
  }
}
