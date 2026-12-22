# Sieťové pripojenie

Ak sa chcete pripojiť na Wi-Fi, kliknite na ikonu siete v [hornom paneli](09-the-top-bar.md) alebo stlačte `Super + Ctrl + N`. Tento panel vyhľadá Wi-Fi siete, ukáže silu signálu a pripojí vás. Ethernet nepotrebuje vôbec nič: zapojíte kábel a funguje to.

Ak radšej zostanete v termináli, `nmtui` vám ponúkne rovnaké ovládanie a existuje aj skupina príkazov `omarchy network`, popísaná [nižšie](#networking-from-the-terminal). Za tým všetkým stojí NetworkManager, štandardná linuxová sieťová služba.

## Prihlásenie do hotelovej a letiskovej Wi-Fi

Hotely, letiská a kaviarne vám často dovolia pripojiť sa k ich Wi-Fi, ale zablokujú internet, kým sa neprihlásite alebo neprijmete ich podmienky na webovej stránke. Omarchy si všimne, keď sieť robí toto.

1. Pripojte sa k sieti ako zvyčajne z panela siete (`Super + Ctrl + N`).
2. Sieť je označená ako _Vyžaduje sa prihlásenie_ a panel zobrazuje tlačidlo _Prihlásiť sa do siete_. Kliknite naň.
3. Prihlasovacia stránka siete sa otvorí v malom plávajúcom okne. Prihláste sa alebo prijmite podmienky.
4. Okno sa samo zatvorí, hneď ako budete online.

Ak používate výstupný uzol [Tailscale](#tailscale), Omarchy ho počas prihlasovania pozastaví, pretože prihlasovaciu stránku nie je možné dosiahnuť cez tunel, a ten istý výstupný uzol znova zapne, hneď ako budete online. Oznámenie vám povie, keď urobí oboje.

Ak panel namiesto toho hlási _Obmedzený prístup na internet_, sieť nemá žiadnu prihlasovaciu stránku, ktorú by mohla ponúknuť. Je pripojená, ale internet za ňou neodpovedá.

## Zdieľanie vašej Wi-Fi

Namiesto toho, aby ste nahlas čítali dlhé heslo, spustite _Nastavenie > Sieť > QR kód_ v ponuke Omarchy (`Super + Space`), kým ste na Wi-Fi. Tým sa na obrazovke zobrazí QR kód, ktorý môže naskenovať fotoaparát akéhokoľvek telefónu a pripojiť sa. Je to jedna z tých vecí, ktoré budete používať častejšie, než by ste čakali, keď už viete, že tam je.

Ak skutočne potrebujete samotné heslo, vypíše ho `omarchy network password <interface>`.

## Pracovná a univerzitná Wi-Fi

Pri eduroam alebo pracovnej Wi-Fi postupujte podľa pokynov vašej inštitúcie na nastavenie v Linuxe. Použite profil pripojenia, ktorý poskytuje, alebo v NetworkManager nakonfigurujte metódu overovania, dôveryhodný certifikát a názov servera, ktoré uvádza.

Sieťový panel Omarchy a jeho príkaz pre Wi-Fi dokážu vytvoriť profil PEAP/MSCHAPv2 z používateľského mena a prístupovej frázy. Oba ponechávajú nastavenia certifikátu servera prázdne, takže váš počítač nemôže overiť, či sieť patrí vašej inštitúcii.

## Skryté siete

Sieť, ktorá nevysiela svoj názov, nebude v zozname, takže sa k nej pripojíte podľa názvu z terminálu:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ak vás vyzve, zadajte heslo Wi-Fi. NetworkManager pripojenie uloží pre nabudúce.

## Statická IP na Ethernete

Ethernet získava svoju adresu automaticky. Ak potrebujete pevnú, povedzme pre server alebo pre sieť bez DHCP, nastavte ju z terminálu:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` obnoví automatické prideľovanie adries a `omarchy network ethernet status` zobrazí rýchlosť linky a aktuálnu adresu. Ak nastavíte DNS pomocou `--dns`, káblový profil si toto nastavenie zachová. Ak chcete obnoviť automatické DNS v celom systéme, vyberte _Nastavenie > Sieť > DNS > DHCP_.

## Sieť z terminálu

Všetko, čo robí sieťový panel, má aj príkaz, ktorý používa aj váš agent:

| Príkaz | Čo robí |
| --- | --- |
| `omarchy network wifi status` | Rádio, pripojenie, signál, pásmo a IP |
| `omarchy network wifi list --rescan` | Blízke siete (`--known` pre uložené) |
| `omarchy network wifi connect <ssid>` | Pripojenie k sieti |
| `omarchy network wifi disconnect` | Odpojenie od aktuálnej siete |
| `omarchy network wifi forget <ssid>` | Odstránenie uloženej siete |
| `omarchy network wifi on`, `off`, `toggle` | Rádio Wi-Fi |
| `omarchy network ethernet status` | Káblové rozhrania, rýchlosť linky a IP |
| `omarchy network ethernet static`, `dhcp` | Pevná alebo automatická adresa |

K väčšine z nich pridajte `--json`, ak chcete výstup, ktorý dokáže čítať skript.

## DNS

Omarchy používa akékoľvek DNS, ktoré vaša sieť poskytne cez DHCP. Pre celý počítač to môžete prepísať v časti _Nastavenie > Sieť > DNS_, kde sú Cloudflare a Google na jedno kliknutie. Ak chcete zadať vlastné servery, vyberte _Vlastné_.

Z terminálu `omarchy dns` vypíše aktuálneho poskytovateľa a `omarchy dns Cloudflare` jedného nastaví.

## Pripnutie pásma Wi-Fi

Ak váš router používa pre 2.4GHz, 5GHz a 6GHz rovnaký názov siete, váš notebook sa niekedy bude držať toho pomalého pásma. `omarchy network band` ukáže, na ktorom pásme ste, a `omarchy network band 5` ho pripne. Použite `auto`, ak mu chcete znova dovoliť vybrať si samo.

Tým sa pripne pásmo, a nie konkrétny prístupový bod, takže medzi AP sa naďalej pohybujete normálne.

## Aké rýchle to je?

_Spúšťač > Test rýchlosti > Test rýchlosti siete_ zmeria vašu skutočnú rýchlosť sťahovania a odosielania pomocou dvojice ciferníkov. Z terminálu je to `omarchy network speedtest down` alebo `up`. Meria voči vlastnej službe Omarchy a počíta len vlastné testovacie prenosy, takže iné sťahovania spustené v rovnakom čase môžu výsledok spomaliť, ale nepripočítavajú sa k nemu. (Hneď vedľa v tej ponuke je aj test rýchlosti disku, ak meriate to druhé úzke hrdlo.)

## Premenovanie počítača

Názov vášho počítača je to, čo ostatné stroje vidia v sieti a v Tailscale. Vybrali ste si ho počas nastavenia a zmeníte ho cez _Nastavenie > Sieť > Názov hostiteľa_ v ponuke Omarchy alebo pomocou `omarchy setup hostname workshop` v termináli.

Názov môže obsahovať písmená, čísla a spojovníky, maximálne 63 znakov, a nemôže sa začínať ani končiť spojovníkom.

## Firewall

Firewall je predvolene zapnutý a blokuje všetku prichádzajúcu prevádzku s jednou výnimkou: port 53317, aby zdieľanie súborov cez LocalSend (pozri [grafické rozhrania](20-guis.md)) fungovalo hneď po vybalení.

SSH, na vzdialené prihlásenie do tohto stroja, je vypnuté, kým ho nezapnete cez _Nastavenie > Zabezpečenie > SSH > Povoliť prihlásenia SSH_, čo spustí službu, otvorí port 22 s obmedzením rýchlosti proti útoku hrubou silou a autorizuje kľúč. Docker je tiež uzamknutý, takže kontajnery sa nemôžu náhodou vystaviť svetu. Celý príbeh nájdete v časti [zabezpečenie](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) je mesh VPN, vďaka ktorej je dosiahnutie všetkých vašich počítačov a serverov cez internet jednoduché a bezpečné. Nainštalujete ho cez _Inštalácia > Služba > Tailscale_.

Tým získate panel Tailscale v hornom paneli, ktorý pripája a odpája váš tailnet (názov Tailscale pre vašu súkromnú sieť strojov), prepína účty a vyberá výstupný uzol. V tomto zozname sa zobrazujú vaše vlastné stroje aj regióny Mullvad.

Panel tiež umožňuje prechádzať vaše stroje a práve tam žije Taildrop, odosielanie súborov od Tailscale:

| Kláves | Na vybranom stroji |
| --- | --- |
| `s` | Poslať mu súbory |
| `c` | Kopírovať jeho IP |
| `n` | Kopírovať jeho názov |
| `d` | Kopírovať jeho úplný názov DNS |

Ekvivalentom v termináli je `omarchy tailscale send <machine> [file...]`. Súbory odoslané vám automaticky pristanú v `~/Downloads` a oznámenie o príchode počká, kým ho kliknutím otvoríte alebo odmietnete, takže súbor, ktorý príde, keď ste preč, tam stále bude, keď sa vrátite.

Jeho inštalácia pridá aj webovú aplikáciu pre administračnú konzolu Tailscale.

### Dosiahnutie iného tailnetu

Tailscale je vždy len na jednom tailnete, takže dosiahnutie pracovných strojov z vášho domáceho tailnetu znamená prepínanie sem a tam. Most vás toho ušetrí. Vyberte druhé pripojenie v paneli Tailscale a stlačte `b` (alebo jeho tlačidlo mosta), prihláste sa doň v prehliadači a jeho stroje budú odpovedať cez ssh na adrese `<machine>.<tailnet>.local`, zatiaľ čo Tailscale zostane tam, kde je:

```
ssh server.example.com.local
```

To pokrýva všetko, čo ide cez ssh, ako git, rsync, scp a vzdialené terminály. Vzdialené repozitáre Git ako `https://server.example.com/app.git` fungujú tiež, na štandardnom porte. Jeho webové stránky sa otvárajú v Chromium, Chrome a Brave pod ich vlastnými názvami, ako `https://server.example.com` alebo názov `ts.net` stroja, hneď ako sa prehliadač po premostení reštartuje, čo vám Omarchy ponúkne urobiť za vás. Kým je most vypnutý, tieto stránky sa pripájajú priamo, takže sa stále otvárajú, keď je samotný Tailscale na tomto tailnete. Most sa v druhom tailnete zobrazuje ako samostatný stroj, pomenovaný podľa tohto stroja s `-bridge` na konci, a spúšťa sa znova pri každom prihlásení, kým znova nestlačíte `b`. Tým ho odhlásite, čo ho v zozname strojov druhého tailnetu ponechá ako offline, kým ho niekto neodstráni v administračnej konzole. Jeho stroje sa tiež zobrazujú v paneli v časti Stroje, pod názvom, pod ktorým ich ssh dosiahne, a Taildrop tam funguje s vašimi vlastnými zariadeniami oboma smermi: posielajte im súbory z panela a to, čo pošlú mostu, pristane v `~/Downloads` ako čokoľvek iné. Ekvivalentom v termináli je `omarchy tailscale bridge add|remove|list`.

## Iné VPN

Tailscale a NordVPN majú inštalátory v časti _Inštalácia > Služba_ (pozri [komerčné aplikácie a služby](22-commercial-apps-services.md)). Pri VPN, ktorú vám zamestnávateľ alebo poskytovateľ odovzdá ako konfiguračný súbor, používate NetworkManager priamo z terminálu. Sieťový panel neuvádza pripojenia VPN, takže ich zapínanie a vypínanie prebieha tiež tam.

**WireGuard** nepotrebuje nič nainštalované. S poskytnutým súborom `.conf`:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Pripojenie je pomenované podľa súboru. NetworkManager pre importovaný tunel povolí automatické pripojenie. Pri pripojení, ktoré chcete spúšťať ručne, spustite `nmcli connection modify work connection.autoconnect no`. Pôvodný konfiguračný súbor udržujte v súkromí, pretože obsahuje váš súkromný kľúč.

**OpenVPN** najprv potrebuje doplnok NetworkManager, ktorý nie je predinštalovaný:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` vás vyzve na zadanie používateľského mena a hesla, ak ich VPN vyžaduje. `nmtui` dokáže zapnúť a vypnúť aj oba druhy, v časti _Aktivovať pripojenie_.

## Keď to prestane fungovať

Pred reštartovaním skúste reštartovať len problematickú časť samostatne: _Aktualizácia > Hardvér > Wi-Fi_ v ponuke Omarchy. Pozri [riešenie problémov](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Ak chcete skontrolovať, či hardvér Wi-Fi a Bluetooth vôbec funguje, spustite `omarchy rollcall`. Pozri [funguje všetok môj hardvér?](50-troubleshooting.md#is-all-my-hardware-working).
