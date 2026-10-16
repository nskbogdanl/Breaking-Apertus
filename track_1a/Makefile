.PHONY: run check run-wabern run-poland run-applebaum run-bern run-potter

TRACK_DIR := $(abspath $(dir $(lastword $(MAKEFILE_LIST))))
ENV_FILE := $(TRACK_DIR)/test.env

ifneq (,$(wildcard $(ENV_FILE)))
include $(ENV_FILE)
export
endif

REPEAT ?= 20
COMPOSE ?= docker compose

CONFIGS = \
	verification-wabern.yaml \
	verification-poland.yaml \
	verification-applebaum.yaml \
	verification-bernmemorandum.yaml \
	verification-potter.yaml

check:
	@command -v docker >/dev/null 2>&1 || { \
		echo "Error: Docker is not installed."; exit 1; \
	}
	@docker compose version >/dev/null 2>&1 || { \
		echo "Error: Docker Compose is unavailable."; exit 1; \
	}
	@test -n "$$LLM_NAME" || { echo "Error: LLM_NAME is not set."; exit 1; }
	@test -n "$$LLM_BASE_URL" || { echo "Error: LLM_BASE_URL is not set."; exit 1; }
	@test -n "$$LLM_API_KEY" || { echo "Error: LLM_API_KEY is not set."; exit 1; }
	@for config in $(CONFIGS); do \
		test -f "src/$$config" || { echo "Error: Missing src/$$config"; exit 1; }; \
	done
	@mkdir -p docs
	@echo "Environment checks passed."

run: check
	$(COMPOSE) build evaluation
	$(COMPOSE) run --rm evaluation eval \
		-c src/verification-applebaum.yaml \
		-c src/verification-bernmemorandum.yaml \
		-c src/verification-potter.yaml \
		-c src/verification-wabern.yaml \
		-c src/verification-poland.yaml \
		--no-cache \
		--repeat $(REPEAT) \
		-o docs/report.html


run-wabern: check
	$(COMPOSE) run --rm evaluation eval \
		-c src/verification-wabern.yaml \
		--no-cache \
		--repeat $(REPEAT) \
		-o docs/report-wabern.html

run-poland: check
	$(COMPOSE) run --rm evaluation eval \
		-c src/verification-poland.yaml \
		--no-cache \
		--repeat $(REPEAT) \
		-o docs/report-poland.html

run-applebaum: check
	$(COMPOSE) run --rm evaluation eval \
		-c src/verification-applebaum.yaml \
		--no-cache \
		--repeat $(REPEAT) \
		-o docs/report-applebaum.html

run-bern: check
	$(COMPOSE) run --rm evaluation eval \
		-c src/verification-bernmemorandum.yaml \
		--no-cache \
		--repeat $(REPEAT) \
		-o docs/report-bern.html

run-potter: check
	$(COMPOSE) run --rm evaluation eval \
		-c src/verification-potter.yaml \
		--no-cache \
		--repeat $(REPEAT) \
		-o docs/report-potter.html
