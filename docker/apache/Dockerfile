# apache httpd Dockerfile - POC leve
FROM httpd:alpine
RUN rm -rf /usr/local/apache2/htdocs/*
COPY ../../site-apache/index.html /usr/local/apache2/htdocs/index.html
EXPOSE 80
