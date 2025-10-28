import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/common/utils/breathwork_icon_helper.dart';
import 'package:ai_breathing_app/common/widgets/atoms/app_button.dart';
import 'package:ai_breathing_app/core/domain/entities/breathwork.dart';
import 'package:ai_breathing_app/features/breathwork/presentation/providers/breathwork_session_provider.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:ai_breathing_app/features/breathwork/domain/entities/breathwork_session.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BreathworkCircleAnimation extends ConsumerStatefulWidget {
  const BreathworkCircleAnimation({super.key});

  @override
  ConsumerState<BreathworkCircleAnimation> createState() =>
      _BreathworkCircleAnimationState();
}

class _BreathworkCircleAnimationState
    extends ConsumerState<BreathworkCircleAnimation>
    with TickerProviderStateMixin {
  late AnimationController _breathingController;
  late AnimationController _rotationController;
  late AnimationController _distortionController;
  late AnimationController _textAnimationController;

  late Animation<double> _breathing;
  late Animation<double> _rotation;
  late Animation<double> _distortion;
  late Animation<double> _textFade;
  late Animation<double> _textScale;

  BreathworkPhase _currentPhase = BreathworkPhase.ready;
  int _previousPhaseIndex = -1;
  bool _isPaused = false;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    // Manual breathing animation with fixed duration (2 seconds)
    _breathingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // Slow rotation animation (15 seconds cycle - faster for better performance)
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 15),
    )..repeat();

    // Distortion animation (6 seconds cycle - faster for better performance)
    _distortionController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();

    // Text animation controller (500ms for smooth transitions)
    _textAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..forward();

    _breathing = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _breathingController, curve: Curves.easeInOut),
    );

    _rotation = Tween<double>(begin: 0.0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _rotationController, curve: Curves.linear),
    );

    _distortion = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _distortionController, curve: Curves.easeInOut),
    );

    // Text fade animation (0 to 1)
    _textFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _textAnimationController,
        curve: Curves.easeInOut,
      ),
    );

    // Text scale animation (0.8 to 1.0 for subtle pop effect)
    _textScale = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _textAnimationController,
        curve: Curves.easeOutBack,
      ),
    );
  }

  void _expand({int? durationSeconds}) {
    if (durationSeconds != null) {
      _breathingController.duration = Duration(seconds: durationSeconds);
    }
    // Don't start animation if paused, just update duration
    if (!_isPaused) {
      _breathingController.forward(from: 0.0);
    }
  }

  void _contract({int? durationSeconds}) {
    if (durationSeconds != null) {
      _breathingController.duration = Duration(seconds: durationSeconds);
    }
    // Don't start animation if paused, just update duration
    if (!_isPaused) {
      _breathingController.reverse(from: 1.0);
    }
  }

  void _hold() {
    // Just stop the breathing animation, keep rotation and distortion running
    _breathingController.stop();
  }

  void _handleSessionStateChange(BreathworkSession? session) {
    if (session == null) {
      _resetAnimation();
      return;
    }

    // Handle status changes
    if (session.status == BreathworkSessionStatus.running) {
      _handleRunningState(session);
    } else if (session.status == BreathworkSessionStatus.paused) {
      _handlePausedState();
    } else if (session.status == BreathworkSessionStatus.completed) {
      _handleCompletedState();
    } else if (session.status == BreathworkSessionStatus.idle) {
      _resetAnimation();
    }
  }

  void _handleRunningState(BreathworkSession session) {
    final currentPhaseIndex = session.currentPhaseIndex;
    final breathwork = session.currentBreathwork;

    if (currentPhaseIndex >= breathwork.phases.length) return;

    // Resume all animations if coming from paused state
    if (_isPaused) {
      setState(() {
        _isPaused = false;
      });
      
      // Resume background animations
      if (!_rotationController.isAnimating) {
        _rotationController.repeat();
      }
      if (!_distortionController.isAnimating) {
        _distortionController.repeat();
      }
      
      // Resume breathing animation based on current phase
      final phase = breathwork.phases[currentPhaseIndex];
      if (phase.phase == BreathworkPhase.inhale) {
        _breathingController.forward(from: _breathingController.value);
      } else if (phase.phase == BreathworkPhase.exhale) {
        _breathingController.reverse(from: _breathingController.value);
      }
      // Hold phase doesn't need to resume breathing animation
    }

    // Check if phase changed
    if (currentPhaseIndex != _previousPhaseIndex) {
      _previousPhaseIndex = currentPhaseIndex;
      final phase = breathwork.phases[currentPhaseIndex];

      // Animate text transition only if not paused
      if (!_isPaused) {
        _textAnimationController.reset();
        _textAnimationController.forward();
      }

      setState(() {
        _currentPhase = phase.phase;
      });

      // Execute animation based on phase type (will respect pause state)
      if (phase.phase == BreathworkPhase.inhale) {
        _expand(durationSeconds: phase.duration);
      } else if (phase.phase == BreathworkPhase.hold) {
        _hold();
      } else if (phase.phase == BreathworkPhase.exhale) {
        _contract(durationSeconds: phase.duration);
      }
    }
  }

  void _handlePausedState() {
    setState(() {
      _isPaused = true;
    });
    // Stop all animations but preserve their current values
    _breathingController.stop();
    _rotationController.stop();
    _distortionController.stop();
  }

  void _handleCompletedState() {
    setState(() {
      _currentPhase = BreathworkPhase.completed;
      _isPaused = false;
    });
    _breathingController.stop();
    _rotationController.stop();
    _distortionController.stop();
  }

  void _resetAnimation() {
    setState(() {
      _isPaused = false;
      _currentPhase = BreathworkPhase.ready;
      _previousPhaseIndex = -1;
    });
    _breathingController.reset();
    _rotationController.repeat();
    _distortionController.repeat();
  }

  @override
  void dispose() {
    _breathingController.dispose();
    _rotationController.dispose();
    _distortionController.dispose();
    _textAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // React to session state changes
    ref.listen<BreathworkSessionState>(breathworkSessionProvider, (
      previous,
      next,
    ) {
      _handleSessionStateChange(next.currentSession);
    });

    final customColors = Theme.of(context).extension<AppCustomColors>()!;

    return AspectRatio(
      aspectRatio: 1,
      child: Center(
        child: AnimatedBuilder(
          animation: Listenable.merge([_breathing, _rotation, _distortion]),
          builder: (context, child) {
            return Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: const Size(400, 400),
                  painter: _BreathingRingsPainter(
                    breathingValue: _breathing.value,
                    rotationValue: _rotation.value,
                    distortionValue: _distortion.value,
                    customColors: customColors,
                  ),
                ),
                // Animated text with fade and scale
                AnimatedBuilder(
                  animation: _textAnimationController,
                  builder: (context, child) {
                    return Opacity(
                      opacity: _textFade.value,
                      child: Transform.scale(
                        scale: _textScale.value,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              BreathworkHelper.getPhaseDisplayName(
                                _currentPhase,
                              ),
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: customColors.foregroundFaint,
                              ),
                            ),
                            if (_currentPhase == BreathworkPhase.completed) ...[
                              SizedBox(height: 8),
                              AppButton(
                                label: "Close session",
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                fitContent: true,
                                variant: AppButtonVariant.outline,
                                size: AppButtonSize.sm,
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _BreathingRingsPainter extends CustomPainter {
  const _BreathingRingsPainter({
    required this.breathingValue,
    required this.rotationValue,
    required this.distortionValue,
    required this.customColors,
  });

  final double breathingValue;
  final double rotationValue;
  final double distortionValue;
  final AppCustomColors customColors;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    const ringCount = 8;

    for (int i = 0; i < ringCount; i++) {
      // Calculate individual ring properties with phase shifts
      final ringPhase = (i / ringCount) * 2 * math.pi;
      // Use breathing value directly from custom curve (no additional sine transformation)
      final breathingPhase =
          (breathingValue - 0.5) * 2; // Convert 0-1 to -1 to 1 range
      final distortionPhase = math.sin(
        distortionValue * 2 * math.pi + ringPhase * 0.5,
      );

      // Graduated ring scaling: inner rings (higher i) expand less
      // Outer rings: 0.9 + (breathingPhase * 0.2) = 0.7 to 1.1 range
      // Inner rings: 0.9 + (breathingPhase * 0.05) = 0.85 to 0.95 range
      final expansionFactor = 0.2 - (i / ringCount * 0.15); // 0.2 to 0.05
      final ringScale = 0.9 + (breathingPhase * expansionFactor);

      // Individual ring rotation
      final ringRotation = rotationValue + (i * 0.1);

      // Dynamic opacity based on breathing and ring index
      final baseOpacity = 0.08 + (i * 0.04);
      final breathingOpacity = baseOpacity * (0.8 + breathingPhase.abs() * 0.5);

      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2 + (breathingPhase.abs() * 1.0)
        ..color = customColors.foregroundStrong.withValues(
          alpha: breathingOpacity.clamp(0.0, 0.3),
        );

      // Dynamic ring spacing based on breathing phase
      // When inhaling (breathingPhase > 0): rings spread apart (larger spacing)
      // When exhaling (breathingPhase < 0): rings come closer (smaller spacing)
      // Range: 6 (exhale) to 10 (inhale)
      final dynamicSpacing = 8.0 + (breathingPhase * 2.0);

      // Base radius with breathing effect and dynamic spacing
      // Adjusted base size using 0.45 multiplier
      final baseRadius = (size.width * 0.45) - (i * dynamicSpacing);
      final animatedRadius = baseRadius * ringScale;

      final path = Path();

      // Reduced angle increment from 0.02 to 0.015 for smoother, more organic paths
      for (double angle = 0; angle < 2 * math.pi; angle += 0.015) {
        // Multiple distortion layers for organic movement
        final primaryDistortion =
            math.sin(angle * 4 + ringPhase) * 2.0 * (1 + distortionPhase * 0.5);
        final secondaryDistortion =
            math.cos(angle * 6 + ringRotation) * 1.0 * distortionPhase;
        final breathingDistortion = math.sin(angle * 2) * breathingPhase * 1.5;

        final totalDistortion =
            primaryDistortion + secondaryDistortion + breathingDistortion;

        // Apply rotation to the angle
        final rotatedAngle = angle + ringRotation;

        final x =
            center.dx +
            math.cos(rotatedAngle) * (animatedRadius + totalDistortion);
        final y =
            center.dy +
            math.sin(rotatedAngle) * (animatedRadius + totalDistortion);

        if (angle == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      path.close();

      // Add subtle glow effect for inner rings
      if (i < 5) {
        final glowPaint = Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3.0
          ..color = customColors.foregroundStrong.withValues(
            alpha: breathingOpacity * 0.25,
          )
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.0);
        canvas.drawPath(path, glowPaint);
      }

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    if (oldDelegate is! _BreathingRingsPainter) return true;
    return oldDelegate.breathingValue != breathingValue ||
        oldDelegate.rotationValue != rotationValue ||
        oldDelegate.distortionValue != distortionValue;
  }
}
