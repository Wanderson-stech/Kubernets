#!/bin/bash
docker build -t fwsmiranda/ws-nginx:1.0 -f docker/nginx/Dockerfile .
docker build -t fwsmiranda/ws-apache:1.0 -f docker/apache/Dockerfile .
docker login
docker push fwsmiranda/ws-nginx:1.0
docker push fwsmiranda/ws-apache:1.0
echo "kubectl apply -f k8s/nodeport-and-ingress.yaml"
