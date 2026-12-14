# Estado del proyecto

Documento de sincronización entre Claude y Jarvis. Cada uno lo lee al empezar y lo actualiza al terminar. Lo más reciente va arriba en cada sección.

Actualizado: 14/12/2026 por Claude.

## Situación

- Fase: 0, decisiones y datos. Nadie se ha conectado al VPS.
- Orden de servicio notificada el 11/12/2026. Plazo de habilitación y presentación del producto: del 12/12/2026 al 16/12/2026 (5 días calendario).
- Aplicación del repositorio: Nextcloud.
- Repositorio: GitHub `deyvysz/mm-vps-repositorio`, privado.
- Turno: Jarvis, revisión inicial del repositorio, de la matriz y del orden de implementación.
- Siguiente paso de Claude: atender las observaciones de Jarvis y redactar las decisiones que Deyvys apruebe.
- Requisitos validados: 0 de 37.

## Autorizaciones vigentes de Deyvys

Ninguna. Sin una fila aquí no se toca el VPS, el panel del proveedor, el DNS ni servicios con costo.

| N.° | Fecha | Qué autoriza | Alcance y límites | Vigencia |
| --- | --- | --- | --- | --- |

## Decisiones pendientes

Las propuestas de Claude son puntos de partida para revisar con Jarvis; ninguna está aprobada.

| ID | Tema | Requisitos | Bloquea | Propuesta de Claude | Decide |
| --- | --- | --- | --- | --- | --- |
| DEC-001 | Aplicación del repositorio: SO, componentes, puertos y base de datos | A-03 | Todo | Deyvys indicó Nextcloud el 14/12/2026. Nextcloud usa base de datos, así que E-01 incluye su respaldo. Falta que el responsable de la aplicación confirme SO, versión, base de datos, componentes y puertos (A-03 pide esa confirmación) | Responsable de la aplicación y Deyvys |
| DEC-002 | Distribución y versión de Linux | B-04 | Fase 2 | Una versión LTS cuyo soporte estándar pase de la fecha de fin de la suscripción; verificar fechas en la página oficial antes de aprobar | Deyvys, según DEC-001 |
| DEC-003 | Disco de datos separado y ampliable | D-01, B-06 | Fase 2 | Depende de si el plan tiene un solo disco. Opciones: LVM en el disco actual (puede exigir reinstalar) o volumen adicional del proveedor | Deyvys |
| DEC-004 | Cifrado del volumen de datos y desbloqueo tras reinicio | C-05 | Fase 2 | LUKS en el volumen de datos; definir si el desbloqueo es manual por VPN o automático, y dónde vive la llave | Deyvys, revisa Jarvis |
| DEC-005 | VPN de administración y quiénes la usan | C-03 | Fase 3 | WireGuard en el servidor, con un perfil por persona | Deyvys |
| DEC-006 | Consola VNC del panel del proveedor | C-03 | Fase 3 | Desactivarla al cerrar la fase 3 o dejarla como acceso de emergencia documentado; Jarvis evalúa si es compatible con "solo por VPN" | Deyvys, revisa Jarvis |
| DEC-007 | Dominio y servicio de borde (CDN y WAF) | C-01, C-02 | Fase 5 | Subdominio institucional apuntando a un servicio de borde con WAF; en 443 solo los rangos publicados del borde o un túnel saliente | Deyvys y Entidad |
| DEC-008 | Destino del respaldo fuera del proveedor, con bloqueo de borrado y cifrado | E-01, E-02, E-05 | Fase 6 | Almacenamiento compatible con S3 con bloqueo de objetos en otro proveedor, con una herramienta de respaldo que lo soporte; tiene costo mensual | Deyvys |
| DEC-009 | Monitoreo, alertas y registros; dónde corren | B-07, F-01, F-02, F-03 | Fase 7 | Disponibilidad medida desde fuera del VPS; métricas y registros con retención de 30 días; alertas por correo | Deyvys, revisa Jarvis |
| DEC-010 | Herramienta de automatización | D-02 | Fase 2 | Scripts Bash versionados o Ansible; elegir una sola | Deyvys |
| DEC-011 | Alojamiento en región EU y Ley N.° 29733 | X-01 | Presentación del producto | Pedir a la Entidad aceptación escrita de la ubicación | Entidad |
| DEC-012 | Fechas de la suscripción a declarar en la constancia | B-08 | Producto, literal b | El contrato es de 24 meses; decidir si se declaran sus fechas reales o los 12 meses del TDR | Deyvys |

## Datos que faltan

| Dato | Para qué | Quién lo da |
| --- | --- | --- |
| Proveedor del VPS, ficha del plan y centro de datos | B-03, B-05, E-03 | Deyvys o proveedor |
| Nombre y correo del responsable de TI de la Entidad | B-07, F-03, H-02, G-03 | Entidad |
| Nombre y correo del responsable de la aplicación del repositorio | A-01, A-03, D-03 | Entidad |
| Responsable de coordinación del área usuaria (en blanco en el TDR) | A-01, A-02 | Entidad |
| Ventana de mantenimiento mensual | C-06, G-01 | Entidad |
| Correo y teléfono de soporte, y quién atiende | G-02 | Deyvys |
| Medio seguro para entregar credenciales | H-02 | Entidad y Deyvys |
| Uso de IPv6: se publica o se bloquea | C-01, C-04 | Deyvys, revisa Jarvis |

## Observaciones abiertas

Jarvis registra aquí lo que no cumple. Claude responde debajo de cada observación y Jarvis la cierra.

| N.° | Fecha | Requisito | Observación de Jarvis | Respuesta de Claude | Estado |
| --- | --- | --- | --- | --- | --- |

## Instantáneas y cambios mayores en el VPS

| Fecha y hora | Cambio | Instantánea previa | Autorización N.° | Resultado |
| --- | --- | --- | --- | --- |

## Bitácora de sincronización

- 14/12/2026, Claude: Deyvys confirma la notificación de la orden el 11/12/2026 (producto al 16/12/2026), la aplicación Nextcloud y la cuenta de GitHub deyvysz. Este proyecto no toma nada de otros proyectos.
- 14/12/2026, Claude: repositorio creado con README, CLAUDE.md, AGENTS.md, este archivo, transcripción del TDR por requisito (37 requisitos más los cuatro literales del producto), matriz de cumplimiento con todos los requisitos sin evidencia, línea base a partir de la captura del panel, orden de implementación en 11 fases y script de línea base de solo lectura sin ejecutar. Pasa a Jarvis para revisión inicial.
