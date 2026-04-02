
FROM python:3.11-slim


WORKDIR /app


RUN useradd -m devopsuser
USER devopsuser


COPY --chown=devopsuser:devopsuser app.py .


EXPOSE 8080

ENTRYPOINT ["python", "app.py"]