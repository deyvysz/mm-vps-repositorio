# Orden de implementación propuesto

Estado: propuesta de Claude, 14/12/2026. Para revisión de Jarvis y aprobación de Deyvys. No se ejecuta ningún paso en el VPS hasta que la fase 0 esté cerrada y la fase correspondiente autorizada.

El orden sigue tres criterios. Primero se decide todo lo que obliga a reinstalar si se decide tarde (sistema operativo, disco de datos, cifrado). Segundo, nunca se cierra un acceso antes de probar el que lo reemplaza. Tercero, los datos llegan al servidor solo cuando el volumen cifrado y el respaldo independiente ya funcionan.

## Fase 0. Decisiones y datos (sin tocar el VPS)

Decisiones DEC-001 a DEC-012 de `ESTADO.md`. Las que bloquean el inicio son la confirmación de los requisitos de Nextcloud con su responsable (A-03), el sistema operativo, el diseño del disco de datos y el cifrado, porque cambiarlas después obliga a reinstalar. Las demás pueden cerrarse mientras avanzan las fases 1 a 3.

Resultado: decisiones aprobadas en `docs/decisiones/`, diagrama de arquitectura en esta carpeta y borrador del Plan de Trabajo (A-02).

## Fase 1. Línea base de solo lectura

Con autorización: conexión al servidor y ejecución de `scripts/verificacion/00-linea-base.sh`, que no cambia nada. Instantánea inicial desde el panel (E-03).

Resultado: evidencia de B-01, B-02, B-03 (con la ficha del plan) y B-04; inventario de discos para decidir D-01.

## Fase 2. Sistema base y disco de datos

Reinstalación con la distribución aprobada si hace falta para separar el disco. Volumen de datos separado del sistema (D-01), ampliable (B-06) y cifrado (C-05). Esta fase va antes que el endurecimiento porque una reinstalación borraría ese trabajo.

Requisitos: D-01, B-06, C-05, B-04.

## Fase 3. Acceso de administración

Orden fijo: usuario administrador no root con llave SSH; VPN; prueba de acceso por VPN con llave; recién entonces se desactiva la contraseña, el acceso root y el SSH desde internet; cortafuegos con denegación por defecto en IPv4 e IPv6. La consola del proveedor queda como respaldo durante esta fase.

Requisitos: C-03, C-04.

## Fase 4. Actualizaciones de seguridad

Actualizaciones automáticas de seguridad o aplicación mensual con registro, en la ventana acordada.

Requisitos: C-06.

## Fase 5. Publicación por el borde

Proxy inverso, certificado TLS con renovación automática, DNS hacia el servicio de borde, WAF y regla que solo acepta en 443 los rangos del borde. Antes de instalar la aplicación se publica una página de prueba.

Requisitos: C-01, C-02.

## Fase 6. Respaldo independiente

Destino fuera del proveedor con bloqueo de borrado, copias cifradas, tarea diaria incremental, retención de 30 días y 12 mensuales. Prueba de borrado desde el servidor que debe fallar. Primera prueba de restauración de un archivo y una carpeta en versión anterior, con datos de prueba.

Requisitos: E-01, E-02, E-04, E-05.

## Fase 7. Monitoreo, alertas y registros

Disponibilidad medida desde fuera, CPU, memoria, disco, resultado del respaldo, alerta de disco al 80 % al responsable de TI, registros centralizados con 30 días, usuario de solo lectura para el responsable de TI.

Requisitos: B-07, F-01, F-02, F-03, base de G-01.

## Fase 8. Reconstrucción y documentación

Prueba de que el servidor se reconstruye con lo que hay en el repositorio (en un servidor de prueba o en una reinstalación controlada). Procedimientos de operación, actualización, incidentes, restauración, exportación y eliminación segura.

Requisitos: D-02, H-01, G-02, G-03, H-03, H-04, H-05.

## Fase 9. Entrega de accesos y acompañamiento

Accesos al responsable de la aplicación, acompañamiento de la instalación y, si la aplicación tiene base de datos, agregarla al respaldo y repetir la prueba de restauración.

Requisitos: D-03, A-03 (cierre), E-01 (base de datos).

## Fase 10. Pruebas formales y producto

Jarvis ejecuta las pruebas del literal c desde fuera del servidor, valida la matriz y consolida el producto único con las actas a, b, c y d.

## Riesgo de plazo

La orden se notificó el 11/12/2026, así que el producto vence el 16/12/2026. Al 14/12/2026 la fase 0 sigue abierta y quedan tres días calendario (14, 15 y 16/12) para las fases 1 a 10. Las decisiones que obligan a reinstalar (DEC-001 a DEC-004) y las que tienen costo o dependen de terceros (DEC-007 dominio y borde, DEC-008 destino del respaldo) se deben cerrar el 14/12/2026 para llegar. Si no se cierran a tiempo, Deyvys decide si se pide ampliación de plazo o se presenta con observaciones.
