import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:salondespa/core/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../../core/widgets/gradient_scaffold.dart';
import '../../../core/widgets/locale_switch.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/settings_provider.dart';

/// Settings screen — theme, language, account, about.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final settings = context.watch<SettingsProvider>();
    final auth = context.watch<AuthProvider>();

    return GradientScaffold(
      appBar: AppBar(
        title: Text(
          l10n.settings,
          style: AppTextStyles.headlineMedium(
            color: isDark
                ? AppColors.textPrimaryDark
                : AppColors.textPrimaryLight,
          ),
        ),
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          // ─── Theme ──────────────────────────────────────
          _SettingsSection(
            title: l10n.theme,
            children: [
              _SettingsTile(
                icon: Icons.dark_mode_rounded,
                title: l10n.darkMode,
                trailing: Switch.adaptive(
                  value: isDark,
                  onChanged: (_) => settings.toggleTheme(),
                  activeColor: AppColors.primaryLight,
                ),
              ),
            ],
          ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.05),
          const SizedBox(height: AppSpacing.md),

          // ─── Language ───────────────────────────────────
          _SettingsSection(
            title: l10n.language,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.language_rounded,
                          color: isDark
                              ? AppColors.primaryLight
                              : AppColors.primary,
                          size: 22,
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Text(
                          l10n.language,
                          style: AppTextStyles.bodyLarge(
                            color: isDark
                                ? AppColors.textPrimaryDark
                                : AppColors.textPrimaryLight,
                          ),
                        ),
                      ],
                    ),
                    const LocaleSwitch(),
                  ],
                ),
              ),
            ],
          ).animate(delay: 100.ms).fadeIn(duration: 400.ms).slideY(begin: 0.05),
          const SizedBox(height: AppSpacing.md),

          // ─── Account ────────────────────────────────────
          _SettingsSection(
            title: l10n.account,
            children: [
              if (auth.isLoggedIn) ...[
                _SettingsTile(
                  icon: Icons.person_rounded,
                  title: auth.user?.fullName ?? auth.user?.email ?? '',
                  subtitle: l10n.loggedInAs(auth.user?.email ?? ''),
                ),
                _SettingsTile(
                  icon: Icons.logout_rounded,
                  title: l10n.logout,
                  titleColor: AppColors.error,
                  onTap: () => _showLogoutDialog(context, auth, l10n),
                ),
              ] else ...[
                _SettingsTile(
                  icon: Icons.person_outline_rounded,
                  title: l10n.notLoggedIn,
                  subtitle: null,
                ),
                _SettingsTile(
                  icon: Icons.login_rounded,
                  title: l10n.login,
                  onTap: () =>
                      Navigator.of(context).pushNamed(AppRouter.login),
                ),
                _SettingsTile(
                  icon: Icons.person_add_rounded,
                  title: l10n.createAccount,
                  onTap: () =>
                      Navigator.of(context).pushNamed(AppRouter.register),
                ),
              ],
            ],
          ).animate(delay: 200.ms).fadeIn(duration: 400.ms).slideY(begin: 0.05),
          const SizedBox(height: AppSpacing.md),

          // ─── About ──────────────────────────────────────
          _SettingsSection(
            title: l10n.about,
            children: [
              _SettingsTile(
                icon: Icons.info_outline_rounded,
                title: '${l10n.version} 1.0.0',
              ),
              const _SettingsTile(
                icon: Icons.spa_rounded,
                title: 'Bold Beauty Lounge',
                subtitle: '© 2026',
              ),
            ],
          ).animate(delay: 300.ms).fadeIn(duration: 400.ms).slideY(begin: 0.05),
          const SizedBox(height: AppSpacing.xxl),
        ],
      ),
    );
  }

  void _showLogoutDialog(
    BuildContext context,
    AuthProvider auth,
    AppLocalizations l10n,
  ) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.logout),
        content: Text(l10n.logoutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              auth.logout();
              Navigator.of(ctx).pop();
            },
            child: Text(
              l10n.logout,
              style: const TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}

/// Section wrapper.
class _SettingsSection extends StatelessWidget {
  const _SettingsSection({
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(
            left: AppSpacing.md,
            bottom: AppSpacing.sm,
          ),
          child: Text(
            title.toUpperCase(),
            style: AppTextStyles.labelSmall(
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ).copyWith(letterSpacing: 1.2),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}

/// Individual settings tile.
class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.titleColor,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? titleColor;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return ListTile(
      leading: Icon(
        icon,
        color: titleColor ??
            (isDark ? AppColors.primaryLight : AppColors.primary),
        size: 22,
      ),
      title: Text(
        title,
        style: AppTextStyles.bodyLarge(
          color: titleColor ??
              (isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight),
        ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle!,
              style: AppTextStyles.bodySmall(
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
            )
          : null,
      trailing: trailing ??
          (onTap != null
              ? Icon(
                  Icons.chevron_right_rounded,
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                )
              : null),
      onTap: onTap,
    );
  }
}
