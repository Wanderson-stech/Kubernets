# nginx Dockerfile - POC leve e seguro
FROM nginx:alpine
RUN rm -rf /usr/share/nginx/html/*
COPY ../../site-nginx/index.html /usr/share/nginx/html/index.html
EXPOSE 80
