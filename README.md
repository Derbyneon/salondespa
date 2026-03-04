# - Bold Beauty Lounge

> **Votre oasis de bien-être** — Application Flutter de réservation spa avec intégration Firebase, architecture offline-first et support bilingue (FR/EN).

![Flutter](https://img.shields.io/badge/Flutter-3.32.5-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.8.1-0175C2?logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-Firestore%20%2B%20Auth-FFCA28?logo=firebase&logoColor=black)
![License](https://img.shields.io/badge/Licence-MIT-green)

---

## ✨ Fonctionnalités

| Fonctionnalité | Description |
|----------------|-------------|
| 🧖 **Catalogue de services** | Parcourez les services spa (Massage, Soin du visage, Hammam, Manucure) avec descriptions détaillées et tarifs |
| 📅 **Moteur de réservation** | Calendrier interactif + grille de créneaux horaires pour la prise de rendez-vous |
| 🔐 **Authentification Firebase** | Connexion, inscription et réinitialisation de mot de passe par e-mail via Firebase Auth |
| ☁️ **Synchronisation cloud** | Réservations sauvegardées sur Firestore pour les utilisateurs connectés, migration automatique depuis le local à l'inscription |
| 📴 **Offline-first** | Les invités peuvent naviguer et réserver sans compte — données persistées localement via SharedPreferences |
| 🌙 **Thème sombre / clair** | Basculez entre les thèmes élégants avec persistance instantanée de l'état |
| 🇫🇷🇬🇧 **Bilingue (FR / EN)** | Localisation complète français et anglais avec changement de langue en temps réel |
| 🎨 **UI/UX premium** | Cartes glassmorphism, boutons dégradés, micro-animations, barre de navigation personnalisée, héro parallaxe |
| 🚀 **CI/CD** | Pipelines GitHub Actions pour l'analyse, les tests et la publication d'APK |

---

## 🏗️ Architecture

Le projet suit un pattern **Feature-first + Repository** pour une séparation claire des responsabilités :

```
lib/
├── main.dart / app.dart          ← Point d'entrée, MaterialApp, Providers
├── core/
│   ├── constants/                ← Tokens de design (couleurs, espacement, typographie)
│   ├── theme/                    ← ThemeData clair & sombre
│   ├── router/                   ← Routes nommées avec transitions personnalisées
│   ├── l10n/                     ← Fichiers de localisation ARB (EN, FR)
│   ├── widgets/                  ← Composants partagés (SpaButton, SpaCard, ...)
│   └── utils/                    ← Utilitaires (SnackBar, DateFormatter)
├── features/
│   ├── splash/                   ← Écran de démarrage animé
│   ├── home/                     ← Section héro + coque de navigation
│   ├── services/                 ← Liste de services, détail, modèles de données
│   ├── booking/                  ← Sélecteur date/heure, récapitulatif, historique
│   ├── auth/                     ← Connexion, Inscription, Mot de passe oublié
│   └── settings/                 ← Thème, langue, informations du compte
├── services/                     ← LocalStorageService, FirestoreService
└── data/repositories/            ← BookingRepository (synchronisation local ↔ distant)
```

---

## 🎨 Système de Design

| Token | Clair | Sombre |
|-------|-------|--------|
| Primaire | `#8B5CF6` (violet luxe) | `#A78BFA` |
| Secondaire | `#F59E0B` (or chaud) | `#FBBF24` |
| Arrière-plan | `#FAF5FF` (lavande pâle) | `#1A1025` |
| Surface | `#FFFFFF` | `#2D1F3D` |
| Dégradé accent | `#8B5CF6 → #EC4899` | identique |

**Police :** [Outfit](https://fonts.google.com/specimen/Outfit) via Google Fonts — moderne

---

## 🚀 Démarrage Rapide

### Prérequis

- Flutter SDK **3.32.5+** (canal stable)
- Un projet Firebase avec **Authentication** (Email/Mot de passe) et **Cloud Firestore** activés
- Android Studio / VS Code avec le plugin Flutter

### Installation

```bash
# 1. Cloner le dépôt
git clone https://github.com/<votre-utilisateur>/salondespa.git
cd salondespa

# 2. Installer les dépendances
flutter pub get

# 3. Configurer Firebase
#    Placez votre firebase_options.dart dans lib/ (généré via flutterfire configure)

# 4. Lancer l'application
flutter run
```

### Configuration Firebase

1. Rendez-vous sur la [Console Firebase](https://console.firebase.google.com/) et créez ou sélectionnez votre projet.
2. Activez **Authentication → Fournisseur Email/Mot de passe**.
3. Activez la base de données **Cloud Firestore**.
4. Créez l'index composite requis :
   - Collection : `bookings`
   - Champs : `userId` (Croissant) + `createdAt` (Décroissant)
5. Déployez les règles de sécurité Firestore (restreindre l'accès aux utilisateurs authentifiés).

---

## 📱 Écrans de l'Application

| Écran | Description |
|-------|-------------|
| **Splash** | Logo animé avec vérification auto-login |
| **Accueil** | Image héro avec CTA, navigation par onglets |
| **Services** | Liste déroulante des services spa avec cartes |
| **Détail Service** | Description complète, tarif, bouton « Réserver » |
| **Réservation** | Calendrier + grille de créneaux + confirmation |
| **Mes Réservations** | Historique des réservations avec cartes stylisées |
| **Connexion** | Connexion par e-mail/mot de passe avec lien mot de passe oublié |
| **Inscription** | Formulaire d'inscription complet avec validation |
| **Mot de passe oublié** | Écran dédié de réinitialisation par e-mail |
| **Réglages** | Thème, langue, gestion du compte |

---

## 🌍 Localisation

Toutes les chaînes visibles sont gérées via des fichiers ARB :

- `lib/core/l10n/app_en.arb` — Anglais (par défaut)
- `lib/core/l10n/app_fr.arb` — Français

Le changement de langue est instantané et persisté via `SharedPreferences`.

Pour regénérer les fichiers de localisation :
```bash
flutter gen-l10n
```

---

## 🔄 Flux de Données & Persistance

```
Action Utilisateur
    │
    ├── Connecté ?  ──▶  Sauvegarde sur Firestore (cloud)
    │
    └── Invité ?    ──▶  Sauvegarde SharedPreferences (local)
                          │
                          └── Crée un compte plus tard ?
                                ├── Oui → Migration données locales → Firestore
                                └── Non → Les données restent en local
```

---

## 🧪 Tests & Qualité

```bash
# Analyse statique
flutter analyze

# Exécuter les tests
flutter test

# Construire l'APK debug
flutter build apk --debug

# Construire l'APK release
flutter build apk --release
```

---

## ⚙️ CI/CD

### Intégration Continue (`.github/workflows/ci.yml`)

Déclenché sur **push / PR** vers `main` :
1. **Analyse** — `flutter analyze`
2. **Tests** — `flutter test --coverage`
3. **Build** — `flutter build apk --debug` (artifact uploadé)

### Livraison Continue (`.github/workflows/cd.yml`)

Déclenché sur **push de tag** (`v*`) :
1. Build de l'APK release
2. Création d'une GitHub Release avec l'APK en pièce jointe

---

## 📦 Dépendances

| Package | Utilisation |
|---------|-------------|
| `firebase_core` | Initialisation Firebase |
| `firebase_auth` | Authentification email/mot de passe |
| `cloud_firestore` | Base de données cloud |
| `provider` | Gestion d'état |
| `google_fonts` | Typographie Outfit |
| `flutter_animate` | Micro-animations |
| `shimmer` | Effets de chargement squelette |
| `table_calendar` | Sélecteur de date interactif |
| `shared_preferences` | Stockage local clé-valeur |
| `cached_network_image` | Mise en cache d'images |
| `intl` | Formatage de dates & génération ARB |

---

## 📄 Licence

Ce projet est sous licence MIT.

---

<p align="center">
  Fait par <strong>Bold Beauty Lounge</strong>
</p>
