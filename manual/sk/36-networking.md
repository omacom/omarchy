# Siete

Ak sa chcete pripojiť k Wi-Fi, kliknite na ikonu siete v [hornom paneli](09-the-top-bar.md) alebo stlačte `Super + Ctrl + N`. Tento panel vyhľadá siete Wi-Fi, zobrazí silu signálu a pripojí vás. Pri Ethernete netreba vôbec nič: zapojte ho a funguje.

Ak radšej zostanete v termináli, `nmtui` vám poskytne rovnaké ovládacie prvky a existuje aj skupina príkazov `omarchy network`, ktorej sa venujeme [nižšie](#networking-from-the-terminal). Za všetkým stojí NetworkManager, štandardná služba na správu sietí v Linuxe.

## Prihlasovanie k Wi-Fi v hoteloch a na letiskách

Hotely, letiská a kaviarne vám často umožnia pripojiť sa k ich Wi-Fi, ale zablokujú internet, kým sa na webovej stránke neprihlásite alebo neprijmete ich podmienky. Omarchy si všimne, keď to sieť robí.

1. Pripojte sa k sieti ako zvyčajne z panela siete (`Super + Ctrl + N`).
2. Sieť je označená ako _Sign-in required_ a panel zobrazuje tlačidlo _Sign into network_. Kliknite naň.
3. Prihlasovacia stránka siete sa otvorí v malom plávajúcom okne. Prihláste sa alebo prijmite podmienky.
4. Okno sa samo zatvorí, hneď ako budete online.

Ak používate výstupný uzol [Tailscale](#tailscale), Omarchy ho počas prihlasovania pozastaví, pretože prihlasovaciu stránku cez tunel nedosiahnete, a hneď ako budete online, ten istý výstupný uzol znova zapne. Upozornenie vám oznámi, keď urobí oboje.

Ak panel namiesto toho hlási _Limited internet access_, sieť nemá žiadnu prihlasovaciu stránku, ktorú by mohla ponúknuť. Je pripojená, ale internet za ňou neodpovedá.

## Zdieľanie vašej Wi-Fi

Namiesto toho, aby ste nahlas čítali dlhé heslo, spustite počas pripojenia k Wi-Fi položku _Setup > Network > QR Code_ v ponuke Omarchy (`Super + Space`). Na obrazovke sa tak zobrazí QR kód, ktorý môže naskenovať fotoaparát ľubovoľného telefónu a pripojiť sa. Je to jedna z tých vecí, ktoré budete po tom, ako zistíte, že tam je, používať častejšie, než by ste čakali.

Ak skutočne potrebujete samotné heslo, vypíše ho `omarchy network password <interface>`.

## Wi-Fi v práci a na univerzite

Pri eduroame alebo pracovnej Wi-Fi postupujte podľa pokynov vašej inštitúcie na nastavenie v Linuxe. Použite profil pripojenia, ktorý poskytuje, alebo v NetworkManageri nakonfigurujte metódu overovania, dôveryhodný certifikát a názov servera, ktoré uvádza.

Panel siete v Omarchy a jeho príkaz pre Wi-Fi dokážu vytvoriť profil PEAP/MSCHAPv2 z používateľského mena a prístupovej frázy. Oba ponechávajú nastavenia certifikátu servera prázdne, takže váš počítač nedokáže overiť, či sieť patrí vašej inštitúcii.

## Skryté siete

Sieť, ktorá nevysiela svoje meno, nebude v zozname, takže sa k nej pripojíte podľa mena z terminálu:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ak sa zobrazí výzva, zadajte heslo k Wi-Fi. NetworkManager pripojenie uloží na nabudúce.

## Statická IP na Ethernete

Ethernet získava svoju adresu automaticky. Ak potrebujete pevnú, povedzme pre server alebo pre sieť bez DHCP, nastavte ju z terminálu:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` obnoví automatické prideľovanie adries a `omarchy network ethernet status` zobrazí rýchlosť linky a aktuálnu adresu. Ak nastavíte DNS pomocou `--dns`, káblový profil si toto nastavenie zachová. Ak chcete obnoviť automatické DNS v celom systéme, vyberte _Setup > Network > DNS > DHCP_.

## Siete z terminálu

Všetko, čo robí panel siete, má aj príkaz, ktorý používa aj váš agent:

| Príkaz | Čo robí |
| --- | --- |
| `omarchy network wifi status` | Rádio, pripojenie, signál, pásmo a IP |
| `omarchy network wifi list --rescan` | Blízke siete (`--known` pre uložené) |
| `omarchy network wifi connect <ssid>` | Pripojenie k sieti |
| `omarchy network wifi disconnect` | Opustenie aktuálnej siete |
| `omarchy network wifi forget <ssid>` | Odstránenie uloženej siete |
| `omarchy network wifi on`, `off`, `toggle` | Rádio Wi-Fi |
| `omarchy network ethernet status` | Káblové rozhrania, rýchlosť linky a IP |
| `omarchy network ethernet static`, `dhcp` | Pevná alebo automatická adresa |

K väčšine z nich pridajte `--json`, ak chcete výstup, ktorý dokáže čítať skript.

## DNS

Omarchy používa DNS, ktoré mu vaša sieť poskytne cez DHCP. Pre celý počítač to môžete prepísať v časti _Setup > Network > DNS_, kde sú Cloudflare a Google na jedno kliknutie. Ak chcete zadať vlastné servery, vyberte _Custom_.

Z terminálu `omarchy dns` vypíše aktuálneho poskytovateľa a `omarchy dns Cloudflare` jedného nastaví.

## Pripnutie pásma Wi-Fi

Ak váš router používa pre 2.4GHz, 5GHz a 6GHz rovnaký názov siete, váš notebook sa niekedy bude držať toho pomalého. `omarchy network band` zobrazí, v ktorom pásme sa nachádzate, a `omarchy network band 5` ho pripne. Použite `auto`, ak mu chcete znova dovoliť, aby si vybral samo.

Tým sa pripne pásmo, a nie konkrétny prístupový bod, takže medzi prístupovými bodmi naďalej normálne roamujete.

## Aké rýchle to je?

_Trigger > Speed Test > Network_ meria vašu skutočnú rýchlosť sťahovania a odosielania pomocou dvojice ciferníkov. Z terminálu je to `omarchy network speedtest down` alebo `up`. Meria oproti vlastnej službe Omarchy a započítava iba svoje vlastné testovacie prenosy, takže iné súčasne prebiehajúce sťahovania môžu výsledok spomaliť, ale nepridávajú sa doň. (Hneď vedľa v tejto ponuke je test rýchlosti disku, ak meriate to druhé úzke hrdlo.)

## Premenovanie počítača

Názov vášho počítača je to, čo vidia ostatné zariadenia v sieti a v Tailscale. Vybrali ste ho počas nastavenia a zmeníte ho položkou _Setup > Network > Hostname_ v ponuke Omarchy alebo príkazom `omarchy setup hostname workshop` v termináli.

Názov môže obsahovať písmená, čísla a spojovníky, môže mať najviac 63 znakov a nesmie sa začínať ani končiť spojovníkom.

## Firewall

Firewall je predvolene zapnutý a blokuje všetku prichádzajúcu komunikáciu, s jednou výnimkou: port 53317, aby zdieľanie súborov cez LocalSend (pozri [GUI](20-guis.md)) fungovalo hneď po vybalení.

SSH, určené na vzdialené prihlásenie do tohto počítača, je vypnuté, kým ho nezapnete položkou _Setup > Security > SSH > Allow Logins_, ktorá spustí službu, otvorí port 22 s obmedzením rýchlosti proti útokom hrubou silou a autorizuje kľúč. Aj Docker je uzamknutý, takže kontajnery sa nemôžu náhodou vystaviť svetu. Celý príbeh nájdete v časti [zabezpečenie](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) je VPN typu mesh, vďaka ktorej je dosiahnutie všetkých vašich počítačov a serverov cez internet jednoduché a bezpečné. Nainštalujete ho položkou _Install > Service > Tailscale_.

Získate tak panel Tailscale v hornom paneli, ktorý pripája a odpája vašu tailnet (tak Tailscale nazýva vašu súkromnú sieť zariadení), prepína účty a vyberá výstupný uzol. V tomto zozname sa zobrazujú vaše vlastné zariadenia aj regióny Mullvad.

Panel umožňuje aj prechádzať vaše zariadenia a práve tam sa nachádza Taildrop, odosielanie súborov v Tailscale:

| Kláves | Na vybranom zariadení |
| --- | --- |
| `s` | Poslať mu súbory |
| `c` | Kopírovať jeho IP |
| `n` | Kopírovať jeho názov |
| `d` | Kopírovať jeho úplný názov DNS |

Ekvivalentom v termináli je `omarchy tailscale send <machine> [file...]`. Súbory odoslané vám automaticky pristanú v `~/Downloads` a upozornenie oznamujúce príchod počká, kým ho kliknutím otvoríte alebo zrušíte, takže súbor, ktorý dorazí, kým ste preč, tam stále bude, keď sa vrátite.

Jeho inštalácia pridá aj webovú aplikáciu pre administračnú konzolu Tailscale.

### Dosiahnutie inej tailnet

Tailscale je naraz iba v jednej tailnet, takže dosiahnutie pracovných zariadení z vašej domácej tailnet znamená prepínanie tam a späť. Most vám to ušetrí. Vyberte druhé pripojenie v paneli Tailscale a stlačte `b` (alebo jeho tlačidlo mosta), prihláste sa doň v prehliadači a jeho zariadenia budú odpovedať cez ssh na adrese `<machine>.<tailnet>.local`, zatiaľ čo Tailscale zostane tam, kde je:

```
ssh server.example.com.local
```

To pokrýva všetko, čo prechádza cez ssh, ako git, rsync, scp a vzdialené terminály. Fungujú aj vzdialené repozitáre Git ako `https://server.example.com/app.git`, a to na štandardnom porte. Jeho webové stránky sa otvárajú v prehliadačoch Chromium, Chrome a Brave pod ich vlastnými názvami, ako napríklad `https://server.example.com` alebo názov zariadenia `ts.net`, hneď ako sa prehliadač po vytvorení mosta reštartuje, čo vám Omarchy ponúkne, že urobí za vás. Kým je most neaktívny, tieto stránky sa pripájajú priamo, takže sa stále otvárajú, keď je samotný Tailscale v danej tailnet. Most sa v inej tailnet zobrazuje ako samostatné zariadenie, pomenované podľa tohto zariadenia s `-bridge` na konci, a znova sa spúšťa pri každom prihlásení, kým znova nestlačíte `b`. Tým ho odhlásite, čo ho v zozname zariadení inej tailnet ponechá ako offline, kým ho niekto neodstráni v administračnej konzole. Jeho zariadenia sa tiež zobrazujú v časti Machines v paneli, pod názvom, pod ktorým ich ssh dosiahne, a Taildrop tam s vašimi vlastnými zariadeniami funguje oboma smermi: posielajte im súbory z panela a to, čo pošlú mostu, pristane v `~/Downloads` ako čokoľvek iné. Ekvivalentom v termináli je `omarchy tailscale bridge add|remove|list`.

## Iné VPN

Tailscale a NordVPN majú inštalátory v časti _Install > Service_ (pozri [komerčné aplikácie a služby](22-commercial-apps-services.md)). Pri VPN, ktorú vám zamestnávateľ alebo poskytovateľ odovzdá ako konfiguračný súbor, používate NetworkManager priamo z terminálu. Panel siete neuvádza pripojenia VPN, takže ich zapínanie a vypínanie prebieha tiež tam.

**WireGuard** nepotrebuje nič inštalovať. So súborom `.conf`, ktorý ste dostali:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Pripojenie je pomenované podľa súboru. NetworkManager pre importovaný tunel povolí automatické pripojenie. Pri pripojení, ktoré chcete spúšťať ručne, spustite `nmcli connection modify work connection.autoconnect no`. Pôvodný konfiguračný súbor uchovávajte v súkromí, pretože obsahuje váš súkromný kľúč.

**OpenVPN** najprv potrebuje doplnok NetworkManager, ktorý nie je predinštalovaný:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` si vyžiada používateľské meno a heslo, ak ich VPN chce. Aj `nmtui` dokáže ktorýkoľvek z týchto druhov zapnúť a vypnúť, a to v časti _Activate a connection_.

## Keď to prestane fungovať

Pred reštartovaním skúste problematickú časť reštartovať samostatne: _Update > Hardware > Wi-Fi_ v ponuke Omarchy. Pozri [riešenie problémov](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Ak chcete skontrolovať, či hardvér Wi-Fi a Bluetooth vôbec funguje, spustite `omarchy rollcall`. Pozri [funguje všetok môj hardvér?](50-troubleshooting.md#is-all-my-hardware-working).
