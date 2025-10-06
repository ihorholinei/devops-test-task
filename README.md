# DevOps Test Task

### Objective
Run a small web service behind an Nginx reverse proxy using Docker Compose.  
Bonus: deploy the same app to a local Kind Kubernetes cluster with Ingress.

---

### How to run (Docker Compose)
```bash
cp .env.example .env
make up
make test
# make logs
# make down