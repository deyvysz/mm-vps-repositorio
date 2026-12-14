# Matriz de cumplimiento del TDR

TDR: `docs/01-tdr/TDR_Servicio_VPS_Repositorio_MM_v1.docx`. Texto literal de cada requisito: `docs/01-tdr/requisitos.md`.

Actualizado: 14/12/2026. Ningún requisito tiene evidencia todavía. Producto único: hasta el 16/12/2026 (orden notificada el 11/12/2026).

## Estados

| Estado | Quién lo pone | Significado |
| --- | --- | --- |
| Pendiente de decisión | Claude o Jarvis | Falta una decisión o un dato de Deyvys o de la Entidad (ver ESTADO.md) |
| Sin evidencia | Claude | Requisito sin implementar o sin evidencia |
| En implementación | Claude | Con autorización vigente, en curso |
| Evidencia presentada | Claude | Evidencia guardada e indexada; espera revisión |
| Observado | Jarvis | La evidencia no demuestra el cumplimiento; ver observación en ESTADO.md |
| Validado | Jarvis | Jarvis comprobó la evidencia contra el criterio de aceptación |

Momento: H = se cumple en la habilitación (producto único); R = recurrente durante la suscripción (en el producto se presenta el procedimiento y la primera ejecución); C = al cierre de la suscripción.

## a) Inicio y planificación

| ID | Requisito | Momento | Evidencia requerida | Criterio de aceptación | Producto | Estado | Línea base y dependencias |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A-01 | Reunión de inicio y acta suscrita | H | Acta firmada (PDF) y editable | Acta con fecha, asistentes del área usuaria y del responsable de la aplicación, acuerdos y firmas | P-a | Pendiente de decisión | Falta fecha de reunión y nombres de los participantes |
| A-02 | Plan de Trabajo con cronograma, hitos, responsables de la Entidad y criterios de aceptación | H | Plan de Trabajo (docx y PDF) | Contiene los cuatro elementos; criterios iguales a esta matriz | P-a | Sin evidencia | El TDR deja en blanco el responsable del área usuaria |
| A-03 | Confirmar con el responsable de la aplicación SO, componentes y puertos | H | Acta o correo del responsable de la aplicación | Lista de SO, componentes y puertos firmada o enviada por el responsable | P-a | Pendiente de decisión | Aplicación: Nextcloud (Deyvys, 14/12/2026). Falta la confirmación del responsable de la aplicación sobre SO, base de datos, componentes y puertos. Bloquea B-04, C-01, D-01, E-01 y F-01 |

## b) Servidor virtual

| ID | Requisito | Momento | Evidencia requerida | Criterio de aceptación | Producto | Estado | Línea base y dependencias |
| --- | --- | --- | --- | --- | --- | --- | --- |
| B-01 | 4 vCPU | H | Captura del panel y salida de `nproc` / `lscpu` | 4 o más vCPU | P-b | Sin evidencia | Panel 14/12: 12 núcleos (falta salida del SO) |
| B-02 | 8 GB de RAM | H | Captura del panel y salida de `free -h` | 8 GB o más | P-b | Sin evidencia | Panel 14/12: 48 GB (falta salida del SO) |
| B-03 | 400 GB SSD o NVMe | H | Captura del panel, salida de `lsblk -d -o NAME,SIZE,ROTA,MODEL` y ficha del plan | 400 GB o más; tipo SSD o NVMe acreditado por el proveedor | P-b | Sin evidencia | Panel 14/12: 400 GB; el panel no muestra el tipo. En un VPS `ROTA` no prueba el tipo: hace falta la ficha del plan |
| B-04 | Linux con soporte vigente del fabricante toda la suscripción | H | `/etc/os-release` y página oficial de fin de soporte de esa versión | Fin de soporte posterior al fin de la suscripción | P-b | Pendiente de decisión | Panel 14/12: "Linux", sin distribución ni versión. Depende de A-03 |
| B-05 | Centro de datos ISO/IEC 27001 o equivalente | H | Certificado o página oficial del proveedor que cubra el centro de datos donde está el VPS | Certificado vigente que nombre ese centro de datos o esa región | P-b | Pendiente de decisión | Panel 14/12: región "EU". Falta proveedor, centro de datos exacto y certificado |
| B-06 | Almacenamiento ampliable sin reinstalar ni mover datos | H | Documento del proveedor sobre ampliación y diseño del volumen de datos (LVM u otro) | Procedimiento de ampliación documentado y probado o acreditado por el proveedor | P-b | Pendiente de decisión | Depende de DEC sobre disco de datos (D-01) |
| B-07 | Alerta al responsable de TI cuando el disco supere 80 % | H | Regla de alerta en el repositorio y correo de prueba recibido | Correo de alerta recibido por la dirección del responsable de TI en una prueba con umbral forzado | P-c | Pendiente de decisión | Falta correo del responsable de TI y servicio de envío |
| B-08 | Suscripción de 12 meses activa con fechas de inicio y fin | H | Captura del panel y factura o constancia del proveedor | Suscripción activa que cubra los 365 días desde la conformidad | P-b | Pendiente de decisión | Panel 14/12: creado 14/12/2026, contrato de 24 meses, renovación 13/12/2028. Cubre los 12 meses; Deyvys decide qué fechas declarar en la constancia |

## c) Seguridad y acceso

| ID | Requisito | Momento | Evidencia requerida | Criterio de aceptación | Producto | Estado | Línea base y dependencias |
| --- | --- | --- | --- | --- | --- | --- | --- |
| C-01 | Publicar solo por 443 con proxy inverso y TLS vigente toda la suscripción | H y R | Escaneo de puertos externo (IPv4 e IPv6), configuración del proxy, detalle del certificado y renovación automática | Solo 443 visible desde internet; certificado válido; renovación automática probada | P-c | Pendiente de decisión | Falta dominio o subdominio. Depende de A-03 |
| C-02 | Servicio de borde (CDN y WAF) que oculte la IP y 443 solo acepte tráfico del borde | H | Resolución DNS que no muestre la IP de origen; reglas del cortafuegos; prueba de conexión directa a la IP rechazada | DNS apunta al borde; conexión directa al 443 de la IP rechazada o sin respuesta; WAF activo | P-c | Pendiente de decisión | Falta elegir servicio de borde y tener el dominio. La IP de origen no debe publicarse en DNS ni en documentos |
| C-03 | Administración solo por VPN y llave SSH; sin contraseña ni root | H | `sshd -T` filtrado; prueba de acceso fuera de VPN rechazada; prueba con contraseña rechazada; prueba como root rechazada | Las tres pruebas negativas fallan y la conexión por VPN con llave funciona | P-c | Pendiente de decisión | Panel 14/12: usuario predeterminado root; consola VNC habilitada en el panel. Falta decidir VPN y tratamiento de la consola VNC |
| C-04 | Cortafuegos con denegación por defecto | H | Reglas activas (IPv4 e IPv6) y escaneo externo | Política de entrada por defecto "deny/drop"; solo los puertos acordados | P-c | Sin evidencia | El VPS tiene IPv4 e IPv6 públicas: ambas deben quedar cubiertas |
| C-05 | Cifrar el disco o los volúmenes de datos | H | `lsblk -f` / `cryptsetup status` y procedimiento de desbloqueo | Volumen de datos cifrado; procedimiento de desbloqueo tras reinicio documentado y probado | P-c | Pendiente de decisión | Falta decidir cifrado y cómo se desbloquea tras un reinicio |
| C-06 | Actualizaciones de seguridad al menos mensuales en ventana coordinada | H y R | Configuración de actualizaciones, ventana acordada por escrito y registro de la primera aplicación | Ventana acordada con la Entidad; registro de paquetes aplicados | P-c | Pendiente de decisión | Falta ventana de mantenimiento acordada con la Entidad |

## d) Preparación para la aplicación

| ID | Requisito | Momento | Evidencia requerida | Criterio de aceptación | Producto | Estado | Línea base y dependencias |
| --- | --- | --- | --- | --- | --- | --- | --- |
| D-01 | Disco de datos separado del SO | H | `lsblk`, `/etc/fstab` y procedimiento de reinstalación | Los archivos del repositorio están en un volumen distinto del SO; procedimiento de reinstalación que no lo toca | P-c | Pendiente de decisión | No se sabe si el plan tiene un solo disco de 400 GB. Separarlo puede exigir reinstalar o contratar un volumen adicional |
| D-02 | Configuración automatizada y documentada, reconstruible | H | Código en `infra/` y `scripts/`, y prueba de reconstrucción | Un servidor nuevo queda configurado igual ejecutando lo entregado | P-c | Pendiente de decisión | Falta acordar herramienta (scripts, Ansible, contenedores) |
| D-03 | Entregar accesos al responsable de la aplicación y acompañar la instalación | H | Acta de entrega de accesos | Acta firmada por el responsable de la aplicación | P-d | Pendiente de decisión | Falta nombre del responsable de la aplicación |

## e) Respaldo independiente y restauración

| ID | Requisito | Momento | Evidencia requerida | Criterio de aceptación | Producto | Estado | Línea base y dependencias |
| --- | --- | --- | --- | --- | --- | --- | --- |
| E-01 | Respaldo incremental diario de archivos y BD; 30 días y copia mensual por 12 meses | H y R | Configuración de la tarea y de la retención; listado de copias | Copia diaria ejecutada; política de retención 30 días y 12 mensuales configurada | P-c | Pendiente de decisión | Panel 14/12: "Auto Backup" del proveedor habilitado. Está en el mismo proveedor, no basta para E-02 ni E-05 |
| E-02 | Respaldos inmutables o con bloqueo de borrado, no alcanzables desde el servidor | H | Configuración del bloqueo en el destino; prueba de borrado desde el servidor rechazada | El servidor no puede borrar ni sobrescribir copias dentro de la retención | P-c | Pendiente de decisión | Falta elegir destino con bloqueo de borrado |
| E-03 | Instantánea antes de cada cambio mayor | H y R | Registro de instantáneas en ESTADO.md y captura del panel | Instantánea previa a cada cambio mayor registrado | P-c | Sin evidencia | Falta confirmar si el plan incluye instantáneas y cuántas |
| E-04 | Prueba de restauración al habilitar y mensual: carpeta y archivo en versión anterior, con acta | H y R | Acta de prueba con hashes antes y después | Carpeta y archivo de una versión anterior recuperados con hash idéntico al original | P-c | Sin evidencia | Depende de E-01 y E-02 |
| E-05 | Respaldo cifrado y fuera del proveedor | H | Configuración del cifrado del respaldo y ubicación del destino | Copias cifradas en un proveedor distinto al del VPS | P-c | Pendiente de decisión | Viene de la matriz de riesgos del TDR |

## f) Monitoreo

| ID | Requisito | Momento | Evidencia requerida | Criterio de aceptación | Producto | Estado | Línea base y dependencias |
| --- | --- | --- | --- | --- | --- | --- | --- |
| F-01 | Monitorear disponibilidad, CPU, memoria, disco y resultado de respaldos | H y R | Capturas de tableros y alerta de prueba | Las cinco métricas visibles; alerta ante caída y ante respaldo fallido | P-c | Pendiente de decisión | Falta elegir herramientas. La disponibilidad debe medirse desde fuera del servidor |
| F-02 | Logs centralizados con 30 días de retención | H | Configuración de retención y consulta de logs | Retención de 30 días configurada; logs del sistema, SSH, proxy y respaldo consultables | P-c | Pendiente de decisión | Falta elegir herramienta |
| F-03 | Acceso de consulta del responsable de TI a los tableros | H | Usuario de solo lectura y captura de su acceso | El responsable de TI entra y no puede modificar | P-c | Pendiente de decisión | Falta correo del responsable de TI y vía de acceso (por VPN o por el borde) |

## g) Soporte y niveles de servicio

| ID | Requisito | Momento | Evidencia requerida | Criterio de aceptación | Producto | Estado | Línea base y dependencias |
| --- | --- | --- | --- | --- | --- | --- | --- |
| G-01 | Disponibilidad mensual de 99.5 % o más | R | Reporte mensual de disponibilidad medida desde fuera | Cálculo mensual reproducible a partir del monitoreo | | Sin evidencia | Depende de F-01 |
| G-02 | Soporte por correo y teléfono; críticos en 2 h todos los días; otros en 1 día hábil | H y R | Procedimiento de incidentes con canales y tiempos | Canales publicados a la Entidad; procedimiento con tiempos del TDR | P-a | Pendiente de decisión | Falta definir el correo y el teléfono de soporte y quién atiende |
| G-03 | Informe mensual dentro de los 5 primeros días hábiles | R | Plantilla del informe y primer informe | Plantilla con los seis contenidos del TDR | | Sin evidencia | |

## h) Entrega y cierre

| ID | Requisito | Momento | Evidencia requerida | Criterio de aceptación | Producto | Estado | Línea base y dependencias |
| --- | --- | --- | --- | --- | --- | --- | --- |
| H-01 | Documentación de arquitectura, configuración, operación y restauración en formato editable | H | Documentos en `docs/` exportados a docx | Los cuatro temas cubiertos en formato editable | P-c | Sin evidencia | |
| H-02 | Credenciales al responsable de TI por un medio seguro acordado | H | Acta o cargo de entrega (sin las credenciales) | Medio acordado por escrito con la Entidad; cargo de recepción | | Pendiente de decisión | Falta acordar el medio |
| H-03 | Copia completa y apoyo al traslado por 15 días al término | C | Procedimiento de exportación | Procedimiento documentado | | Sin evidencia | Se prepara el procedimiento; se ejecuta al cierre |
| H-04 | Eliminación segura con constancia al término | C | Procedimiento y modelo de constancia | Procedimiento que cubre servidor y respaldos | | Sin evidencia | Se ejecuta al cierre |
| H-05 | Aviso 30 días antes del vencimiento | R | Recordatorio programado | Recordatorio configurado | | Sin evidencia | |
| X-01 | Datos personales conforme a la Ley N.° 29733 | H y R | Decisión registrada sobre la ubicación de los datos | Decisión de la Entidad sobre el alojamiento fuera del país registrada | | Pendiente de decisión | Panel 14/12: región "EU". El repositorio guardará archivos de trabajo de la Entidad; la Entidad debe confirmar que el alojamiento fuera del Perú es aceptable |
