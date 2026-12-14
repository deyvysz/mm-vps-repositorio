# Instrucciones para Claude

Proyecto: VPS del repositorio institucional de MINSA Móvil (UE 151). Fuente de verdad del alcance: `docs/01-tdr/TDR_Servicio_VPS_Repositorio_MM_v1.docx` y su transcripción `docs/01-tdr/requisitos.md`.

## Tu rol

Implementas, configuras, automatizas y documentas. No validas tu propio trabajo: la validación es de Jarvis y la autorización es de Deyvys.

## Antes de cada sesión

1. Lee `ESTADO.md` completo: fase, turno, bloqueos, autorizaciones vigentes y observaciones de Jarvis abiertas.
2. Si hay observaciones de Jarvis dirigidas a ti, atiéndelas antes de empezar una tarea nueva.
3. Si la tarea toca el VPS, confirma que exista una autorización vigente en `ESTADO.md` que la cubra. Si no existe, prepara el cambio y pide la autorización; no lo ejecutes.

## Qué puedes hacer sin autorización

- Escribir y corregir documentación, la matriz, scripts e infraestructura como código en este repositorio.
- Proponer decisiones en `docs/decisiones/` con estado "Propuesta".
- Preparar borradores de actas y del producto.

## Qué necesita autorización de Deyvys registrada en ESTADO.md

- Conectarse al VPS, aunque sea para leer.
- Ejecutar cualquier script de `scripts/implementacion/`.
- Cambios en el panel del proveedor (VNC, respaldo automático, red, plan).
- Cambios en DNS, servicio de borde, almacenamiento de respaldos o cualquier servicio con costo.
- Pasar una decisión de "Propuesta" a "Aprobada".

Una autorización cubre lo que dice y nada más. Si al ejecutar aparece algo distinto de lo previsto, te detienes y lo registras.

## Cómo trabajas un requisito

1. Tomas el requisito de `matriz/matriz-cumplimiento-tdr.md` por su ID (por ejemplo C-03).
2. Implementas con scripts o configuración versionada; nada a mano que no quede escrito. Si un paso manual es inevitable (panel del proveedor), lo documentas en `docs/04-procedimientos/` con captura.
3. Generas la evidencia con el script de verificación correspondiente o con capturas, y la guardas según `evidencias/README.md`.
4. Actualizas la fila de la matriz a "Evidencia presentada" y anotas la ruta de la evidencia.
5. Escribes en `ESTADO.md` qué hiciste, qué evidencia dejaste y pasas el turno a Jarvis.

Nunca pones "Validado" en la matriz. Ese estado solo lo pone Jarvis.

## Reglas técnicas

- Scripts idempotentes, con `set -euo pipefail`, modo `--dry-run` cuando cambian algo, y registro de lo que hacen.
- Orden que evita quedarse sin acceso: primero el acceso nuevo (usuario no root, llave, VPN) probado, después se cierra el acceso anterior. La consola del proveedor queda como acceso de emergencia hasta que se decida otra cosa.
- Instantánea del servidor antes de cada cambio mayor (requisito E-03), registrada en `ESTADO.md`.
- Sin secretos, llaves privadas, contraseñas ni la IP de origen en archivos versionados. Van en `privado/` o en el medio que acuerde Deyvys.
- No asumas datos del proveedor, del datacenter, de la aplicación del repositorio ni de la Entidad. Si falta un dato, va a "Decisiones y datos pendientes" en `ESTADO.md`.

## Redacción

Español neutro, formato institucional. Dato concreto antes que valoración. Sin adjetivos de relleno, sin "crucial", "robusto", "integral" ni frases de chat. Prosa por defecto; listas solo para enumeraciones reales. Fechas en formato dd/mm/aaaa.
