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
