#!/usr/bin/env bash
# Línea base del VPS. SOLO LECTURA: no instala ni cambia nada.
# Requisitos: B-01, B-02, B-03, B-04, D-01; estado inicial de C-03 y C-04.
# Requiere autorización de Deyvys en ESTADO.md para conectarse al servidor.
# Uso: sudo bash 00-linea-base.sh > B-servidor_$(date +%Y%m%d-%H%M)_linea-base.txt
# La salida incluye direcciones IP: revisar y ocultar antes de versionar (ver evidencias/README.md).
set -uo pipefail

seccion() { printf '\n===== %s =====\n' "$1"; }
ejecutar() { printf '\n$ %s\n' "$*"; "$@" 2>&1 || printf '(comando no disponible o con error: %s)\n' "$?"; }

seccion "Contexto"
echo "Fecha: $(TZ=America/Lima date '+%d/%m/%Y %H:%M:%S %Z')"
ejecutar hostname
ejecutar id
ejecutar uptime

seccion "B-04 Sistema operativo"
ejecutar cat /etc/os-release
ejecutar uname -a

seccion "B-01 CPU"
ejecutar nproc
ejecutar lscpu

seccion "B-02 Memoria"
ejecutar free -h

seccion "B-03 y D-01 Discos, particiones y montajes"
ejecutar lsblk -o NAME,SIZE,TYPE,ROTA,FSTYPE,MOUNTPOINTS,MODEL
ejecutar df -hT
ejecutar cat /etc/fstab
command -v pvs >/dev/null && ejecutar pvs
command -v lvs >/dev/null && ejecutar lvs

seccion "C-03 Acceso SSH (estado inicial)"
command -v sshd >/dev/null && sshd -T 2>/dev/null | grep -Ei '^(port|permitrootlogin|passwordauthentication|pubkeyauthentication|kbdinteractiveauthentication|listenaddress) ' || echo "(sshd -T no disponible)"
ejecutar getent passwd 0

seccion "C-04 Puertos en escucha y cortafuegos (estado inicial)"
ejecutar ss -tulpn
command -v ufw >/dev/null && ejecutar ufw status verbose
command -v nft >/dev/null && ejecutar nft list ruleset
command -v iptables >/dev/null && ejecutar iptables -S
command -v ip6tables >/dev/null && ejecutar ip6tables -S

seccion "Red"
ejecutar ip -brief address

seccion "Actualizaciones pendientes (solo consulta)"
if command -v apt >/dev/null; then ejecutar apt list --upgradable; fi
if command -v dnf >/dev/null; then ejecutar dnf -q check-update; fi

seccion "Fin"
