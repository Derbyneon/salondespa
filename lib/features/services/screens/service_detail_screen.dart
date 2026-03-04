import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:salondespa/core/l10n/app_localizations.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../../core/widgets/spa_button.dart';
import '../models/spa_service.dart';
import '../widgets/service_info_row.dart';

/// Service detail screen with hero image and booking CTA.
class ServiceDetailScreen extends StatelessWidget {
  const ServiceDetailScreen({
    super.key,
    required this.service,
  });

  final SpaService service;

  /// Helper to resolve a localization key to its string value.
  String _resolveKey(AppLocalizations l10n, String key) {
    switch (key) {
      case 'massageName':
        return l10n.massageName;
      case 'massageDesc':
        return l10n.massageDesc;
      case 'facialName':
        return l10n.facialName;
      case 'facialDesc':
        return l10n.facialDesc;
      case 'hammamName':
        return l10n.hammamName;
      case 'hammamDesc':
        return l10n.hammamDesc;
      case 'manicureName':
        return l10n.manicureName;
      case 'manicureDesc':
        return l10n.manicureDesc;
      default:
        return key;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Hero image app bar
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            leading: Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: CircleAvatar(
                backgroundColor: Colors.black.withValues(alpha: 0.3),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_rounded,
                      color: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'service_${service.id}',
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      service.imagePath,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        child: const Center(
                          child: Icon(Icons.spa_rounded,
                              size: 60, color: AppColors.primary),
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.4),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Content
          SliverToBoxAdapter(
            child: Container(
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.backgroundDark
                    : AppColors.backgroundLight,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppSpacing.radiusXl),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      _resolveKey(l10n, service.nameKey),
                      style: AppTextStyles.headlineLarge(
                        color: isDark
                            ? AppColors.textPrimaryDark
                            : AppColors.textPrimaryLight,
                      ),
                    ).animate().fadeIn(duration: 400.ms),
                    const SizedBox(height: AppSpacing.lg),
                    // Info rows
                    ServiceInfoRow(
                      icon: Icons.access_time_rounded,
                      label: l10n.duration,
                      value: l10n.minutes(service.durationMinutes),
                    ).animate(delay: 100.ms).fadeIn().slideX(begin: -0.1),
                    ServiceInfoRow(
                      icon: Icons.payments_rounded,
                      label: l10n.price,
                      value: l10n.currency(service.priceAmount),
                    ).animate(delay: 200.ms).fadeIn().slideX(begin: -0.1),
                    const SizedBox(height: AppSpacing.lg),
                    const Divider(),
                    const SizedBox(height: AppSpacing.lg),
                    // Description
                    Text(
                      _resolveKey(l10n, service.descriptionKey),
                      style: AppTextStyles.bodyLarge(
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight,
                      ),
                    ).animate(delay: 300.ms).fadeIn(),
                    const SizedBox(height: AppSpacing.xl),
                    // CTA
                    SpaButton(
                      label: l10n.bookNow,
                      icon: Icons.calendar_month_rounded,
                      onPressed: () {
                        Navigator.of(context).pushNamed(
                          AppRouter.booking,
                          arguments: service,
                        );
                      },
                      width: double.infinity,
                    ).animate(delay: 400.ms).fadeIn().slideY(begin: 0.2),
                    const SizedBox(height: AppSpacing.xl),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
