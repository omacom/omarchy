# Siete

Ak sa chcete pripojiť k Wi-Fi, kliknite na ikonu siete v [hornom paneli](09-the-top-bar.md) alebo stlačte `Super + Ctrl + N`. Tento panel vyhľadá Wi-Fi siete, ukáže silu signálu a pripojí vás. Pri Ethernete netreba vôbec nič: zapojte kábel a funguje to.

Ak radšej zostanete v termináli, `nmtui` vám dá rovnaké ovládacie prvky a existuje aj skupina príkazov `omarchy network`, popísaná [nižšie](#networking-from-the-terminal). Za tým všetkým stojí NetworkManager, štandardná linuxová sieťová služba.

## Prihlásenie do Wi-Fi v hoteli a na letisku

Hotely, letiská a kaviarne vám často dovolia pripojiť sa k ich Wi-Fi, ale zablokujú internet, kým sa neprihlásite alebo neodsúhlasíte ich podmienky na webovej stránke. Omarchy si všimne, keď sieť robí toto.

1. Pripojte sa k sieti ako obvykle z panela siete (`Super + Ctrl + N`).
2. Sieť je označená ako _Vyžaduje sa prihlásenie_ a panel zobrazuje tlačidlo _Prihlásiť sa do siete_. Kliknite naň.
3. Prihlasovacia stránka siete sa otvorí v malom plávajúcom okne. Prihláste sa alebo odsúhlaste podmienky.
4. Okno sa samo zatvorí, keď budete online.

Ak používate výstupný uzol [Tailscale](#tailscale), Omarchy ho počas prihlasovania pozastaví, keďže prihlasovaciu stránku nie je možné dosiahnuť cez tunel, a ten istý výstupný uzol znova zapne, keď budete online. Oznámenie vám povie, keď urobí oboje.

Ak panel namiesto toho hovorí _Obmedzený prístup na internet_, sieť nemá prihlasovaciu stránku, ktorú by mohla ponúknuť. Je pripojená, ale internet za ňou neodpovedá.

## Zdieľanie vašej Wi-Fi

Namiesto toho, aby ste nahlas čítali dlhé heslo, spustite _Nastavenie > Sieť > QR Code_ v menu Omarchy (`Super + Space`), keď ste na Wi-Fi. Tým sa na obrazovke zobrazí QR kód, ktorý môže naskenovať akýkoľvek fotoaparát telefónu a pripojiť sa. Je to jedna z tých vecí, ktoré budete používať častejšie, než by ste čakali, keď už viete, že tam je.

Ak skutočne potrebujete samotné heslo, `omarchy network password <interface>` ho vytlačí.

## Pracovná a univerzitná Wi-Fi

Pri eduroam alebo pracovnej Wi-Fi postupujte podľa linuxových pokynov na nastavenie od vašej inštitúcie. Použite profil pripojenia, ktorý poskytuje, alebo v NetworkManageri nakonfigurujte metódu overovania, dôveryhodný certifikát a názov servera, ktoré uvádza.

Panel siete Omarchy a jeho Wi-Fi príkaz dokážu vytvoriť profil PEAP/MSCHAPv2 z používateľského mena a prístupovej frázy. Obidva nechávajú nastavenia certifikátu servera prázdne, takže váš počítač nemôže overiť, či sieť patrí vašej inštitúcii.

## Skryté siete

Sieť, ktorá nevysiela svoj názov, nebude v zozname, takže sa k nej pripojíte podľa názvu z terminálu:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ak sa zobrazí výzva, zadajte heslo Wi-Fi. NetworkManager uloží pripojenie na nabudúce.

## Statická IP na Ethernete

Ethernet získava svoju adresu automaticky. Ak potrebujete pevnú, napríklad pre server alebo sieť bez DHCP, nastavte ju z terminálu:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` obnoví automatické adresovanie a `omarchy network ethernet status` ukáže rýchlosť linky a aktuálnu adresu. Ak nastavíte DNS pomocou `--dns`, káblový profil si toto nastavenie zachová. Ak chcete obnoviť automatické DNS v celom systéme, vyberte _Nastavenie > Sieť > DNS > DHCP_.

## Práca so sieťou z terminálu

Všetko, čo robí panel siete, má svoj príkaz, čo používa aj váš agent:

| Príkaz | Čo robí |
| --- | --- |
| `omarchy network wifi status` | Rádio, pripojenie, signál, pásmo a IP |
| `omarchy network wifi list --rescan` | Blízke siete (`--known` pre uložené) |
| `omarchy network wifi connect <ssid>` | Pripojiť sa k sieti |
| `omarchy network wifi disconnect` | Opustiť aktuálnu sieť |
| `omarchy network wifi forget <ssid>` | Odstrániť uloženú sieť |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi rádio |
| `omarchy network ethernet status` | Káblové rozhrania, rýchlosť linky a IP |
| `omarchy network ethernet static`, `dhcp` | Pevná alebo automatická adresa |

K väčšine z nich pridajte `--json` pre výstup, ktorý dokáže čítať skript.

## DNS

Omarchy používa akékoľvek DNS, ktoré vaša sieť rozdáva cez DHCP. Môžete to prepísať pre celý počítač v časti _Nastavenie > Sieť > DNS_, kde sú Cloudflare a Google na jedno kliknutie. Vyberte _Vlastné_, ak chcete zadať vlastné servery.

Z terminálu `omarchy dns` vytlačí aktuálneho poskytovateľa a `omarchy dns Cloudflare` jedného nastaví.

## Pripnutie pásma Wi-Fi

Ak váš router dáva 2.4GHz, 5GHz a 6GHz pod rovnaký názov siete, váš laptop sa niekedy bude držať toho pomalého. `omarchy network band` ukáže, v ktorom pásme ste, a `omarchy network band 5` ho pripne. Použite `auto`, ak ho chcete nechať vyberať znova.

Tým sa pripne pásmo, a nie konkrétny prístupový bod, takže medzi AP sa naďalej pohybujete normálne.

## Aké rýchle to je?

_Spúšťač > Test rýchlosti > Test rýchlosti siete_ meria vašu skutočnú rýchlosť sťahovania a odosielania pomocou dvojice ciferníkov. Z terminálu je to `omarchy network speedtest down` alebo `up`. Meria sa voči vlastnej službe Omarchy a počíta len svoje vlastné testovacie prenosy, takže iné sťahovania bežiace v rovnakom čase môžu výsledok spomaliť, ale nepripočítajú sa k nemu. (Hneď vedľa v tomto menu sedí test rýchlosti disku, ak práve skúmate to druhé úzke hrdlo.)

## Premenovanie počítača

Názov vášho počítača je to, čo vidia ostatné počítače v sieti a v Tailscale. Vybrali ste si ho počas nastavenia a zmeníte ho cez _Nastavenie > Sieť > Hostname_ v menu Omarchy alebo príkazom `omarchy setup hostname workshop` v termináli.

Názov môže používať písmená, čísla a spojovníky, maximálne 63 znakov, a nemôže sa začínať ani končiť spojovníkom.

## Firewall

Firewall je predvolene zapnutý a blokuje všetku prichádzajúcu prevádzku, s jednou výnimkou: port 53317, takže zdieľanie súborov cez LocalSend (pozrite si [GUI](20-guis.md)) funguje hneď po vybalení.

SSH, na vzdialené prihlásenie do tohto počítača, je vypnuté, kým ho nezapnete cez _Nastavenie > Zabezpečenie > SSHD_, čo spustí službu, otvorí port 22 s obmedzením rýchlosti proti útoku hrubou silou a autorizuje kľúč. Docker je tiež uzamknutý, takže kontajnery sa nemôžu náhodou vystaviť svetu. Celý príbeh nájdete v časti [zabezpečenie](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) je mesh VPN, vďaka ktorej je dosiahnutie všetkých vašich počítačov a serverov cez internet jednoduché a bezpečné. Nainštalujete ho cez _Inštalácia > Služba > Tailscale_.

Získate tým panel Tailscale v hornom paneli, ktorý pripája a odpája vašu tailnet (tak Tailscale nazýva vašu súkromnú sieť počítačov), prepína účty a vyberá výstupný uzol. V tomto zozname sa zobrazujú vaše vlastné počítače aj regióny Mullvad.

Panel tiež prehliada vaše počítače a práve tam žije Taildrop, odosielanie súborov od Tailscale:

| Kláves | Na vybratom počítači |
| --- | --- |
| `s` | Poslať mu súbory |
| `c` | Skopírovať jeho IP |
| `n` | Skopírovať jeho názov |
| `d` | Skopírovať jeho úplný názov DNS |

Ekvivalent v termináli je `omarchy tailscale send <machine> [file...]`. Súbory odoslané vám automaticky pristanú v `~/Downloads` a oznámenie o príchode čaká, kým naň kliknete a otvoríte ho alebo ho zrušíte, takže súbor, ktorý sa objaví, keď ste preč, tam bude stále, keď sa vrátite.

Inštalácia pridá aj webovú aplikáciu pre administračnú konzolu Tailscale.

## Ďalšie VPN

Tailscale a NordVPN majú inštalátory v časti _Inštalácia > Služba_ (pozrite si [komerčné aplikácie a služby](22-commercial-apps-services.md)). Pri VPN, ktorú vám zamestnávateľ alebo poskytovateľ odovzdá ako konfiguračný súbor, používate NetworkManager priamo z terminálu. Panel siete neuvádza VPN pripojenia, takže ich zapínanie a vypínanie prebieha tiež tam.

**WireGuard** nepotrebuje nič nainštalované. So súborom `.conf`, ktorý ste dostali:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Pripojenie je pomenované podľa súboru. NetworkManager pre importovaný tunel povolí automatické pripojenie. Pri pripojení, ktoré chcete spúšťať ručne, spustite `nmcli connection modify work connection.autoconnect no`. Pôvodný konfiguračný súbor uchovávajte v súkromí, pretože obsahuje váš súkromný kľúč.

**OpenVPN** najprv potrebuje zásuvný modul NetworkManagera, ktorý nie je predinštalovaný:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` si vyžiada používateľské meno a heslo, ak ich VPN chce. `nmtui` dokáže zapnúť a vypnúť aj obidva druhy, v časti _Aktivovať pripojenie_.

## Keď to prestane fungovať

Skôr než reštartujete, skúste reštartovať len problematickú časť samostatne: _Aktualizácia > Hardvér > Wi-Fi_ v menu Omarchy. Pozrite si [riešenie problémov](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Ak chcete skontrolovať, či hardvér Wi-Fi a Bluetooth vôbec funguje, spustite `omarchy rollcall`. Pozrite si [funguje všetok môj hardvér?](50-troubleshooting.md#is-all-my-hardware-working).
