import 'package:flutter/material.dart';

// ignore: must_be_immutable
class ContainerWithSpots extends StatelessWidget {
  final double height;
  final Widget child;
  final Color color;
  final List<Spot> spots;
  final bool isRadius;

  const ContainerWithSpots({
    super.key,
    required this.height,
    required this.child,
    required this.color,
    required this.spots,
    required this.isRadius,
  });

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Stack(
      children: [
        Center(
          child: Container(
            width: screenWidth,
            height: height,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                  topLeft: isRadius
                      ? const Radius.circular(50)
                      : const Radius.circular(0),
                  topRight: isRadius
                      ? const Radius.circular(50)
                      : const Radius.circular(0)),
              color: color,
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 4.0,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: CustomPaint(
              painter: SpotsPainter(spots),
              child: child,
            ),
          ),
        ),
      ],
    );
  }
}

class SpotsPainter extends CustomPainter {
  final List<Spot> spots;

  SpotsPainter(this.spots);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color.fromARGB(
          32, 0, 0, 0); // You can change the color of the spots here

    // Draw the spots
    for (final spot in spots) {
      canvas.drawCircle(Offset(spot.x, spot.y), spot.radius, paint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}

class Spot {
  final double x;
  final double y;
  final double radius;

  Spot(this.x, this.y, this.radius);
}
