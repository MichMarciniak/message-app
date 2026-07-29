
.PHONY: dev-frontend
dev-frontend:
	docker compose up -f dev-docker-compose.yml -d frontend

.PHONY: dev-backend
dev-backend:
	docker compose -f dev-docker-compose.yml up -d backend

.PHONY: dev-all
dev-all:
	docker compose -f dev-docker-compose.yml up -d

.PHONY: build-backend-test
build-backend-test:
	docker build -f backend/Dockerfile.dev -t message-app-backend-test ./backend

.PHONY: test-backend
test-backend: build-backend-test
	docker run --rm message-app-backend-test pytest