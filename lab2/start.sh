#!/usr/bin/env sh
# احتياطي لـ Railpack عندما يكون جذر البناء هو مجلد المشروع (بدون Docker)
set -e
cd "$(dirname "$0")"
exec gunicorn --workers 1 --threads 2 --timeout 120 run:app --bind "0.0.0.0:${PORT:-8080}"
