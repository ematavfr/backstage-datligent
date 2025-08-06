# Backstage Datligent - Makefile

.PHONY: help install build start stop clean logs

help: ## Afficher cette aide
	@echo "Commandes disponibles pour Backstage Datligent:"
	@echo ""
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'

install: ## Installer les dépendances
	@echo "📦 Installation des dépendances..."
	yarn install --immutable

build: ## Build l'application pour la production
	@echo "🔨 Build de l'application..."
	yarn tsc
	yarn build:backend

start: ## Démarrer avec Docker Compose
	@echo "🚀 Démarrage de Backstage Datligent..."
	docker-compose up -d

dev: ## Démarrer en mode développement (sans Docker)
	@echo "🛠️  Démarrage en mode développement..."
	yarn start

stop: ## Arrêter les services Docker
	@echo "⏸️  Arrêt des services..."
	docker-compose down

restart: stop start ## Redémarrer les services

clean: ## Nettoyer les containers et volumes
	@echo "🧹 Nettoyage..."
	docker-compose down -v --remove-orphans
	docker system prune -f

logs: ## Voir les logs
	docker-compose logs -f backstage

logs-postgres: ## Voir les logs PostgreSQL
	docker-compose logs -f postgres

status: ## Vérifier le statut des services
	@echo "📊 Statut des services:"
	@docker-compose ps

shell: ## Accéder au shell du container Backstage
	docker-compose exec backstage sh

psql: ## Accéder à PostgreSQL
	docker-compose exec postgres psql -U backstage -d backstage_plugin_catalog

backup-db: ## Sauvegarder la base de données
	@echo "💾 Sauvegarde de la base de données..."
	@mkdir -p backups
	docker-compose exec postgres pg_dump -U backstage backstage_plugin_catalog > backups/backstage_$(shell date +%Y%m%d_%H%M%S).sql

setup: install build ## Installation complète (dépendances + build)
	@echo "✅ Setup terminé ! Vous pouvez maintenant lancer 'make start'"

# Raccourcis
up: start
down: stop
rebuild: clean build start