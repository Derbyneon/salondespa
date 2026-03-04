import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../features/settings/providers/settings_provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../constants/app_text_styles.dart';

/// Compact language toggle widget (FR / EN).
class LocaleSwitch extends StatelessWidget {
  const LocaleSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final bool isFr = settings.locale.languageCode == 'fr';
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xs),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.surfaceDark
            : AppColors.dividerLight,
        borderRadius: BorderRadius.circular(AppSpacing.radiusRound),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildChip(
            context,
            label: 'FR',
            isSelected: isFr,
            onTap: () => settings.setLocale(const Locale('fr')),
          ),
          const SizedBox(width: AppSpacing.xs),
          _buildChip(
            context,
            label: 'EN',
            isSelected: !isFr,
            onTap: () => settings.setLocale(const Locale('en')),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(
    BuildContext context, {
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          gradient: isSelected ? AppColors.primaryGradient : null,
          borderRadius: BorderRadius.circular(AppSpacing.radiusRound),
        ),
        child: Text(
          label,
          style: AppTextStyles.labelSmall(
            color: isSelected ? Colors.white : null,
          ),
        ),
      ),
    );
  }
}
