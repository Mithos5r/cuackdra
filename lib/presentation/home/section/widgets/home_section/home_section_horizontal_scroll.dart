import 'package:flutter/widgets.dart';

class HomeSectionHorizontalScroll extends StatelessWidget {
  const HomeSectionHorizontalScroll({super.key, required this.children});

  final Iterable<Widget> Function(
    BoxConstraints constraints,
    double standardWidth,
  )
  children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(width: 16),
                ...children(constraints, (constraints.maxWidth * 0.55)),
                const SizedBox(width: 16),
              ],
            ),
          ),
        );
      },
    );
  }
}
