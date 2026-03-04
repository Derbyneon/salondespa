import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:salondespa/core/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/snackbar_helper.dart';
import '../../../core/widgets/gradient_scaffold.dart';
import '../../../core/widgets/spa_button.dart';
import '../../../core/router/app_router.dart';
import '../providers/auth_provider.dart';
import '../widgets/auth_form_field.dart';

/// Login screen with email/password and forgot password.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    final auth = context.read<AuthProvider>();
    final l10n = AppLocalizations.of(context)!;

    final success = await auth.login(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );

    if (!mounted) return;

    if (success) {
      Navigator.of(context).pop(true);
    } else {
      SnackBarHelper.showError(context, l10n.loginFailed);
    }
  }

  void _forgotPassword() {
    Navigator.of(context).pushNamed(AppRouter.forgotPassword);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return GradientScaffold(
      appBar: AppBar(
        title: Text(
          l10n.login,
          style: AppTextStyles.headlineMedium(
            color: isDark
                ? AppColors.textPrimaryDark
                : AppColors.textPrimaryLight,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: AppSpacing.xl),
              // Logo
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Icon(
                  Icons.spa_rounded,
                  color: Colors.white,
                  size: 40,
                ),
              ).animate().fadeIn().scale(
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1.0, 1.0),
                    curve: Curves.easeOutBack,
                  ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Bold Beauty Lounge',
                style: AppTextStyles.headlineMedium(
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ).animate(delay: 100.ms).fadeIn(),
              const SizedBox(height: AppSpacing.xxl),
              // Fields
              AuthFormField(
                controller: _emailController,
                label: l10n.email,
                icon: Icons.email_rounded,
                keyboardType: TextInputType.emailAddress,
                validator: (v) =>
                    v == null || v.isEmpty ? l10n.fieldRequired : null,
              ).animate(delay: 200.ms).fadeIn().slideX(begin: -0.05),
              const SizedBox(height: AppSpacing.md),
              AuthFormField(
                controller: _passwordController,
                label: l10n.password,
                icon: Icons.lock_rounded,
                isPassword: true,
                textInputAction: TextInputAction.done,
                validator: (v) =>
                    v == null || v.isEmpty ? l10n.fieldRequired : null,
              ).animate(delay: 300.ms).fadeIn().slideX(begin: -0.05),
              const SizedBox(height: AppSpacing.sm),
              // Forgot password
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _forgotPassword,
                  child: Text(
                    l10n.forgotPassword,
                    style: AppTextStyles.bodySmall(
                      color: isDark
                          ? AppColors.primaryLight
                          : AppColors.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Submit
              Consumer<AuthProvider>(
                builder: (context, auth, _) {
                  return SpaButton(
                    label: l10n.login,
                    icon: Icons.login_rounded,
                    onPressed: _login,
                    isLoading: auth.isLoading,
                    width: double.infinity,
                  );
                },
              ).animate(delay: 400.ms).fadeIn().slideY(begin: 0.1),
              const SizedBox(height: AppSpacing.lg),
              // Register link
              TextButton(
                onPressed: () {
                  Navigator.of(context).pushReplacementNamed('/register');
                },
                child: RichText(
                  text: TextSpan(
                    text: '${l10n.noAccount} ',
                    style: AppTextStyles.bodyMedium(
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                    ),
                    children: [
                      TextSpan(
                        text: l10n.createAccount,
                        style: AppTextStyles.labelMedium(
                          color: isDark
                              ? AppColors.primaryLight
                              : AppColors.primary,
                        ),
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
