import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:salondespa/core/l10n/app_localizations.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/snackbar_helper.dart';
import '../../../core/widgets/gradient_scaffold.dart';
import '../../../core/widgets/spa_button.dart';
import '../providers/auth_provider.dart';
import '../widgets/auth_form_field.dart';

/// Forgot Password screen.
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final email = _emailController.text.trim();
    final auth = context.read<AuthProvider>();
    final l10n = AppLocalizations.of(context)!;

    final success = await auth.resetPassword(email);

    if (!mounted) return;

    if (success) {
      SnackBarHelper.showSuccess(context, l10n.passwordResetSent);
      // Optional: pop after a short delay so user can read message
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) Navigator.of(context).pop();
      });
    } else {
      SnackBarHelper.showError(context, l10n.registrationFailed); // generic fail or handle specifically ? Let AuthProvider show via SnackBar? No, Auth provider sets _error maybe? Wait, our login returns bool. we'll stick to generic or just showing nothing for fail since Firebase may not want to reveal if email exists. But we show sent if success.
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return GradientScaffold(
      appBar: AppBar(
        title: Text(
          l10n.resetPasswordTitle,
          style: AppTextStyles.headlineMedium(
            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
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
              // Icon
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Icon(
                  Icons.mark_email_read_rounded,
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
                l10n.appName,
                style: AppTextStyles.headlineMedium(
                  color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                ),
              ).animate(delay: 100.ms).fadeIn(),
              const SizedBox(height: AppSpacing.lg),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: Text(
                  l10n.resetPasswordSubtitle,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMedium(
                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                  ),
                ),
              ).animate(delay: 200.ms).fadeIn(),
              const SizedBox(height: AppSpacing.xxl),
              
              // Email Field
              AuthFormField(
                controller: _emailController,
                label: l10n.email,
                icon: Icons.email_rounded,
                keyboardType: TextInputType.emailAddress,
                validator: (v) {
                  if (v == null || v.isEmpty) return l10n.fieldRequired;
                  if (!v.contains('@')) return l10n.invalidEmail;
                  return null;
                },
              ).animate(delay: 300.ms).fadeIn().slideX(begin: -0.05),
              const SizedBox(height: AppSpacing.xl),
              
              // Submit Button
              Consumer<AuthProvider>(
                builder: (context, auth, _) {
                  return SpaButton(
                    label: l10n.sendResetLink,
                    icon: Icons.send_rounded,
                    onPressed: _submit,
                    isLoading: auth.isLoading,
                    width: double.infinity,
                  );
                },
              ).animate(delay: 400.ms).fadeIn().slideY(begin: 0.1),
              
              const SizedBox(height: AppSpacing.lg),
              
              // Back to login
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text(
                  l10n.backToLogin,
                  style: AppTextStyles.bodyMedium(
                     color: isDark ? AppColors.primaryLight : AppColors.primary,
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
