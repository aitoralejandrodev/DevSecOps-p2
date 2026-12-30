# Practica 2

## Evaluación de la cadena de suministro de software de una imagen de ROS 2

### 1. Dependency analysis and vulnerability reports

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

### 2. Remediation plan with risk justification

El plan de riesgos que se estaría dispuesto a asumir no permitirá el despligue de software que contenga vulnerabilidades de nivel alto o crítico. Para automatizar este proceso se aplica el software `trivy` para obtener el listado de vulnerabilidades conocidas.

Para bloquear cualquier intento de despliegue en caso de existir al menos una vulnerabilidad de grado alto o crítico se configura la ejecución de trivy para generar un exit code de 1 en caso de aparecer estas vulnerabilidades.

El comando para su ejecución es `trivy image --severity HIGH,CRITICAL --exit-code 1 "$IMAGE"`. Añadiendo esta ejecucución en un workflow se puede marcar el jobs fallido con un exit code de valor "1".

[Tabla](blocking-vulnerabilities/table.txt) con todas las vulneravilidades marcadas como _HIGH_ o _CRITICAL_

### 3. Source and image SBOMs and comparison

El software `syft` realiza el inventario de software de la imagen siguiendo el estandar CicloneDX. En la práctica se pide obtener los sbom de la la imagen y del directorio local de trabajo para su comparación.

Evidentemente los listados de software inventariados en cada caso son diferetes.

En el caso del archivo `source-sbom.json` (inventario del directorio local) aparecen los programas que se descargaron para el desarrollo de la práctica, cosign y trivy, de los que se almacenó durante un tiempo los archivos `.deb` de la instalación.

Los listados concretos en un formato más humano se encuentran el el directorio [inventory-files/](inventory-files/)

### 4. Signed artifact, signature and verification evidence

Se ha realizado la firma del `sbom.json` de la imagen, no de la imagen en sí, por lo que solo se verifica el listado de software usado por la imagen. La clave pública, `cosign.pub`, permite verificar el archivo firmado `sbom.json` y detectar cualquier modificación que pudiera sufrir, como ocurre al tratar de verificar la firma con el archivo `sbom-modified.json`.

### 5. Build provenance attestation and verification evidence

### CI/CD workflow and proposed security gate policy

### 7. Final deployment recommendation and remaining risks