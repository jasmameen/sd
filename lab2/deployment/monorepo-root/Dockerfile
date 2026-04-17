# انسخ هذا الملف إلى جذر مستودع GitHub حيث يوجد مجلد lab2 بجانبه.
# سياق البناء = جذر المستودع بالكامل.

FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

COPY lab2/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY lab2/ ./

CMD gunicorn --chdir /app --workers 1 --threads 2 --timeout 120 run:app --bind 0.0.0.0:${PORT:-8080}
