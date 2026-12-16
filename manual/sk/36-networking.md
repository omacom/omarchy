# Siete

Ak sa chcete pripojiť k Wi-Fi, kliknite na ikonu siete v [hornom paneli](09-the-top-bar.md) alebo stlačte `Super + Ctrl + N`. Ten panel vyhľadá siete Wi-Fi, ukáže silu signálu a pripojí vás. Ethernet nepotrebuje vôbec nič: zapojte ho a funguje.

Ak radšej zostanete v termináli, `nmtui` vám dá rovnaké ovládacie prvky a je tu aj skupina príkazov `omarchy network`, popísaná [nižšie](#networking-from-the-terminal). Za tým všetkým stojí NetworkManager, štandardná linuxová sieťová služba.

## Prihlasovanie k hotelovej a letiskovej Wi-Fi

Hotely, letiská a kaviarne vám často dovolia pripojiť sa k ich Wi-Fi, ale zablokujú internet, kým sa neprihlásite alebo neprijmete ich podmienky na webovej stránke. Omarchy si všimne, keď sieť robí toto.

1. Pripojte sa k sieti ako zvyčajne zo sieťového panela (`Super + Ctrl + N`).
2. Sieť je označená ako _Vyžaduje sa prihlásenie_ a panel zobrazuje tlačidlo _Prihlásiť sa do siete_. Kliknite naň.
3. Prihlasovacia stránka siete sa otvorí v malom plávajúcom okne. Prihláste sa alebo prijmite podmienky.
4. Okno sa samo zatvorí, hneď ako budete online.

Ak používate výstupný uzol [Tailscale](#tailscale), Omarchy ho počas prihlasovania pozastaví, pretože prihlasovaciu stránku nemožno dosiahnuť cez tunel, a ten istý výstupný uzol znova zapne, hneď ako budete online. Oznámenie vám povie, keď urobí jedno aj druhé.

Ak panel namiesto toho hovorí _Obmedzený prístup na internet_, sieť nemá žiadnu prihlasovaciu stránku, ktorú by mohla ponúknuť. Je pripojená, ale internet za ňou neodpovedá.

## Zdieľanie vašej Wi-Fi

Namiesto toho, aby ste nahlas čítali dlhé heslo, spustite _Nastavenie > Sieť > QR Code_ v ponuke Omarchy (`Super + Space`), kým ste na Wi-Fi. Tým sa na obrazovku umiestni QR kód, ktorý môže naskenovať akýkoľvek fotoaparát telefónu a pripojiť sa. Je to jedna z tých vecí, ktoré budete používať viac, než by ste čakali, keď už viete, že tam je.

Ak skutočne potrebujete samotné heslo, `omarchy network password <interface>` ho vytlačí.

## Pracovná a univerzitná Wi-Fi

Pri eduroam alebo pracovnej Wi-Fi postupujte podľa linuxových pokynov na nastavenie od vašej inštitúcie. Použite profil pripojenia, ktorý poskytuje, alebo v NetworkManager nakonfigurujte metódu overovania, dôveryhodný certifikát a názov servera, ktoré určuje.

Sieťový panel Omarchy a jeho príkaz pre Wi-Fi dokážu vytvoriť profil PEAP/MSCHAPv2 z používateľského mena a prístupovej frázy. Obidva nechávajú nastavenia certifikátu servera prázdne, takže váš počítač nemôže overiť, že sieť patrí vašej inštitúcii.

## Skryté siete

Sieť, ktorá nevysiela svoje meno, nebude v zozname, takže sa k nej pripojíte podľa mena z terminálu:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ak sa zobrazí výzva, zadajte heslo Wi-Fi. NetworkManager uloží pripojenie na nabudúce.

## Statická IP na Ethernete

Ethernet získava svoju adresu automaticky. Ak potrebujete pevnú, povedzme pre server alebo sieť bez DHCP, nastavte ju z terminálu:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` obnoví automatické adresovanie a `omarchy network ethernet status` ukáže rýchlosť linky a aktuálnu adresu. Ak nastavíte DNS pomocou `--dns`, drôtový profil si toto nastavenie ponechá. Ak chcete obnoviť automatické DNS v celom systéme, vyberte _Nastavenie > Sieť > DNS > DHCP_.

## Siete z terminálu

Všetko, čo robí sieťový panel, má príkaz, čo je zároveň to, čo používa váš agent:

| Príkaz | Čo robí |
| --- | --- |
| `omarchy network wifi status` | Rádio, pripojenie, signál, pásmo a IP |
| `omarchy network wifi list --rescan` | Blízke siete (`--known` pre uložené) |
| `omarchy network wifi connect <ssid>` | Pripojenie k sieti |
| `omarchy network wifi disconnect` | Opustenie aktuálnej siete |
| `omarchy network wifi forget <ssid>` | Odstránenie uloženej siete |
| `omarchy network wifi on`, `off`, `toggle` | Rádio Wi-Fi |
| `omarchy network ethernet status` | Drôtové rozhrania, rýchlosť linky a IP |
| `omarchy network ethernet static`, `dhcp` | Pevná alebo automatická adresa |

K väčšine z nich pridajte `--json` pre výstup, ktorý dokáže čítať skript.

## DNS

Omarchy používa akékoľvek DNS, ktoré vaša sieť rozdáva cez DHCP. Môžete to prepísať pre celý počítač v časti _Nastavenie > Sieť > DNS_, kde sú Cloudflare a Google na jedno kliknutie. Vyberte _Vlastné_, ak chcete zadať vlastné servery.

Z terminálu `omarchy dns` vytlačí aktuálneho poskytovateľa a `omarchy dns Cloudflare` jedného nastaví.

## Pripnutie pásma Wi-Fi

Ak váš router umiestni 2.4GHz, 5GHz a 6GHz pod rovnaké meno siete, váš laptop sa niekedy bude držať toho pomalého. `omarchy network band` ukáže, na ktorom pásme ste, a `omarchy network band 5` ho pripne. Použite `auto`, aby si znova vyberal sám.

Tým sa pripne pásmo, a nie konkrétny prístupový bod, takže medzi AP sa naďalej pohybujete normálne.

## Aké rýchle to je?

_Spúšťač > Test rýchlosti > Test rýchlosti siete_ meria vašu skutočnú rýchlosť sťahovania a odosielania pomocou dvojice ciferníkov. Z terminálu je to `omarchy network speedtest down` alebo `up`. Meria voči vlastnej službe Omarchy a počíta len svoje vlastné testovacie prenosy, takže ďalšie sťahovania bežiace v rovnakom čase môžu výsledok spomaliť, ale nepripočítavajú sa k nemu. (Hneď vedľa v tej ponuke sedí test rýchlosti disku, ak porovnávate to druhé úzke hrdlo.)

## Premenovanie počítača

Meno vášho počítača je to, čo ostatné počítače vidia v sieti a v Tailscale. Vybrali ste si ho počas nastavenia a zmeníte ho pomocou _Nastavenie > Sieť > Hostname_ v ponuke Omarchy alebo `omarchy setup hostname workshop` v termináli.

Meno môže používať písmená, čísla a spojovníky, maximálne 63 znakov, a nemôže začínať ani končiť spojovníkom.

## Firewall

Firewall je predvolene zapnutý a blokuje všetku prichádzajúcu prevádzku, s jednou výnimkou: port 53317, aby zdieľanie súborov cez LocalSend (pozrite [GUI](20-guis.md)) fungovalo hneď po vybalení.

SSH, na vzdialené prihlásenie do tohto počítača, je vypnuté, kým ho nezapnete pomocou _Nastavenie > Zabezpečenie > SSH > Povoliť prihlásenia SSH_, čo spustí službu, otvorí port 22 s obmedzením rýchlosti proti útoku hrubou silou a autorizuje kľúč. Aj Docker je uzamknutý, takže kontajnery sa nemôžu náhodou vystaviť svetu. Celý príbeh nájdete v časti [zabezpečenie](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) je sieťová VPN typu mesh, vďaka ktorej je dosiahnutie všetkých vašich počítačov a serverov cez internet jednoduché a bezpečné. Nainštalujte si ju pomocou _Inštalovať > Služba > Tailscale_.

Tým získate panel Tailscale v hornom paneli, ktorý pripája a odpája vašu tailnet (názov Tailscale pre vašu súkromnú sieť počítačov), prepína účty a vyberá výstupný uzol. V tom zozname sa objavia vaše vlastné počítače aj regióny Mullvad.

Panel tiež prehľadáva vaše počítače a práve tam žije Taildrop, odosielanie súborov od Tailscale:

| Kláves | Na vybranom počítači |
| --- | --- |
| `s` | Odoslať mu súbory |
| `c` | Kopírovať jeho IP |
| `n` | Kopírovať jeho meno |
| `d` | Kopírovať jeho úplné meno DNS |

Ekvivalent v termináli je `omarchy tailscale send <machine> [file...]`. Súbory odoslané vám automaticky pristanú v `~/Downloads` a oznámenie o príchode čaká, kým naň kliknete a otvoríte ho alebo ho zrušíte, takže súbor, ktorý sa objaví, kým ste preč, tam stále je, keď sa vrátite.

Inštalácia tiež pridá webovú aplikáciu pre administračnú konzolu Tailscale.

## Ďalšie VPN

Tailscale a NordVPN majú inštalátory v časti _Inštalovať > Služba_ (pozrite [komerčné aplikácie a služby](22-commercial-apps-services.md)). Pri VPN, ktorú vám zamestnávateľ alebo poskytovateľ odovzdá ako konfiguračný súbor, používate NetworkManager priamo z terminálu. Sieťový panel neuvádza pripojenia VPN, takže ich zapínanie a vypínanie sa deje tiež tam.

**WireGuard** nepotrebuje nič nainštalované. So súborom `.conf`, ktorý ste dostali:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Pripojenie je pomenované podľa súboru. NetworkManager pre importovaný tunel povolí automatické pripojenie. Pri pripojení, ktoré chcete spúšťať ručne, spustite `nmcli connection modify work connection.autoconnect no`. Pôvodný konfiguračný súbor uchovávajte v súkromí, pretože obsahuje váš súkromný kľúč.

**OpenVPN** najprv potrebuje zásuvný modul NetworkManager, ktorý nie je predinštalovaný:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` si vyžiada používateľské meno a heslo, ak ich VPN chce. `nmtui` dokáže zapnúť a vypnúť ktorýkoľvek druh tiež, v časti _Aktivovať pripojenie_.

## Keď to prestane fungovať

Pred reštartovaním skúste reštartovať len problematickú časť samostatne: _Aktualizovať > Hardvér > Wi-Fi_ v ponuke Omarchy. Pozrite [riešenie problémov](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Ak chcete skontrolovať, či hardvér Wi-Fi a Bluetooth vôbec funguje, spustite `omarchy rollcall`. Pozrite [funguje všetok môj hardvér?](50-troubleshooting.md#is-all-my-hardware-working).
