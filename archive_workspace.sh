#!/usr/bin/env bash
set -euo pipefail
TS=$(date +%F-%H%M)
mkdir -p /home/deploy/backups
tar \
  --exclude='autowriter-ui/node_modules' \
  --exclude='autowriter-ui/.next' \
  --exclude='autowriter-ui/backups' \
  --exclude='autowriter-ui/.git' \
  -czf "/home/deploy/backups/autowriter-ui.${TS}.tgz" \
  -C /home/deploy autowriter-ui
