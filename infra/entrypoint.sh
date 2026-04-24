#!/bin/sh
set -e

cd /app/yatube_api

python manage.py migrate --noinput
python manage.py collectstatic --noinput

exec gunicorn yatube_api.wsgi:application --bind 0.0.0.0:8000
