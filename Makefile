
.PHONY: dev-frontend
dev-frontend:
	docker compose up -f dev-docker-compose.yml -d frontend

.PHONY: dev-backend
dev-backend:
	docker compose -f dev-docker-compose.yml up -d backend

.PHONY: dev-all
dev-all:
	docker compose -f dev-docker-compose.yml up -d

