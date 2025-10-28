import 'package:flutter/material.dart';

enum AnimatedEntryType { fadeIn, slideUp }

class AnimatedEntry extends StatefulWidget {
  final Widget child;
  final AnimatedEntryType type;
  final Duration duration;
  final Duration delay;
  final Curve curve;

  const AnimatedEntry({
    super.key,
    required this.child,
    this.type = AnimatedEntryType.fadeIn,
    this.duration = const Duration(milliseconds: 300),
    this.delay = Duration.zero,
    this.curve = Curves.easeIn,
  });

  @override
  State<AnimatedEntry> createState() => _AnimatedEntryState();
}

class _AnimatedEntryState extends State<AnimatedEntry>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;
  bool _showChild = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: widget.duration, vsync: this);
    _fade = CurvedAnimation(parent: _controller, curve: widget.curve);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.05),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: widget.curve));
    _startAnimation();
  }

  Future<void> _startAnimation() async {
    if (widget.delay > Duration.zero) {
      await Future.delayed(widget.delay);
    }
    if (mounted) {
      setState(() {
        _showChild = true;
      });
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_showChild) {
      return Opacity(opacity: 0, child: widget.child);
    }
    switch (widget.type) {
      case AnimatedEntryType.fadeIn:
        return FadeTransition(opacity: _fade, child: widget.child);
      case AnimatedEntryType.slideUp:
        return SlideTransition(position: _slide, child: widget.child);
    }
  }
}
