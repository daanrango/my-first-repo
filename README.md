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
