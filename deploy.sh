#!/bin/bash

set -e

echo "Starting deployment..."

cd /opt/students/student6/app

git pull origin main

.venv/bin/pip install -r requirements.txt

.venv/bin/python manage.py migrate

sudo systemctl restart student6.service

echo "Deployment completed!"
