# Learn-OpenAPI - 개발 작업 진입점
SPEC		:= api/openapi.yaml
RULESET := api/ruleset.yaml

# podman이 있으면 podman, 없으면 docker
CONTAINER_ENGINE ?= $(shell command -v podman >/dev/null 2>&1 && echo podman || echo docker)
COMPOSE					 ?= $(CONTAINER_ENGINE) compose -f deploy/compose.yaml
VACUUM_IMAGE		 ?= docker.io/dshanley/vacuum:latest
MICROCKS_URL     ?= http://localhost:8585

.DEFAULT_GOAL := help
.PHONY: help lint verify up down mock

help: ## 사용 가능한 명령 보기
	@grep -E '^[a-zA-Z_-]+:.*## ' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*## "}; {printf "  %-10s %s\n", $$1, $$2}'

lint: ## OpenAPI 계약 검사 (vacuum)
	$(CONTAINER_ENGINE) run --rm -v "$(CURDIR)":/work:ro,z \
		$(VACUUM_IMAGE) lint -d -r $(RULESET) $(SPEC)

verify: lint ## 전체 검증 (지금은 lint만)

up: ## 로컬 인프라 실행 (Microcks, 프록시)
	$(COMPOSE) up -d

down: ## 로컬 인프라 종료
	$(COMPOSE) down

mock: ## 계약을 Microcks에 등록 (목 갱신)
	@echo "Microcks 준비 대기 중..."
	@timeout 180 sh -c 'until curl -fsS -o /dev/null $(MICROCKS_URL) 2>/dev/null; do sleep 3; done'
	curl -fsS -w '\n' -F "file=@$(SPEC)" \
		"$(MICROCKS_URL)/api/artifact/upload?mainArtifact=true"
