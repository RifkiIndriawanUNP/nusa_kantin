import 'package:flutter/widgets.dart';

/// Kelas ukuran jendela berdasarkan lebar layar.
///
/// * compact  : lebar < 600
/// * medium   : 600 <= lebar < 840
/// * expanded : lebar >= 840
enum WindowSize {
  compact,
  medium,
  expanded;

  static WindowSize fromWidth(double width) {
    if (width < 600) return WindowSize.compact;
    if (width < 840) return WindowSize.medium;
    return WindowSize.expanded;
  }
}

/// Menentukan [WindowSize] dari lebar layar memakai `MediaQuery.sizeOf`.
WindowSize windowSizeOf(BuildContext context) =>
    WindowSize.fromWidth(MediaQuery.sizeOf(context).width);
