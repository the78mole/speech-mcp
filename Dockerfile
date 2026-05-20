# syntax=docker/dockerfile:1
FROM python:3.12-slim

# System-Abhängigkeiten: PyAudio (portaudio), pyttsx3 (espeak-ng), ffmpeg
RUN apt-get update && apt-get install -y --no-install-recommends \
        portaudio19-dev \
        espeak-ng \
        libespeak-ng-dev \
        speech-dispatcher \
        ffmpeg \
        gcc \
        g++ \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Abhängigkeiten zuerst (für Layer-Cache-Effizienz)
COPY pyproject.toml ./
COPY src/ src/
RUN pip install --no-cache-dir .

# Dokumentation für RAG-Index
COPY docs/ docs/

# Vorhandenen LanceDB-Index übernehmen (wird per Volume überschrieben, wenn gemountet)
COPY data/ data/

EXPOSE 10909

# 0.0.0.0 damit der Container von außen erreichbar ist
ENV SPEECH_MCP_HOST=0.0.0.0
ENV SPEECH_MCP_PORT=10909

CMD ["python", "-m", "speech_mcp.webapp"]
