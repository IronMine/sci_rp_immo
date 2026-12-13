DOCKER_COMPOSE_BASE=docker compose -f docker-compose.base.yml --env-file .env.dev
DOCKER_COMPOSE_BASE_END=up -d --remove-orphans
ADD_COMPOSE_FILE=-f docker-compose.
REBUILD_PARAMS=--build
RECREATE_PARAMS=--force-recreate
COMPOSE_LOGS= && ${DOCKER_COMPOSE_BASE} logs -f

analyzeBundle:
	cd frontend && npx vite-bundle-visualizer

start:
	${DOCKER_COMPOSE_BASE} ${ADD_COMPOSE_FILE}dev.yml ${DOCKER_COMPOSE_BASE_END} $(ADDED_PARAMS)

start-rebuild:
	$(MAKE) start ADDED_PARAMS=${REBUILD_PARAMS}

start-recreate:
	$(MAKE) start ADDED_PARAMS="${REBUILD_PARAMS} ${RECREATE_PARAMS}"

start-logs:
	$(MAKE) start ${COMPOSE_LOGS}

start-rebuild-logs:
	$(MAKE) start-rebuild ${COMPOSE_LOGS}

start-recreate-logs:
	$(MAKE) start-recreate ${COMPOSE_LOGS}

restart:
	${DOCKER_COMPOSE_BASE} restart

stop:
	${DOCKER_COMPOSE_BASE} down

stop-rm:
	${DOCKER_COMPOSE_BASE} down --rmi all

reset-db:
	docker rm -f vulcan-db && docker volume rm vulcan_vulcan_postgres_data && $(MAKE) start