# Configuration Nginx

Ce dossier contient la configuration Nginx pour CityMoov.

## Structure

- `nginx.conf` - Configuration pour la production (avec SSL/HTTPS)
- `nginx.conf.dev` - Configuration pour le développement (HTTP uniquement)
- `Dockerfile` - Image Docker pour Nginx

## Configuration SSL (Production)

Pour utiliser SSL en production :

1. **Installer Certbot** (Let's Encrypt) :
```bash
docker run -it --rm \
  -v ./nginx/ssl:/etc/letsencrypt \
  -v ./nginx/certbot:/var/www/certbot \
  certbot/certbot certonly --webroot \
  -w /var/www/certbot \
  -d yourdomain.com \
  -d www.yourdomain.com
```

2. **Mettre à jour `nginx.conf`** :
   - Remplacer `yourdomain.com` par votre domaine
   - Vérifier les chemins des certificats

3. **Renouvellement automatique** :
```bash
# Ajouter dans crontab ou utiliser un service
docker run --rm \
  -v ./nginx/ssl:/etc/letsencrypt \
  certbot/certbot renew
```

## Développement

En développement, utilisez `nginx.conf.dev` qui :
- Écoute sur le port 80 uniquement
- Pas de SSL
- Redirige `/api` vers le backend
- Redirige `/` vers l'admin

## Accès

- **Développement** : http://localhost
- **Production** : https://yourdomain.com

## Routes

- `/api/*` → Backend (port 4000)
- `/socket/*` → WebSocket Phoenix Channels
- `/` → Admin Dashboard (port 3000)
- `/health` → Health check backend

