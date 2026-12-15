#!/usr/bin/with-contenv bashio

CONFIG_DIR="/data/pdb-print"
mkdir -p "${CONFIG_DIR}"

export PDB_PRINT_CONFIG="${CONFIG_DIR}/config.yaml"

PARTDB_URL=$(bashio::config 'partdb_url')
PARTDB_TOKEN=$(bashio::config 'partdb_token')

if [ -n "${PARTDB_URL}" ]; then
    export PDB_PRINT_URL="${PARTDB_URL}"
fi

if [ -n "${PARTDB_TOKEN}" ]; then
    export PDB_PRINT_TOKEN="${PARTDB_TOKEN}"
fi

bashio::log.info "Запуск pdb-print (конфиг: ${PDB_PRINT_CONFIG})..."
exec /usr/local/bin/pdb-print serve
