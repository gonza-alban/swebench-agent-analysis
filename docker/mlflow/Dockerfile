# Pin MLflow to the same version as requirements.txt / pyproject.toml
FROM python:3.12-slim

RUN pip install --no-cache-dir "mlflow==3.18.0"

WORKDIR /mlflow
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 5000
ENTRYPOINT ["/entrypoint.sh"]
