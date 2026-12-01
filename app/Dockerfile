FROM python:3.12-slim
WORKDIR /app
COPY logsum.py .
RUN useradd appuser
RUN mkdir /out && chown appuser /out
USER appuser
ENTRYPOINT ["python", "logsum.py"]
