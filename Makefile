.PHONY: up down logs test

up:
	@docker compose up -d --build
	@echo "Waiting a bit for healthchecks..."
	@sleep 3
	@docker ps --format 'table {{.Names}}\t{{.Status}}\t{{.Ports}}'

down:
	@docker compose down -v

logs:
	@docker compose logs -f --tail=200

test:
	@echo "GET /healthz:"
	@curl -s http://localhost:8080/healthz && echo ""
	@echo "\nFlood test (expect some 429s due to 10 rps limit):"
	@for i in $$(seq 1 20); do curl -s -o /dev/null -w "%{http_code}\n" http://localhost:8080/; done | sort | uniq -c