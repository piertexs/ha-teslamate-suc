FROM python:3.12-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends curl ca-certificates libpq5 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Scarica il codice dell'importatore (ramo main)
RUN curl -fsSL https://github.com/kalich5/teslamate-supercharger-costs/archive/refs/heads/main.tar.gz \
    | tar xz --strip-components=1

RUN pip install --no-cache-dir -r requirements.txt

COPY run.sh /run.sh
RUN chmod +x /run.sh

CMD ["/run.sh"]
