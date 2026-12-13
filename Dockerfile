FROM python:3.12-slim

WORKDIR /app

COPY . .

RUN pip install -r requirements.txt

RUN python manage.py migrate && python seed_db.py

CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]