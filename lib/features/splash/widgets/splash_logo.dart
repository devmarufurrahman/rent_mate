import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:rent_mate/core/utils/constants/image_path.dart';
import '../controller/splash_controller.dart';

class SplashLogo extends GetView<SplashController> {
  const SplashLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller.logoController,
      builder: (context, child) {
        return Opacity(
          opacity: controller.logoOpacity.value,
          child: Transform.scale(
            scale: controller.logoScale.value,
            child: SvgPicture.asset(ImagePath.logo),
          ),
        );
      },
    );
  }
}

class RoofPainter extends CustomPainter {
  final Color color;

  RoofPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    path.moveTo(0, size.height);
    path.lineTo(size.width / 2, 0);
    path.lineTo(size.width - 15, size.height - 10);

    path.moveTo(size.width - 25, size.height - 18);
    path.lineTo(size.width - 25, size.height - 40);
    path.lineTo(size.width - 10, size.height - 40);
    path.lineTo(size.width - 10, size.height - 25);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
