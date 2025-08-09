# Web Solutions - Kubernetes POC
Arquivos incluídos neste pacote:
- docker/nginx/Dockerfile
- docker/apache/Dockerfile
- site-nginx/index.html
- site-apache/index.html
- k8s/nodeport-and-ingress.yaml
- docs/trabalho_yaml_report.pdf (relatório pronto para entrega)
- deploy_and_push.sh (script de exemplo)

**Passos para execução:**

1. Build das imagens:
```bash
docker build -t fwsmiranda/ws-nginx:1.0 -f docker/nginx/Dockerfile .
docker build -t fwsmiranda/ws-apache:1.0 -f docker/apache/Dockerfile .
```

2. Push para Docker Hub:
```bash
docker push fwsmiranda/ws-nginx:1.0
docker push fwsmiranda/ws-apache:1.0
```

3. (Opcional) Instale um Ingress Controller se for usar Ingress.

4. Aplique os manifests:
```bash
kubectl apply -f k8s/nodeport-and-ingress.yaml
```

5. Acesse:
- NodePort: http://localhost:30080 (nginx) e http://localhost:30081 (apache)
- Ingress (com ingress controller): http://localhost/nginx e http://localhost/apache
