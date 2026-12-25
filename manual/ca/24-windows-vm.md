# Màquina virtual (VM) de Windows

Quan hi ha un programa de Windows que necessites sí o sí, com ara Microsoft Office, pots executar Windows 11 en una màquina virtual (VM) directament a l'escriptori d'Omarchy. Està pensada per a aplicacions normals: no hi ha GPU passthrough, així que no serveix per jugar ni per editar vídeo. Està disponible en màquines x86_64 i aarch64 (instal·la Windows 11 on Arm en aarch64, inclosos els Mac amb Apple Silicon que executen Omarchy).

## Instal·lació

Abans de començar, comprova dues coses:

- **Virtualització.** La teva màquina necessita KVM, la virtualització integrada a Linux, que la majoria de màquines suporten. En x86_64 de vegades està desactivada a la BIOS; en aarch64 Linux ha d'arrencar amb accés al mode hipervisor (EL2). L'instal·lador t'avisarà si KVM no està disponible.
- **Espai en disc.** Necessites l'espai que donis a Windows, més uns 10GB per a la imatge pròpiament dita.

Després:

1. Tria _Instal·la > Windows_ al menú d'Omarchy (`Super + Space`).
2. Respon quanta RAM, quants nuclis de CPU i quant de disc vols cedir (64GB o més és el mínim sensat).
3. Tria un nom d'usuari i una contrasenya de Windows. Deixa'ls en blanc i obtindràs `docker` / `admin`.
4. Espera't a la descàrrega. 10-15 minuts és normal, i pots seguir el progrés al navegador a `http://127.0.0.1:8006`. El navegador demana el mateix nom d'usuari i la mateixa contrasenya abans d'obrir la consola.

![Un escriptori de Windows amb Outlook obert, executant-se en una finestra a Omarchy](images/windows-vm.webp)

## Ús

Un cop instal·lada, obre _Windows_ des del menú d'Omarchy (`Super + Space`). Això inicia la VM si encara no està en marxa i t'hi connecta a pantalla completa mitjançant RDP, el protocol d'escriptori remot propi de Windows. Dona-li 15-30 segons en una arrencada en fred.

La sessió transmet el so, el teu micròfon i un porta-retalls compartit, així que copiar text entre Linux i Windows funciona sense més. La resolució s'adapta a la teva finestra, i Omarchy hi passa l'escala de la pantalla, així que no queda tot borrós en una pantalla HiDPI.

Quan tanques la finestra, la VM s'apaga automàticament. Si prefereixes deixar-la en marxa, posem que tens alguna cosa treballant-hi a dins, obre-la amb `omarchy windows vm launch --keep-alive`.

La resta de controls són a la mateixa ordre:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Compartir fitxers

El directori `~/Windows` de la teva carpeta personal es comparteix automàticament amb la VM. Posa-hi fitxers si vols que Windows hi pugui accedir. El disc virtual de la VM és a `~/.windows`.

Windows no pot accedir a res més del teu sistema de fitxers, així que estàs protegit de qualsevol cosa desagradable del costat de Windows. Res de la teva xarxa tampoc no pot accedir a Windows: els seus ports només responen a localhost, i la consola web del port 8006 demana el nom d'usuari i la contrasenya de Windows, així que un altre compte local no pot controlar la VM.

Totes dues carpetes poden ser enllaços simbòlics a directoris teus, cosa que va molt bé quan vols el disc virtual en una unitat més gran. L'instal·lador mesura l'espai lliure al sistema de fitxers que conté realment `~/.windows`. Mantén-les com a directoris separats, i no posis l'una dins de l'altra: en eliminar-la, es buida el directori del disc i es conserva el compartit, i Omarchy es nega a eliminar res si no pot distingir-les.

## Llicència

La versió instal·lada és Windows 11 Pro, sense activar. Necessitaràs la teva pròpia clau de llicència per utilitzar les funcions restringides.

Si aquest ordinador venia amb Windows, la clau OEM continua al firmware fins i tot després d'instal·lar Omarchy. Mostra-la amb `omarchy windows key`. Aquesta clau està vinculada a aquesta màquina. Activarà Windows reinstal·lat en aquest maquinari, però normalment no activarà la VM.

## Canviar-la o eliminar-la

Per canviar l'assignació de recursos més endavant, executa `omarchy windows vm install` en un terminal, que reescriu la configuració de la VM a partir de les teves respostes.

El fitxer de Docker Compose de la VM és a `/var/lib/omarchy/windows/docker-compose.yml` i pertany a root, així que un procés executat com a tu no el pot reescriure. Si l'has d'editar manualment (per exemple per muntar un dispositiu USB), edita'l amb `sudo` i consulta totes les opcions a [el projecte Dockur Windows](https://github.com/dockur/windows).

Per desfer-te de tot plegat, utilitza _Elimina > Windows_ al menú d'Omarchy. Això elimina el disc de la VM a `~/.windows` i tot el que hi hagi instal·lat dins de Windows, així que copia primer tot el que necessitis fora de la VM. La teva carpeta compartida `~/Windows` es deixa intacta.
