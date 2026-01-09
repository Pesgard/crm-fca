# Deploy vtiger docker stack running on centos as https 

# Add the project folder `vtigercrm` to root directory
- The container be server the app on the vtigercrm directory, and it also is a sync volume

# Build and run
```sh
docker compose build
docker compose build --no-cache
docker compose up
docker compose up -d
```

| !Antes de ejecutar docker-compose, exporta estas variables en tu terminal:

```bash
export UID=$(id -u)
export GID=$(id -g)
```

Luego, corre `docker-compose up` o `docker-compose up -d`

# If container running
- Open site on port andfill the form

# Crear certificados ssl
- En la rsaiz del proyecto , ejecutar los comandos que creen los certificados en el directorio `server/ssl`, Estos seran montados al container

## ssl step by step 
### Create certs on main host
https://www.digitalocean.com/community/tutorials/how-to-create-a-self-signed-ssl-certificate-for-apache-in-ubuntu-22-04
# Crear certificados SSL
Los certificados deben generarse en el anfitrión (host), no dentro del contenedor. Estos certificados serán montados posteriormente en el contenedor.

## Pasos para generar certificados SSL
Ejecutar los siguientes comandos en la raíz del proyecto para crear los certificados en el directorio `server/ssl`:

```bash
# 1. Generar la clave privada
openssl genpkey -algorithm RSA -out ./server/ssl/private/localhost.key

# 2. Crear el CSR (Certificate Signing Request) usando la clave del paso 1
openssl req -new -key ./server/ssl/private/localhost.key -out ./server/ssl/private/localhost.csr

# 3. Firmar el certificado usando el CSR y la clave privada
openssl x509 -req -days 365 -in ./server/ssl/private/localhost.csr -signkey ./server/ssl/private/localhost.key -out ./server/ssl/certs/localhost.crt
```

Nota: Asegúrate de que los directorios `server/ssl/private` y `server/ssl/certs` existan antes de ejecutar los comandos.
      Los archivos de ssl deben tener el nombre del host , sea `localhost`, `cloud.local` , etc . y estos hay que incluirlos en vhosts  

Moidficar `$site_URL` en `vtiger/config.inc.php`


Si funciona , pegar en la consola de mysql `server/init.sql` para crear la db inicial , luego , se mostrara el *Wizard* de instalacion

## Composer en vtiger : https://sergeyem.ru/en/blog/65
- Ejecutar comandos compser dentro del container `docker exec -it CONTINER_ID /bin/bash`