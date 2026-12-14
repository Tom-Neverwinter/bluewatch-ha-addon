FROM python:3.12-slim

# Pinned upstream: v2.1.0. Bump BW_SHA deliberately after reading the diff.
ARG BW_SHA=dfb225d1f1fbdea60ddfb5bada862e2a95c84c64

RUN apt-get update && apt-get install -y --no-install-recommends bluez jq curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
RUN curl -fsSL "https://github.com/PolarPatch/BlueWatch/archive/${BW_SHA}.tar.gz" \
      | tar xz --strip-components=1 \
    && pip install --no-cache-dir ".[mesh]"

COPY run.sh /run.sh
RUN chmod +x /run.sh
CMD ["/run.sh"]
