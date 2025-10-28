import 'dart:async';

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

import '../../../../common/widgets/atoms/app_button.dart';
import '../../../../common/widgets/atoms/gap.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _localError;

  final _loginSchema = l.schema({
    'email': l.string().email().required(),
    'password': l.string().min(6).required(),
  });

  Future<void> _login() async {
    final result = _loginSchema.validateSchema({
      'email': _emailController.text,
      'password': _passwordController.text,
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
        .signIn(
          email: _emailController.text,
          password: _passwordController.text,
        );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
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
          onPressed: () => Navigator.pop(context),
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
                'Hey,\nWelcome \nback',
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
                isPassword: true,
              ),
              const Gap(12),
              AlertText(text: _localError ?? authState.error),
              const Gap(6),
              Text(
                'Forgot Password?',
                style: textStyles.bodyMedium?.copyWith(
                  color: customColors.foregroundNormal,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.right,
              ),
              const Gap(24),
              AppButton(
                label: 'Login',
                onPressed: _login,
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
                    text: 'Don\'t have an account? ',
                    style: textStyles.bodyMedium?.copyWith(
                      color: customColors.foregroundNormal,
                    ),
                    children: [
                      TextSpan(
                        text: 'Sign up',
                        style: textStyles.bodyMedium?.copyWith(
                          color: customColors.foregroundStrong,
                          fontWeight: FontWeight.bold,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            context.replace('/signup');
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
