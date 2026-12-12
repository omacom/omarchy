# Xarxa

Per connectar-te a una xarxa Wi-Fi, fes clic a la icona de xarxa de la [barra superior](09-the-top-bar.md) o prem `Super + Ctrl + N`. Aquest tauler cerca xarxes Wi-Fi, mostra la intensitat del senyal i hi connecta. Ethernet no necessita res de res: connecta el cable i ja funciona.

Si prefereixes quedar-te al terminal, `nmtui` et dona els mateixos controls, i també hi ha un grup d'ordres `omarchy network`, que es tracta [a continuació](#networking-from-the-terminal). Darrere de tot hi ha NetworkManager, el servei de xarxa estàndard de Linux.

## Iniciar sessió en xarxes Wi-Fi d'hotels i aeroports

Hotels, aeroports i cafeteries sovint et deixen unir-te a la seva Wi-Fi però bloquegen internet fins que has iniciat sessió o acceptat les seves condicions en una pàgina web. Omarchy detecta quan una xarxa fa això.

1. Connecta't a la xarxa com sempre des del tauler de xarxa (`Super + Ctrl + N`).
2. La xarxa està marcada com a _Cal iniciar sessió_, i el tauler mostra un botó _Inicia sessió a la xarxa_. Fes-hi clic.
3. La pàgina d'inici de sessió de la xarxa s'obre en una petita finestra flotant. Inicia sessió o accepta les condicions.
4. La finestra es tanca tota sola un cop estàs en línia.

Si fas servir un node de sortida de [Tailscale](#tailscale), Omarchy el posa en pausa mentre inicies sessió, ja que no es pot arribar a la pàgina d'inici de sessió a través del túnel, i torna a activar el mateix node de sortida un cop estàs en línia. Una notificació t'avisa quan fa totes dues coses.

Si el tauler diu _Accés limitat a internet_, en canvi, la xarxa no té cap pàgina d'inici de sessió per oferir. Està connectada, però l'internet que hi ha darrere no respon.

## Compartir la teva Wi-Fi

En lloc de llegir una contrasenya llarga en veu alta, executa _Configuració > Xarxa > QR Code_ al menú d'Omarchy (`Super + Space`) mentre estiguis connectat a una Wi-Fi. Això posa un codi QR a la pantalla que qualsevol càmera de telèfon pot escanejar per unir-s'hi. És una d'aquelles coses que faràs servir més del que t'esperaries un cop saps que hi és.

Si realment necessites la contrasenya en si, `omarchy network password <interface>` la mostra.

## Wi-Fi de la feina i de la universitat

Per a eduroam o la Wi-Fi de la feina, segueix les instruccions de configuració per a Linux de la teva institució. Fes servir el perfil de connexió que proporciona, o configura a NetworkManager el mètode d'autenticació, el certificat de confiança i el nom del servidor que especifiqui.

El tauler de xarxa d'Omarchy i la seva ordre de Wi-Fi poden crear un perfil PEAP/MSCHAPv2 a partir d'un nom d'usuari i una contrasenya. Tots dos deixen la configuració del certificat del servidor en blanc, de manera que l'ordinador no pot verificar que la xarxa pertanyi a la teva institució.

## Xarxes ocultes

Una xarxa que no difon el seu nom no apareixerà a la llista, així que t'hi uneixes pel nom des del terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Si t'ho demana, introdueix la contrasenya de la Wi-Fi. NetworkManager desa la connexió per a la propera vegada.

## Una IP estàtica a Ethernet

Ethernet obté la seva adreça automàticament. Si en necessites una de fixa, per exemple per a un servidor o per a una xarxa sense DHCP, configura-la des del terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` restaura l'adreçament automàtic, i `omarchy network ethernet status` mostra la velocitat d'enllaç i l'adreça actual. Si configures DNS amb `--dns`, el perfil per cable manté aquest ajust. Per restaurar el DNS automàtic a tot el sistema, tria _Configuració > Xarxa > DNS > DHCP_.

## Xarxa des del terminal

Tot el que fa el tauler de xarxa té una ordre, que també és el que fa servir el teu agent:

| Ordre | Què fa |
| --- | --- |
| `omarchy network wifi status` | Ràdio, connexió, senyal, banda i IP |
| `omarchy network wifi list --rescan` | Xarxes properes (`--known` per a les desades) |
| `omarchy network wifi connect <ssid>` | Uneix-te a una xarxa |
| `omarchy network wifi disconnect` | Abandona la xarxa actual |
| `omarchy network wifi forget <ssid>` | Elimina una xarxa desada |
| `omarchy network wifi on`, `off`, `toggle` | La ràdio Wi-Fi |
| `omarchy network ethernet status` | Interfícies per cable, velocitat d'enllaç i IP |
| `omarchy network ethernet static`, `dhcp` | Adreça fixa o automàtica |

Afegeix `--json` a la majoria per obtenir una sortida que un script pugui llegir.

## DNS

Omarchy fa servir el DNS que la teva xarxa li lliuri per DHCP. Pots substituir-lo per a tota la màquina a _Configuració > Xarxa > DNS_, on Cloudflare i Google són a un clic de distància. Tria _Personalitzat_ per escriure els teus propis servidors.

Des del terminal, `omarchy dns` mostra el proveïdor actual i `omarchy dns Cloudflare` en configura un.

## Fixar la banda de la Wi-Fi

Si el teu encaminador posa 2.4GHz, 5GHz i 6GHz amb el mateix nom de xarxa, el teu portàtil de vegades s'aferrarà a la lenta. `omarchy network band` mostra en quina banda estàs, i `omarchy network band 5` la fixa. Fes servir `auto` perquè torni a triar automàticament.

Això fixa la banda i no un punt d'accés específic, de manera que continues canviant entre APs amb normalitat.

## A quina velocitat va?

_Activació > Prova de velocitat > Prova de velocitat de xarxa_ mesura la teva velocitat real de pujada i baixada amb un parell d'indicadors. Des del terminal és `omarchy network speedtest down` o `up`. Mesura contra el servei propi d'Omarchy i compta només les seves pròpies transferències de prova, de manera que altres baixades que s'executin al mateix temps poden alentir el resultat però no s'hi afegeixen. (Hi ha una prova de velocitat de disc just al costat en aquest menú, si estàs avaluant l'altre coll d'ampolla.)

## Canviar el nom del teu ordinador

El nom del teu ordinador és el que veuen les altres màquines a la xarxa i a Tailscale. El vas triar durant la configuració, i el canvies amb _Configuració > Xarxa > Nom d'amfitrió_ al menú d'Omarchy, o amb `omarchy setup hostname workshop` en un terminal.

Un nom pot fer servir lletres, números i guionets, fins a 63 caràcters, i no pot començar ni acabar amb un guionet.

## El tallafoc

El tallafoc està activat per defecte i bloqueja tot el trànsit entrant, amb una excepció: el port 53317, perquè la compartició de fitxers amb LocalSend (vegeu [GUIs](20-guis.md)) funcioni des del primer moment.

SSH, per iniciar sessió en aquesta màquina de forma remota, està desactivat fins que l'actives amb _Configuració > Seguretat > SSH > Permet inicis de sessió SSH_, que inicia el servei, obre el port 22 amb limitació de velocitat contra la força bruta i autoritza una clau. Docker també està ben tancat, perquè els contenidors no puguin exposar-se accidentalment al món. Vegeu [seguretat](49-security.md#the-firewall) per a tota la història.

## Tailscale

[Tailscale](https://tailscale.com/) és una VPN en malla que fa que arribar a tots els teus ordinadors i servidors per internet sigui senzill i segur. Instal·la'l amb _Instal·lació > Servei > Tailscale_.

Això et dona un tauler de Tailscale a la barra superior, que connecta i desconnecta el teu tailnet (el nom que Tailscale dona a la teva xarxa privada de màquines), canvia de compte i tria un node de sortida. Tant les teves pròpies màquines com les regions de Mullvad apareixen en aquesta llista.

El tauler també explora les teves màquines, i és on viu Taildrop, l'enviament de fitxers de Tailscale:

| Tecla | A la màquina seleccionada |
| --- | --- |
| `s` | Envia-li fitxers |
| `c` | Copia la seva IP |
| `n` | Copia el seu nom |
| `d` | Copia el seu nom DNS complet |

L'equivalent al terminal és `omarchy tailscale send <machine> [file...]`. Els fitxers que t'envien arriben a `~/Downloads` automàticament, i la notificació que anuncia una arribada espera fins que hi fas clic per obrir-la o la descartes, de manera que un fitxer que arribi mentre no hi ets encara hi serà quan tornis.

Instal·lar-lo també afegeix una aplicació web per a la consola d'administració de Tailscale.

## Altres VPNs

Tailscale i NordVPN tenen instal·ladors a _Instal·lació > Servei_ (vegeu [aplicacions i serveis comercials](22-commercial-apps-services.md)). Per a una VPN que la teva empresa o proveïdor et lliuri com a fitxer de configuració, fas servir NetworkManager directament des del terminal. El tauler de xarxa no llista les connexions VPN, així que activar-les i desactivar-les també passa allà.

**WireGuard** no necessita res instal·lat. Amb el fitxer `.conf` que t'han donat:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

La connexió rep el nom del fitxer. NetworkManager activa la connexió automàtica per al túnel importat. Per a una connexió que vulguis iniciar manualment, executa `nmcli connection modify work connection.autoconnect no`. Mantén privat el fitxer de configuració original perquè conté la teva clau privada.

**OpenVPN** necessita primer el connector de NetworkManager, que no ve preinstal·lat:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` demana el nom d'usuari i la contrasenya si la VPN els vol. `nmtui` també pot activar i desactivar qualsevol dels dos tipus, a _Activa una connexió_.

## Quan deixa de funcionar

Abans de reiniciar, prova de reiniciar només la peça problemàtica: _Actualització > Maquinari > Wi-Fi_ al menú d'Omarchy. Vegeu [resolució de problemes](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Per comprovar si el maquinari de Wi-Fi i Bluetooth funciona, executa `omarchy rollcall`. Vegeu [funciona tot el meu maquinari?](50-troubleshooting.md#is-all-my-hardware-working).
