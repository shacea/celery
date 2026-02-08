FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

RUN pip install --no-cache-dir "celery[redis]==5.4.0" "flower==2.0.1"

CMD ["celery", "--broker=redis://redis:6379/0", "--result-backend=redis://redis:6379/1", "worker", "--loglevel=info", "--pool=solo"]
