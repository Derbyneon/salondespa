// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Bold Beauty Lounge';

  @override
  String get tagline => 'Your wellness oasis';

  @override
  String get viewServices => 'View Services';

  @override
  String get services => 'Services';

  @override
  String get home => 'Home';

  @override
  String get bookings => 'Bookings';

  @override
  String get myBookings => 'My Bookings';

  @override
  String get settings => 'Settings';

  @override
  String get serviceDetail => 'Service Detail';

  @override
  String get duration => 'Duration';

  @override
  String get price => 'Price';

  @override
  String minutes(int count) {
    return '$count min';
  }

  @override
  String currency(int amount) {
    return '$amount dh';
  }

  @override
  String get bookNow => 'Book Now';

  @override
  String get reserve => 'Reserve';

  @override
  String get selectDate => 'Select a date';

  @override
  String get selectTime => 'Select a time slot';

  @override
  String get availableSlots => 'Available Slots';

  @override
  String get confirm => 'Confirm';

  @override
  String get confirmBooking => 'Confirm Booking';

  @override
  String get bookingConfirmed => 'Booking confirmed successfully!';

  @override
  String get bookingSummary => 'Booking Summary';

  @override
  String get noBookings => 'No bookings yet';

  @override
  String get noBookingsSubtitle => 'Book your first spa experience!';

  @override
  String get login => 'Login';

  @override
  String get register => 'Register';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get fullName => 'Full Name';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get noAccount => 'Don\'t have an account?';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get createAccount => 'Create Account';

  @override
  String get logout => 'Log Out';

  @override
  String get logoutConfirm => 'Are you sure you want to log out?';

  @override
  String get cancel => 'Cancel';

  @override
  String get continueWithoutAccount => 'Continue without account';

  @override
  String get accountPromptTitle => 'Save your booking?';

  @override
  String get accountPromptMessage =>
      'Create an account to keep your bookings safe. Otherwise, they will be saved locally and may be lost if you uninstall the app.';

  @override
  String get passwordResetSent => 'Password reset email sent!';

  @override
  String get weakPassword => 'Password is too weak';

  @override
  String get emailInUse => 'This email is already in use';

  @override
  String get invalidEmail => 'Invalid email address';

  @override
  String get passwordMismatch => 'Passwords do not match';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get loginFailed => 'Login failed. Please check your credentials.';

  @override
  String get registrationFailed => 'Registration failed. Please try again.';

  @override
  String get resetPasswordTitle => 'Reset Password';

  @override
  String get resetPasswordSubtitle =>
      'Enter your email address to receive a password reset link.';

  @override
  String get sendResetLink => 'Send Reset Link';

  @override
  String get backToLogin => 'Back to Login';

  @override
  String get theme => 'Theme';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get language => 'Language';

  @override
  String get account => 'Account';

  @override
  String get about => 'About';

  @override
  String get version => 'Version';

  @override
  String get notLoggedIn => 'Not logged in';

  @override
  String loggedInAs(String email) {
    return 'Logged in as $email';
  }

  @override
  String get featuredServices => 'Featured Services';

  @override
  String get seeAll => 'See All';

  @override
  String get availability => 'Open';

  @override
  String get rating => 'Rating';

  @override
  String get readyToRelax => 'Ready to relax?';

  @override
  String get bookNowSubtitle =>
      'Book your next spa experience and treat yourself.';

  @override
  String get massageName => 'Relaxing Massage';

  @override
  String get massageDesc =>
      'Let the stress melt away with our signature relaxing massage. Expert hands will work through tension points using premium essential oils, leaving you completely rejuvenated and at peace.';

  @override
  String get facialName => 'Facial Treatment';

  @override
  String get facialDesc =>
      'Reveal your skin\'s natural radiance with our luxurious facial treatment. Using premium products and advanced techniques including jade roller therapy, this treatment deeply cleanses, hydrates and revitalizes.';

  @override
  String get hammamName => 'Hammam';

  @override
  String get hammamDesc =>
      'Experience the centuries-old tradition of the Moroccan hammam. Steam, black soap, and exfoliation come together in this purifying ritual that leaves your skin silky smooth and your mind deeply relaxed.';

  @override
  String get manicureName => 'Manicure';

  @override
  String get manicureDesc =>
      'Treat your hands to the ultimate pampering experience. Our manicure includes nail shaping, cuticle care, a relaxing hand massage, and a flawless polish application in the color of your choice.';
}
