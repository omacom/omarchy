# VM de Windows

Quan hi ha un programa de Windows que necessites sí o sí, com Microsoft Office, pots executar Windows 11 en una màquina virtual (VM) directament a l'escriptori d'Omarchy. Està pensada per a aplicacions normals: no hi ha GPU passthrough, de manera que no és adequada per a jocs ni per a l'edició de vídeo. Només està disponible en màquines x86_64.

## Instal·lació

Abans de començar, comprova dues coses:

- **Virtualització.** La teva màquina necessita KVM, la virtualització integrada a Linux, que la majoria de màquines admeten. De vegades està desactivada a la BIOS, i l'instal·lador t'ho dirà si és el cas.
- **Espai en disc.** Necessites tot el que donis a Windows, més uns 10GB per a la imatge pròpiament dita.

Després:

1. Tria _Instal·la > Windows_ al menú d'Omarchy (`Super + Space`).
2. Respon quanta RAM, quants nuclis de CPU i quant disc hi vols destinar (64GB o més és el mínim sensat).
3. Tria un nom d'usuari i una contrasenya de Windows. Deixa'ls en blanc i obtindràs `docker` / `admin`.
4. Espera que acabi la descàrrega. 10-15 minuts és normal, i pots seguir el progrés al navegador a `http://127.0.0.1:8006`. El navegador demana el mateix nom d'usuari i la mateixa contrasenya abans d'obrir la consola.

![Un escriptori de Windows amb Outlook obert, executant-se en una finestra a Omarchy](images/windows-vm.webp)

## Ús

Un cop instal·lada, obre _Windows_ des del menú d'Omarchy (`Super + Space`). Això inicia la VM si encara no està en marxa i t'hi connecta a pantalla completa mitjançant RDP, el protocol d'escriptori remot propi de Windows. Dona-li 15-30 segons en una arrencada en fred.

La sessió inclou el so, el micròfon i un porta-retalls compartit, de manera que copiar text entre Linux i Windows funciona sense més. La resolució s'adapta a la finestra, i Omarchy hi aplica l'escalat de la pantalla, així que no és un desastre borrós en una pantalla HiDPI.

Quan tanques la finestra, la VM s'apaga automàticament. Si prefereixes deixar-la en marxa, posem que hi tens alguna cosa treballant, obre-la amb `omarchy windows vm launch --keep-alive`.

La resta de controls són a la mateixa ordre:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Compartició de fitxers

El directori `~/Windows` de la teva carpeta personal es comparteix automàticament amb la VM. Posa-hi fitxers si vols que Windows hi pugui accedir. El disc virtual propi de la VM és a `~/.windows`.

Windows no pot accedir a res més del teu sistema de fitxers, així que estàs protegit de qualsevol cosa dolenta que hi hagi a la banda de Windows. Tampoc no hi pot accedir res de la teva xarxa: els seus ports només responen a localhost, i la consola web del port 8006 demana el nom d'usuari i la contrasenya de Windows, de manera que un altre compte local no pot controlar la VM.

Ambdues carpetes poden ser enllaços simbòlics a directoris teus, cosa que va bé quan vols el disc virtual en una unitat més gran. L'instal·lador mesura l'espai lliure del sistema de fitxers que realment conté `~/.windows`. Mantén les dues com a directoris separats, i no posis l'una dins de l'altra: l'eliminació buida el directori del disc i conserva el compartit, i Omarchy es nega a eliminar res si no pot distingir l'una de l'altra.

## Llicència

La versió instal·lada és Windows 11 Pro, sense activar. Necessitaràs la teva pròpia clau de llicència per utilitzar les funcions restringides.

Si aquest ordinador venia amb Windows, la clau OEM encara és al firmware fins i tot després d'instal·lar Omarchy. Mostra-la amb `omarchy windows key`. Aquesta clau està vinculada a aquesta màquina. Activarà Windows reinstal·lat en aquest maquinari, però normalment no activarà la VM.

## Canviar-la o eliminar-la

Per canviar l'assignació de recursos més endavant, executa `omarchy windows vm install` en un terminal, que reescriu la configuració de la VM a partir de les teves respostes.

El fitxer Docker Compose de la VM és a `/var/lib/omarchy/windows/docker-compose.yml` i pertany a root, de manera que un procés executat com a tu no el pot reescriure. Si l'has d'editar a mà (per exemple per muntar un dispositiu USB), edita'l amb `sudo` i consulta totes les opcions a [el projecte Dockur Windows](https://github.com/dockur/windows).

Per desfer-te de tot plegat, utilitza _Elimina > Windows_ des del menú d'Omarchy. Això elimina el disc de la VM a `~/.windows` i tot el que hi ha instal·lat dins de Windows, així que copia primer fora de la VM tot el que necessitis. La carpeta compartida `~/Windows` queda intacta.
