import 'package:flutter/material.dart';
import 'package:salondespa/core/l10n/app_localizations.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/spa_button.dart';

/// Dialog prompting user to create an account or continue without one.
class AccountPromptDialog extends StatelessWidget {
  const AccountPromptDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Dialog(
      backgroundColor:
          isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.person_add_rounded,
                color: Colors.white,
                size: 32,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            // Title
            Text(
              l10n.accountPromptTitle,
              style: AppTextStyles.headlineSmall(
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.md),
            // Message
            Text(
              l10n.accountPromptMessage,
              style: AppTextStyles.bodyMedium(
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            // Create account button
            SpaButton(
              label: l10n.createAccount,
              icon: Icons.person_add_rounded,
              onPressed: () => Navigator.of(context).pop(true),
              width: double.infinity,
            ),
            const SizedBox(height: AppSpacing.md),
            // Continue without account
            SpaButton(
              label: l10n.continueWithoutAccount,
              onPressed: () => Navigator.of(context).pop(false),
              isOutlined: true,
              width: double.infinity,
            ),
          ],
        ),
      ),
    );
  }
}
