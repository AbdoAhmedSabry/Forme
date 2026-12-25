import 'package:flutter/widgets.dart';

abstract final class Breakpoints {
  static const expanded = 900.0;
}

extension ResponsiveContext on BuildContext {
  bool get isExpanded => MediaQuery.sizeOf(this).width >= Breakpoints.expanded;
}
