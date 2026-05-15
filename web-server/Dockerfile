FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV APACHE_PORT=80
ENV SERVER_NAME=localhost

RUN apt-get update && \
    apt-get upgrade -y && \
    apt-get install -y apache2 gettext-base && \
    echo "ServerName localhost" >> /etc/apache2/apache2.conf && \
    a2dissite 000-default

COPY sites-available/myapp.conf.template /etc/apache2/sites-available/myapp.conf.template
COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

EXPOSE ${APACHE_PORT}

ENTRYPOINT ["/entrypoint.sh"]