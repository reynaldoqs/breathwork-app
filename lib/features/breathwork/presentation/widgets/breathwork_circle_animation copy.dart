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
  late AnimationController _colorController;
  late AnimationController _particleController;

  late Animation<double> _breathing;
  late Animation<double> _rotation;
  late Animation<double> _distortion;
  late Animation<double> _textFade;
  late Animation<double> _textScale;
  late Animation<double> _colorShift;
  late Animation<double> _particleAnimation;

  bool _isAnimationStopped = false;
  BreathworkPhase _currentPhase = BreathworkPhase.ready;
  int _previousPhaseIndex = -1;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    _breathingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 15),
    )..repeat();

    _distortionController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();

    _textAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    )..forward();

    _colorController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    _breathing = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _breathingController, curve: Curves.easeInOutCubic),
    );

    _rotation = Tween<double>(begin: 0.0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _rotationController, curve: Curves.linear),
    );

    _distortion = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _distortionController, curve: Curves.easeInOutSine),
    );

    _textFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _textAnimationController,
        curve: Curves.easeInOut,
      ),
    );

    _textScale = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(
        parent: _textAnimationController,
        curve: Curves.elasticOut,
      ),
    );

    _colorShift = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _colorController, curve: Curves.linear),
    );

    _particleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _particleController, curve: Curves.linear),
    );
  }

  void _expand({int? durationSeconds}) {
    if (_isAnimationStopped) {
      _isAnimationStopped = false;
      _rotationController.duration = const Duration(seconds: 15);
      _distortionController.duration = const Duration(seconds: 6);
      _particleController.duration = const Duration(seconds: 3);
      _rotationController.repeat();
      _distortionController.repeat();
      _particleController.repeat();
    }

    if (durationSeconds != null) {
      _breathingController.duration = Duration(seconds: durationSeconds);
    }
    _breathingController.forward();
  }

  void _contract({int? durationSeconds}) {
    if (_isAnimationStopped) {
      _isAnimationStopped = false;
      _rotationController.duration = const Duration(seconds: 15);
      _distortionController.duration = const Duration(seconds: 6);
      _particleController.duration = const Duration(seconds: 3);
      _rotationController.repeat();
      _distortionController.repeat();
      _particleController.repeat();
    }

    if (durationSeconds != null) {
      _breathingController.duration = Duration(seconds: durationSeconds);
    }
    _breathingController.reverse();
  }

  void _hold() {
    if (_isAnimationStopped) {
      return;
    }
    _isAnimationStopped = true;
    _breathingController.stop();
    _rotationController.stop();
    _distortionController.stop();
    _particleController.stop();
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

    // Check if phase changed
    if (currentPhaseIndex != _previousPhaseIndex) {
      _previousPhaseIndex = currentPhaseIndex;
      final phase = breathwork.phases[currentPhaseIndex];

      _textAnimationController.reset();
      _textAnimationController.forward();

      setState(() {
        _currentPhase = phase.phase;
      });

      // Execute animation based on phase type
      if (phase.phase == BreathworkPhase.inhale) {
        _expand(durationSeconds: phase.duration);
      } else if (phase.phase == BreathworkPhase.hold) {
        _hold();
      } else if (phase.phase == BreathworkPhase.exhale) {
        _contract(durationSeconds: phase.duration);
      }
    }

    if (_isAnimationStopped && _currentPhase != BreathworkPhase.hold) {
      setState(() {
        _isAnimationStopped = false;
      });
      _rotationController.duration = const Duration(seconds: 15);
      _distortionController.duration = const Duration(seconds: 6);
      _particleController.duration = const Duration(seconds: 3);
      _rotationController.repeat();
      _distortionController.repeat();
      _particleController.repeat();
    }
  }

  void _handlePausedState() {
    setState(() {
      _isAnimationStopped = true;
    });
    _breathingController.stop();
  }

  void _handleCompletedState() {
    setState(() {
      _currentPhase = BreathworkPhase.completed;
      _isAnimationStopped = true;
    });
    _breathingController.stop();
  }

  void _resetAnimation() {
    setState(() {
      _isAnimationStopped = false;
      _currentPhase = BreathworkPhase.ready;
      _previousPhaseIndex = -1;
    });
    _breathingController.reset();
    _breathingController.value = 0.5;
    _rotationController.duration = const Duration(seconds: 30);
    _distortionController.duration = const Duration(seconds: 12);
    _particleController.duration = const Duration(seconds: 6);
    _rotationController.repeat();
    _distortionController.repeat();
    _particleController.repeat();
  }

  @override
  void dispose() {
    _breathingController.dispose();
    _rotationController.dispose();
    _distortionController.dispose();
    _textAnimationController.dispose();
    _colorController.dispose();
    _particleController.dispose();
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
    final theme = Theme.of(context);

    return AspectRatio(
      aspectRatio: 1,
      child: Center(
        child: AnimatedBuilder(
          animation: Listenable.merge([
            _breathing,
            _rotation,
            _distortion,
            _colorShift,
            _particleAnimation,
          ]),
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
                    colorShift: _colorShift.value,
                    particleValue: _particleAnimation.value,
                    customColors: customColors,
                    theme: theme,
                  ),
                ),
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
    required this.colorShift,
    required this.particleValue,
    required this.customColors,
    required this.theme,
  });

  final double breathingValue;
  final double rotationValue;
  final double distortionValue;
  final double colorShift;
  final double particleValue;
  final AppCustomColors customColors;
  final ThemeData theme;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    const ringCount = 12;
    final breathingPhase = (breathingValue - 0.5) * 2;
    final isInhaling = breathingPhase > 0;
    
    final colors = [
      theme.colorScheme.primary,
      theme.colorScheme.secondary,
      theme.colorScheme.tertiary,
    ];

    for (int i = 0; i < ringCount; i++) {
      final ringPhase = (i / ringCount) * 2 * math.pi;
      final distortionPhase = math.sin(distortionValue * 2 * math.pi + ringPhase * 0.5);
      
      final innerRingFactor = (i / ringCount);
      final outerRingFactor = 1.0 - innerRingFactor;
      
      final scaleMultiplier = isInhaling ? 0.4 : 0.25;
      final scaleIntensity = 0.3 + (outerRingFactor * 0.7);
      final ringScale = 0.85 + (breathingPhase * scaleMultiplier * scaleIntensity) + (math.sin(particleValue * 2 * math.pi + ringPhase) * 0.1 * outerRingFactor);
      
      final rotationSpeed = (isInhaling ? 0.18 : 0.12) * (0.4 + outerRingFactor * 0.6);
      final ringRotation = rotationValue + (i * rotationSpeed) + (distortionPhase * 0.2 * outerRingFactor);
      
      final colorIndex = ((colorShift + (i / ringCount)) % 1.0);
      final color1 = colors[(colorIndex * colors.length).floor() % colors.length];
      final color2 = colors[((colorIndex * colors.length).floor() + 1) % colors.length];
      final colorT = (colorIndex * colors.length) % 1.0;
      final ringColor = Color.lerp(color1, color2, colorT)!;
      
      final baseOpacity = 0.12 + (i * 0.03);
      final breathingOpacityMultiplier = isInhaling ? 0.8 : 0.5;
      final breathingOpacity = baseOpacity * (0.7 + breathingPhase.abs() * breathingOpacityMultiplier);
      final pulseOpacity = math.sin(particleValue * 2 * math.pi + ringPhase) * 0.15;
      final finalOpacity = (breathingOpacity + pulseOpacity).clamp(0.0, isInhaling ? 0.6 : 0.4);

      final strokeWidthMultiplier = isInhaling ? 2.0 : 1.2;
      final strokeWidth = 2.5 + (breathingPhase.abs() * strokeWidthMultiplier) + (math.sin(particleValue * 2 * math.pi) * 0.5);
      
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..color = ringColor.withValues(alpha: finalOpacity);

      final spacingMultiplier = isInhaling ? 4.0 : 2.5;
      final dynamicSpacing = 7.0 + (breathingPhase * spacingMultiplier) + (math.cos(particleValue * 2 * math.pi) * 1.0);
      final baseRadius = (size.width * 0.48) - (i * dynamicSpacing);
      final animatedRadius = baseRadius * ringScale;

      final path = Path();

      for (double angle = 0; angle < 2 * math.pi; angle += 0.015) {
        final distortionIntensity = 0.2 + (outerRingFactor * 0.8);
        
        final primaryDistortion = math.sin(angle * 5 + ringPhase) * 3.0 * (1 + distortionPhase * 0.6) * distortionIntensity;
        final secondaryDistortion = math.cos(angle * 8 + ringRotation) * 1.5 * distortionPhase * distortionIntensity;
        final breathingDistortion = math.sin(angle * 3) * breathingPhase * 2.0 * distortionIntensity;
        final particleDistortion = math.cos(angle * 6 + particleValue * 2 * math.pi) * 1.0 * outerRingFactor;
        final spiralDistortion = math.sin(angle * 2 + rotationValue * 2) * breathingPhase * 1.2 * outerRingFactor;

        final totalDistortion = primaryDistortion + secondaryDistortion + breathingDistortion + particleDistortion + spiralDistortion;

        final rotatedAngle = angle + ringRotation;
        final x = center.dx + math.cos(rotatedAngle) * (animatedRadius + totalDistortion);
        final y = center.dy + math.sin(rotatedAngle) * (animatedRadius + totalDistortion);

        if (angle == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      path.close();

      if (i < 6) {
        final glowIntensity = isInhaling ? 0.4 : 0.2;
        final glowBlur = isInhaling ? (4.0 + breathingPhase.abs() * 3.0) : (2.0 + breathingPhase.abs() * 1.5);
        final glowPaint = Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth + (isInhaling ? 3.0 : 1.5)
          ..color = ringColor.withValues(alpha: finalOpacity * glowIntensity)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, glowBlur);
        canvas.drawPath(path, glowPaint);
      }

      canvas.drawPath(path, paint);
    }

    final particleCount = isInhaling ? 25 : 15;
    for (int i = 0; i < particleCount; i++) {
      final particleAngle = (i / particleCount) * 2 * math.pi + particleValue * 2 * math.pi;
      final particleRadiusMultiplier = isInhaling ? 25 : 15;
      final particleRadius = (size.width * 0.35) + (breathingPhase * particleRadiusMultiplier) + (math.sin(particleValue * 4 * math.pi + i) * 15);
      final particleX = center.dx + math.cos(particleAngle) * particleRadius;
      final particleY = center.dy + math.sin(particleAngle) * particleRadius;
      
      final particleOpacityMax = isInhaling ? 0.6 : 0.4;
      final particleOpacity = (0.3 + math.sin(particleValue * 2 * math.pi + i) * 0.2).clamp(0.0, particleOpacityMax);
      final particleSizeMultiplier = isInhaling ? 2.0 : 1.2;
      final particleSize = 2.0 + breathingPhase.abs() * particleSizeMultiplier;
      
      final colorIndex = ((colorShift + (i / particleCount)) % 1.0);
      final color1 = colors[(colorIndex * colors.length).floor() % colors.length];
      final color2 = colors[((colorIndex * colors.length).floor() + 1) % colors.length];
      final colorT = (colorIndex * colors.length) % 1.0;
      final particleColor = Color.lerp(color1, color2, colorT)!;

      final particlePaint = Paint()
        ..color = particleColor.withValues(alpha: particleOpacity)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5);

      canvas.drawCircle(Offset(particleX, particleY), particleSize, particlePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    if (oldDelegate is! _BreathingRingsPainter) return true;
    return oldDelegate.breathingValue != breathingValue ||
        oldDelegate.rotationValue != rotationValue ||
        oldDelegate.distortionValue != distortionValue ||
        oldDelegate.colorShift != colorShift ||
        oldDelegate.particleValue != particleValue;
  }
}
