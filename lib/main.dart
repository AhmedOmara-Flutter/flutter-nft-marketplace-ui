import 'package:flutter/material.dart';
import 'package:nft_marketplace_ui/src/src.dart';

void main() => runApp(const ArtifyApp());



/// --------------------
/// PLACEHOLDERS
/// --------------------
class ImagePlaceholder extends StatelessWidget {
  final double height;
  final double radius;
  final Color color;
  final Widget? child;

  const ImagePlaceholder({
    super.key,
    required this.height,
    this.radius = 24,
    this.color = const Color(0xFFE6E7E1),
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: child ??
          const Center(
            child: Icon(Icons.image_outlined, size: 32, color: Color(0xFF9A9A9A)),
          ),
    );
  }
}

class CirclePlaceholder extends StatelessWidget {
  final double size;
  const CirclePlaceholder({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xFFE6E7E1),
      ),
      child: const Center(
        child: Icon(Icons.person, size: 16, color: Color(0xFF9A9A9A)),
      ),
    );
  }
}

