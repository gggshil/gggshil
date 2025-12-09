import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AnimatedBackground extends StatefulWidget {
  final Widget child;

  const AnimatedBackground({super.key, required this.child});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<_Bubble> _bubbles = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    // Initialize bubbles
    for (int i = 0; i < 15; i++) {
      _bubbles.add(_Bubble(_random));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background Gradient
        Container(
          decoration: const BoxDecoration(
            gradient: AppColors.backgroundGradient,
          ),
        ),
        
        // Animated Bubbles
        Positioned.fill(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return CustomPaint(
                painter: _BackgroundPainter(
                  bubbles: _bubbles,
                  animationValue: _controller.value,
                ),
              );
            },
          ),
        ),
        
        // Content
        widget.child,
      ],
    );
  }
}

class _Bubble {
  late double x;
  late double y;
  late double baseRadius; // Original radius for pulsing
  late double currentRadius;
  late double speed;
  late double theta;
  late double pulsePhase; // Random start for pulsing
  late double pulseSpeed;

  _Bubble(Random random) {
    reset(random);
    // Randomize initial position
    x = random.nextDouble();
    y = random.nextDouble();
  }

  void reset(Random random) {
    x = random.nextDouble();
    y = 1.2; // Start below screen
    baseRadius = random.nextDouble() * 50 + 20;
    currentRadius = baseRadius;
    speed = random.nextDouble() * 0.002 + 0.001;
    theta = random.nextDouble() * 2 * pi;
    pulsePhase = random.nextDouble() * 2 * pi;
    pulseSpeed = random.nextDouble() * 0.05 + 0.02;
  }

  void update() {
    y -= speed;
    x += sin(theta) * 0.001;
    theta += 0.05;

    // Pulsing effect: breathing between 0.8x and 1.2x size
    double pulse = sin(pulsePhase) * 0.2; // +/- 20%
    currentRadius = baseRadius * (1.0 + pulse);
    pulsePhase += pulseSpeed;

    if (y < -0.2) {
      // Re-initialize when off screen
      // Keep x random but reset y to bottom
      y = 1.2;
    }
  }
}

class _BackgroundPainter extends CustomPainter {
  final List<_Bubble> bubbles;
  final double animationValue;

  // Colors
  static const Color primaryBlue = Color(0xFF1E90FF); // Dodger Blue
  static const Color secondaryBlue = Color(0xFF00BFFF); // Deep Sky Blue
  static const Color accentBlue = Color(0xFF87CEFA); // Light Sky Blue
  static const Color shadowColor = Color(0xFF1A1A1A); // Dark Gray for shadow

  _BackgroundPainter({
    required this.bubbles,
    required this.animationValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Loop through bubbles
    for (var bubble in bubbles) {
      bubble.update();
      
      final dx = bubble.x * size.width;
      final dy = bubble.y * size.height;
      final center = Offset(dx, dy);

      // 1. Draw Shadow & Depth
      // Soft dark blur behind the bubble
      final shadowPaint = Paint()
        ..color = shadowColor.withOpacity(0.6)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 15);
      
      canvas.drawCircle(center, bubble.currentRadius + 5, shadowPaint);

      // 2. Main Bubble with Gradient (Glow Effect)
      // Radial gradient from Accent (center) -> Primary (mid) -> Secondary (edge)
      final gradient = RadialGradient(
        colors: [
          accentBlue.withOpacity(0.4), // Inner subtle glow
          primaryBlue.withOpacity(0.6), // Main body
          secondaryBlue.withOpacity(0.0), // Fade out at edges for soft look
        ],
        stops: const [0.0, 0.6, 1.0],
        center: Alignment(-0.3, -0.3), // Highlight offset slightly
      );

      final bubblePaint = Paint()
        ..shader = gradient.createShader(
          Rect.fromCircle(center: center, radius: bubble.currentRadius)
        );

      canvas.drawCircle(center, bubble.currentRadius, bubblePaint);
      
      // 3. Optional: Subtle overlay for "fluid" look (Stroke)
      final overlayPaint = Paint()
        ..color = accentBlue.withOpacity(0.2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);
        
      canvas.drawCircle(center, bubble.currentRadius * 0.9, overlayPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _BackgroundPainter oldDelegate) {
    return true;
  }
}
