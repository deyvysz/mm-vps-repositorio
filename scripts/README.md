# Scripts

`verificacion/` solo lee: no instala, no cambia configuración, no reinicia servicios. Genera evidencia. Aun así, conectarse al VPS para ejecutarlos requiere autorización de Deyvys en `ESTADO.md`.

`implementacion/` cambia el servidor. Cada script:

- indica en su cabecera los requisitos que atiende y la decisión aprobada en la que se basa;
- es idempotente y tiene modo `--dry-run`;
- usa `set -euo pipefail` y registra lo que hace;
- se ejecuta solo con una autorización vigente que lo nombre.

Ninguno lleva secretos. Los valores sensibles se leen de variables de entorno o de archivos en `privado/`.

## Inventario

| Script | Tipo | Requisitos | Ejecutado |
| --- | --- | --- | --- |
| `verificacion/00-linea-base.sh` | Solo lectura | B-01, B-02, B-03, B-04, D-01, C-03, C-04 (estado inicial) | No |
