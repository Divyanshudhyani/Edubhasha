import 'package:flutter/material.dart';

enum LogoShape {
  circle,
  roundedRectangle,
  rectangle,
  diamond,
  hexagon,
}

class AppLogo extends StatelessWidget {
  final double size;
  final Color? backgroundColor;
  final bool showBackground;
  final LogoShape shape;

  const AppLogo({
    super.key,
    this.size = 60,
    this.backgroundColor,
    this.showBackground = true,
    this.shape = LogoShape.circle,
  });

  @override
  Widget build(BuildContext context) {
    if (showBackground) {
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: backgroundColor ?? const Color(0xFF7aa2f7),
          borderRadius: _getBorderRadius(),
          boxShadow: [
            BoxShadow(
              color: (backgroundColor ?? const Color(0xFF7aa2f7)).withOpacity(0.3),
              blurRadius: 20,
              spreadRadius: 5,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: _getBorderRadius(),
          child: Image.asset(
            'assets/image.png',
            width: size,
            height: size,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                Icons.chat_bubble_outline,
                size: size * 0.5,
                color: Colors.white,
              );
            },
          ),
        ),
      );
    } else {
      return Image.asset(
        'assets/image.png',
        width: size,
        height: size,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Icon(
            Icons.chat_bubble_outline,
            size: size,
            color: const Color(0xFF7aa2f7),
          );
        },
      );
    }
  }

  BorderRadius _getBorderRadius() {
    switch (shape) {
      case LogoShape.circle:
        return BorderRadius.circular(size / 2);
      case LogoShape.roundedRectangle:
        return BorderRadius.circular(size / 4);
      case LogoShape.rectangle:
        return BorderRadius.circular(size / 8);
      case LogoShape.diamond:
        return BorderRadius.zero; // Will be handled by transform
      case LogoShape.hexagon:
        return BorderRadius.circular(size / 6);
    }
  }

  Widget _buildWithShape(Widget child) {
    if (shape == LogoShape.diamond) {
      return Transform.rotate(
        angle: 0.785398, // 45 degrees in radians
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: backgroundColor ?? const Color(0xFF7aa2f7),
            borderRadius: BorderRadius.circular(size / 8),
            boxShadow: [
              BoxShadow(
                color: (backgroundColor ?? const Color(0xFF7aa2f7)).withOpacity(0.3),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(size / 8),
            child: child,
          ),
        ),
      );
    }
    return child;
  }
}
