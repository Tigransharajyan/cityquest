import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';

/// Rounded rectangle with two half-circle notches cut out of the top and
/// bottom edges, like a ticket with a tear-off stub.
class TicketShape extends ShapeBorder {
  /// Creates the shape.
  ///
  /// @param stubWidth distance from the right edge to the notches
  /// @param radius corner radius
  /// @param notchRadius radius of the cut-out half circles
  const TicketShape({
    required this.stubWidth,
    this.radius = 22,
    this.notchRadius = 11,
  });

  final double stubWidth;
  final double radius;
  final double notchRadius;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  /// Builds the outline: the rounded body minus the two notch circles.
  ///
  /// @param rect area the shape fills
  /// @param textDirection unused, the shape is symmetric
  /// @return closed outline path
  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    final body = Path()
      ..addRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius)));
    final notchX = rect.right - stubWidth;
    final notches = Path()
      ..addOval(
        Rect.fromCircle(center: Offset(notchX, rect.top), radius: notchRadius),
      )
      ..addOval(
        Rect.fromCircle(
          center: Offset(notchX, rect.bottom),
          radius: notchRadius,
        ),
      );
    return Path.combine(PathOperation.difference, body, notches);
  }

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      getOuterPath(rect, textDirection: textDirection);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    // The shape only clips; the fill color comes from the Material widget.
  }

  @override
  ShapeBorder scale(double t) => TicketShape(
    stubWidth: stubWidth * t,
    radius: radius * t,
    notchRadius: notchRadius * t,
  );
}

/// Vertical dashed line between the ticket body and its stub.
class TicketDivider extends StatelessWidget {
  /// Creates the divider.
  const TicketDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 1,
      child: CustomPaint(painter: _DashedLinePainter()),
    );
  }
}

/// Paints short vertical dashes from top to bottom, leaving room for the
/// notches at both ends.
class _DashedLinePainter extends CustomPainter {
  const _DashedLinePainter();

  static const _dash = 6.0;
  static const _gap = 5.0;
  static const _endMargin = 16.0;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.inkFaint.withValues(alpha: 0.5)
      ..strokeWidth = size.width;
    var y = _endMargin;
    while (y < size.height - _endMargin) {
      final end = (y + _dash).clamp(0, size.height - _endMargin).toDouble();
      canvas.drawLine(Offset(0, y), Offset(0, end), paint);
      y += _dash + _gap;
    }
  }

  @override
  bool shouldRepaint(_DashedLinePainter oldDelegate) => false;
}
