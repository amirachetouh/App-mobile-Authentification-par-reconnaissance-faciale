# 📸 Face Auth App – Application mobile d'authentification par reconnaissance faciale

Face Auth App est une application mobile permettant de créer un compte et de s'authentifier par e-mail ou par reconnaissance faciale. Le projet a été développé avec Flutter, Dart, Supabase et Face++, dans le but de proposer une authentification simple et intuitive.

L'application intègre l'inscription avec selfie, la connexion classique, la vérification faciale et la gestion des sessions.

## ✨ Fonctionnalités principales

### 👤 Inscription
- Création d'un compte (prénom, nom, date de naissance, e-mail et mot de passe).
- Capture d'un selfie utilisé comme photo de référence.
- Enregistrement de la photo dans Supabase Storage.

### 🔑 Connexion classique
- Authentification par e-mail et mot de passe avec Supabase Auth.
- Messages de succès et d'erreur.
- Gestion des sessions et déconnexion.

### 🧑 Reconnaissance faciale
- Capture d'une nouvelle photo avec la caméra.
- Comparaison avec la photo de référence via l'API Face++.
- Score de confiance de 0 à 100, avec un seuil de correspondance de 80.
- Retour sonore en cas de succès ou d'échec.

## 🔐 Sécurité
- Gestion des comptes et des mots de passe par Supabase Auth.
- Demande d'autorisation avant l'accès à la caméra.
- Limite actuelle : les clés Face++ doivent être déplacées vers un backend (par exemple une Supabase Edge Function) avant toute mise en production.

## 🛠️ Technologies utilisées

| Technologie | Utilisation |
|---|---|
| Flutter | Framework mobile (Android et iOS) |
| Dart | Langage de programmation |
| Material 3 | Interface utilisateur |
| Supabase Auth | Authentification |
| Supabase Storage | Stockage des photos |
| Face++ API | Comparaison des visages |
| HTTP | Appels à l'API |
| image_picker | Capture des images |
| permission_handler | Gestion des permissions |
| just_audio | Sons de succès et d'échec |
| google_fonts | Police Inter |
| flutter_svg | Images SVG |

## 🗄️ Backend et stockage

| Élément | Description |
|---|---|
| Comptes utilisateurs | Gérés par Supabase Auth |
| Métadonnées | Informations personnelles et URL de la photo |
| Bucket `faces` | Photos de référence |

## 📁 Architecture du projet

```
mob_dev_tp2/
│
├── lib/
│   ├── screens/
│   │   ├── sign_in.dart            # Connexion
│   │   ├── sign_up.dart            # Inscription et selfie
│   │   ├── face_login_screen.dart  # Vérification faciale
│   │   └── log_out.dart            # Accueil et déconnexion
│   ├── service/
│   │   ├── upload_service.dart       # Envoi des photos
│   │   └── face_compare_service.dart # API Face++
│   ├── components/
│   │   ├── button_widget.dart
│   │   └── social_button.dart
│   ├── main.dart
│   └── supabase.dart
│
├── assets/
│   ├── images/
│   └── sounds/
├── android/
├── ios/
├── pubspec.yaml
└── README.md
```

## 🚀 Installation et exécution

### 1. Prérequis
- Flutter SDK (Dart inclus).
- Android Studio ou Visual Studio Code.
- Un émulateur ou un smartphone.
- Un compte Supabase et un compte Face++.

### 2. Cloner le projet
```bash
git clone https://github.com/amirachetouh/App-mobile-Authentification-par-reconnaissance-faciale.git
cd App-mobile-Authentification-par-reconnaissance-faciale
```

### 3. Installer les dépendances
```bash
flutter pub get
```

### 4. Configurer Supabase et Face++
Renseigner les identifiants Supabase et Face++, et créer le bucket `faces`. Ne jamais publier de clés secrètes dans le dépôt.

### 5. Lancer l'application
```bash
flutter doctor
flutter run
```

## 📊 État du projet
- ✅ Inscription avec selfie.
- ✅ Connexion par e-mail et mot de passe.
- ✅ Reconnaissance faciale.
- ✅ Gestion des sessions.

**État actuel :** prototype pédagogique, non destiné à la production.

## 👩‍💻 Auteur

**CHETOUH AMIRA NARIMENE**

Projet réalisé dans le cadre du TP Développement mobile.

⭐ Merci de consulter mon projet Face Auth App !
