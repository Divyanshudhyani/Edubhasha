import 'package:flutter/material.dart';

class WhatsAppIcon extends StatelessWidget {
  final double size;
  final Color? color;

  const WhatsAppIcon({
    super.key,
    this.size = 24.0,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: WhatsAppIconPainter(
        color: color ?? const Color(0xFF25D366),
      ),
    );
  }
}

class WhatsAppIconPainter extends CustomPainter {
  final Color color;

  WhatsAppIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    
    // Create WhatsApp icon shape
    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final radius = size.width * 0.4;
    
    // Main circle
    canvas.drawCircle(Offset(centerX, centerY), radius, paint);
    
    // Inner circle (white)
    final innerPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(centerX, centerY), radius * 0.7, innerPaint);
    
    // WhatsApp symbol
    final symbolPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    
    // Draw the phone/chat symbol
    final symbolPath = Path();
    final symbolSize = radius * 0.4;
    
    // Simple chat bubble shape
    symbolPath.moveTo(centerX - symbolSize * 0.3, centerY - symbolSize * 0.2);
    symbolPath.lineTo(centerX + symbolSize * 0.3, centerY - symbolSize * 0.2);
    symbolPath.lineTo(centerX + symbolSize * 0.3, centerY + symbolSize * 0.2);
    symbolPath.lineTo(centerX - symbolSize * 0.1, centerY + symbolSize * 0.2);
    symbolPath.lineTo(centerX - symbolSize * 0.3, centerY + symbolSize * 0.4);
    symbolPath.close();
    
    canvas.drawPath(symbolPath, symbolPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return oldDelegate is WhatsAppIconPainter && oldDelegate.color != color;
  }
}
