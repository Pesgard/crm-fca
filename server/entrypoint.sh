#!/bin/sh
chown -R myuser:mygroup /var/www/html
exec "$@"
