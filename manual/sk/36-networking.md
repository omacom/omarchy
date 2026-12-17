# Sieťové pripojenie

Na Wi-Fi sa pripojíte kliknutím na ikonu siete v [hornej lište](09-the-top-bar.md) alebo stlačením `Super + Ctrl + N`. Ten panel vyhľadá Wi-Fi siete, ukáže silu signálu a pripojí vás. S Ethernetom netreba robiť vôbec nič: zapojíte kábel a funguje to.

Ak radšej zostanete v termináli, `nmtui` vám dá tie isté ovládacie prvky a je tu aj skupina príkazov `omarchy network`, o ktorej píšeme [nižšie](#networking-from-the-terminal). Za všetkým stojí NetworkManager, štandardná linuxová služba na správu siete.

## Prihlasovanie do hotelovej a letiskovej Wi-Fi

Hotely, letiská a kaviarne vás často pustia do svojej Wi-Fi, ale zablokujú internet, kým sa neprihlásite alebo neodsúhlasíte ich podmienky na webovej stránke. Omarchy si všimne, keď to sieť robí.

1. Pripojte sa k sieti ako zvyčajne z panela siete (`Super + Ctrl + N`).
2. Sieť je označená ako _Vyžaduje sa prihlásenie_ a panel zobrazuje tlačidlo _Prihlásiť sa do siete_. Kliknite naň.
3. Prihlasovacia stránka siete sa otvorí v malom plávajúcom okne. Prihláste sa alebo odsúhlaste podmienky.
4. Okno sa samo zavrie, hneď ako budete online.

Ak používate výstupný uzol [Tailscale](#tailscale), Omarchy ho počas prihlasovania pozastaví, lebo prihlasovacia stránka nie je cez tunel dostupná, a ten istý výstupný uzol znova zapne, hneď ako budete online. Oznámenie vám povie, keď urobí jedno aj druhé.

Ak panel namiesto toho hovorí _Obmedzený prístup na internet_, sieť nemá žiadnu prihlasovaciu stránku, ktorú by mohla ponúknuť. Je pripojená, ale internet za ňou neodpovedá.

## Zdieľanie vašej Wi-Fi

Namiesto toho, aby ste dlhé heslo čítali nahlas, spustite _Nastavenie > Sieť > QR kód_ v menu Omarchy (`Super + Space`), kým ste na Wi-Fi. Tým sa na obrazovke zobrazí QR kód, ktorý naskenuje akýkoľvek fotoaparát telefónu a pripojí sa. Je to jedna z tých vecí, ktoré budete používať častejšie, než by ste čakali, keď už viete, že tam je.

Ak skutočne potrebujete samotné heslo, vytlačí ho `omarchy network password <interface>`.

## Pracovná a univerzitná Wi-Fi

Pri eduroam alebo pracovnej Wi-Fi postupujte podľa linuxových pokynov na nastavenie od vašej inštitúcie. Použite profil pripojenia, ktorý poskytuje, alebo v NetworkManageri nakonfigurujte spôsob overovania, dôveryhodný certifikát a názov servera, ktoré uvádza.

Sieťový panel Omarchy a jeho príkaz pre Wi-Fi dokážu vytvoriť profil PEAP/MSCHAPv2 z používateľského mena a prístupovej frázy. Obidva nechávajú nastavenia certifikátu servera prázdne, takže váš počítač nedokáže overiť, že sieť patrí vašej inštitúcii.

## Skryté siete

Sieť, ktorá nevysiela svoje meno, nebude v zozname, takže sa k nej pripojíte podľa mena z terminálu:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ak sa vás opýta, zadajte heslo k Wi-Fi. NetworkManager uloží pripojenie na nabudúce.

## Statická IP na Ethernete

Ethernet dostáva svoju adresu automaticky. Ak potrebujete pevnú, povedzme pre server alebo sieť bez DHCP, nastavte ju z terminálu:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` obnoví automatické prideľovanie adries a `omarchy network ethernet status` ukáže rýchlosť linky a aktuálnu adresu. Ak nastavíte DNS pomocou `--dns`, káblový profil si to nastavenie zachová. Ak chcete obnoviť automatické DNS v celom systéme, vyberte _Nastavenie > Sieť > DNS > DHCP_.

## Sieť z terminálu

Všetko, čo robí sieťový panel, má aj príkaz, čo používa aj váš agent:

| Príkaz | Čo robí |
| --- | --- |
| `omarchy network wifi status` | Rádio, pripojenie, signál, pásmo a IP |
| `omarchy network wifi list --rescan` | Blízke siete (`--known` pre uložené) |
| `omarchy network wifi connect <ssid>` | Pripojiť sa k sieti |
| `omarchy network wifi disconnect` | Opustiť aktuálnu sieť |
| `omarchy network wifi forget <ssid>` | Vymazať uloženú sieť |
| `omarchy network wifi on`, `off`, `toggle` | Rádio Wi-Fi |
| `omarchy network ethernet status` | Káblové rozhrania, rýchlosť linky a IP |
| `omarchy network ethernet static`, `dhcp` | Pevná alebo automatická adresa |

K väčšine z nich pridajte `--json` pre výstup, ktorý dokáže čítať skript.

## DNS

Omarchy používa akékoľvek DNS, ktoré vaša sieť rozdáva cez DHCP. Môžete to pre celý počítač prepísať v _Nastavenie > Sieť > DNS_, kde sú Cloudflare a Google na jedno kliknutie. Vyberte _Vlastné_, ak chcete zadať vlastné servery.

Z terminálu `omarchy dns` vytlačí aktuálneho poskytovateľa a `omarchy dns Cloudflare` jedného nastaví.

## Pripnutie pásma Wi-Fi

Ak váš router dáva 2.4GHz, 5GHz a 6GHz pod ten istý názov siete, váš laptop sa niekedy bude držať toho pomalého. `omarchy network band` ukáže, v ktorom pásme ste, a `omarchy network band 5` ho pripne. Použite `auto`, ak ho chcete nechať vyberať znova.

Tým sa pripne pásmo, a nie konkrétny prístupový bod, takže sa naďalej normálne presúvate medzi AP.

## Aké je to rýchle?

_Spustiť > Test rýchlosti > Test rýchlosti siete_ meria vašu skutočnú rýchlosť sťahovania a odosielania pomocou dvojice ciferníkov. Z terminálu je to `omarchy network speedtest down` alebo `up`. Meria voči vlastnej službe Omarchy a počíta len vlastné testovacie prenosy, takže iné sťahovania bežiace v tom istom čase môžu výsledok spomaliť, ale nepripočítajú sa k nemu. (Hneď vedľa v tom menu sedí test rýchlosti disku, ak meriate to druhé úzke hrdlo.)

## Premenovanie vášho počítača

Názov vášho počítača je to, čo ostatné počítače vidia v sieti a v Tailscale. Vybrali ste ho počas nastavovania a zmeníte ho pomocou _Nastavenie > Sieť > Názov hostiteľa_ v menu Omarchy, alebo pomocou `omarchy setup hostname workshop` v termináli.

Názov môže používať písmená, čísla a spojovníky, maximálne 63 znakov, a nemôže začínať ani končiť spojovníkom.

## Firewall

Firewall je predvolene zapnutý a blokuje všetku prichádzajúcu prevádzku, s jednou výnimkou: port 53317, takže zdieľanie súborov cez LocalSend (pozri [GUI](20-guis.md)) funguje okamžite bez nastavovania.

SSH, na vzdialené prihlasovanie do tohto počítača, je vypnuté, kým ho nezapnete pomocou _Nastavenie > Zabezpečenie > SSH > Povoliť prihlásenia cez SSH_, čo spustí službu, otvorí port 22 s obmedzením rýchlosti proti útokom hrubou silou a autorizuje kľúč. Docker je tiež uzamknutý, takže kontajnery sa nemôžu náhodou vystaviť svetu. Celý príbeh nájdete v [zabezpečení](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) je mesh VPN, ktorá jednoducho a bezpečne sprístupní všetky vaše počítače a servery cez internet. Nainštalujete ju pomocou _Inštalovať > Služba > Tailscale_.

Tým získate panel Tailscale v hornej lište, ktorý pripája a odpája vašu tailnet (názov Tailscale pre vašu súkromnú sieť počítačov), prepína účty a vyberá výstupný uzol. V tom zozname sa zobrazia vaše vlastné počítače aj regióny Mullvad.

Panel tiež prehľadáva vaše počítače a práve tam žije Taildrop, posielanie súborov v Tailscale:

| Kláves | Na vybranom počítači |
| --- | --- |
| `s` | Poslať mu súbory |
| `c` | Skopírovať jeho IP |
| `n` | Skopírovať jeho názov |
| `d` | Skopírovať jeho úplný názov DNS |

Ekvivalent v termináli je `omarchy tailscale send <machine> [file...]`. Súbory poslané vám automaticky pristanú v `~/Downloads` a oznámenie o príchode čaká, kým ho kliknutím otvoríte alebo zrušíte, takže súbor, ktorý dorazí, kým ste preč, tam stále je, keď sa vrátite.

Inštalácia pridá aj webovú aplikáciu pre administračnú konzolu Tailscale.

### Dosiahnutie inej tailnet

Tailscale je naraz len v jednej tailnet, takže dosiahnutie pracovných počítačov z vašej domácej tailnet znamená prepínanie sem a tam. Most vás toho ušetrí. Vyberte iné pripojenie v paneli Tailscale a stlačte `b` (alebo jeho tlačidlo mosta), prihláste sa doň v prehliadači a jeho počítače odpovedajú cez ssh na `<machine>.<tailnet>.local`, zatiaľ čo Tailscale zostáva tam, kde je:

```
ssh server.example.com.local
```

To pokrýva všetko, čo ide cez ssh, ako git, rsync, scp a vzdialené terminály. Jeho webové stránky sa otvárajú v Chromium, Chrome a Brave pod vlastnými názvami, ako `https://server.example.com` alebo pod názvom `ts.net` počítača, hneď ako sa prehliadač po premostení reštartuje, čo vám Omarchy ponúkne urobiť za vás. Kým je most dole, tie stránky sa pripájajú priamo, takže sa stále otvárajú, keď je samotný Tailscale v tej tailnet. Most sa v druhej tailnet zobrazuje ako samostatný počítač, pomenovaný podľa tohto s `-bridge` na konci, a spúšťa sa znova pri každom prihlásení, kým znova nestlačíte `b`. Tým ho odhlásite, čo ho nechá v zozname počítačov druhej tailnet ako offline, kým ho niekto neodstráni v administračnej konzole. Jeho počítače sa tiež zobrazujú pod Machines v paneli, pod názvom, ktorým ich dosiahne ssh, a Taildrop tam funguje s vašimi vlastnými zariadeniami oboma smermi: pošlete im súbory z panela a to, čo pošlú mostu, pristane v `~/Downloads` ako čokoľvek iné. Ekvivalent v termináli je `omarchy tailscale bridge add|remove|list`.

## Iné VPN

Tailscale a NordVPN majú inštalátory v _Inštalovať > Služba_ (pozri [komerčné aplikácie a služby](22-commercial-apps-services.md)). Pre VPN, ktorú vám zamestnávateľ alebo poskytovateľ odovzdá ako konfiguračný súbor, použijete NetworkManager priamo z terminálu. Sieťový panel neuvádza VPN pripojenia, takže ich zapínanie a vypínanie prebieha tiež tam.

**WireGuard** nepotrebuje nič nainštalované. S `.conf` súborom, ktorý ste dostali:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Pripojenie je pomenované podľa súboru. NetworkManager povolí automatické pripojenie pre importovaný tunel. Pre pripojenie, ktoré chcete spúšťať ručne, spustite `nmcli connection modify work connection.autoconnect no`. Pôvodný konfiguračný súbor uchovávajte ako súkromný, lebo obsahuje váš súkromný kľúč.

**OpenVPN** najprv potrebuje plugin NetworkManagera, ktorý nie je predinštalovaný:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` sa opýta na používateľské meno a heslo, ak ich VPN chce. `nmtui` dokáže zapnúť a vypnúť ktorýkoľvek druh tiež, v časti _Aktivovať pripojenie_.

## Keď to prestane fungovať

Pred reštartovaním skúste reštartovať len problematický kúsok samostatne: _Aktualizovať > Hardvér > Wi-Fi_ v menu Omarchy. Pozri [riešenie problémov](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Ak chcete skontrolovať, či hardvér Wi-Fi a Bluetooth vôbec funguje, spustite `omarchy rollcall`. Pozri [funguje všetok môj hardvér?](50-troubleshooting.md#is-all-my-hardware-working).
