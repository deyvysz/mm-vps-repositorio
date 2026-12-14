# VPS del repositorio institucional de MINSA Móvil

Implementación del servicio "Almacenamiento de información a través de la nube, para el repositorio institucional de MINSA Móvil" (UE 151), según el TDR v1 que está en `docs/01-tdr/`.

Aplicación del repositorio: Nextcloud (indicado por Deyvys el 14/12/2026). Su instalación la hace por separado el responsable de la aplicación; este proyecto entrega el servidor listo.

## Quién hace qué

| Rol | Responsabilidad | Archivo de instrucciones |
| --- | --- | --- |
| Claude | Implementación, configuración, automatización y documentación técnica | `CLAUDE.md` |
| Jarvis | Revisión técnica, seguridad, pruebas, validación del cumplimiento del TDR y consolidación del entregable | `AGENTS.md` |
| Deyvys | Decisiones técnicas y autorización de cambios | |

`ESTADO.md` es el único punto de sincronización entre Claude y Jarvis. Antes de trabajar, cada uno lo lee; al terminar, lo actualiza.

## Estructura

| Carpeta | Contenido |
| --- | --- |
| `docs/00-gestion/` | Plan de trabajo, cronograma, actas (borradores y firmadas) |
| `docs/01-tdr/` | TDR original y su transcripción por requisito |
| `docs/02-linea-base/` | Lo que se sabe del VPS contratado antes de tocarlo |
| `docs/03-arquitectura/` | Orden de implementación, componentes y diagrama acordados |
| `docs/04-procedimientos/` | Operación, actualización, respaldo, restauración, incidentes |
| `docs/05-entrega/` | Producto único y documentos de cierre |
| `docs/decisiones/` | Una decisión por archivo (DEC-001, DEC-002...) |
| `matriz/` | Matriz de cumplimiento del TDR |
| `scripts/verificacion/` | Scripts de solo lectura que generan evidencia |
| `scripts/implementacion/` | Scripts que cambian el servidor; solo se ejecutan con autorización registrada |
| `infra/` | Configuración reproducible (se define cuando se acuerde la arquitectura) |
| `evidencias/` | Evidencias por sección del TDR, con índice y hash |
| `privado/` | No se versiona: IP, capturas con datos de acceso, credenciales temporales |

## Reglas que no se negocian

1. Ningún cambio en el VPS sin autorización de Deyvys registrada en `ESTADO.md`.
2. Ningún requisito se marca como cumplido sin evidencia en `evidencias/` y validación de Jarvis.
3. Ninguna credencial, llave privada ni IP de origen en archivos versionados.
