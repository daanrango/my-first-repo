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

## Actualización del despliegue en Kubernetes

Cada vez que se realiza un push a la rama `main`, GitHub Actions
construye y publica automáticamente una nueva imagen en Docker Hub
con la etiqueta `latest`.

### 2. Aplicar cambios en la configuración de Kubernetes

Si se modificaron los archivos YAML, ejecutar:

```bash
sudo microk8s kubectl apply -f k8s/deployment.yml
```

### 3. Actualizar la imagen del Deployment

Una vez que GitHub Actions haya publicado correctamente la nueva
imagen en Docker Hub, ejecutar:

```bash
sudo microk8s kubectl rollout restart deployment/api-python-da -n vm-alumno-7
```

### 4. Monitorear la actualización

```bash
sudo microk8s kubectl rollout status deployment/api-python-da -n vm-alumno-7
```

### 5. Verificar el estado de los Pods

```bash
sudo microk8s kubectl get pods -n vm-alumno-7 -o wide
```

### Consideraciones

- El Deployment mantiene cinco réplicas de la aplicación.
- La política `imagePullPolicy: Always` permite consultar Docker Hub
  cada vez que se inicia un contenedor.
- El parámetro `nodeSelector` restringe la ejecución de los Pods
  al nodo `vm-alumno-07`.
- La publicación de una nueva imagen en Docker Hub no actualiza
  automáticamente los Pods existentes.
- Kubernetes realiza una actualización progresiva (Rolling Update).
- No es necesario eliminar el Deployment para actualizar la aplicación.
