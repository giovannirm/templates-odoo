#!/usr/bin/env bash
set -e

echo "⏳ Esperando a PostgreSQL en $DB_HOST:$DB_PORT …"
until pg_isready -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER"; do
  sleep 2
done
echo "✅ PostgreSQL disponible"

# Inicializar módulo base si no existen tablas
if ! psql -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER" -d "$DB_NAME" \
     -c '\dt' 2>/dev/null | grep -q ir_module_module; then
  echo "🚀 Inicializando base '$DB_NAME' (módulo base)…"
  odoo -d "$DB_NAME" --init=base --stop-after-init
fi

# Arrancamos Odoo
exec "$@"
