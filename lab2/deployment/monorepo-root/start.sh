#!/usr/bin/env sh
# احتياطي لـ Railpack إن لم يُستخدم Docker: تشغيل من lab2
set -e
cd "$(dirname "$0")/lab2"
exec gunicorn --workers 1 --threads 2 --timeout 120 run:app --bind "0.0.0.0:${PORT:-8080}"
