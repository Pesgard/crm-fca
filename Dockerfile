# FROM centos:7
FROM rockylinux:9.3
#* Establecer la zona horaria
ENV TZ=UTC
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ >/etc/timezone

#* Paso 1: Asegurarse de que el sistema esté actualizado
RUN dnf -y update
#* Paso 2: Instalar PHP 7.4 en Rocky Linux 9.4
## Agregar el repositorio EPEL
RUN rpm -Uvh https://dl.fedoraproject.org/pub/epel/epel-release-latest-9.noarch.rpm
#* Instalar el repositorio Remi
RUN dnf -y install https://rpms.remirepo.net/enterprise/remi-release-9.rpm
#* Habilitar el módulo para PHP 7.4
RUN dnf module enable php:remi-7.4 -y

RUN dnf -y install zip unzip
#* Instalar PHP 7.5 y extensiones comunes
RUN dnf -y install php \
                   php-mysqlnd \
                   php-pdo \
                   php-gd \
                   php-mbstring \
                   php-zip \
                   php-xml \
                   php-imap \
                   php-curl \
                   php-simplexml \
                   php-fpm

#* Instalar Composer
RUN curl -sLS https://getcomposer.org/installer | php -- --install-dir=/usr/bin/ --filename=composer
                   
#* Configurar PHP-FPM
RUN mkdir -p /run/php-fpm && \
    chown apache:apache /run/php-fpm
    
#* Cambiar la verificación de la versión de PHP para evitar el error
RUN echo $(php -v) || echo "PHP no está instalado"
#* Instalar Apache y modssl
RUN dnf -y install httpd mod_ssl wget 
#* Crear directorios para los logs de Apache y asignar permisos
RUN mkdir -p /var/log/httpd && \
    chmod -R 755 /var/log/httpd && \
    chown -R apache:apache /var/log/httpd

# RUN a2enmod rewrite
RUN pwd
ENV APACHE_DOCUMENT_ROOT /var/www/html/

#* Configurar Apache
# RUN echo "ServerName localhost" >>/etc/httpd/conf/httpd.conf
RUN echo "ServerName cloud.local" >>/etc/httpd/conf/httpd.conf

# Establecer request_terminate_timeout en www.conf
RUN sed -i 's/^;request_terminate_timeout = .*/request_terminate_timeout = 3600/' /etc/httpd/conf/httpd.conf

#* Copy config files
COPY /server/php.ini /usr/local/etc/php/php.ini
# COPY /server/virtualhost.conf /etc/httpd/conf.d/my_virtualhost.conf


# Crear directorios para los logs de Apache y asignar permisos
RUN mkdir -p /etc/ssl/private && \
    mkdir -p /etc/ssl/certs && \
    chmod -R 755 /etc/ssl/
# Generate ssl certs 
# Genera la clave privada con passphrase Dentro del container
# Copiar el script createCert.sh al contenedor
RUN mkdir -p /scripts && \
    chmod -R 755 /scripts
# COPY /server/createssl.sh /scripts/createssl.sh
# Ejecutar el script para generar el certificado
# RUN bash /scripts/createssl.sh

# RUN echo -e "Gercanada123\nGercanada123" | openssl genpkey -algorithm RSA -aes256 -out /etc/ssl/private/mycert.key

# # Genera el certificado CSR y proporciona respuestas predefinidas
# RUN printf "Gercanada123\nMX\nJalisco\nGuadalajara\nGercanada\n\n\n\nheriberto.h@gercanada.com\n\n\n" | \
#      openssl req -new -key /etc/ssl/private/mycert.key -out /etc/ssl/private/mycert.csr

# # # Genera el certificado con la misma passphrase
# RUN echo -e "Gercanada123" | openssl x509 -req -days 365 -in /etc/ssl/private/mycert.csr -signkey /etc/ssl/private/mycert.key -out /etc/ssl/certs/mycert.crt

# ## Genera una clave privada de 2048 bits (puedes ajustar la longitud según tus necesidades) #! DENTRO DEL CONTAINER :(
# RUN openssl genpkey -algorithm RSA -out /etc/ssl/private/mycert.key -aes256
# ## Genera una solicitud de certificado (CSR)
# RUN openssl req -new -key /etc/ssl/private/mycert.key -out /etc/ssl/private/mycert.csr
# # Genera un certificado autofirmado válido por 365 días
# RUN openssl x509 -req -days 365 -in /etc/ssl/private/mycert.csr -signkey /etc/ssl/private/mycert.key -out /etc/ssl/certs/mycert.crt
#* Copia los archivos de certificado y clave al contenedor
# COPY server/ssl/certs /etc/pki/tls/certs/
# COPY server/ssl/private /etc/pki/tls/private/
# COPY server/ssl/certs /etc/ssl/certs/
# COPY server/ssl/private /etc/ssl/private/
#  COPY server/ssl/private /etc/pki/tls/private
#* Habilita los módulos en la configuración de Apache
RUN sed -i '/LoadModule rewrite_module/s/^#//g' /etc/httpd/conf.modules.d/00-base.conf && \
     sed -i '/LoadModule ssl_module/s/^#//g' /etc/httpd/conf.modules.d/00-ssl.conf

# ARG USER_ID=1000
# ARG GROUP_ID=1000

# RUN groupadd -g $GROUP_ID mygroup && \
#     useradd -m -u $USER_ID -g mygroup myuser

# #* Configurar el directorio de trabajo
# WORKDIR /var/www/html

# COPY server/entrypoint.sh /entrypoint.sh
# RUN chmod +x /entrypoint.sh

# #* Asegurar que myuser tenga permisos en el directorio de trabajo
# # Si no es estrictamente necesario cambiar la propiedad de los archivos en el contenedor, elimina las líneas RUN chown -R myuser:mygroup /var/www/html y RUN chmod -R a+rw . del Dockerfile. 
# # RUN chown -R myuser:mygroup /var/www/html
# RUN chmod -R a+rw .
# # RUN chown -R myuser:mygroup /app
# # RUN chmod +x /entrypoint.sh
# ENTRYPOINT ["/entrypoint.sh"]


# #* Ahora sí cambiamos al usuario sin permisos de root
# # USER myuser
# # Exponer el puerto 80
# EXPOSE 80

# ARG USER_ID=1000
# ARG GROUP_ID=1000

# RUN groupadd -g $GROUP_ID mygroup && \
#     useradd -m -u $USER_ID -g mygroup myuser
# WORKDIR /var/www/html

# # Crear y asignar permisos a /run/httpd
# RUN mkdir -p /run/httpd && \
#     chown myuser:mygroup /run/httpd && \
#     chmod 755 /run/httpd

# COPY server/entrypoint.sh /entrypoint.sh
# RUN chmod +x /entrypoint.sh
# ENTRYPOINT ["/entrypoint.sh"]
# USER myuser
WORKDIR /var/www/html
RUN chmod -R a+rw .

EXPOSE 80
# Iniciar Apache en el arranque del contenedor
# Modificar el CMD para iniciar tanto Apache como PHP-FPM
CMD php-fpm && httpd -D FOREGROUND
# CMD ["/usr/sbin/httpd", "-D", "FOREGROUND"]
#! Generate ssl certs 
## Genera una clave privada de 2048 bits (puedes ajustar la longitud según tus necesidades) EN ANFITRION
#$ openssl genpkey -algorithm RSA -out mycert.key -aes256

## Genera una solicitud de certificado (CSR)
#$ openssl req -new -key mycert.key -out mycert.csr

#*  Genera un certificado autofirmado válido por 365 días
#$ openssl x509 -req -days 365 -in mycert.csr -signkey mycert.key -out mycert.crt
##! Para instalar. Generar y copiar los certificados.
# Aplicar chmod -R 777 . en el directorio raiz del proyecto dentro del container para solucionar permisos . (deberia ser 755 en directorios y archivos especificos, pero jala . )



# /etc/httpd/conf

# docker cp server/httpd/ vtiger75_clear-vtiger-crm-1:/etc/httpd


# docker cp /etc/httpd vtiger75_clear-vtiger-crm-1:/server/httpd

