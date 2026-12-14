# Línea base del VPS contratado

Fuente: captura del panel del proveedor entregada por Deyvys el 14/12/2026 (`privado/panel-vps-2026-12-14.png`, SHA-256 `46f1b1053123ad41e252fbd89d9b578197a84117570cabdcf19391ea01186b2b`). La captura no se versiona porque muestra la IP de origen y el acceso a la consola; requisito C-02.

Nadie se ha conectado al servidor. Todo lo que sigue sale del panel.

## Lo que muestra el panel

| Dato | Valor en el panel | Requisito |
| --- | --- | --- |
| Estado | En ejecución | |
| Plan | Cloud VPS 12 (2026), sin cargo de instalación | |
| Núcleos de CPU | 12 | B-01 (pide 4) |
| RAM | 48 GB | B-02 (pide 8) |
| Disco | 400 GB, tipo no indicado | B-03 |
| Sistema operativo | "Linux", sin distribución ni versión | B-04 |
| Región | EU | B-05, X-01 |
| Fecha de creación | 14/12/2026 | B-08 |
| Contrato y renovación | 24 meses; 13/12/2028 | B-08 |
| Usuario predeterminado | root | C-03 |
| Consola VNC del panel | Habilitada, con IP y puerto propios | C-03 |
| Respaldo automático del proveedor | Habilitado | E-01, E-05 |
| Red | Una IPv4 pública y una IPv6 pública (/64) | C-02, C-04 |
| Nombre para mostrar | Sin nombre | |

Las direcciones IP están en `privado/`.

## Lo que no se sabe todavía

1. Nombre del proveedor y centro de datos exacto dentro de la región EU, para B-05. La interfaz del panel no basta para afirmarlo.
2. Tipo de disco (SSD o NVMe) según la ficha del plan, para B-03.
3. Distribución y versión de Linux instalada.
4. Si el disco es uno solo de 400 GB o si el plan permite volúmenes adicionales, para D-01 y B-06.
5. Qué cubre el "Auto Backup" del proveedor (frecuencia, retención, si está en otra ubicación) y si el plan incluye instantáneas.
6. Fecha de notificación de la orden de servicio. El plazo de habilitación es de 5 días calendario desde el día siguiente a esa fecha.

Los puntos 2, 3 y 4 se pueden obtener con el script de solo lectura `scripts/verificacion/00-linea-base.sh`, si Deyvys autoriza la conexión. Los puntos 1, 5 y 6 dependen del proveedor o de la Entidad.

## Diferencias con el TDR que Deyvys debe conocer

- La suscripción es de 24 meses y el TDR pide 12. Cubre el plazo, pero la constancia del literal b del producto debe declarar fechas de inicio y fin; hay que decidir cuáles.
- La región es EU. El TDR no fija el país, pero el repositorio guardará archivos de trabajo de la Entidad, que pueden incluir datos personales (Ley N.° 29733). La Entidad debe aceptar por escrito esa ubicación (X-01).
- El respaldo automático del proveedor está en el mismo proveedor. El TDR pide respaldo independiente, inmutable y fuera del proveedor (E-02, E-05). Puede quedar como capa adicional, pero no cumple esos requisitos.
- La consola VNC del panel es un acceso de administración que no pasa por la VPN (C-03). Hay que decidir si se desactiva o si queda como acceso de emergencia documentado.
