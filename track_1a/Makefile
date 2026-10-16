.PHONY: run check run-wabern run-poland run-applebaum run-bern run-potter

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
	@failed=0; \
	for config in $(CONFIGS); do \
		name=$${config#verification-}; \
		name=$${name%.yaml}; \
		echo ""; \
		echo "========================================"; \
		echo "Running: $$config (repeat=$(REPEAT))"; \
		echo "========================================"; \
		$(COMPOSE) run --rm evaluation eval \
			-c "src/$$config" \
			--no-cache \
			--repeat $(REPEAT) \
			--output "docs/report-$$name.html"; \
		status=$$?; \
		if [ $$status -eq 0 ]; then \
			echo "RESULT: PASS — $$config"; \
		else \
			echo "RESULT: FAIL — $$config (exit code $$status)"; \
			failed=1; \
		fi; \
	done; \
	echo ""; \
	echo "========================================"; \
	echo "FINAL SUMMARY"; \
	echo "========================================"; \
	if [ $$failed -eq 0 ]; then \
		echo "All scenarios passed."; \
	else \
		echo "Some scenarios failed. See individual reports above."; \
	fi; \
	exit $$failed

run-wabern: check
	$(COMPOSE) run --rm evaluation eval -c src/verification-wabern.yaml --no-cache --repeat $(REPEAT)

run-poland: check
	$(COMPOSE) run --rm evaluation eval -c src/verification-poland.yaml --no-cache --repeat $(REPEAT)

run-applebaum: check
	$(COMPOSE) run --rm evaluation eval -c src/verification-applebaum.yaml --no-cache --repeat $(REPEAT)

run-bern: check
	$(COMPOSE) run --rm evaluation eval -c src/verification-bernmemorandum.yaml --no-cache --repeat $(REPEAT)

run-potter: check
	$(COMPOSE) run --rm evaluation eval -c src/verification-potter.yaml --no-cache --repeat $(REPEAT)
