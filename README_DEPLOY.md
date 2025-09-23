# Deployment (Hetzner VPS + GitHub)

## Prereqs
- Hetzner VPS with Docker installed
- A non-root user with ssh access (e.g. `deploy`)
- GitHub repository with secrets set:
  - `VPS_HOST`: your VPS IP or hostname
  - `VPS_USER`: ssh user (e.g. `deploy`)
  - `VPS_SSH_KEY`: private key contents (PEM)

## First-time on VPS
```bash
# on VPS
sudo apt update && sudo apt install -y docker.io docker-compose-plugin
mkdir -p ~/autowriter-ui
# Add env vars used by the app
cat > ~/.env << 'EOF'
NEXT_PUBLIC_SUPABASE_URL=...
SUPABASE_SERVICE_ROLE=...
STRIPE_SECRET_KEY=...
STORAGE_BUCKET=autowriter-drafts
STORAGE_PREFIX=
EOF
```

## Local test
```bash
# optional: run locally via compose
docker compose up --build
# open http://localhost:3000
```

## GitHub Actions deploy
- Push to `main`; the workflow builds a Docker image, ships it to the VPS, and restarts the container.

## Rollback
- Use `git tags` created via standard-version: `git checkout v0.x.y`
- Or redeploy a previous SHA: re-run an older workflow.
