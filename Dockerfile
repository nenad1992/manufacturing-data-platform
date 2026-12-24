FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

RUN groupadd --gid 1000 dataops && useradd --uid 1000 --gid dataops --create-home pipeline

COPY src/ /app/src/
COPY sql/ /app/sql/

USER pipeline

CMD ["python", "src/main.py"]