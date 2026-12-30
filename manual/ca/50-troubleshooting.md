# Resolució de problemes

Aquest capítol és per a quan alguna cosa s'ha espatllat. Troba el teu símptoma a continuació. Per a preguntes del tipus «com puc...?», consulta [les preguntes freqüents](51-faq.md).

Si el teu problema no apareix aquí, executa `omarchy debug` en un terminal. Tria _Puja el registre_ i comparteix l'enllaç a #omarchy-help a [Discord](https://omarchy.org/discord). Si no tens connexió, tria _Desa al directori actual_ i comparteix el registre quan tornis a tenir connexió.

## Instal·lació i posada en marxa

### La memòria USB no arrenca

Desactiva **Secure Boot** a la configuració UEFI (la pantalla de configuració del firmware, també anomenada BIOS) abans d'arrencar des de la memòria, però deixa **TPM 2.0** activat. L'instal·lador no pot iniciar-se amb Secure Boot activat. Pots [tornar a configurar Secure Boot](49-security.md#secure-boot) un cop Omarchy estigui instal·lat. Consulta [Instal·lació d'Omarchy](02-getting-started.md).

### No puc escriure la contrasenya del disc a l'inici

Probablement fas servir un teclat Bluetooth. La contrasenya del disc no es pot introduir des d'un d'aquests teclats a l'inici, igual que no pots fer servir un teclat Bluetooth per entrar a la BIOS d'un PC. Fes servir un teclat amb cable o amb un adaptador de 2.4GHz. Consulta [Instal·lació d'Omarchy](02-getting-started.md).

### Windows ha desaparegut del menú d'arrencada

Executa `omarchy boot backend` per veure quin carregador d'arrencada tens. Amb `systemd-boot`, mantén premuda `Space` mentre l'ordinador s'inicia per mostrar el menú i, si Windows no hi apareix, tria Windows Boot Manager des del menú d'arrencada propi de l'ordinador. Amb `limine`, executa `limine-scan` per afegir Windows. Consulta [l'arrencada dual](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows demana una clau de recuperació de BitLocker

Això passa quan Windows amb BitLocker s'inicia des del menú d'arrencada d'Omarchy. Inicia'l des del menú d'arrencada propi de l'ordinador. Consulta [l'arrencada dual](04-dual-boot-install.md#turning-bitlocker-back-on).

### La configuració de Secure Boot falla o informa d'un error

Consulta la [taula de resolució de problemes de Secure Boot](49-security.md#troubleshooting).

## Actualitzacions

### Una actualització ha trencat el meu sistema

Torna a la instantània feta just abans de l'actualització: consulta les [instantànies del sistema](48-system-snapshots.md). Si això no ho soluciona, executa `omarchy debug`, tria _Puja el registre_ i comparteix l'enllaç a #omarchy-help a [Discord](https://omarchy.org/discord). Com a últim recurs, `omarchy reinstall` restaura tots els paquets i la configuració per defecte, i sobreescriu els teus propis canvis de configuració. Consulta [restablir els valors per defecte](44-dotfiles.md#resetting-to-the-defaults).

## Inici de sessió

### La meva contrasenya és rebutjada en iniciar sessió o amb sudo

Probablement l'has escrit malament deu vegades i has quedat bloquejat. El bloqueig desapareix sol al cap de dos minuts.

Si tens un altre compte d'administrador, prem `Ctrl + Alt + F2` per iniciar-hi sessió en una consola de text i executa `sudo faillock --reset --user <your-username>`. Si no, espera que el bloqueig desaparegui abans de tornar-ho a provar.

### La meva contrasenya s'accepta, però torno a la pantalla d'inici de sessió

Un fitxer d'entorn de sessió trencat pot impedir que l'escriptori s'iniciï encara que la contrasenya sigui correcta. Val especialment la pena comprovar-ho després d'editar `~/.config/uwsm/env.d/`.

Prem `Ctrl + Alt + F2`, inicia sessió amb el teu nom d'usuari i contrasenya habituals i inspecciona el diari d'usuari de l'arrencada actual:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Cerca un error que anomeni un dels teus fitxers d'entorn i mou aquest fitxer fora d'`env.d` abans de tornar a provar d'iniciar sessió. Per exemple, si l'error anomena `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Un error fatal mentre s'executa un fitxer de substitució pot impedir que l'escriptori s'iniciï. Una reversió a una instantània del sistema deixa aquests fitxers a `/home` tal com estan.

Un cop puguis iniciar sessió, corregeix la còpia desada abans de tornar-la a moure al seu lloc. `bash -n` detecta errors de sintaxi sense executar el fitxer. Mantén obert un terminal que funcioni mentre proves els canvis.

### L'escriptori no s'inicia, o la màquina té massa poca memòria per a ell

Tiny és Omarchy amb tot tret excepte el gestor de finestres. Obtens Hyprland amb les teves dreceres i finestres reals, una petita barra d'estat amb els espais de treball, el rellotge i la bateria, i un petit llançador amb `Super + Space` que obre aplicacions i reinicia o apaga. La barra superior, els panells, les notificacions i les animacions romanen desactivats.

El voldries en dos casos: com a manera de tornar a entrar quan l'escriptori complet no s'aixeca, o per fer funcionar una màquina amb molt poca memòria (un portàtil de 2 GB, una Raspberry Pi) o una que hagi de dedicar tota la seva memòria a una sola feina, com un model local.

Per entrar-hi durant una sola arrencada, quan l'escriptori està trencat:

1. Mostra el menú d'arrencada mentre l'ordinador s'inicia. Amb systemd-boot, mantén premuda `Space`. Amb Limine, prem qualsevol tecla tan bon punt aparegui. (`omarchy boot backend` et va dir quin tens, quan tot funcionava; si no ho saps, prova tots dos.)
2. Amb systemd-boot, tria _Tiny Omarchy_. Amb Limine, prem `e` a l'entrada d'Omarchy i afegeix `omarchy.tiny` al final de la línia d'ordres del nucli.
3. Inicia sessió, obre un terminal i arregla el que estigui trencat. La següent arrencada tornarà a ser l'escriptori complet.

Per romandre a Tiny fins que diguis el contrari:

1. Obre el menú del sistema (`Super + Escape`), mantén premuda `Ctrl` i _Reinicia_ es convertirà en _Reinicia a Tiny_. O executa `omarchy system tiny on`.
2. Per tornar, executa `omarchy system tiny off`, que reinicia a l'escriptori complet.

`omarchy system tiny status` t'indica en quin ets i quin serà a la propera arrencada.

Algunes coses funcionen de manera diferent a Tiny, perquè les peces que normalment se n'encarreguen no estan en marxa:

- En bloquejar amb `Super + Ctrl + L`, tancar la tapa o suspendre, se't tanca la sessió i tornes a la pantalla d'inici de sessió. Res no es bloqueja quan la màquina roman inactiva, però en un portàtil la pantalla s'apaga al cap de deu minuts sense escriure ni moure el punter (desplaçar-se, fer clic o tocar, per si sols, no compten), i qualsevol tecla la torna a encendre. Els vídeos i els jocs la mantenen encesa.
- No hi ha notificacions.
- El Wi-Fi i el Bluetooth es configuren des del terminal: `nmtui` per al Wi-Fi, i `omarchy bluetooth start` per activar el Bluetooth abans d'utilitzar `omarchy bluetooth`.
- Qualsevol cosa que mostraria una sol·licitud de contrasenya necessita, en canvi, `sudo` en un terminal.
- Els temes es canvien amb `omarchy theme set`.

## Teclat i pantalla

### Totes les meves dreceres amb Super han deixat de funcionar

En alguns portàtils ASUS ROG i TUF, `Fn + Super` és una combinació fàcil de passar per alt que activa un bloqueig de la tecla Windows del firmware (pensat per jugar, perquè no surtis d'un joc per accident). Res a la pantalla t'indica que ha passat. Mentre el bloqueig està activat, Super no emet absolutament res, de manera que totes les dreceres d'Omarchy que utilitzen Super simplement s'aturen, i sembla que Hyprland s'hagi trencat.

Prem `Fn + Super` una vegada abans d'endinsar-te a `~/.config/hypr/` i, si això no fa tornar Super, prem-la una altra vegada perquè no deixis el bloqueig activat. Això no és el bloqueig Fn, que només canvia el que fa la fila de tecles F.

### Algunes aplicacions es veuen massa grans o massa petites a la meva pantalla

Les aplicacions GTK i X11 comparteixen una sola escala entre totes les pantalles. Amb diverses pantalles connectades, les aplicacions poden semblar petites a la més densa. Si les aplicacions són massa grans, comprova si hi ha una substitució `GDK_SCALE` a `~/.config/hypr/monitors.lua`. Tria una escala per a la teva pantalla al panell de pantalla (`Super + Ctrl + D`) i reinicia les aplicacions afectades. Consulta [pantalles](34-monitors.md#when-some-apps-come-out-oversized).

Per a Spotify, pots utilitzar `Ctrl + Minus` per reduir la interfície (i `Ctrl + Plus` per fer-la més gran).

## Maquinari

### Tot el meu maquinari funciona?

Executa `omarchy rollcall` en un terminal. Comprova les coses que tendeixen a faltar en maquinari nou o poc habitual, i diu si cadascuna supera la prova, falla o s'omet, amb el motiu:

| Comprovació | Supera la prova quan |
| --- | --- |
| `wifi` | L'adaptador Wi-Fi té un driver i NetworkManager el pot utilitzar |
| `bluetooth` | El controlador Bluetooth té un driver i està engegat |
| `audio-output` | Els altaveus o els auriculars arriben al sistema de so |
| `audio-input` | El micròfon integrat també (portàtils) |
| `panel` | La pantalla integrada està connectada (portàtils) |
| `backlight` | La brillantor de la pantalla integrada es pot ajustar (portàtils) |
| `touchpad` | Es detecta el panell tàctil integrat (portàtils) |
| `graphics` | L'escriptori el dibuixa la GPU, no la CPU |
| `battery` | Es pot llegir la càrrega i l'estat de salut de la bateria |
| `services` | Cap servei del sistema ha fallat |

El maquinari que la teva màquina no té s'omet, i també una ràdio que hagis apagat tu mateix. El maquinari que hi és sense un driver que funcioni és un error.

Anomena les comprovacions per executar-ne només algunes, com `omarchy rollcall wifi bluetooth`. No canvia res i no necessita cap contrasenya.

L'informe omet qualsevol cosa personal, com noms de xarxa, números de sèrie i el teu nom d'usuari, de manera que el pots enganxar directament en una [incidència de GitHub](https://github.com/omacom/omarchy/issues) o a #omarchy-help a Discord.

### El Wi-Fi, el Bluetooth, l'àudio o el panell tàctil acaben de deixar de funcionar

Abans de reiniciar, prova de reiniciar la peça conflictiva per separat. _Actualitza > Maquinari_ al menú d'Omarchy (`Super + Space`) té Wi-Fi, Bluetooth, Àudio i Panell tàctil, i recarregar-ne un aclareix la majoria de situacions del tipus «funcionava fa cinc minuts»: uns auriculars Bluetooth que no es tornen a connectar, un panell tàctil que ha deixat de respondre després d'una suspensió, un so que ha desaparegut en desconnectar un monitor.

### Els meus altaveus externs no sonen

Probablement perquè no estan configurats com a sortida principal. Fes clic a la icona de l'altaveu al costat dret de la barra superior, i s'obrirà el panell de volum on pots triar el dispositiu de sortida (i també mesclar els volums per aplicació).

### Els altaveus del meu portàtil sonen malament

En alguns portàtils, Omarchy aplica automàticament un ajust d'altaveu que corregeix la resposta de freqüència dels altaveus integrats. `omarchy audio tuning status` t'indica si n'hi ha un d'actiu a la teva màquina, i `omarchy audio tuning off` el desactiva si prefereixes sentir els altaveus sense cap correcció.

### La suspensió o la hibernació no funciona de manera fiable

No tot el maquinari dorm bé. Pots amagar la suspensió amb `omarchy toggle suspend` i eliminar la hibernació amb `omarchy hibernation remove`. Consulta [energia, suspensió i hibernació](37-system-sleep.md).

### La càmera del meu Mac amb Intel no apareix

El seu firmware es descarrega un cop el Mac ha estat en línia. Consulta [la càmera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplicacions

### Les sol·licituds d'autorització de 1Password per a l'agent SSH o la CLI no apareixen

Hi ha dos motius possibles:

1. L'acceleració per maquinari està desactivada. Perquè aparegui la sol·licitud d'aprovació completa, _Configuració > Avançat > Utilitza l'acceleració per maquinari_ ha d'estar activat a 1Password. Això requereix un reinici per començar a funcionar.
2. No has obert 1Password des que vas engegar l'ordinador. Obre'l i les sol·licituds apareixeran.

![Configuració avançada de 1Password amb l'acceleració per maquinari activada](images/troubleshooting-1password.webp)
