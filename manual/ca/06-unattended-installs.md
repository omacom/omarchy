# Instal·lacions desateses

Aquest capítol és per a les persones que instal·len Omarchy en moltes màquines o màquines virtuals (VM) i no volen respondre les preguntes de l'instal·lador cada vegada. Si esteu instal·lant el vostre propi ordinador, el podeu saltar.

La ISO d'Omarchy es pot instal·lar sola sense ningú al teclat. Li doneu les respostes com a uns quants fitxers en una segona unitat petita. Si l'instal·lador troba una segona unitat etiquetada `cidata` que conté aquests fitxers, els copia, omet completament l'assistent de configuració i reinicia directament al sistema acabat, tot sol. No hi ha cap compilació especial de la ISO ni cap entrada addicional al menú d'arrencada: sense cap unitat d'aquest tipus connectada, res no canvia i obteniu l'assistent normal.

Això fa que Omarchy sigui ideal com a imatge base per a entorns de desenvolupament d'un sol ús: creeu una VM a Proxmox o amb Packer, arrenqueu-la, escriviu la contrasenya del disc un cop es reiniciï i accediu-hi per SSH. L'etiqueta `cidata` no és un invent d'Omarchy. És la que utilitza cloud-init, l'eina estàndard per configurar màquines al núvol, per a les seves unitats `NoCloud`, de manera que totes les eines de virtualització habituals ja saben com connectar una unitat d'aquest tipus.

## Els fitxers de configuració

Els fitxers són exactament els que escriu el propi assistent de l'instal·lador, així que la manera més fàcil d'obtenir un conjunt inicial és fer una instal·lació interactiva (en una VM, per exemple) i copiar el que ha escrit a `/root`:

| Fitxer | Obligatori | Finalitat |
|------|----------|---------|
| `user_configuration.json` | Sí | Disc, nom d'amfitrió, zona horària, teclat |
| `user_credentials.json` | Sí | Nom d'usuari i resum de la contrasenya, i la contrasenya de xifratge del disc |
| `authorized_keys` | No | Claus públiques SSH, una per línia |
| `tailscale_authkey` | No | Clau d'autenticació de Tailscale per unir-se a la vostra tailnet (la vostra xarxa privada de Tailscale) en la primera arrencada |

Alguns detalls per emplenar-los:

- Genereu el resum de la contrasenya per a `user_credentials.json` amb `openssl passwd -6 "yourpassword"`.
- La contrasenya de xifratge del disc va al nivell superior de `user_credentials.json` com a `encryption_password`. És d'allà on la llegeix l'instal·lador, no del bloc `disk_encryption` de `user_configuration.json`. Sense ella, tret que el provisionament s'ajorni, la instal·lació s'atura abans de tocar cap disc.
- El nom i el correu electrònic per als commits de git no formen part de la instal·lació. Definiu-los un cop la màquina estigui en marxa, per SSH per exemple, amb `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Com que conté la contrasenya del disc, tracteu la unitat cidata com el secret que és.

### Instal·lar sense propietari encara

També podeu deixar-hi un fitxer buit anomenat `defer-provisioning` en lloc de `user_credentials.json`. Això executa la mateixa [instal·lació de preparació per a un altre propietari](02-getting-started.md) que podeu activar interactivament: la màquina s'instal·la sense cap dada personal, i qui l'arrenqui primer tria el seu teclat i crea el seu usuari. És el mode per als equips de creació d'imatges, on la unitat no hauria de portar les credencials de ningú.

## Accés SSH

Quan `authorized_keys` és present, la instal·lació configura les claus com a `~/.ssh/authorized_keys` de l'usuari, activa `sshd` (el servei que accepta inicis de sessió SSH) i obre el tallafoc per a ell. Una instal·lació estàndard d'Omarchy es distribueix amb aquest servei desactivat i el port tancat, de manera que, en cas contrari, una màquina desatesa seria inabastable. La instal·lació només afegeix les vostres claus. No relaxa cap dels altres paràmetres d'autenticació del dimoni SSH.

Quan `tailscale_authkey` és present, la màquina s'uneix a la vostra tailnet en la primera arrencada: Tailscale s'instal·la des dels paquets inclosos a la ISO, el tallafoc permet la interfície de la tailnet i una tasca en segon pla executa la unió tan bon punt la màquina té xarxa de debò, i ho reintenta fins que ho aconsegueix. Utilitzeu una clau reutilitzable i preautoritzada perquè una mateixa imatge d'unitat pugui servir per a moltes màquines.

## Creació de la unitat cidata

Qualsevol sistema de fitxers amb l'etiqueta correcta funciona. Una ISO petita és la manera fàcil:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Després connecteu-la a la VM al costat de la ISO d'Omarchy. Aquí teniu un exemple complet amb Proxmox:

```bash
qm create 101 --name my-omarchy \
  --bios ovmf --machine q35 --cpu host --cores 4 --memory 8192 \
  --ostype l26 --scsihw virtio-scsi-single \
  --efidisk0 local-lvm:0,efitype=4m,pre-enrolled-keys=0 \
  --scsi0 local-lvm:40,discard=on,iothread=1 \
  --net0 virtio,bridge=vmbr0 --vga virtio --serial0 socket \
  --ide2 local:iso/omarchy.iso,media=cdrom \
  --ide3 local:iso/cidata.iso,media=cdrom \
  --boot order='scsi0;ide2'

qm start 101
```

L'ordre d'arrencada posa el disc primer a propòsit: el disc buit deixa pas a la ISO en la primera arrencada, i el sistema instal·lat arrenca des del disc per sempre més.

## La contrasenya del disc en arrencar

Totes les instal·lacions estan xifrades, així que les instal·lacions desateses no ho són del tot: algú encara ha d'escriure la contrasenya del disc a cada arrencada.

- Una màquina que ha d'arrencar sense ningú present pot activar l'[inici de sessió sense contrasenya](49-security.md#passwordless-login) després de la seva primera arrencada.
- Amb `defer-provisioning`, la primera arrencada es desbloqueja sola per a la configuració, i la contrasenya que s'hi triï desbloqueja la unitat a partir d'aleshores.
