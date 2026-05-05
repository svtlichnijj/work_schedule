import 'package:flutter/material.dart';

class DismissibleBackgroundBuilder extends StatelessWidget {
  final double swipeProgress;
  final DismissDirection direction;
  final Color? color;
  final Widget contentColumn;

  const DismissibleBackgroundBuilder({
    Key? key,
    required this.swipeProgress,
    this.direction = DismissDirection.startToEnd,
    this.color = Colors.red,
    this.contentColumn = const Column(),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (BuildContext context, BoxConstraints constraints) {
      EdgeInsetsGeometry marginOnly = direction == DismissDirection.startToEnd
          ? EdgeInsets.only(right: constraints.maxWidth * (1.001 - swipeProgress))
          : EdgeInsets.only(left: constraints.maxWidth * (1.001 - swipeProgress));

      return Container(
        margin: marginOnly,
        color: color,
        child: SizedBox.square(
          dimension: constraints.maxHeight,
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: contentColumn,
            ),
          ),
        ),
      );
    });
  }

  static wrapInColumn(List<Widget> children) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: children,
    );
  }
}
