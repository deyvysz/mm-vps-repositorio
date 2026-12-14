# Evidencias

Cada evidencia se guarda en la carpeta de su sección del TDR y se registra en `indice.md` con su hash. Una evidencia sin registro en el índice no cuenta.

## Carpetas

`00-linea-base`, `A-inicio`, `B-servidor`, `C-seguridad`, `D-preparacion`, `E-respaldo`, `F-monitoreo`, `G-soporte`, `H-entrega`.

## Nombre del archivo

`<ID>_<aaaammdd-hhmm>_<descripcion-corta>.<ext>`

Ejemplos: `C-03_20261216-1030_ssh-con-contrasena-rechazado.txt`, `B-01_20261215-0900_lscpu.txt`.

## Qué debe tener cada evidencia

- Fecha y hora con zona horaria (America/Lima), servidor o equipo desde donde se tomó y comando ejecutado.
- Salida completa, sin editar. Si hay que ocultar algo (IP de origen, usuario, llave), se reemplaza por `[OCULTO]` y se guarda la versión completa en `privado/` con el mismo nombre.
- Las capturas muestran la fecha y hora del equipo cuando sea posible.

## Qué no se guarda aquí

Contraseñas, llaves privadas, códigos de recuperación, configuraciones de VPN con llaves, ni la IP de origen del servidor. Eso va en `privado/`, que no se versiona.

## Registro en el índice

```bash
sha256sum evidencias/C-seguridad/C-03_20261216-1030_ssh-con-contrasena-rechazado.txt
```

Se agrega una fila en `indice.md` con el ID, la ruta, el hash, quién la tomó y la fecha.
