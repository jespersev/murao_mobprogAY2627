import 'package:flutter/material.dart';
import '../constants.dart';

class PostInteractionBar extends StatelessWidget {
  const PostInteractionBar({
    super.key, required this.liked, required this.likes,
    required this.comments, required this.shares,
    required this.onLike, required this.onComment, required this.onShare,
  });

  final bool liked;
  final int likes, comments, shares;
  final VoidCallback onLike, onComment, onShare;

  Widget _action(String label, int count, Color color,
      VoidCallback callback) {
    return Expanded(
      child: TextButton(
        onPressed: callback,
        style: TextButton.styleFrom(
          foregroundColor: color,
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 8),
          tapTargetSize: MaterialTapTargetSize.padded,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomPaint(size: const Size(24, 24), painter: _InteractionIcon(label, color, label == 'Like' && liked)),
            const SizedBox(width: 4),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text('$label $count', style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w500, color: color,
                )),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      _action('Like', likes, liked ? FB_PRIMARY : TEXT_PRIMARY, onLike),
      _action('Comment', comments,
          TEXT_PRIMARY, onComment),
      _action('Share', shares, TEXT_PRIMARY, onShare),
    ]);
  }
}

class _InteractionIcon extends CustomPainter {
  const _InteractionIcon(this.kind, this.color, this.filled);
  final String kind;
  final Color color;
  final bool filled;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 24, size.height / 24);
    final pen = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final path = Path();
    if (kind == 'Like') {
      path.moveTo(12, 21);
      path.cubicTo(10, 19, 2, 13, 2, 7.8);
      path.cubicTo(2, 2.3, 8.6, 1, 12, 6);
      path.cubicTo(15.4, 1, 22, 2.3, 22, 7.8);
      path.cubicTo(22, 13, 14, 19, 12, 21);
      path.close();
      if (filled) pen.style = PaintingStyle.fill;
    } else if (kind == 'Comment') {
      path.moveTo(21, 11.5);
      path.cubicTo(21, 17, 16, 21, 10.5, 20);
      path.lineTo(3, 22);
      path.lineTo(5, 16.5);
      path.cubicTo(0, 10, 4, 2, 12, 2);
      path.cubicTo(17.5, 2, 21, 6, 21, 11.5);
      path.close();
    } else {
      path.moveTo(22, 2);
      path.lineTo(15, 22);
      path.lineTo(10, 14);
      path.lineTo(2, 9);
      path.close();
      path.moveTo(10, 14);
      path.lineTo(22, 2);
    }
    canvas.drawPath(path, pen);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _InteractionIcon oldDelegate) =>
      oldDelegate.kind != kind || oldDelegate.color != color ||
      oldDelegate.filled != filled;
}
