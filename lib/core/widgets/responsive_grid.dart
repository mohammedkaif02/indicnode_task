import 'package:flutter/material.dart';
import 'package:indicnode_task/core/theme/app_spacing.dart';

class ResponsiveServiceGrid extends StatelessWidget {
  const ResponsiveServiceGrid({
    super.key,
    required this.children,
    this.spacing = AppSpacing.md,
  });

  final List<Widget> children;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTwoColumn = constraints.maxWidth >= AppSpacing.tabletBreakpoint;

        if (!isTwoColumn) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (int i = 0; i < children.length; i++) ...[
                children[i],
                if (i < children.length - 1) SizedBox(height: spacing),
              ],
            ],
          );
        }

        // Two-column staggered-friendly layout using paired rows
        final rows = <Widget>[];
        for (int i = 0; i < children.length; i += 2) {
          final first = children[i];
          final second = i + 1 < children.length ? children[i + 1] : null;

          rows.add(
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: first),
                SizedBox(width: spacing),
                Expanded(child: second ?? const SizedBox.shrink()),
              ],
            ),
          );
          if (i + 2 < children.length) {
            rows.add(SizedBox(height: spacing));
          }
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: rows,
        );
      },
    );
  }
}
