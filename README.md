# 🎭 Backstage Datligent

Backstage Developer Portal pour Datligent - Une plateforme centralisée pour gérer vos services, documentation et templates.

## 🚀 Démarrage Rapide

### Prérequis
- Docker et Docker Compose
- Node.js 20+ (pour le développement local)
- Yarn

### Installation et Déploiement

```bash
# 1. Installer les dépendances
make install

# 2. Build l'application
make build

# 3. Démarrer avec Docker Compose
make start
```

### 🌐 Accès aux Services

- **Frontend Backstage**: http://localhost:3025
- **API Backend**: http://localhost:7007
- **PostgreSQL**: localhost:5432

### 📋 Commandes Disponibles

```bash
make help          # Afficher l'aide
make install       # Installer les dépendances
make build         # Build pour production
make start         # Démarrer avec Docker
make dev           # Mode développement local
make stop          # Arrêter les services
make restart       # Redémarrer
make clean         # Nettoyer containers/volumes
make logs          # Voir les logs Backstage
make logs-postgres # Voir les logs PostgreSQL
make status        # Statut des services
make shell         # Shell container Backstage
make psql          # Accès PostgreSQL
make backup-db     # Sauvegarde DB
```

## 🏗️ Architecture

### Services Docker Compose

- **backstage**: Application principale (Frontend React + Backend Node.js)
- **postgres**: Base de données PostgreSQL 15

### Ports Utilisés

| Service | Port | Description |
|---------|------|-------------|
| Backstage Frontend | 3025 | Interface utilisateur |
| Backstage Backend | 7007 | API REST |
| PostgreSQL | 5432 | Base de données |

## 🔧 Configuration

### Variables d'Environnement

Fichier `.env` avec les principales variables :

```bash
POSTGRES_USER=backstage
POSTGRES_PASSWORD=backstage_secure_pass
POSTGRES_DB=backstage_plugin_catalog
NODE_ENV=production
```

### Fichiers de Configuration

- `app-config.yaml` - Configuration de développement
- `app-config.production.yaml` - Configuration de production
- `docker-compose.yml` - Orchestration des services

## 📦 Plugins Inclus

- **Catalog**: Découverte et gestion des services
- **Scaffolder**: Templates de projets
- **TechDocs**: Documentation technique
- **Search**: Recherche globale
- **Auth**: Authentification (Guest + GitHub)
- **Kubernetes**: Monitoring K8s
- **Permissions**: Contrôle d'accès

## 🛠️ Développement

### Mode Développement Local

```bash
# Sans Docker (développement)
make dev

# Avec Docker (production-like)
make start
```

### Debugging

```bash
# Voir les logs
make logs

# Accéder au container
make shell

# Vérifier la base de données
make psql
```

## 🔒 Sécurité

- Authentification configurée (Guest mode par défaut)
- Variables d'environnement pour les secrets
- Network isolation avec Docker

## 📚 Documentation

- [Backstage Official Docs](https://backstage.io/docs/)
- [Docker Compose Guide](https://docs.docker.com/compose/)
- [PostgreSQL Configuration](https://www.postgresql.org/docs/)

## 🤝 Support

Pour toute question ou problème, consultez les logs avec `make logs` ou contactez l'équipe Datligent.

---

**Backstage Datligent** - Powered by Spotify Backstage 🎵
