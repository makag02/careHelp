// ignore: file_names
import 'dart:math';

import 'package:flutter/material.dart';

/// Circular checklist progress widget.
///
/// This widget is used to visually show how many checklist items
/// have been checked off.
class ChecklistProgressCircle extends StatelessWidget {
  /// Number of checklist items that are checked.
  final int checkedCount;

  /// Total number of checklist items.
  final int totalCount;

  /// Width and height of the circular progress widget.
  final double size;

  /// Thickness of the circular progress ring.
  final double strokeWidth;

  const ChecklistProgressCircle({
    super.key,
    required this.checkedCount,
    required this.totalCount,
    this.size = 56,
    this.strokeWidth = 6,
  });

  @override
  Widget build(BuildContext context) {
    // Calculate progress as a value from 0.0 to 1.0.
    // If totalCount is 0, use 0.0 to avoid dividing by zero.
    final progress = totalCount == 0 ? 0.0 : checkedCount / totalCount;

    return SizedBox(
      width: size,
      height: size,

      child: CustomPaint(
        painter: _ChecklistProgressPainter(
          progress: progress,

          // Uses theme colors so the widget matches the app design.
          backgroundColor: Theme.of(
            context,
          ).colorScheme.surfaceContainerHighest,
          progressColor: Theme.of(context).colorScheme.primary,

          strokeWidth: strokeWidth,
        ),

        // This puts "checked/total" text in the center of the circle.
        child: Center(
          child: Text(
            '$checkedCount/$totalCount',
            style: Theme.of(context).textTheme.labelMedium,
          ),
        ),
      ),
    );
  }
}

/// Painter that draws the circular checklist progress ring.
///
/// It draws two shapes:
/// 1. A full background circle.
/// 2. A partial arc showing checklist completion progress.
class _ChecklistProgressPainter extends CustomPainter {
  /// Progress value from 0.0 to 1.0.
  final double progress;

  /// Color for the full background circle.
  final Color backgroundColor;

  /// Color for the completed progress arc.
  final Color progressColor;

  /// Thickness of the circle and arc lines.
  final double strokeWidth;

  const _ChecklistProgressPainter({
    required this.progress,
    required this.backgroundColor,
    required this.progressColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Find the center point of the available drawing area.
    final center = size.center(Offset.zero);

    // Calculate radius so the stroke stays inside the widget bounds.
    final radius = min(size.width, size.height) / 2 - strokeWidth / 2;

    // Paint for the full background circle.
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Paint for the completed progress arc.
    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Draw the full circle behind the progress arc.
    canvas.drawCircle(center, radius, backgroundPaint);

    // Start arc at top of circle
    const startAngle = -pi / 2;

    // Convert progress into radians.
    final sweepAngle = 2 * pi * progress.clamp(0.0, 1.0);

    // Draw the progress arc over the background circle.
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,

      // false means draw only the arc, not a pie-slice shape.
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_ChecklistProgressPainter oldDelegate) {
    // Repaint only when something that affects the drawing changes.
    return oldDelegate.progress != progress ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.progressColor != progressColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
