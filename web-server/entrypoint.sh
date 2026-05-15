#!/bin/bash
set -euo pipefail

echo "==> Configurando Apache..."
echo "    SERVER_NAME : ${SERVER_NAME}"
echo "    APACHE_PORT : ${APACHE_PORT}"

# Generar virtualhost desde template
envsubst '${APACHE_PORT} ${SERVER_NAME}' \
    < /etc/apache2/sites-available/myapp.conf.template \
    > /etc/apache2/sites-available/myapp.conf

# Actualizar ports.conf con el puerto configurado
cat > /etc/apache2/ports.conf <<EOF
Listen ${APACHE_PORT}
EOF

# Habilitar el sitio
a2ensite myapp

echo "==> Configuracion generada:"
echo "--- myapp.conf ---"
cat /etc/apache2/sites-available/myapp.conf
echo "--- ports.conf ---"
cat /etc/apache2/ports.conf

echo "==> Validando configuracion de Apache..."
apachectl configtest

echo "==> Arrancando Apache..."
exec apachectl -D FOREGROUND