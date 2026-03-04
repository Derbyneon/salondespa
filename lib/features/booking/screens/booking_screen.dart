import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:salondespa/core/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/utils/snackbar_helper.dart';
import '../../../core/widgets/gradient_scaffold.dart';
import '../../../core/widgets/spa_button.dart';
import '../../auth/providers/auth_provider.dart';
import '../../auth/widgets/account_prompt_dialog.dart';
import '../../services/models/spa_service.dart';
import '../models/booking.dart';
import '../providers/booking_provider.dart';
import '../widgets/date_selector.dart';
import '../widgets/time_slot_grid.dart';

/// Booking screen — date picker, time slot selection, and confirmation.
class BookingScreen extends StatefulWidget {
  const BookingScreen({
    super.key,
    required this.service,
  });

  final SpaService service;

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  int? _selectedHour;
  bool _isConfirming = false;

  /// Resolve service name key.
  String _resolveServiceName(AppLocalizations l10n, String key) {
    switch (key) {
      case 'massageName':
        return l10n.massageName;
      case 'facialName':
        return l10n.facialName;
      case 'hammamName':
        return l10n.hammamName;
      case 'manicureName':
        return l10n.manicureName;
      default:
        return key;
    }
  }

  Future<void> _confirmBooking() async {
    if (_selectedHour == null) return;

    final l10n = AppLocalizations.of(context)!;
    final auth = context.read<AuthProvider>();
    final bookingProvider = context.read<BookingProvider>();

    // If not logged in, show account prompt
    if (!auth.isLoggedIn) {
      final shouldCreateAccount = await showDialog<bool>(
        context: context,
        builder: (_) => const AccountPromptDialog(),
      );

      // If user chose to create an account, navigate to register
      if (shouldCreateAccount == true && mounted) {
        final result = await Navigator.of(context).pushNamed('/register');
        // If registration was cancelled, still save locally
        if (result != true && mounted) {
          await _saveBooking(bookingProvider, l10n);
          return;
        }
        // After successful registration, save to Firestore
        if (mounted) {
          await _saveBooking(bookingProvider, l10n);
        }
        return;
      }
    }

    // Save the booking
    await _saveBooking(bookingProvider, l10n);
  }

  Future<void> _saveBooking(
    BookingProvider bookingProvider,
    AppLocalizations l10n,
  ) async {
    if (!mounted) return;

    setState(() => _isConfirming = true);

    final booking = Booking(
      serviceId: widget.service.id,
      serviceNameKey: widget.service.nameKey,
      date: _selectedDate,
      hour: _selectedHour!,
      priceAmount: widget.service.priceAmount,
    );

    await bookingProvider.addBooking(booking);

    if (mounted) {
      setState(() => _isConfirming = false);
      SnackBarHelper.showSuccess(context, l10n.bookingConfirmed);
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final locale = Localizations.localeOf(context).languageCode;

    return GradientScaffold(
      appBar: AppBar(
        title: Text(
          l10n.reserve,
          style: AppTextStyles.headlineMedium(
            color: isDark
                ? AppColors.textPrimaryDark
                : AppColors.textPrimaryLight,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Service summary
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              ),
              child: Row(
                children: [
                  const Icon(Icons.spa_rounded, color: Colors.white, size: 28),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _resolveServiceName(l10n, widget.service.nameKey),
                          style: AppTextStyles.labelLarge(color: Colors.white),
                        ),
                        Text(
                          '${l10n.minutes(widget.service.durationMinutes)} • ${l10n.currency(widget.service.priceAmount)}',
                          style: AppTextStyles.bodySmall(
                            color: Colors.white.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1),
            const SizedBox(height: AppSpacing.lg),

            // Date picker
            DateSelector(
              selectedDate: _selectedDate,
              onDateSelected: (date) =>
                  setState(() => _selectedDate = date),
            ).animate(delay: 200.ms).fadeIn(duration: 400.ms),
            const SizedBox(height: AppSpacing.lg),

            // Time slots
            TimeSlotGrid(
              selectedHour: _selectedHour,
              onHourSelected: (hour) =>
                  setState(() => _selectedHour = hour),
            ).animate(delay: 300.ms).fadeIn(duration: 400.ms),
            const SizedBox(height: AppSpacing.xl),

            // Summary and confirm
            if (_selectedHour != null) ...[
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color:
                      isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.bookingSummary,
                      style: AppTextStyles.labelLarge(
                        color: isDark
                            ? AppColors.textPrimaryDark
                            : AppColors.textPrimaryLight,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    _SummaryRow(
                      label: l10n.services,
                      value: _resolveServiceName(
                          l10n, widget.service.nameKey),
                    ),
                    _SummaryRow(
                      label: l10n.duration,
                      value: l10n.minutes(widget.service.durationMinutes),
                    ),
                    _SummaryRow(
                      label: l10n.selectDate,
                      value: DateFormatter.formatDate(
                        _selectedDate,
                        locale: locale,
                      ),
                    ),
                    _SummaryRow(
                      label: l10n.selectTime,
                      value: DateFormatter.formatTime(_selectedHour!),
                    ),
                    const Divider(),
                    _SummaryRow(
                      label: l10n.price,
                      value: l10n.currency(widget.service.priceAmount),
                      isBold: true,
                    ),
                  ],
                ),
              ).animate(delay: 400.ms).fadeIn().slideY(begin: 0.1),
              const SizedBox(height: AppSpacing.lg),
              SpaButton(
                label: l10n.confirmBooking,
                icon: Icons.check_rounded,
                onPressed: _confirmBooking,
                isLoading: _isConfirming,
                width: double.infinity,
              ).animate(delay: 500.ms).fadeIn(),
            ],
            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  final String label;
  final String value;
  final bool isBold;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.bodyMedium(
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
          Text(
            value,
            style: isBold
                ? AppTextStyles.price(
                    color: isDark
                        ? AppColors.primaryLight
                        : AppColors.primary,
                  )
                : AppTextStyles.labelMedium(
                    color: isDark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimaryLight,
                  ),
          ),
        ],
      ),
    );
  }
}
