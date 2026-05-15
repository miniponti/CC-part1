#!/bin/bash
set -euo pipefail

echo "==> Configurando Nginx..."
echo "    PROXY_HOST: ${PROXY_HOST}"
echo "    PROXY_PORT: ${PROXY_PORT}"

# Sustituir variables en el template y generar la config final
envsubst '${PROXY_HOST} ${PROXY_PORT}' \
    < /etc/nginx/templates/nginx.conf.template \
    > /etc/nginx/sites-available/default

echo "==> Configuracion generada:"
cat /etc/nginx/sites-available/default

echo "==> Arrancando Nginx..."
nginx -g "daemon off;"