FROM n8n-bridge-ai:latest

RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg \
    fonts-dejavu-core \
    fonts-noto-color-emoji \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN pip install --no-cache-dir flask requests yt-dlp pillow

COPY worker.py .

RUN mkdir -p /app/data

EXPOSE 5055

CMD ["python", "-u", "worker.py"]
