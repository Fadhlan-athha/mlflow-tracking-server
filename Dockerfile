FROM python:3.12-slim
RUN pip install --no-cache-dir "mlflow==2.19.0" "sqlalchemy==2.0.36"
WORKDIR /data
ENV PORT=5000
EXPOSE 5000
CMD ["sh", "-c", "mkdir -p /data/mlartifacts && mlflow server --host 0.0.0.0 --port ${PORT:-5000} --backend-store-uri sqlite:////data/mlflow.db --default-artifact-root mlflow-artifacts:/ --artifacts-destination /data/mlartifacts --serve-artifacts --workers 1"]
