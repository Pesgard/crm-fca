#!/bin/bash

## Intente crear los certs en el admin

# Genera la clave privada con passphrase
echo -e "Gercanada123\nGercanada123" | openssl genpkey -algorithm RSA -aes256 -out /etc/ssl/private/localhost.key

# Genera el certificado CSR y proporciona respuestas predefinidas
printf "Gercanada123\nMX\nJalisco\nGuadalajara\nGercanada\n\n\n\nheriberto.h@gercanada.com\n\n\n" | \
    openssl req -new -key /etc/ssl/private/localhost.key -out /etc/ssl/private/localhost.csr

# Genera el certificado con la misma passphrase
echo -e "Gercanada123" | openssl x509 -req -days 365 -in /etc/ssl/private/localhost.csr -signkey /etc/ssl/private/localhost.key -out /etc/ssl/certs/mycert.crt