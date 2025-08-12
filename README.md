# Soluções Web – Kubernetes POC

## Descrição
Prova de conceito para orquestração de dois servidores web (**Nginx** e **Apache HTTPD**) em um único cluster Kubernetes.  
Cada servidor é containerizado via Docker e exposto em portas distintas usando **NodePort** e, opcionalmente, **Ingress**.

- **Nginx:** Porta 30080 (NodePort) ou `/nginx` via Ingress  
- **Apache:** Porta 30081 (NodePort) ou `/apache` via Ingress  

> **Nota:** Meu notebook não tem recursos suficientes para rodar o cluster Kubernetes e a gravação de tela simultaneamente sem travar.  
> Por isso, documentei todo o passo a passo neste README e no relatório anexo (`docs/trabalho_yaml_report.pdf`) para que qualquer pessoa possa reproduzir o ambiente em uma máquina adequada.  
> A solução é **funcional, escalável, replicável** e segue boas práticas de Docker e Kubernetes.

---

## Estrutura do projeto
/
├── docker/
│ ├── nginx/
│ │ └── Dockerfile
│ └── apache/
│ └── Dockerfile
├── site-nginx/
│ └── index.html
├── site-apache/
│ └── index.html
├── k8s/
│ └── nodeport-e-ingress.yaml
├── docs/
│ └── trabalho_yaml_report.pdf
└── deploy_and_push.sh

yaml

---

## Pré-requisitos
- [Docker](https://docs.docker.com/get-docker/)
- [kubectl](https://kubernetes.io/docs/tasks/tools/)
- Um cluster Kubernetes local ou remoto
  - Local: [Minikube](https://minikube.sigs.k8s.io/docs/start/) ou [kind](https://kind.sigs.k8s.io/)
  - Remoto: EKS, GKE, AKS, etc.
- (Opcional) Ingress Controller instalado para usar rotas `/nginx` e `/apache`

---

## Passos para execução

### 1. Build das imagens
```bash
docker build -t fwsmiranda/ws-nginx:1.0 -f docker/nginx/Dockerfile .
docker build -t fwsmiranda/ws-apache:1.0 -f docker/apache/Dockerfile .

bash
docker push fwsmiranda/ws-nginx:1.0
docker push fwsmiranda/ws-apache:1.0
3. Aplicar manifestos no Kubernetes
bash
Copiar
Editar
kubectl apply -f k8s/nodeport-e-ingress.yaml
4. Acesso aos serviços
NodePort:
Nginx: http://localhost:30080

Apache: http://localhost:30081

Ingress (necessário Ingress Controller):
Nginx: http://localhost/nginx

Apache: http://localhost/apache

Comandos úteis
bash
kubectl get pods,svc -o wide
kubectl logs -f POD_NAME
kubectl describe svc nginx-service
kubectl describe svc apache-service
Relatório
O relatório completo em PDF encontra-se no diretório docs/trabalho_yaml_report.pdf.

Autor
Francisco Wanderson Silva Miranda
