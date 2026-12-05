# Resolució de problemes

Aquest capítol és per quan alguna cosa no funciona. Troba el teu símptoma a sota. Per a preguntes del tipus «com puc...», consulta [les preguntes freqüents](51-faq.md).

Si el teu problema no hi és, executa `omarchy debug` en un terminal. Tria _Upload log_ i comparteix l'enllaç a #omarchy-help a [Discord](https://omarchy.org/discord). Si no tens connexió, tria _Save in current directory_ i comparteix el registre quan tornis a tenir connexió.

## Instal·lació i arrencada

### La memòria USB no arrenca

Desactiva el **Secure Boot** a la configuració UEFI (la pantalla de configuració del firmware, també anomenada BIOS) abans d'arrencar amb la memòria, però deixa el **TPM 2.0** activat. L'instal·lador no es pot iniciar amb el Secure Boot activat. [Tornaràs a configurar el Secure Boot](49-security.md#secure-boot) un cop Omarchy estigui instal·lat. Consulta [Instal·lació d'Omarchy](02-getting-started.md).

### No puc escriure la contrasenya del disc a l'arrencada

Probablement tens un teclat Bluetooth. La contrasenya del disc no es pot introduir amb un d'aquests a l'arrencada, igual que no pots fer servir un teclat Bluetooth per entrar a la BIOS d'un PC. Fes servir un teclat amb cable o amb un adaptador de 2.4GHz. Consulta [Instal·lació d'Omarchy](02-getting-started.md).

### Windows ha desaparegut del menú d'arrencada

Executa `omarchy boot backend` per veure quin carregador d'arrencada tens. Amb `systemd-boot`, mantén premuda la tecla `Space` mentre l'ordinador s'inicia per mostrar el menú, i si Windows no hi apareix, tria Windows Boot Manager des del menú d'arrencada del teu ordinador. Amb `limine`, executa `limine-scan` per afegir Windows. Consulta [arrencada dual](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows demana una clau de recuperació de BitLocker

Això passa quan Windows amb BitLocker s'inicia des del menú d'arrencada d'Omarchy. Inicia'l des del menú d'arrencada del teu ordinador. Consulta [arrencada dual](04-dual-boot-install.md#turning-bitlocker-back-on).

### La configuració del Secure Boot falla o mostra un error

Consulta la [taula de resolució de problemes del Secure Boot](49-security.md#troubleshooting).

## Actualitzacions

### Una actualització ha trencat el meu sistema

Torna a la instantània presa just abans de l'actualització: consulta [instantànies del sistema](48-system-snapshots.md). Si això no ho resol, executa `omarchy debug`, tria _Upload log_ i comparteix l'enllaç a #omarchy-help a [Discord](https://omarchy.org/discord). Com a últim recurs, `omarchy reinstall` restaura tots els paquets i la configuració per defecte, i sobreescriu els teus canvis de configuració. Consulta [restabliment dels valors per defecte](44-dotfiles.md#resetting-to-the-defaults).

## Inici de sessió

### La meva contrasenya és rebutjada en iniciar sessió o amb sudo

Probablement l'has escrit malament deu vegades i t'han bloquejat. El bloqueig es desfà sol al cap de dos minuts.

Si tens un altre compte d'administrador, prem `Ctrl + Alt + F2` per iniciar-hi sessió en una consola de text i executa `sudo faillock --reset --user <your-username>`. Altrament, espera que el bloqueig es desfaci abans de tornar-ho a provar.

### La meva contrasenya és acceptada, però torno a la pantalla d'inici de sessió

Un fitxer d'entorn de sessió trencat pot impedir que l'escriptori s'iniciï encara que la contrasenya sigui correcta. Val especialment la pena comprovar-ho després d'editar `~/.config/uwsm/env.d/`.

Prem `Ctrl + Alt + F2`, inicia sessió amb el teu nom d'usuari i la teva contrasenya habituals, i inspecciona el diari d'usuari de l'arrencada actual:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Busca un error que anomeni un dels teus fitxers d'entorn, com ara `bad substitution`, just abans d'un missatge que digui que no s'ha trobat la marca de sortida de l'entorn. Mou aquest fitxer fora d'`env.d` abans de tornar a provar d'iniciar sessió. Per exemple, si l'error anomena `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, el gestor de sessió que inicia l'escriptori, omet un fitxer amb un error de sintaxi, però un error fatal que només apareix mentre el fitxer s'executa, com ara `bad substitution`, encara pot impedir que l'escriptori s'iniciï. Tornar a una instantània del sistema no repara aquests fitxers, perquè `/home` no es restaura.

Un cop puguis iniciar sessió, corregeix la còpia desada abans de tornar-la a moure al seu lloc. `sh -n` detecta errors de sintaxi sense executar el fitxer, però no pot detectar tots els errors que es produeixen quan se'n fa source. Mantén obert un terminal que funcioni mentre proves els canvis.

### L'escriptori no s'inicia, o la màquina té massa poca memòria per a ell

Tiny és Omarchy amb tot tret excepte el gestor de finestres. Tens Hyprland amb les teves dreceres i finestres reals, una petita barra d'estat amb els espais de treball, el rellotge i la bateria, i un petit llançador amb `Super + Space` que obre aplicacions i reinicia o apaga. La barra superior, els panells, les notificacions i les animacions romanen desactivats.

El voldries en dos casos: com a manera de tornar a entrar quan l'escriptori complet no arrenca, o per fer servir una màquina amb molt poca memòria (un portàtil de 2 GB, una Raspberry Pi) o una que hauria de dedicar tota la memòria a una sola tasca, com un model local.

Per entrar-hi per a una sola arrencada, quan l'escriptori està trencat:

1. Fes aparèixer el menú d'arrencada mentre l'ordinador s'inicia. Amb systemd-boot, mantén premuda `Space`. Amb Limine, prem qualsevol tecla tan bon punt aparegui. (`omarchy boot backend` et va dir quin tens, quan tot funcionava; si no ho saps, prova tots dos.)
2. Amb systemd-boot, tria _Tiny Omarchy_. Amb Limine, prem `e` a l'entrada d'Omarchy i afegeix `omarchy.tiny` al final de la línia d'ordres del nucli.
3. Inicia sessió, obre un terminal i arregla el que està trencat. La propera arrencada tornarà a ser l'escriptori complet.

Per romandre a Tiny fins que diguis el contrari:

1. Obre el menú del sistema (`Super + Escape`), mantén premut `Ctrl`, i _Reboot_ es converteix en _Reboot into Tiny_. O executa `omarchy system tiny on`.
2. Per tornar, executa `omarchy system tiny off`, que reinicia a l'escriptori complet.

`omarchy system tiny status` et diu en quin ets i quin serà a la propera arrencada.

Algunes coses funcionen diferent a Tiny, perquè les parts que normalment les fan no estan en execució:

- Bloquejar amb `Super + Ctrl + L`, tancar la tapa o suspendre et fa sortir a la pantalla d'inici de sessió. Res no es bloqueja quan la màquina roman inactiva.
- No hi ha notificacions.
- El Wi-Fi i el Bluetooth es configuren des del terminal: `nmtui` per al Wi-Fi, i `omarchy bluetooth start` per activar el Bluetooth abans de fer servir `omarchy bluetooth`.
- Qualsevol cosa que faria aparèixer una sol·licitud de contrasenya necessita `sudo` en un terminal.
- Els temes es canvien amb `omarchy theme set`.

## Teclat i pantalla

### Totes les meves dreceres amb Super han deixat de funcionar

En alguns portàtils ASUS ROG i TUF, `Fn + Super` és una combinació fàcil de passar per alt que activa o desactiva un bloqueig de la tecla Windows del firmware (pensat per jugar, perquè no surtis d'un joc per accident). Res a la pantalla no t'avisa que ha passat. Mentre el bloqueig està activat, Super no emet res de res, de manera que totes les dreceres d'Omarchy que fan servir Super simplement s'aturen, i sembla que Hyprland s'hagi trencat.

Prem `Fn + Super` una vegada abans d'endinsar-te a `~/.config/hypr/`, i si això no fa tornar Super, prem-ho una altra vegada perquè no deixis el bloqueig activat. Això no és el bloqueig Fn, que només canvia què fa la fila de tecles F.

### Algunes aplicacions es veuen enormes a la meva pantalla

Les aplicacions GTK i X11 comencen dibuixades per a una pantalla 2x. Si ets en una pantalla 1x, tria 1x per a ella al panell de pantalla (`Super + Ctrl + D`), i després reinicia qualsevol aplicació que sigui massa gran. Consulta [monitors](34-monitors.md#when-some-apps-come-out-oversized).

Per a Spotify, pots fer servir `Ctrl + Minus` per reduir la interfície (i `Ctrl + Plus` per fer-la més gran).

## Maquinari

### Tot el meu maquinari funciona?

Executa `omarchy rollcall` en un terminal. Comprova les coses que tendeixen a faltar en maquinari nou o poc habitual, i diu si passa, falla o s'omet per a cadascuna, amb el motiu:

| Comprovació | Passa quan |
| --- | --- |
| `wifi` | L'adaptador Wi-Fi té un controlador i NetworkManager el pot fer servir |
| `bluetooth` | El controlador Bluetooth té un controlador i està encès |
| `audio-output` | Els altaveus o els auriculars arriben al sistema de so |
| `audio-input` | El micròfon integrat també (portàtils) |
| `panel` | La pantalla integrada està connectada (portàtils) |
| `backlight` | La brillantor de la pantalla integrada es pot ajustar (portàtils) |
| `touchpad` | El panell tàctil integrat es detecta (portàtils) |
| `graphics` | L'escriptori el dibuixa la GPU, no la CPU |
| `battery` | Es poden llegir la càrrega i l'estat de la bateria |
| `services` | Cap servei del sistema no ha fallat |

El maquinari que la teva màquina no té s'omet, i també una ràdio que has desactivat tu mateix. El maquinari que hi és sense un controlador que funcioni és un error.

Anomena les comprovacions per executar-ne només algunes, com ara `omarchy rollcall wifi bluetooth`. No canvia res i no necessita cap contrasenya.

L'informe omet tot el que és personal, com ara noms de xarxes, números de sèrie i el teu nom d'usuari, de manera que el pots enganxar directament en una [incidència de GitHub](https://github.com/omacom/omarchy/issues) o a #omarchy-help a Discord.

### El Wi-Fi, el Bluetooth, l'àudio o el trackpad acaben de deixar de funcionar

Abans de reiniciar, prova de reiniciar la peça conflictiva per si sola. _Update > Hardware_ al menú d'Omarchy (`Super + Space`) té Wi-Fi, Bluetooth, Audio i Trackpad, i recarregar-ne un aclareix la majoria de situacions de «funcionava fa cinc minuts»: uns auriculars Bluetooth que no es tornen a connectar, un trackpad que ha deixat de respondre després d'una suspensió, un so que ha desaparegut quan has desconnectat un monitor.

### Els meus altaveus externs no sonen

Probablement perquè no estan establerts com a sortida principal. Fes clic a la icona de l'altaveu a la part dreta de la barra superior, i s'obrirà el panell de volum on pots triar el dispositiu de sortida (i també mesclar els volums per aplicació).

### Els altaveus del meu portàtil sonen estranys

En alguns portàtils, Omarchy aplica automàticament un ajust d'altaveus que corregeix la resposta en freqüència dels altaveus integrats. `omarchy audio tuning status` et diu si n'hi ha un d'actiu a la teva màquina, i `omarchy audio tuning off` el desactiva si prefereixes sentir els altaveus en brut.

### La suspensió o la hibernació no funcionen de manera fiable

No tot el maquinari dorm bé. Pots amagar la suspensió amb `omarchy toggle suspend` i eliminar la hibernació amb `omarchy hibernation remove`. Consulta [energia, suspensió i hibernació](37-system-sleep.md).

### La càmera del meu Mac Intel no apareix

El seu firmware es descarrega un cop el Mac ha estat en línia. Consulta [la càmera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplicacions

### Les sol·licituds d'autorització de 1Password per a l'agent SSH o la CLI no apareixen

Hi ha dos motius possibles:

1. L'acceleració per maquinari està desactivada. Perquè aparegui la sol·licitud d'aprovació enriquida, _Settings > Advanced > Use Hardware Acceleration_ ha d'estar activat a 1Password. Això requereix un reinici per començar a funcionar.
2. No has obert 1Password des que vas arrencar. Obre'l i les sol·licituds apareixeran.

![La configuració avançada de 1Password amb Use Hardware Acceleration marcat](images/troubleshooting-1password.webp)
