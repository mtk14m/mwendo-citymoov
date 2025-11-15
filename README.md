# CityMoov - Plateforme de Transport pour l'Afrique Francophone

Application de transport type Uber/Heetch optimisée pour la Côte d'Ivoire et le Sénégal.

## 🏗️ Architecture

- **Backend**: Elixir/Phoenix (API REST + WebSockets)
- **Base de données**: PostgreSQL
- **Cache**: Redis
- **Mobile (Rider)**: Flutter
- **Admin Dashboard**: React + TypeScript + Vite + Material-UI
- **Déploiement**: Docker Compose

## 🚀 Démarrage Rapide

### Prérequis

- Docker & Docker Compose
- Git
- Flutter (pour l'app mobile)
- Node.js (pour l'app admin en développement local)

### Installation

1. Cloner le projet:
```bash
git clone <repository-url>
cd mwendo-citymoov
```

2. Créer le fichier d'environnement:
```bash
cp .env.example .env
```

3. Éditer `.env` et remplir les clés API nécessaires:
   - Flutterwave (paiements)
   - Twilio (SMS)
   - Firebase (notifications push)
   - Mapbox (cartes)

4. Générer la clé secrète Phoenix:
```bash
docker run --rm elixir:1.14 mix phx.gen.secret
```
Copier le résultat dans `SECRET_KEY_BASE` du fichier `.env`.

5. Démarrer les services:
```bash
docker-compose up -d
```

6. Accéder aux services:
   - Backend API: http://localhost:4000
   - Admin Dashboard: http://localhost:3000
   - Health Check: http://localhost:4000/health

## 📱 Application Mobile

L'application Flutter Rider est dans le dossier `mobile/rider/`.

Pour la lancer en développement:
```bash
cd mobile/rider
flutter pub get
flutter run
```

**Note**: Assurez-vous de mettre à jour l'URL de l'API dans `lib/services/api_service.dart` pour pointer vers votre backend.

## 🖥️ Admin Dashboard

L'application React TypeScript Admin est dans le dossier `admin/`.

Pour la lancer en développement local:
```bash
cd admin
npm install
npm run dev
```

L'application utilise:
- **React** avec **TypeScript** pour la sécurité des types
- **Vite** pour un développement rapide
- **Material-UI** pour l'interface utilisateur
- **React Router** pour la navigation

## 🔧 Développement

### Backend

```bash
cd backend
mix deps.get
mix ecto.create
mix ecto.migrate
mix phx.server
```

### Admin Dashboard

```bash
cd admin
npm install
npm run dev
```

## 📋 Fonctionnalités

### Rider (Application Mobile)
- Inscription/Connexion via OTP
- Réservation de course
- Suivi en temps réel
- Paiement (Mobile Money, espèces, carte)
- Historique et notation

### Admin (Dashboard Web)
- Gestion des utilisateurs
- Validation des drivers
- Gestion des courses et litiges
- Statistiques et analytics
- Gestion des paiements

## 🔐 Sécurité

- Authentification OTP + JWT
- HTTPS obligatoire en production
- Chiffrement des données sensibles
- Validation des entrées avec Ecto.Changeset

## 🌍 Optimisations Afrique Francophone

- Support XOF (FCFA)
- Langues: Français, Wolof, Baoulé
- Paiements: Orange Money, MTN Mobile Money
- Optimisation 2G/3G
- Mode hors ligne (à venir)

## 📝 Documentation API

Les endpoints API sont documentés dans le code source. Consulter:
- `backend/lib/citymoov_web/router.ex` pour la liste des routes
- Les contrôleurs dans `backend/lib/citymoov_web/controllers/`

## 🐳 Déploiement Production

1. Configurer les variables d'environnement sur le VPS
2. Utiliser `docker-compose.prod.yml` pour la production (à créer)
3. Configurer un reverse proxy (Nginx) avec SSL
4. Configurer les backups PostgreSQL

## 📄 Licence

Propriétaire - Tous droits réservés
