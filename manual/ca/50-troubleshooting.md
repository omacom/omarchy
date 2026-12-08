# Resolució de problemes

Aquest capítol és per quan alguna cosa està espatllada. Trobau el vostre símptoma a continuació. Per a preguntes de tipus «com puc...», vegeu [les preguntes freqüents](51-faq.md).

Si el vostre problema no és aquí, executeu `omarchy debug` en un terminal. Trieu _Puja el registre_ i compartiu l'enllaç a #omarchy-help a [Discord](https://omarchy.org/discord). Si no teniu connexió, trieu _Desa al directori actual_ i compartiu el registre quan torneu a tenir connexió.

## Instal·lació i posada en marxa

### La memòria USB no arrenca

Desactiveu **Secure Boot** als ajustos UEFI (la pantalla de configuració del firmware, també anomenada BIOS) abans d'arrencar amb la memòria, però deixeu **TPM 2.0** activat. L'instal·lador no pot iniciar-se amb Secure Boot activat. Torneu a [configurar Secure Boot](49-security.md#secure-boot) un cop Omarchy estigui instal·lat. Vegeu [Instal·lar Omarchy](02-getting-started.md).

### No puc escriure la contrasenya del disc a l'inici

Probablement utilitzeu un teclat Bluetooth. La contrasenya del disc no es pot introduir des d'un d'aquests a l'inici, igual que no podeu utilitzar un teclat Bluetooth per entrar a la BIOS en un PC. Utilitzeu un teclat amb cable o amb un adaptador de 2.4GHz. Vegeu [Instal·lar Omarchy](02-getting-started.md).

### Windows ha desaparegut del menú d'arrencada

Executeu `omarchy boot backend` per veure quin carregador d'arrencada teniu. Amb `systemd-boot`, manteniu premuda `Space` mentre l'ordinador s'inicia per mostrar el menú, i si Windows no hi apareix, trieu Windows Boot Manager des del menú d'arrencada propi de l'ordinador. Amb `limine`, executeu `limine-scan` per afegir Windows. Vegeu [arrencada dual](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows demana una clau de recuperació de BitLocker

Això passa quan Windows amb BitLocker s'inicia des del menú d'arrencada d'Omarchy. Inicieu-lo des del menú d'arrencada propi de l'ordinador. Vegeu [arrencada dual](04-dual-boot-install.md#turning-bitlocker-back-on).

### La configuració de Secure Boot falla o informa d'un error

Vegeu la [taula de resolució de problemes de Secure Boot](49-security.md#troubleshooting).

## Actualitzacions

### Una actualització ha espatllat el meu sistema

Torneu a la instantània presa just abans de l'actualització: vegeu [instantànies del sistema](48-system-snapshots.md). Si això no ho soluciona, executeu `omarchy debug`, trieu _Puja el registre_ i compartiu l'enllaç a #omarchy-help a [Discord](https://omarchy.org/discord). Com a últim recurs, `omarchy reinstall` restaura tots els paquets i configuracions predeterminats, i sobreescriu els vostres canvis de configuració propis. Vegeu [restablir els valors predeterminats](44-dotfiles.md#resetting-to-the-defaults).

## Inici de sessió

### La meva contrasenya és rebutjada a l'inici de sessió o amb sudo

Probablement l'heu escrit malament deu vegades i heu quedat bloquejat. El bloqueig desapareix sol al cap de dos minuts.

Si teniu un altre compte d'administrador, premeu `Ctrl + Alt + F2` per iniciar-hi sessió en una consola de text i executeu `sudo faillock --reset --user <your-username>`. En cas contrari, espereu que el bloqueig desaparegui abans de tornar-ho a provar.

### La meva contrasenya és acceptada, però torno a la pantalla d'inici de sessió

Un fitxer d'entorn de sessió espatllat pot impedir que l'escriptori s'iniciï encara que la contrasenya sigui correcta. Val especialment la pena comprovar-ho després d'editar `~/.config/uwsm/env.d/`.

Premeu `Ctrl + Alt + F2`, inicieu sessió amb el vostre nom d'usuari i contrasenya habituals, i inspeccioneu el diari d'usuari de l'arrencada actual:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Cerqueu un error que anomeni un dels vostres fitxers d'entorn, com ara `bad substitution`, just abans d'un missatge que indiqui que no s'ha trobat la marca de sortida de l'entorn. Moveu aquest fitxer fora de `env.d` abans de provar d'iniciar sessió de nou. Per exemple, si l'error anomena `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, el gestor de sessions que inicia l'escriptori, omet un fitxer amb un error de sintaxi, però un error fatal que només apareix mentre el fitxer s'executa, com ara `bad substitution`, encara pot impedir que l'escriptori s'iniciï. Una reversió a una instantània del sistema no repara aquests fitxers, perquè `/home` no es reverteix.

Un cop pugueu iniciar sessió, corregiu la còpia desada abans de tornar-la a moure. `sh -n` detecta errors de sintaxi sense executar el fitxer, però no pot detectar tots els errors que es produeixen quan s'hi fa source. Manteniu un terminal que funcioni obert mentre proveu els canvis.

### L'escriptori no s'inicia, o la màquina té massa poca memòria per a ell

Tiny és Omarchy amb tot tret excepte el gestor de finestres. Obteniu Hyprland amb les vostres tecles ràpides i finestres reals, una petita barra d'estat amb els espais de treball, el rellotge i la bateria, i un petit llançador amb `Super + Space` que obre aplicacions i reinicia o apaga. La barra superior, els panells, les notificacions i les animacions romanen desactivats.

El voldríeu en dos casos: com a manera de tornar a entrar quan l'escriptori complet no s'inicia, o per fer funcionar una màquina amb molt poca memòria (un portàtil de 2 GB, una Raspberry Pi) o una que hauria de dedicar tota la memòria a una sola tasca, com un model local.

Per entrar-hi durant una sola arrencada, quan l'escriptori està espatllat:

1. Feu aparèixer el menú d'arrencada mentre l'ordinador s'inicia. Amb systemd-boot, manteniu premuda `Space`. Amb Limine, premeu qualsevol tecla tan bon punt aparegui. (`omarchy boot backend` us va dir quin teniu, quan les coses funcionaven; si no ho sabeu, proveu tots dos.)
2. Amb systemd-boot, trieu _Tiny Omarchy_. Amb Limine, premeu `e` a l'entrada d'Omarchy i afegiu `omarchy.tiny` al final de la línia d'ordres del kernel.
3. Inicieu sessió, obriu un terminal i arregleu el que estigui espatllat. La següent arrencada tornarà a ser l'escriptori complet.

Per romandre a Tiny fins que digueu el contrari:

1. Obriu el menú del sistema (`Super + Escape`), manteniu premuda `Ctrl`, i _Reinicia_ es converteix en _Reinicia en mode Tiny_. O executeu `omarchy system tiny on`.
2. Per tornar, executeu `omarchy system tiny off`, que reinicia a l'escriptori complet.

`omarchy system tiny status` us diu en quin esteu i quin serà a la propera arrencada.

Algunes coses funcionen de manera diferent a Tiny, perquè les parts que normalment les fan no estan en execució:

- Bloquejar amb `Super + Ctrl + L`, tancar la tapa o suspendre us tanca la sessió i us porta a la pantalla d'inici de sessió. Res no es bloqueja quan la màquina està inactiva, però en un portàtil la pantalla s'apaga al cap de deu minuts sense escriure ni moure el punter (desplaçar-se, fer clic o tocar sol no compta), i qualsevol tecla la torna a encendre. Els vídeos i els jocs la mantenen encesa.
- No hi ha notificacions.
- Wi-Fi i Bluetooth es configuren des del terminal: `nmtui` per a Wi-Fi, i `omarchy bluetooth start` per activar Bluetooth abans d'utilitzar `omarchy bluetooth`.
- Qualsevol cosa que faria aparèixer una sol·licitud de contrasenya necessita `sudo` en un terminal.
- Els temes es canvien amb `omarchy theme set`.

## Teclat i pantalla

### Totes les meves tecles ràpides amb Super han deixat de funcionar

En alguns portàtils ASUS ROG i TUF, `Fn + Super` és una combinació fàcil de passar per alt que activa un bloqueig de la tecla Windows del firmware (pensat per jugar, perquè no sortiu d'un joc per accident). Res a la pantalla no us diu que ha passat. Mentre el bloqueig està activat, Super no emet res en absolut, de manera que totes les tecles ràpides d'Omarchy que utilitzen Super simplement deixen de funcionar, i sembla que Hyprland s'ha espatllat.

Premeu `Fn + Super` una vegada abans d'endinsar-vos en `~/.config/hypr/`, i si això no fa que Super torni, premeu-la de nou perquè no deixeu el bloqueig activat. Això no és Fn-lock, que només canvia el comportament de la fila de tecles F.

### Algunes aplicacions són enormes a la meva pantalla

Les aplicacions GTK i X11 comencen dibuixades per a una pantalla 2x. Si esteu en una pantalla 1x, trieu 1x per a ella al panell de pantalla (`Super + Ctrl + D`) i, a continuació, reinicieu qualsevol aplicació que sigui massa gran. Vegeu [monitors](34-monitors.md#when-some-apps-come-out-oversized).

Per a Spotify, podeu utilitzar `Ctrl + Minus` per reduir la interfície d'usuari (i `Ctrl + Plus` per fer-la més gran).

## Maquinari

### Tot el meu maquinari funciona?

Executeu `omarchy rollcall` en un terminal. Comprova les coses que tendeixen a faltar en maquinari nou o poc habitual, i diu si cadascuna es supera, falla o s'omet, amb el motiu:

| Comprovació | Es supera quan |
| --- | --- |
| `wifi` | L'adaptador Wi-Fi té un controlador i NetworkManager el pot utilitzar |
| `bluetooth` | El controlador Bluetooth té un controlador i està encès |
| `audio-output` | Els altaveus o auriculars arriben al sistema de so |
| `audio-input` | El micròfon integrat també (portàtils) |
| `panel` | La pantalla integrada està connectada (portàtils) |
| `backlight` | La brillantor de la pantalla integrada es pot ajustar (portàtils) |
| `touchpad` | El touchpad integrat és detectat (portàtils) |
| `graphics` | L'escriptori és dibuixat per la GPU, no per la CPU |
| `battery` | La càrrega i l'estat de salut de la bateria es poden llegir |
| `services` | Cap servei del sistema ha fallat |

El maquinari que la vostra màquina no té s'omet, i també una ràdio que heu apagat vosaltres mateixos. El maquinari que hi és sense un controlador que funcioni és un error.

Anomeneu les comprovacions per executar-ne només algunes, com ara `omarchy rollcall wifi bluetooth`. No canvia res i no necessita cap contrasenya.

L'informe omet qualsevol cosa personal, com noms de xarxa, números de sèrie i el vostre nom d'usuari, de manera que el podeu enganxar directament en una [incidència de GitHub](https://github.com/omacom/omarchy/issues) o a #omarchy-help a Discord.

### Wi-Fi, Bluetooth, l'àudio o el trackpad acaben de deixar de funcionar

Abans de reiniciar, proveu de reiniciar la peça conflictiva per si sola. _Actualització > Maquinari_ al menú d'Omarchy (`Super + Space`) té Wi-Fi, Bluetooth, Àudio i Trackpad, i tornar a carregar una d'aquestes soluciona la majoria de situacions de tipus «funcionava fa cinc minuts»: uns auriculars Bluetooth que no es tornen a connectar, un trackpad que ha quedat mort després d'una suspensió, un so que ha desaparegut quan heu desconnectat un monitor.

### Els meus altaveus externs no sonen

Probablement perquè no estan establerts com a sortida principal. Feu clic a la icona de l'altaveu a la part dreta de la barra superior, i s'obrirà el panell de volum on podeu triar el dispositiu de sortida (i també mesclar els volums per aplicació).

### Els altaveus del meu portàtil sonen malament

En alguns portàtils, Omarchy aplica automàticament un ajustament dels altaveus que corregeix la resposta en freqüència dels altaveus integrats. `omarchy audio tuning status` us diu si n'hi ha un d'actiu a la vostra màquina, i `omarchy audio tuning off` el desactiva si preferiu sentir els altaveus sense processar.

### La suspensió o la hibernació no funcionen de manera fiable

No tot el maquinari dorm bé. Podeu amagar la suspensió amb `omarchy toggle suspend` i eliminar la hibernació amb `omarchy hibernation remove`. Vegeu [energia, suspensió i hibernació](37-system-sleep.md).

### La càmera del meu Mac Intel no apareix

El seu firmware es descarrega un cop el Mac ha estat en línia. Vegeu [la càmera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplicacions

### Les sol·licituds d'autorització d'1Password per a l'agent SSH o la CLI no apareixen

Hi ha dos motius possibles:

1. L'acceleració per maquinari està desactivada. Perquè aparegui la sol·licitud d'aprovació completa, _Configuració > Avançat > Use Hardware Acceleration_ ha d'estar activat a 1Password. Això requereix un reinici per començar a funcionar.
2. No heu iniciat 1Password des que heu arrencat. Inicieu-lo, i les sol·licituds apareixeran.

![Els ajustos avançats d'1Password amb Use Hardware Acceleration marcat](images/troubleshooting-1password.webp)
