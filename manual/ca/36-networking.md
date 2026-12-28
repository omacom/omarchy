# Xarxa

Per connectar-te a una Wi-Fi, fes clic a la icona de xarxa de la [barra superior](09-the-top-bar.md) o prem `Super + Ctrl + N`. Aquest panell cerca xarxes Wi-Fi, mostra la intensitat del senyal i s'hi connecta. Amb Ethernet no cal fer res de res: connecta'l i funciona.

Si prefereixes quedar-te al terminal, `nmtui` et dona els mateixos controls, i també hi ha un grup d'ordres `omarchy network`, que es tracta [a continuació](#networking-from-the-terminal). Darrere de tot plegat hi ha NetworkManager, el servei de xarxa estàndard de Linux.

## Iniciar sessió en xarxes Wi-Fi d'hotels i aeroports

Els hotels, els aeroports i les cafeteries sovint et deixen unir-te a la seva Wi-Fi però bloquegen internet fins que has iniciat sessió o has acceptat les seves condicions en una pàgina web. Omarchy detecta quan una xarxa fa això.

1. Connecta't a la xarxa com sempre des del panell de xarxa (`Super + Ctrl + N`).
2. La xarxa queda marcada com a _Cal iniciar sessió_, i el panell mostra un botó _Inicia sessió a la xarxa_. Fes-hi clic.
3. La pàgina d'inici de sessió de la xarxa s'obre en una petita finestra flotant. Inicia sessió o accepta les condicions.
4. La finestra es tanca sola un cop estàs en línia.

Si fas servir un node de sortida de [Tailscale](#tailscale), Omarchy el posa en pausa mentre inicies sessió, perquè no es pot arribar a la pàgina d'inici de sessió a través del túnel, i torna a activar el mateix node de sortida un cop estàs en línia. Una notificació t'avisa quan fa totes dues coses.

Si el panell diu _Accés limitat a internet_, en canvi, la xarxa no té cap pàgina d'inici de sessió per oferir-te. Està connectada, però la internet que hi ha al darrere no respon.

## Compartir la teva Wi-Fi

En lloc de llegir una contrasenya llarga en veu alta, executa _Configuració > Xarxa > Codi QR_ al menú d'Omarchy (`Super + Space`) mentre estiguis connectat a una Wi-Fi. Això posa a la pantalla un codi QR que qualsevol càmera de telèfon pot escanejar per unir-s'hi. És una d'aquelles coses que faràs servir més del que t'esperes un cop saps que hi és.

Si realment necessites la contrasenya en si, `omarchy network password <interface>` la mostra.

## Wi-Fi de la feina i de la universitat

Per a eduroam o la Wi-Fi de la feina, segueix les instruccions de configuració per a Linux de la teva institució. Fes servir el perfil de connexió que et proporciona, o configura el mètode d'autenticació, el certificat de confiança i el nom del servidor que especifiqui a NetworkManager.

El panell de xarxa d'Omarchy i la seva ordre de Wi-Fi poden crear un perfil PEAP/MSCHAPv2 a partir d'un nom d'usuari i una frase de pas. Tots dos deixen en blanc la configuració del certificat del servidor, de manera que l'ordinador no pot verificar que la xarxa pertany a la teva institució.

## Xarxes ocultes

Una xarxa que no difon el seu nom no apareixerà a la llista, així que t'hi uneixes pel nom des del terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Si se't demana, introdueix la contrasenya de la Wi-Fi. NetworkManager desa la connexió per a la propera vegada.

## Una IP estàtica a Ethernet

Ethernet obté la seva adreça automàticament. Si en necessites una de fixa, per exemple per a un servidor o per a una xarxa sense DHCP, configura-la des del terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` restaura l'adreçament automàtic, i `omarchy network ethernet status` mostra la velocitat d'enllaç i l'adreça actual. Si configures DNS amb `--dns`, el perfil amb cable manté aquest ajust. Per restaurar el DNS automàtic a tot el sistema, tria _Configuració > Xarxa > DNS > DHCP_.

## Xarxa des del terminal

Tot el que fa el panell de xarxa té una ordre, que també és el que fa servir el teu agent:

| Ordre | Què fa |
| --- | --- |
| `omarchy network wifi status` | Ràdio, connexió, senyal, banda i IP |
| `omarchy network wifi list --rescan` | Xarxes properes (`--known` per a les desades) |
| `omarchy network wifi connect <ssid>` | Uneix-te a una xarxa |
| `omarchy network wifi disconnect` | Abandona la xarxa actual |
| `omarchy network wifi forget <ssid>` | Elimina una xarxa desada |
| `omarchy network wifi on`, `off`, `toggle` | La ràdio Wi-Fi |
| `omarchy network ethernet status` | Interfícies amb cable, velocitat d'enllaç i IP |
| `omarchy network ethernet static`, `dhcp` | Adreça fixa o automàtica |

Afegeix `--json` a la majoria per obtenir una sortida que un script pugui llegir.

## DNS

Omarchy fa servir el DNS que la teva xarxa li proporciona per DHCP. Pots canviar-ho per a tota la màquina a _Configuració > Xarxa > DNS_, on Cloudflare i Google són a un clic de distància. Tria _Personalitzat_ per escriure-hi els teus propis servidors.

Des del terminal, `omarchy dns` mostra el proveïdor actual i `omarchy dns Cloudflare` en configura un.

## Fixar la banda Wi-Fi

Si el teu encaminador posa 2.4GHz, 5GHz i 6GHz amb el mateix nom de xarxa, de vegades el portàtil s'aferrarà a la lenta. `omarchy network band` mostra en quina banda estàs, i `omarchy network band 5` la fixa. Fes servir `auto` perquè torni a triar-la ell.

Això fixa la banda i no un punt d'accés concret, de manera que continues passant d'un AP a l'altre amb normalitat.

## Com de ràpid és?

_Activador > Prova de velocitat > Xarxa_ mesura la teva velocitat real de pujada i baixada amb un parell d'indicadors. Des del terminal és `omarchy network speedtest down` o `up`. Mesura contra el servei propi d'Omarchy i només compta les seves pròpies transferències de prova, de manera que altres descàrregues que s'estiguin fent al mateix temps poden alentir el resultat però no s'hi sumen. (Hi ha una prova de velocitat de disc just al costat en aquest menú, per si estàs mesurant l'altre coll d'ampolla.)

## Canviar el nom de l'ordinador

El nom del teu ordinador és el que veuen les altres màquines a la xarxa i a Tailscale. El vas triar durant la configuració, i el canvies amb _Configuració > Xarxa > Nom d'amfitrió_ al menú d'Omarchy, o amb `omarchy setup hostname workshop` en un terminal.

Un nom pot fer servir lletres, números i guionets, fins a 63 caràcters, i no pot començar ni acabar amb un guionet.

## El tallafocs

El tallafocs està activat per defecte i bloqueja tot el trànsit entrant, amb una excepció: el port 53317, perquè la compartició de fitxers amb LocalSend (consulta [GUI](20-guis.md)) funcioni d'entrada.

SSH, per iniciar sessió en aquesta màquina de forma remota, està desactivat fins que l'activis amb _Configuració > Seguretat > SSH > Permet inicis de sessió_, que inicia el servei, obre el port 22 amb limitació de velocitat contra la força bruta i autoritza una clau. Docker també està tancat, perquè els contenidors no puguin exposar-se accidentalment al món. Consulta [seguretat](49-security.md#the-firewall) per conèixer tota la història.

## Tailscale

[Tailscale](https://tailscale.com/) és una VPN en malla que fa que arribar a tots els teus ordinadors i servidors per internet sigui senzill i segur. Instal·la-la amb _Instal·la > Servei > Tailscale_.

Això et dona un panell de Tailscale a la barra superior, que connecta i desconnecta la teva tailnet (el nom que Tailscale dona a la teva xarxa privada de màquines), canvia de compte i tria un node de sortida. Tant les teves pròpies màquines com les regions de Mullvad apareixen en aquesta llista.

El panell també et permet explorar les teves màquines, i és on viu Taildrop, l'enviament de fitxers de Tailscale:

| Tecla | A la màquina seleccionada |
| --- | --- |
| `s` | Envia-li fitxers |
| `c` | Copia'n la IP |
| `n` | Copia'n el nom |
| `d` | Copia'n el nom DNS complet |

L'equivalent al terminal és `omarchy tailscale send <machine> [file...]`. Els fitxers que t'envien arriben automàticament a `~/Downloads`, i la notificació que anuncia una arribada espera fins que hi fas clic per obrir-la o la descarts, de manera que un fitxer que arriba mentre no hi ets encara hi és quan tornes.

Instal·lar-lo també afegeix una aplicació web per a la consola d'administració de Tailscale.

### Arribar a una altra tailnet

Tailscale està en una sola tailnet cada vegada, de manera que arribar a les màquines de la feina des de la tailnet de casa significa anar canviant d'una a l'altra. Un pont t'estalvia això. Tria l'altra connexió al panell de Tailscale i prem `b` (o el seu botó de pont), inicia-hi sessió al navegador, i les seves màquines respondran per ssh a `<machine>.<tailnet>.local` mentre Tailscale es queda on és:

```
ssh server.example.com.local
```

Això cobreix tot el que passa per ssh, com ara git, rsync, scp i els terminals remots. Els repositoris remots de Git com `https://server.example.com/app.git` també funcionen, al port estàndard. Els seus llocs web s'obren a Chromium, Chrome i Brave pels seus propis noms, com `https://server.example.com` o el nom `ts.net` de la màquina, un cop el navegador es reinicia després de crear el pont, cosa que Omarchy t'ofereix fer per tu. Mentre el pont està caigut, aquests llocs es connecten directament, de manera que encara s'obren quan el mateix Tailscale és en aquesta tailnet. El pont apareix a l'altra tailnet com una màquina pròpia, anomenada com aquesta però amb `-bridge` al final, i torna a iniciar-se a cada inici de sessió fins que prems `b` una altra vegada. Això el tanca de la sessió, i el deixa a la llista de màquines de l'altra tailnet com a fora de línia fins que algú l'elimini a la consola d'administració. Les seves màquines també apareixen a Màquines al panell, amb el nom amb què ssh hi arriba, i Taildrop funciona amb els teus propis dispositius allà en tots dos sentits: envia'ls fitxers des del panell, i el que ells enviïn al pont arribarà a `~/Downloads` com qualsevol altre. L'equivalent al terminal és `omarchy tailscale bridge add|remove|list`.

## Altres VPN

Tailscale i NordVPN tenen instal·ladors a _Instal·la > Servei_ (consulta [aplicacions i serveis comercials](22-commercial-apps-services.md)). Per a una VPN que el teu ocupador o proveïdor et doni com a fitxer de configuració, fas servir NetworkManager directament des del terminal. El panell de xarxa no llista les connexions VPN, de manera que activar-les i desactivar-les també es fa allà.

**WireGuard** no necessita res instal·lat. Amb el fitxer `.conf` que et van donar:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

La connexió rep el nom del fitxer. NetworkManager activa la connexió automàtica per al túnel importat. Per a una connexió que vulguis iniciar a mà, executa `nmcli connection modify work connection.autoconnect no`. Mantén privat el fitxer de configuració original perquè conté la teva clau privada.

**OpenVPN** necessita primer el connector de NetworkManager, que no ve preinstal·lat:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` demana el nom d'usuari i la contrasenya si la VPN els vol. `nmtui` també pot activar i desactivar qualsevol dels dos tipus, a _Activa una connexió_.

## Quan deixa de funcionar

Abans de reiniciar, prova de reiniciar només la peça que falla: _Actualitza > Maquinari > Wi-Fi_ al menú d'Omarchy. Consulta [resolució de problemes](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Per comprovar si el maquinari de Wi-Fi i Bluetooth funciona, si més no, executa `omarchy rollcall`. Consulta [funciona tot el meu maquinari?](50-troubleshooting.md#is-all-my-hardware-working).
