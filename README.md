# CityMoov - Plateforme de Transport pour l'Afrique Francophone

Application de transport type Uber/Heetch optimisée pour la Côte d'Ivoire et le Sénégal.

## 🏗️ Architecture

- **Backend**: Elixir/Phoenix (API REST + WebSockets)
- **Base de données**: PostgreSQL
- **Cache**: Redis
- **Mobile (Rider)**: Flutter
- **Admin Dashboard**: React + Material-UI
- **Déploiement**: Docker Compose

## 🚀 Démarrage Rapide

### Prérequis

- Docker & Docker Compose
- Git

### Installation

1. Cloner le projet:
```bash
git clone <repository-url>
cd mwendo-citymoov
```

2. Copier le fichier d'environnement:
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
   - API Docs: http://localhost:4000/api/docs

## 📱 Application Mobile

L'application Flutter Rider est dans le dossier `mobile/rider/`.

Pour la lancer:
```bash
cd mobile/rider
flutter pub get
flutter run
```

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

L'application utilise:
- **React** avec **TypeScript** pour la sécurité des types
- **Vite** pour un développement rapide
- **Material-UI** pour l'interface utilisateur
- **React Router** pour la navigation

## 📋 Fonctionnalités

### Rider
- Inscription/Connexion via OTP
- Réservation de course
- Suivi en temps réel
- Paiement (Mobile Money, espèces, carte)
- Historique et notation

### Admin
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
- Mode hors ligne

## 📝 Documentation API

Consulter `/api/docs` une fois le backend démarré.

## 🐳 Déploiement Production

1. Configurer les variables d'environnement sur le VPS
2. Utiliser `docker-compose.prod.yml` pour la production
3. Configurer un reverse proxy (Nginx) avec SSL
4. Configurer les backups PostgreSQL

## 📄 Licence

Propriétaire - Tous droits réservés

