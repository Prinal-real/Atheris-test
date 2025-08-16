FROM python:3.11-slim

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates curl bash coreutils grep file \
    gcc g++ make pkg-config python3-dev \
    ewf-tools sleuthkit binwalk scalpel libmagic1 \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY pyproject.toml README.md /app/
COPY src /app/src
COPY fuzz /app/fuzz
COPY tests /app/tests

RUN pip install --no-cache-dir -U pip setuptools wheel \
  && pip install --no-cache-dir -e .

VOLUME ["/evidence", "/output"]
ENTRYPOINT ["forensic-atheris"]
CMD ["--help"]
