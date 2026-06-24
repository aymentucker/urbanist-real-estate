import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class MockMapBackground extends StatelessWidget {
  const MockMapBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _MockMapPainter(),
      child: const SizedBox.expand(),
    );
  }
}

class _MockMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final background = Paint()..color = const Color(0xFFE9ECEB);
    canvas.drawRect(Offset.zero & size, background);

    final waterPaint = Paint()..color = const Color(0xFFDFF4F5);
    final parkPaint = Paint()..color = AppColors.mapGreen.withOpacity(.85);
    final roadPaint = Paint()
      ..color = Colors.white.withOpacity(.95)
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round;
    final roadThinPaint = Paint()
      ..color = Colors.white.withOpacity(.9)
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    canvas.drawOval(Rect.fromLTWH(-70, size.height * .84, 260, 120), waterPaint);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(35, size.height * .76, 100, 92), const Radius.circular(26)), parkPaint);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(size.width * .74, size.height * .35, 52, 62), const Radius.circular(26)), parkPaint);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(size.width * .82, size.height * .68, 90, 80), const Radius.circular(26)), parkPaint);

    final roads = <List<Offset>>[
      [Offset(size.width * .02, size.height * .12), Offset(size.width * .9, size.height * .12)],
      [Offset(size.width * .12, 0), Offset(size.width * .18, size.height)],
      [Offset(size.width * .40, 0), Offset(size.width * .38, size.height)],
      [Offset(size.width * .62, 0), Offset(size.width * .64, size.height)],
      [Offset(size.width * .86, 0), Offset(size.width * .70, size.height)],
      [Offset(0, size.height * .30), Offset(size.width, size.height * .24)],
      [Offset(0, size.height * .48), Offset(size.width, size.height * .51)],
      [Offset(0, size.height * .66), Offset(size.width, size.height * .62)],
      [Offset(0, size.height * .83), Offset(size.width, size.height * .78)],
      [Offset(size.width * .04, size.height * .03), Offset(size.width * .32, size.height * .30), Offset(size.width * .16, size.height * .56), Offset(size.width * .46, size.height * .78)],
      [Offset(size.width * .98, size.height * .18), Offset(size.width * .66, size.height * .40), Offset(size.width * .86, size.height * .58)],
    ];

    for (final road in roads) {
      final path = Path()..moveTo(road.first.dx, road.first.dy);
      for (var i = 1; i < road.length; i++) {
        path.lineTo(road[i].dx, road[i].dy);
      }
      canvas.drawPath(path, road.length > 2 ? roadThinPaint : roadPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
