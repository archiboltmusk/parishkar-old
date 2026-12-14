.PHONY: serve test lint

serve:
	python3 -m http.server 8000

test:
	node --test tests/*.test.cjs tests/*.test.mjs

lint:
	@for f in src/core/*.js; do node --check "$$f"; done
	@echo "Syntax check passed."
