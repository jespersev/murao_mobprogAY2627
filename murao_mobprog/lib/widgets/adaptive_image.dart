import 'package:flutter/material.dart';
import '../constants.dart';

class AdaptiveImage extends StatelessWidget {
  const AdaptiveImage({super.key, required this.source, this.fit = BoxFit.cover, this.avatar = false});
  final String source;
  final BoxFit fit;
  final bool avatar;

  Widget fallback() => ColoredBox(
    color: APP_BACKGROUND,
    child: Center(child: Icon(avatar ? Icons.person : Icons.image_outlined, color: FB_PRIMARY)),
  );

  @override
  Widget build(BuildContext context) {
    final path = source.trim();
    if (path.isEmpty) return fallback();
    if (path.startsWith('https://') || path.startsWith('http://')) {
      return Image.network(path, fit: fit, errorBuilder: (_, error, stack) => fallback());
    }
    return Image.asset(path, fit: fit, errorBuilder: (_, error, stack) => fallback());
  }
}
