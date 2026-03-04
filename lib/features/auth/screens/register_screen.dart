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
import '../providers/auth_provider.dart';
import '../widgets/auth_form_field.dart';

/// Registration screen with form validation and Firebase Auth.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    final auth = context.read<AuthProvider>();
    final l10n = AppLocalizations.of(context)!;

    final success = await auth.register(
      email: _emailController.text.trim(),
      password: _passwordController.text,
      fullName: _nameController.text.trim(),
    );

    if (!mounted) return;

    if (success) {
      Navigator.of(context).pop(true);
    } else if (auth.error != null) {
      SnackBarHelper.showError(context, _resolveError(l10n, auth.error!));
    }
  }

  String _resolveError(AppLocalizations l10n, String errorKey) {
    switch (errorKey) {
      case 'weakPassword':
        return l10n.weakPassword;
      case 'emailInUse':
        return l10n.emailInUse;
      case 'invalidEmail':
        return l10n.invalidEmail;
      case 'registrationFailed':
        return l10n.registrationFailed;
      default:
        return l10n.registrationFailed;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return GradientScaffold(
      appBar: AppBar(
        title: Text(
          l10n.register,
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Icon(
                    Icons.person_add_rounded,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ).animate().fadeIn().scale(
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1.0, 1.0),
                    curve: Curves.easeOutBack,
                  ),
              const SizedBox(height: AppSpacing.xl),
              // Fields
              AuthFormField(
                controller: _nameController,
                label: l10n.fullName,
                icon: Icons.person_rounded,
                validator: (v) =>
                    v == null || v.isEmpty ? l10n.fieldRequired : null,
              ).animate(delay: 100.ms).fadeIn().slideX(begin: -0.05),
              const SizedBox(height: AppSpacing.md),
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
              ).animate(delay: 200.ms).fadeIn().slideX(begin: -0.05),
              const SizedBox(height: AppSpacing.md),
              AuthFormField(
                controller: _passwordController,
                label: l10n.password,
                icon: Icons.lock_rounded,
                isPassword: true,
                validator: (v) {
                  if (v == null || v.isEmpty) return l10n.fieldRequired;
                  if (v.length < 6) return l10n.weakPassword;
                  return null;
                },
              ).animate(delay: 300.ms).fadeIn().slideX(begin: -0.05),
              const SizedBox(height: AppSpacing.md),
              AuthFormField(
                controller: _confirmPasswordController,
                label: l10n.confirmPassword,
                icon: Icons.lock_rounded,
                isPassword: true,
                textInputAction: TextInputAction.done,
                validator: (v) {
                  if (v != _passwordController.text) {
                    return l10n.passwordMismatch;
                  }
                  return null;
                },
              ).animate(delay: 400.ms).fadeIn().slideX(begin: -0.05),
              const SizedBox(height: AppSpacing.xl),
              // Submit
              Consumer<AuthProvider>(
                builder: (context, auth, _) {
                  return SpaButton(
                    label: l10n.createAccount,
                    icon: Icons.arrow_forward_rounded,
                    onPressed: _register,
                    isLoading: auth.isLoading,
                    width: double.infinity,
                  );
                },
              ).animate(delay: 500.ms).fadeIn().slideY(begin: 0.1),
              const SizedBox(height: AppSpacing.lg),
              // Login link
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.of(context).pushReplacementNamed('/login');
                  },
                  child: RichText(
                    text: TextSpan(
                      text: '${l10n.alreadyHaveAccount} ',
                      style: AppTextStyles.bodyMedium(
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight,
                      ),
                      children: [
                        TextSpan(
                          text: l10n.login,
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
