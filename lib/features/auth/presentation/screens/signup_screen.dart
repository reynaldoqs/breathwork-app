import 'package:ai_breathing_app/app/theme/app_theme_helper.dart';
import 'package:ai_breathing_app/common/utils/validation_utils.dart';
import 'package:ai_breathing_app/common/widgets/atoms/alert_text.dart';
import 'package:ai_breathing_app/common/widgets/atoms/custom_input.dart';
import 'package:ai_breathing_app/core/providers/auth_provider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:luthor/luthor.dart';
import 'package:password_strength_checker/password_strength_checker.dart';

import '../../../../common/widgets/atoms/app_button.dart';
import '../../../../common/widgets/atoms/gap.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _signupSchema = l
      .schema({
        'email': l.string().email().required(),
        'password': l.string().min(6).required(),
      })
      .custom((data) {
        final map = data as Map<String, dynamic>?;
        if (map?['password'] != map?['confirmPassword']) {
          return false;
        }
        return true;
      }, message: 'Passwords do not match');

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final passNotifier = ValueNotifier<PasswordStrength?>(null);

  String? _localError;

  Future<void> _signup() async {
    final result = _signupSchema.validateSchema({
      'email': _emailController.text,
      'password': _passwordController.text,
      'confirmPassword': _confirmPasswordController.text,
    });

    if (!result.isValid) {
      setState(() => _localError = ValidationUtils.getErrorMessage(result));
      return;
    }
    setState(() {
      _localError = null;
    });

    await ref
        .read(authProvider.notifier)
        .signUp(
          email: _emailController.text,
          password: _passwordController.text,
        );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    passNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<AppCustomColors>()!;
    final textStyles = Theme.of(context).textTheme;
    final authState = ref.watch(authProvider);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: HugeIcon(
            icon: HugeIcons.strokeRoundedArrowLeft01,
            color: customColors.foregroundStrong,
          ),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Let\'s get \nstarted',
                style: textStyles.displayMedium?.copyWith(
                  color: customColors.foregroundStrong,
                  fontWeight: FontWeight.w900,
                  height: 1,
                ),
                textAlign: TextAlign.left,
              ),
              const Gap(48),
              CustomInput(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                hintText: 'Email',
                icon: HugeIcons.strokeRoundedMail02,
              ),
              const Gap(12),
              CustomInput(
                controller: _passwordController,
                keyboardType: TextInputType.visiblePassword,
                hintText: 'Password',
                icon: HugeIcons.strokeRoundedLockPassword,
                onChanged: (value) {
                  passNotifier.value = PasswordStrength.calculate(text: value);
                },
                isPassword: true,
              ),
              const Gap(4),
              PasswordStrengthChecker(
                strength: passNotifier,
                configuration: PasswordStrengthCheckerConfiguration(
                  height: 10,
                  showStatusWidget: true,
                  hasBorder: false,
                  leftToRight: true,
                  statusMargin: const EdgeInsets.only(bottom: 12),
                  statusWidgetAlignment: MainAxisAlignment.end,
                ),
              ),
              CustomInput(
                controller: _confirmPasswordController,
                keyboardType: TextInputType.visiblePassword,
                hintText: 'Confirm Password',
                icon: HugeIcons.strokeRoundedLockPassword,
                isPassword: true,
              ),
              const Gap(16),
              AlertText(text: _localError ?? authState.error),
              const Gap(16),
              AppButton(
                label: 'Sign Up',
                onPressed: _signup,
                size: AppButtonSize.lg,
                variant: AppButtonVariant.primary,
                isLoading: authState.isLoading,
              ),
              const Gap(24),
              Text(
                'Or continue with',
                style: textStyles.bodyMedium?.copyWith(
                  color: customColors.foregroundNormal,
                ),
                textAlign: TextAlign.center,
              ),
              const Gap(24),
              AppButton(
                label: 'Google',
                onPressed: () {},
                size: AppButtonSize.lg,
                variant: AppButtonVariant.outline,
                icon: HugeIcons.strokeRoundedGoogle,
              ),
              const Gap(24),
              Center(
                child: RichText(
                  text: TextSpan(
                    text: 'Already have an account? ',
                    style: textStyles.bodyMedium?.copyWith(
                      color: customColors.foregroundNormal,
                    ),
                    children: [
                      TextSpan(
                        text: 'Login',
                        style: textStyles.bodyMedium?.copyWith(
                          color: customColors.foregroundStrong,
                          fontWeight: FontWeight.bold,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            context.replace('/signin');
                          },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
