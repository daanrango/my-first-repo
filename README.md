# Mi primer repo

## David Anrango

### Curso: Introduction to Containers, Kubernetes, and Red Hat OpenShift

- Conceptos basico de git y github
- Conceptos de docker

## Buenas practicas en Docker

- Multi-Stage
- Base pequeña
- Usuario no ROOT
- Dependencias fijadas en `requirements.txt`

## Ejecutar localmente

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python src/index.py
```

La aplicación queda disponible en `http://localhost:3000`.

## Ejecutar con Docker

```bash
docker build -t my-first-repo .
docker run --rm -p 3000:3000 my-first-repo
```

## Integración y despliegue continuo

El workflow de GitHub Actions en `.github/workflows/docker-publish.yml` valida la sintaxis, construye la imagen y la publica en Docker Hub cada vez que se hace `push` a `main`.

Configura estos secrets en GitHub, en `Settings > Secrets and variables > Actions`:

- `DOCKERHUB_USERNAME`: tu usuario de Docker Hub.
- `DOCKERHUB_TOKEN`: un access token de Docker Hub con permisos de lectura y escritura.

La imagen se publica como `TU_USUARIO/my-first-repo:latest` y también con una etiqueta basada en el commit.

## Kubernetes (MicroK8s)

### Configuración

- Namespace: `vm-alumno-7`.
- Deployment: `api-python-da`.
- Service: `api-python-da-service`.
- Réplicas: 5.
- Nodo: `vm-alumno-07`.
- Service tipo ClusterIP.
- Puerto del Service: 80.
- Puerto del contenedor: 3000.
- Política de descarga: `Always`.

### Despliegue inicial

```bash
sudo microk8s kubectl apply -f k8s/namespace.yml
sudo microk8s kubectl apply -f k8s/deployment.yml
sudo microk8s kubectl apply -f k8s/service.yml
```

### Actualizar el despliegue

Actualizar el repositorio:

```bash
git pull
```

Si se modificaron los archivos YAML:

```bash
sudo microk8s kubectl apply -f k8s/
```

Si se publicó una nueva imagen con la etiqueta `latest`:

```bash
sudo microk8s kubectl rollout restart deployment/api-python-da -n vm-alumno-7
```

Verificar la actualización:

```bash
sudo microk8s kubectl rollout status deployment/api-python-da -n vm-alumno-7
```

### Consultar recursos

```bash
sudo microk8s kubectl get all -n vm-alumno-7
sudo microk8s kubectl get pods -n vm-alumno-7 -o wide
sudo microk8s kubectl get svc -n vm-alumno-7
```

### Balanceo de carga

```bash
for i in {1..100}; do
  curl -s http://10.152.183.25 | python3 -c 'import sys,json; print(json.load(sys.stdin)["hostname"])'
done | sort | uniq -c | sort -nr
```

### Logs en tiempo real

```bash
sudo microk8s kubectl logs -f \
  -n vm-alumno-7 \
  -l app=api-python-da \
  --prefix=true \
  --tail=0 \
  --max-log-requests=10
```

### Monitorear Pods

```bash
sudo microk8s kubectl get pods -n vm-alumno-7 -o wide -w
```

### Autorreparación (Self-healing)

Eliminar un Pod y comprobar su recuperación automática:

```bash
sudo microk8s kubectl delete pod <nombre-pod> -n vm-alumno-7
```

### Escalamiento manual

```bash
sudo microk8s kubectl scale deployment api-python-da --replicas=10 -n vm-alumno-7

sudo microk8s kubectl scale deployment api-python-da --replicas=3 -n vm-alumno-7

sudo microk8s kubectl scale deployment api-python-da --replicas=5 -n vm-alumno-7
```

### Requests y Limits

Recursos configurados por contenedor:

| Recurso | Request | Limit |
| ------- | ------- | ----- |
| CPU     | 50m     | 200m  |
| Memoria | 64Mi    | 128Mi |

Verificar recursos del nodo:

```bash
sudo microk8s kubectl describe node vm-alumno-07
```

### Historial de despliegues

```bash
sudo microk8s kubectl rollout history deployment/api-python-da -n vm-alumno-7
```

### Acceso desde Windows mediante Bitvise

Configuración del túnel SSH (C2S):

| Parámetro        | Valor         |
| ---------------- | ------------- |
| Listen interface | 127.0.0.1     |
| Listen port      | 9000          |
| Destination host | 10.152.183.25 |
| Destination port | 80            |

Aplicación: http://localhost:9000

La IP del Service corresponde al entorno actual y puede cambiar
si se elimina y vuelve a crear.

## Consideraciones

- Rolling Update para actualizaciones progresivas.
- NodeSelector para restringir los Pods al nodo asignado.
- Balanceo de carga mediante ClusterIP.
- Recuperación automática de Pods mediante ReplicaSet.
- Publicación automática de imágenes y despliegue manual en Kubernetes.
