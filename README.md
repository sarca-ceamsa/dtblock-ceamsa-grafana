# CEAMSA Grafana DTBlock

Panel de visualización Grafana preconfigurado con los dashboards del sistema CEAMSA.

## Dashboards incluidos
- **Process Monitor** — monitorización de variables de proceso reales vs predichas y alarmas
- pH real vs pH predicho por ml-pectina

## Datasource
- MariaDB (`ceamsa/mariadb`) configurado automáticamente vía provisioning

## Dependencias
- DTBlock `ceamsa/mariadb:1.0.0`

## Acceso
- URL: `http://localhost:3000`
- Usuario por defecto: `admin`
- Contraseña: variable `GF_SECURITY_ADMIN_PASSWORD`

## Variables de entorno

| Variable                  | Requerida | Descripción                    |
|---------------------------|-----------|--------------------------------|
| DB_PASSWORD               | Sí        | Contraseña MariaDB para Grafana|
| GF_SECURITY_ADMIN_PASSWORD| No        | Contraseña admin (def: admin)  |
| GF_SECURITY_ADMIN_USER    | No        | Usuario admin (def: admin)     |

## Puerto expuesto
3000 (HTTP)
