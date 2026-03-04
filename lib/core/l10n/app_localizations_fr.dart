// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Bold Beauty Lounge';

  @override
  String get tagline => 'Votre oasis de bien-être';

  @override
  String get viewServices => 'Voir les services';

  @override
  String get services => 'Services';

  @override
  String get home => 'Accueil';

  @override
  String get bookings => 'Réservations';

  @override
  String get myBookings => 'Mes Réservations';

  @override
  String get settings => 'Réglages';

  @override
  String get serviceDetail => 'Détail du service';

  @override
  String get duration => 'Durée';

  @override
  String get price => 'Prix';

  @override
  String minutes(int count) {
    return '$count min';
  }

  @override
  String currency(int amount) {
    return '$amount dh';
  }

  @override
  String get bookNow => 'Réserver';

  @override
  String get reserve => 'Réserver';

  @override
  String get selectDate => 'Choisissez une date';

  @override
  String get selectTime => 'Choisissez un créneau';

  @override
  String get availableSlots => 'Créneaux disponibles';

  @override
  String get confirm => 'Confirmer';

  @override
  String get confirmBooking => 'Confirmer la réservation';

  @override
  String get bookingConfirmed => 'Réservation confirmée avec succès !';

  @override
  String get bookingSummary => 'Récapitulatif';

  @override
  String get noBookings => 'Aucune réservation';

  @override
  String get noBookingsSubtitle => 'Réservez votre première expérience spa !';

  @override
  String get login => 'Connexion';

  @override
  String get register => 'Inscription';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get confirmPassword => 'Confirmer le mot de passe';

  @override
  String get fullName => 'Nom complet';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get noAccount => 'Pas de compte ?';

  @override
  String get alreadyHaveAccount => 'Déjà un compte ?';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get logout => 'Déconnexion';

  @override
  String get logoutConfirm => 'Êtes-vous sûr de vouloir vous déconnecter ?';

  @override
  String get cancel => 'Annuler';

  @override
  String get continueWithoutAccount => 'Continuer sans compte';

  @override
  String get accountPromptTitle => 'Sauvegarder votre réservation ?';

  @override
  String get accountPromptMessage =>
      'Créez un compte pour conserver vos réservations en sécurité. Sinon, elles seront enregistrées localement et pourraient être perdues si vous désinstallez l\'application.';

  @override
  String get passwordResetSent => 'E-mail de réinitialisation envoyé !';

  @override
  String get weakPassword => 'Mot de passe trop faible';

  @override
  String get emailInUse => 'Cet e-mail est déjà utilisé';

  @override
  String get invalidEmail => 'Adresse e-mail invalide';

  @override
  String get passwordMismatch => 'Les mots de passe ne correspondent pas';

  @override
  String get fieldRequired => 'Ce champ est requis';

  @override
  String get loginFailed => 'Échec de connexion. Vérifiez vos identifiants.';

  @override
  String get registrationFailed =>
      'Échec de l\'inscription. Veuillez réessayer.';

  @override
  String get resetPasswordTitle => 'Mot de passe oublié';

  @override
  String get resetPasswordSubtitle =>
      'Entrez votre adresse e-mail pour recevoir un lien de réinitialisation.';

  @override
  String get sendResetLink => 'Envoyer le lien';

  @override
  String get backToLogin => 'Retour à la connexion';

  @override
  String get theme => 'Thème';

  @override
  String get darkMode => 'Mode sombre';

  @override
  String get language => 'Langue';

  @override
  String get account => 'Compte';

  @override
  String get about => 'À propos';

  @override
  String get version => 'Version';

  @override
  String get notLoggedIn => 'Non connecté';

  @override
  String loggedInAs(String email) {
    return 'Connecté en tant que $email';
  }

  @override
  String get featuredServices => 'Services vedettes';

  @override
  String get seeAll => 'Voir tout';

  @override
  String get availability => 'Ouvert';

  @override
  String get rating => 'Note';

  @override
  String get readyToRelax => 'Prêt à vous détendre ?';

  @override
  String get bookNowSubtitle =>
      'Réservez votre prochaine expérience spa et faites-vous plaisir.';

  @override
  String get massageName => 'Massage relaxant';

  @override
  String get massageDesc =>
      'Laissez le stress fondre avec notre massage relaxant signature. Des mains expertes travailleront sur vos points de tension avec des huiles essentielles premium, vous laissant totalement revitalisé et apaisé.';

  @override
  String get facialName => 'Soin du visage';

  @override
  String get facialDesc =>
      'Révélez l\'éclat naturel de votre peau avec notre soin du visage luxueux. Utilisant des produits premium et des techniques avancées incluant le jade roller, ce soin nettoie en profondeur, hydrate et revitalise.';

  @override
  String get hammamName => 'Hammam';

  @override
  String get hammamDesc =>
      'Vivez la tradition ancestrale du hammam marocain. Vapeur, savon noir et gommage se rejoignent dans ce rituel purifiant qui laisse votre peau soyeuse et votre esprit profondément détendu.';

  @override
  String get manicureName => 'Manucure';

  @override
  String get manicureDesc =>
      'Offrez à vos mains l\'expérience ultime de bien-être. Notre manucure comprend le limage, le soin des cuticules, un massage relaxant des mains et une application de vernis impeccable dans la couleur de votre choix.';
}
