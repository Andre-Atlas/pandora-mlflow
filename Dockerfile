FROM python:3.12-slim
RUN useradd -m -u 1000 user && pip install --no-cache-dir mlflow==3.18.0
ENV MLFLOW_DISABLE_TELEMETRY=true DO_NOT_TRACK=true
USER user
WORKDIR /home/user/app
COPY --chown=user base/ ./base/
RUN chmod 444 base/mlflow.db && chmod -R a-w base/artefatos
ENV PORT=10000 MLFLOW_SERVER_ENABLE_JOB_EXECUTION=false MLFLOW_ENABLE_ASYNC_LOGGING=false PYTHONDONTWRITEBYTECODE=1 MALLOC_ARENA_MAX=2
EXPOSE 10000
CMD mlflow server --host 0.0.0.0 --port ${PORT} \
    --backend-store-uri "sqlite:///file:/home/user/app/base/mlflow.db?mode=ro&uri=true" \
    --artifacts-destination /home/user/app/base/artefatos \
    --allowed-hosts "*" --workers 1 --cors-allowed-origins "https://pandora-mlflow.onrender.com"
