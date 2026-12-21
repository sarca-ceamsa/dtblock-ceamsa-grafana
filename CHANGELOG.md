# Changelog

Todos los cambios relevantes de este DTBlock se documentan en este fichero siguiendo [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/) y [Versionado Semántico](https://semver.org/lang/es/).

## [1.0.1] - 2026-12-21

### Añadido
- Instrucción `HEALTHCHECK` en `Dockerfile`. 
- Fichero `LICENSE` (Propietaria CEAMSA).
- Ficha oficial `dtblock.json` (estándar v1.1) validada con `.platgdia/validar_ficha.py`.
- Workflow `.github/workflows/dtblock.yml` para validación automática y publicación sin `latest`.

## [1.0.0] - 2026-12-01

### Añadido
- Plantilla de variables de entorno `.env.example` y exclusión de `.env` en `.gitignore`.
- Esquema de validación JSON en `docs/schemas/datasource.schema.json`.
- Ejemplos de aprovisionamiento en `examples/`.
- Pipeline de validación CI en `.github/workflows/ci.yml`.
- Plantilla común de incidencias en `.github/ISSUE_TEMPLATE/bug_report.md`.

### Cambiado
- Fijada versión base de Grafana (`grafana/grafana:11.2.0`) en lugar de `:latest` en `Dockerfile`.
- Actualizada descripción y etiquetas en `manifest.json` para reflejar monitorización genérica de proceso CEAMSA.

### Eliminado
- Eliminado fichero `.env` del control de versiones.
