FROM python:3.12-slim
RUN apt-get update && apt-get upgrade -y && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY *.py ./ 
RUN useradd --create-home crous && mkdir /data && chown crous:crous /data
ENV DATA_DIR=/data
ENV TZ=Europe/Paris
USER crous
CMD ["python", "main.py"] 
