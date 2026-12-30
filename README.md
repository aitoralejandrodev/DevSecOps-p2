# Practica 2

## Evaluación de la cadena de suministro de software de una imagen de ROS 2

### Pregunta 1

```bash
docker pull ros:jazzy-ros-base
IMAGE=$(docker image inspect ros:jazzy-ros-base --format '{{index .RepoDigests 0}}')
trivy image "$IMAGE"
trivy image --format json --output trivy-report.json "$IMAGE"
syft "$IMAGE" -o cyclonedx-json = sbom.json
grype sbom:sbom.json
grype sbom:sbom.json -o json=grype-report.json
```
En el directorio [docs/](docs/) se encuetra la tabla generada por trivy en formato markdown
[Consultar tabla de vulnerabilidades de trivy](docs/trivy-table.md)

En el directorio [reports/](reports/) se pueden consultar los informes generados por trivy y por grype

El inventario de software generado por syft se encuentra en el directorio, en concreto se puede cosultar en la ruta [sbom de la imagen](sbom-files/sbom.json).

## Pregunta 2

## Pregunta 3

## Pregunta 4

## Pregunta 5

## Pregunta 6

## Pregunya 7