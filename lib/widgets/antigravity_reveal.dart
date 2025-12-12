import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

enum AntigravityDirection {
  left,
  right,
  top,
  bottom,
  none,
}

enum AntigravityStyle {
  slide,
  fadeScale,
}

class AntigravityReveal extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final AntigravityDirection direction;
  final double distance;
  final AntigravityStyle style;
  final bool useScale;

  const AntigravityReveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 800),
    this.direction = AntigravityDirection.bottom,
    this.distance = 30.0,
    this.style = AntigravityStyle.slide,
    this.useScale = false,
  });

  @override
  State<AntigravityReveal> createState() => _AntigravityRevealState();
}

class _AntigravityRevealState extends State<AntigravityReveal>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  bool _isVisible = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 1.0, curve: Curves.easeOutQuad),
      ),
    );

    // Calculate offset based on direction
    Offset beginOffset = Offset.zero;
    switch (widget.direction) {
      case AntigravityDirection.left:
        beginOffset = Offset(-widget.distance, 0);
        break;
      case AntigravityDirection.right:
        beginOffset = Offset(widget.distance, 0);
        break;
      case AntigravityDirection.top:
        beginOffset = Offset(0, -widget.distance);
        break;
      case AntigravityDirection.bottom:
        beginOffset = Offset(0, widget.distance);
        break;
      case AntigravityDirection.none:
        beginOffset = Offset.zero;
        break;
    }

    // Convert pixel distance to fractional offset roughly if needed,
    // but SlideTransition works with fractional offset of the child size.
    // For specific pixel distance, Transform.translate is better.
    // However, the request asked for "Slide in".
    // Let's use Transform.translate for pixel perfect distance control
    // combined with an animation that goes from 1.0 to 0.0 (offset multiplier).
    
    // Actually, SlideTransition is easier if we accept that 'distance' is relative.
    // But for "gentle float", pixel offset is often more predictable than percentage.
    // Let's stick to Transform.translate for precise 'distance'.
    
    // We will animate a value from 1 to 0
    // Then multiply the beginOffset by that value.
  }
  
  // Re-thinking: Standard SlideTransition uses offset relative to child size.
  // 0.1 means 10% of width/height.
  // If we want fixed pixel distance, we should use Transform.translate.
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onVisibilityChanged(VisibilityInfo info) {
    if (info.visibleFraction > 0.1 && !_isVisible) {
      _isVisible = true;
      Future.delayed(widget.delay, () {
        if (mounted) {
          _controller.forward();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: widget.key ?? UniqueKey(),
      onVisibilityChanged: _onVisibilityChanged,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          // Opacity
          Widget animatedChild = Opacity(
            opacity: _opacityAnimation.value,
            child: widget.child,
          );

          // Scale
          if (widget.useScale || widget.style == AntigravityStyle.fadeScale) {
             // For fadeScale, usually scale from 0.8 or 0.9 to 1.0
             double scale = 0.9 + (0.1 * _controller.value);
             // If useScale is explicit, maybe full scale? 
             // Request says "Fade + scale-up for cards". 
             // Let's do 0.95 -> 1.0 for subtle effect, or 0.8 -> 1.0
             
             // Let's define curve for scale
             final scaleVal = Curves.easeOutBack.transform(_controller.value);
             scale = 0.8 + (0.2 * scaleVal);
             
             animatedChild = Transform.scale(
               scale: scale,
               child: animatedChild,
             );
          }

          // Slide
          if (widget.direction != AntigravityDirection.none) {
             double slideVal = 1.0 - Curves.easeOutQuart.transform(_controller.value);
             double dx = 0;
             double dy = 0;
             
             switch (widget.direction) {
                case AntigravityDirection.left:
                  dx = -widget.distance * slideVal;
                  break;
                case AntigravityDirection.right:
                  dx = widget.distance * slideVal;
                  break;
                case AntigravityDirection.top:
                  dy = -widget.distance * slideVal;
                  break;
                case AntigravityDirection.bottom:
                   dy = widget.distance * slideVal;
                  break;
                default:
                  break;
             }
             
             animatedChild = Transform.translate(
               offset: Offset(dx, dy),
               child: animatedChild,
             );
          }

          return animatedChild;
        },
      ),
    );
  }
}
