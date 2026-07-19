import 'package:flutter/material.dart';

/// Ilustração de "estrada" no topo da Home — céu com sol e asfalto com
/// faixa tracejada, tudo desenhado com gradientes/formas (sem imagens).
class RoadBanner extends StatelessWidget {
  const RoadBanner({super.key, this.height = 230});

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFFFD98A), Color(0xFFFFB877), Color(0xFFFF7A45)],
              ),
            ),
          ),
          Positioned(
            top: 24,
            right: 32,
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFFFE27A),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFE27A).withValues(alpha: 0.7),
                    blurRadius: 40,
                    spreadRadius: 10,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: height * 0.34,
              color: const Color(0xFF3A4A44),
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: _CarSilhouette(),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: _DashedLane(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CarSilhouette extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 130,
      height: 46,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Container(
            width: 120,
            height: 30,
            decoration: BoxDecoration(
              color: const Color(0xFF2B2016),
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          Positioned(
            bottom: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _wheel(),
                const SizedBox(width: 46),
                _wheel(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _wheel() => Container(
        width: 20,
        height: 20,
        decoration: const BoxDecoration(
          color: Color(0xFFFFF8EC),
          shape: BoxShape.circle,
        ),
      );
}

class _DashedLane extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      return SizedBox(
        width: double.infinity,
        height: 4,
        child: CustomPaint(painter: _DashedLinePainter()),
      );
    });
  }
}

class _DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFFF8EC)
      ..strokeWidth = 4;
    const dashWidth = 22.0;
    const gap = 18.0;
    var startX = 0.0;
    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, size.height / 2),
        Offset(startX + dashWidth, size.height / 2),
        paint,
      );
      startX += dashWidth + gap;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
