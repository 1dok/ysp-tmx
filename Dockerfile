
FROM docker.m.daocloud.io/library/python:3.12-alpine

ENV TZ=Asia/Shanghai \
    PYTHONUNBUFFERED=1 \
    YSP_DATA_DIR=/app/data \
    HOST=127.0.0.1 \
    YSP_GATEWAY_PORT=8769

RUN apk add --no-cache \
    nodejs \
    ffmpeg \
    tzdata \
    ca-certificates \
    && cp /usr/share/zoneinfo/Asia/Shanghai /etc/localtime \
    && echo "Asia/Shanghai" > /etc/timezone \
    && mkdir -p /app/data

WORKDIR /app

COPY ysp-live-v20261125.py /app/ysp-live-v20261125.py
COPY ysp-engine.js /app/ysp-engine.js
COPY check_v20261125_startup.py /app/check_v20261125_startup.py

RUN ln -sf /app/ysp-live-v20261125.py /app/ysp-live.py

EXPOSE 8769

VOLUME ["/app/data"]

CMD ["python3", "-u", "/app/ysp-live-v20261125.py", "8769", "--bind", "0.0.0.0", "--engine-port", "18789", "--data-dir", "/app/data"]
