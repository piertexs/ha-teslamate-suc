#!/bin/sh
set -e

# Legge le opzioni dell'app (/data/options.json) e le esporta come variabili d'ambiente
eval "$(python - <<'EOF'
import json, shlex

opts = json.load(open("/data/options.json"))
mapping = {
    "web_password": "WEB_PASSWORD",
    "db_host": "TESLAMATE_DB_HOST",
    "db_name": "TESLAMATE_DB_NAME",
    "db_user": "TESLAMATE_DB_USER",
    "db_pass": "TESLAMATE_DB_PASS",
    "tesla_client_id": "TESLA_CLIENT_ID",
    "tesla_client_secret": "TESLA_CLIENT_SECRET",
    "tesla_redirect_uri": "TESLA_REDIRECT_URI",
}
for key, env in mapping.items():
    value = str(opts.get(key, "")).strip()
    if value:
        print(f"export {env}={shlex.quote(value)}")
EOF
)"

# Valori fissi per l'Italia
export TESLAMATE_DB_PORT=5432
export TESLA_FLEET_REGION=eu
export TIMEZONE=Europe/Rome
export TESLA_API_MODE=fleet

# Dati persistenti nella cartella /data dell'app (token, impostazioni, chiavi)
export DATA_DIR=/data
export LOG_FILE=/data/importer.log

cd /app
exec python web.py
