# small base image
FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    MPLCONFIGDIR=/tmp/matplotlib

WORKDIR /app

# requirements copied first to cache install layers
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Run as a non-root user (security)
RUN useradd --create-home appuser && chown -R appuser /app
USER appuser

EXPOSE 5000

#production server
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]