
import 'package:flutter/material.dart';

class ZoomOutWithOpacityWidget extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Curve curve;

  // Constructor
  const ZoomOutWithOpacityWidget({
    required this.child,
    this.duration = const Duration(seconds: 2),
    this.curve = Curves.easeInOut,
    super.key,
  });

  @override
  State<ZoomOutWithOpacityWidget> createState() => _ZoomOutWithOpacityWidgetState();
}

class _ZoomOutWithOpacityWidgetState extends State<ZoomOutWithOpacityWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();

    // Create AnimationController
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    // Create Scale Animation (0 to 1)
    _scaleAnimation = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    ));

    // Create Opacity Animation (0 to 1)
    _opacityAnimation = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    ));

    // Start animation after the widget is rendered
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Opacity(
            opacity: _opacityAnimation.value,
            child: Transform.scale(
              scale: _scaleAnimation.value,
              child: child,
            ),
          );
        },
        child: widget.child,
      ),
    );
  }
}
