# Requisitos del TDR por identificador

Transcripción literal del TDR v1 (`TDR_Servicio_VPS_Repositorio_MM_v1.docx`, SHA-256 `14763c7c1721d69c75a1bd8d5b8a4fe1e7b8272dcca2171bf6f8fbbbe0240e2d`). Cada requisito tiene un ID que se usa en la matriz, en las evidencias y en ESTADO.md. Si el TDR cambia, se agrega la versión nueva y se rehace esta transcripción; no se edita a mano.

## Objetivo

Proveer un servidor virtual (VPS) de almacenamiento con 400 GB de disco SSD y una suscripción de doce (12) meses, administrado y con respaldo independiente, listo para que se instale la aplicación del repositorio institucional. La instalación de la aplicación del repositorio se realiza por separado.

## a) Inicio y planificación

- A-01: Realizar la reunión de inicio con el área usuaria y el responsable de instalar la aplicación del repositorio, y suscribir el acta correspondiente.
- A-02: Elaborar el Plan de Trabajo, con cronograma, hitos, responsables de coordinación de la Entidad y criterios de aceptación.
- A-03: Confirmar con el responsable de la aplicación del repositorio el sistema operativo, los componentes y los puertos que requiere.

## b) Servidor virtual (VPS)

- B-01: Cuatro (04) vCPU.
- B-02: Ocho (08) GB de memoria RAM.
- B-03: Cuatrocientos (400) GB de almacenamiento SSD o NVMe.
- B-04: Sistema operativo Linux con soporte vigente del fabricante durante toda la suscripción, o el que indique el responsable de la aplicación del repositorio.
- B-05: Centro de datos con certificación ISO/IEC 27001 o equivalente.
- B-06: Almacenamiento ampliable sin reinstalar el servidor ni mover los datos.
- B-07: Alerta al responsable de TI de la Entidad cuando el disco supere el 80 % de su capacidad.
- B-08: Suscripción de doce (12) meses activa, con sus fechas de inicio y fin (Objetivo y Entregables, literal b).

## c) Seguridad y acceso

- C-01: Publicar el repositorio solo por el puerto 443 (HTTPS), a través de un proxy inverso con certificado TLS vigente durante toda la suscripción.
- C-02: Proteger el acceso público con un servicio de borde (red de distribución de contenidos y cortafuegos de aplicaciones web) que oculte la dirección IP del servidor y acepte en el puerto 443 solo el tráfico que llega por ese servicio.
- C-03: Administrar el servidor solo por VPN y llave SSH, sin acceso con contraseña ni con el usuario root.
- C-04: Configurar un cortafuegos con política de denegación por defecto.
- C-05: Cifrar el disco de datos o los volúmenes donde se guardan los archivos.
- C-06: Aplicar las actualizaciones de seguridad del sistema operativo al menos una vez al mes, en una ventana coordinada con la Entidad.

## d) Preparación para la aplicación del repositorio

- D-01: Dejar el disco de datos separado del sistema operativo, de modo que el servidor pueda reinstalarse sin tocar los archivos.
- D-02: Dejar la configuración del servidor automatizada y documentada (contenedores, scripts o infraestructura como código), de modo que pueda volver a construirse a partir de lo entregado.
- D-03: Entregar al responsable de la aplicación del repositorio los accesos necesarios para instalarla, y acompañar la instalación.

## e) Respaldo independiente y restauración

- E-01: Respaldo incremental de los archivos del repositorio y de su base de datos, si la tiene, con retención de treinta (30) días y una copia mensual con retención de doce (12) meses. (Las penalidades hablan de "respaldo diario".)
- E-02: Proteger los respaldos contra borrado o cifrado desde el servidor (copias inmutables o con bloqueo de borrado), para que un ataque de ransomware sobre el repositorio no alcance las copias.
- E-03: Instantánea (snapshot) del servidor antes de cada cambio mayor.
- E-04: Prueba de restauración al habilitar el servicio y luego una vez al mes, recuperando una carpeta y un archivo en una versión anterior, con acta del resultado.
- E-05: Respaldo cifrado y fuera del proveedor (Matriz mínima de riesgos, riesgo "Pérdida o daño de los respaldos").

## f) Monitoreo

- F-01: Monitorear la disponibilidad del repositorio, el uso de CPU, memoria y disco y el resultado de los respaldos.
- F-02: Centralizar los registros (logs) del servidor, con retención de treinta (30) días.
- F-03: Dar al responsable de TI de la Entidad acceso de consulta a los tableros de monitoreo.

## g) Soporte y niveles de servicio durante la suscripción

- G-01: Disponibilidad mensual del servidor de 99.5 % o más, sin contar los mantenimientos programados y coordinados con la Entidad.
- G-02: Canal de soporte por correo electrónico y teléfono. Incidente crítico (el repositorio no responde o hay pérdida de datos): atención en un máximo de dos (02) horas, todos los días. Otros incidentes y pedidos de restauración: atención en un máximo de un (01) día hábil.
- G-03: Informe mensual por correo electrónico con la disponibilidad, el uso del disco, los incidentes y su solución, las actualizaciones aplicadas, los respaldos y el resultado de la prueba de restauración. Plazo: dentro de los cinco (05) primeros días hábiles del mes siguiente (Otras penalidades).

## h) Entrega y cierre

- H-01: Entregar la documentación de la arquitectura, la configuración y los procedimientos de operación y de restauración, en formatos editables.
- H-02: Entregar al responsable de TI de la Entidad las credenciales de administración por un medio seguro acordado con la Entidad.
- H-03: Al terminar la suscripción, entregar la copia completa de los archivos con su estructura de carpetas, y de la base de datos de la aplicación si la tiene, y apoyar su traslado a otra infraestructura durante quince (15) días calendario, sin costo adicional.
- H-04: Eliminar de forma segura los datos de la Entidad del servidor y de los respaldos al término de la suscripción, con constancia.
- H-05: Aviso con treinta (30) días de anticipación al vencimiento de la suscripción (Matriz mínima de riesgos, riesgo "Disco lleno o vencimiento de la suscripción").

## Confidencialidad y datos personales

- X-01: Tratar los datos personales alojados en la infraestructura conforme a la Ley N.° 29733 y su Reglamento, y solo para la prestación del servicio. La información es de propiedad exclusiva de la Entidad.

## Producto único (Entregables)

Plazo: hasta cinco (05) días calendario contados a partir del día siguiente de notificada la orden de servicio. Contenido mínimo:

- P-a: Acta de inicio y Plan de Trabajo.
- P-b: Constancia del servidor habilitado, con la suscripción de doce (12) meses activa y sus fechas de inicio y fin.
- P-c: Acta de pruebas: publicación solo por el puerto 443, administración solo por VPN, cortafuegos, cifrado, respaldo y restauración de un archivo y de una carpeta, alertas y tableros.
- P-d: Acta de entrega de accesos al responsable de la aplicación del repositorio.

## Plazos

Ejecución hasta 370 días calendario desde el día siguiente de notificada la orden de servicio: habilitación hasta 5 días calendario; suscripción, soporte y niveles de servicio por 365 días calendario contados desde la conformidad del producto.
