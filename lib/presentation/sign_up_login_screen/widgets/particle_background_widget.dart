import 'dart:math' as math;
import 'package:flutter/material.dart';

class ParticleBackgroundWidget extends StatefulWidget {
  const ParticleBackgroundWidget({super.key});

  @override
  State<ParticleBackgroundWidget> createState() =>
      _ParticleBackgroundWidgetState();
}

class _ParticleBackgroundWidgetState extends State<ParticleBackgroundWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<_Particle> _particles;
  final math.Random _random = math.Random();

  @override
  void initState() {
    super.initState();
    _particles = List.generate(28, (_) => _Particle(_random));
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: _ParticlePainter(
            particles: _particles,
            progress: _controller.value,
          ),
          size: Size.infinite,
        );
      },
    );
  }
}

class _Particle {
  late double x;
  late double y;
  late double size;
  late double speed;
  late double phase;
  late double opacity;

  _Particle(math.Random random) {
    x = random.nextDouble();
    y = random.nextDouble();
    size = random.nextDouble() * 3 + 1;
    speed = random.nextDouble() * 0.3 + 0.1;
    phase = random.nextDouble() * math.pi * 2;
    opacity = random.nextDouble() * 0.4 + 0.1;
  }
}

class _ParticlePainter extends CustomPainter {
  final List<_Particle> particles;
  final double progress;

  _ParticlePainter({required this.particles, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in particles) {
      final t = (progress * p.speed + p.phase) % 1.0;
      final x = (p.x + math.sin(t * math.pi * 2) * 0.05) * size.width;
      final y = ((p.y - t * 0.15) % 1.0) * size.height;
      final opacity = p.opacity * (0.5 + 0.5 * math.sin(t * math.pi * 2));

      final paint = Paint()
        ..color = const Color(0xFFE8357A).withOpacity(opacity)
        ..style = PaintingStyle.fill;

      canvas.drawCircle(Offset(x, y), p.size, paint);
    }

    // Gradient orbs
    final orbPaint1 = Paint()
      ..shader =
          RadialGradient(
            colors: [const Color(0x1FE8357A), Colors.transparent],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width * 0.2, size.height * 0.25),
              radius: 180,
            ),
          );
    canvas.drawCircle(
      Offset(size.width * 0.2, size.height * 0.25),
      180,
      orbPaint1,
    );

    final orbPaint2 = Paint()
      ..shader =
          RadialGradient(
            colors: [const Color(0x1FFF6B35), Colors.transparent],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width * 0.8, size.height * 0.15),
              radius: 150,
            ),
          );
    canvas.drawCircle(
      Offset(size.width * 0.8, size.height * 0.15),
      150,
      orbPaint2,
    );
  }

  @override
  bool shouldRepaint(_ParticlePainter oldDelegate) =>
      oldDelegate.progress != progress;
}
