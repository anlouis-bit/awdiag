# Git workflow and deployment

## Commit and push (deploys to VPS)
- Stage all changes and commit:
```bash
git add -A
git commit -m "your message"
```
- Push to main (triggers GitHub Actions deploy to your Hetzner VPS):
```bash
git push origin main
```

## Useful checks
- What changed:
```bash
git status -s
```
- Recent commits:
```bash
git log --oneline -n 10
```

## Create a checkpoint (version + changelog tag)
- Generate a patch release (also updates CHANGELOG and creates a git tag):
```bash
npm run release:patch
```
- Push code and tags so the VPS deploy runs on the new tag/commit:
```bash
git push --follow-tags origin main
```

## Rollback
- Checkout a previous tagged version:
```bash
git checkout v0.x.y
```
- Or revert a specific commit on main:
```bash
git revert <commit_sha>
git push origin main
```

## Notes
- Deployment is automatic only when you push to `main`.
- The deploy workflow builds a Docker image and restarts the container on the VPS using the repo secrets (`VPS_HOST`, `VPS_USER`, `VPS_SSH_KEY`).
- Local changes that are not committed and pushed will not deploy.
