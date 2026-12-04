LUA_IMAGE := akorn/lua:5.1-alpine
DOCKER_RUN = docker run --rm -v "$(CURDIR):/work" -w /work --entrypoint sh $(LUA_IMAGE) -c

.PHONY: help
help: ## Show this help.
	@awk 'BEGIN {FS = ":.*## "} /^[a-zA-Z0-9_-]+:.*## / {printf "  \033[38;5;111m%-8s\033[0m %s\n", $$1, $$2} END {print ""}' $(MAKEFILE_LIST)

.PHONY: check
check: ## Check Lua 5.1 syntax.
	$(DOCKER_RUN) 'luac -p lua/rex_git.lua tests/test_rex_git.lua'

.PHONY: test
test: ## Run action scenarios with Lua 5.1.
	$(DOCKER_RUN) 'lua tests/test_rex_git.lua'
