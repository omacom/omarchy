# Omrežje

Če se želite povezati z Wi-Fi, kliknite ikono omrežja v [zgornji vrstici](09-the-top-bar.md) ali pritisnite `Super + Ctrl + N`. Ta plošča poišče omrežja Wi-Fi, prikaže moč signala in se poveže. Za Ethernet ne potrebujete ničesar: priključite ga in deluje.

Če raje ostanete v terminalu, vam `nmtui` ponuja enake možnosti, na voljo pa je tudi skupina ukazov `omarchy network`, ki je opisana [spodaj](#networking-from-the-terminal). Za vsem tem stoji NetworkManager, standardna storitev za omreževanje v Linuxu.

## Prijava v Wi-Fi v hotelu in na letališču

Hoteli, letališča in kavarne vam pogosto dovolijo, da se pridružite njihovemu omrežju Wi-Fi, vendar blokirajo internet, dokler se ne prijavite ali ne sprejmete njihovih pogojev na spletni strani. Omarchy opazi, ko omrežje to naredi.

1. Kot običajno se povežite z omrežjem na omrežni plošči (`Super + Ctrl + N`).
2. Omrežje je označeno z _Zahtevana prijava_, plošča pa prikaže gumb _Prijava v omrežje_. Kliknite ga.
3. Prijavna stran omrežja se odpre v majhnem plavajočem oknu. Prijavite se ali sprejmite pogoje.
4. Okno se samo zapre, ko ste na spletu.

Če uporabite izhodno vozlišče [Tailscale](#tailscale), ga Omarchy med prijavo začasno ustavi, saj prijavne strani ni mogoče doseči skozi tunel, in isto izhodno vozlišče znova vklopi, ko ste na spletu. Obvestilo vam pove, ko naredi oboje.

Če plošča namesto tega pravi _Omejen dostop do interneta_, omrežje nima prijavne strani, ki bi jo lahko ponudilo. Povezano je, vendar internet za njim ne odgovarja.

## Deljenje vašega Wi-Fi

Namesto da bi na glas brali dolgo geslo, medtem ko ste na Wi-Fi, v meniju Omarchy (`Super + Space`) zaženite _Nastavitev > Omrežje > Koda QR_. To na zaslonu prikaže kodo QR, ki jo lahko za pridružitev optično prebere vsaka kamera telefona. To je ena tistih stvari, ki jih boste uporabili pogosteje, kot bi pričakovali, ko enkrat veste, da so tam.

Če dejansko potrebujete samo geslo, ga izpiše `omarchy network password <interface>`.

## Wi-Fi v službi in na univerzi

Za eduroam ali službeni Wi-Fi sledite navodilom vaše ustanove za nastavitev v Linuxu. Uporabite povezovalni profil, ki ga zagotovi, ali v NetworkManager konfigurirajte način preverjanja pristnosti, zaupanja vredno potrdilo in ime strežnika, ki ga določi.

Omarchyjeva omrežna plošča in njen ukaz za Wi-Fi lahko iz uporabniškega imena in gesla ustvarita profil PEAP/MSCHAPv2. Oba pustita nastavitve potrdila strežnika prazne, zato vaš računalnik ne more preveriti, ali omrežje pripada vaši ustanovi.

## Skrita omrežja

Omrežja, ki ne oddaja svojega imena, ne bo na seznamu, zato se mu iz terminala pridružite po imenu:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Če ste pozvani, vnesite geslo za Wi-Fi. NetworkManager povezavo shrani za naslednjič.

## Statični IP na Ethernetu

Ethernet naslov pridobi samodejno. Če potrebujete fiksnega, recimo za strežnik ali omrežje brez DHCP, ga nastavite iz terminala:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` obnovi samodejno naslavljanje, `omarchy network ethernet status` pa prikaže hitrost povezave in trenutni naslov. Če DNS nastavite z `--dns`, žični profil to nastavitev obdrži. Če želite samodejni DNS obnoviti v celotnem sistemu, izberite _Nastavitev > Omrežje > DNS > DHCP_.

## Omreževanje iz terminala

Vse, kar naredi omrežna plošča, ima ukaz, ki ga uporablja tudi vaš agent:

| Ukaz | Kaj naredi |
| --- | --- |
| `omarchy network wifi status` | Radio, povezava, signal, pas in IP |
| `omarchy network wifi list --rescan` | Bližnja omrežja (`--known` za shranjena) |
| `omarchy network wifi connect <ssid>` | Pridružitev omrežju |
| `omarchy network wifi disconnect` | Zapustitev trenutnega omrežja |
| `omarchy network wifi forget <ssid>` | Brisanje shranjenega omrežja |
| `omarchy network wifi on`, `off`, `toggle` | Radio Wi-Fi |
| `omarchy network ethernet status` | Žični vmesniki, hitrost povezave in IP |
| `omarchy network ethernet static`, `dhcp` | Fiksni ali samodejni naslov |

Večini dodajte `--json` za izhod, ki ga lahko prebere skript.

## DNS

Omarchy uporabi kateri koli DNS, ki ga vaše omrežje izroči prek DHCP. To lahko za celoten računalnik preglasite v _Nastavitev > Omrežje > DNS_, kjer sta Cloudflare in Google oddaljena en klik. Izberite _Po meri_, če želite vnesti svoje strežnike.

Iz terminala `omarchy dns` izpiše trenutnega ponudnika, `omarchy dns Cloudflare` pa ga nastavi.

## Pritrditev pasu Wi-Fi

Če vaš usmerjevalnik 2.4GHz, 5GHz in 6GHz postavi na isto ime omrežja, se bo vaš prenosnik včasih oklepala počasnega. `omarchy network band` pokaže, na katerem pasu ste, `omarchy network band 5` pa ga pritrdi. Uporabite `auto`, da znova izbira sam.

To pritrdi pas in ne določene dostopne točke, zato še naprej normalno gostujete med dostopnimi točkami.

## Kako hiter je?

_Sproži > Test hitrosti > Omrežje_ z dvema številčnicama izmeri vašo dejansko hitrost pošiljanja in prejemanja. Iz terminala je to `omarchy network speedtest down` ali `up`. Meri v primerjavi z Omarchyjevo lastno storitvijo in šteje samo svoje testne prenose, zato ga lahko drugi prenosi, ki tečejo hkrati, upočasnijo, a niso prišteti k rezultatu. (V tem meniju je zraven njega test hitrosti diska, če merite drugo ozko grlo.)

## Preimenovanje računalnika

Ime vašega računalnika je tisto, kar druge naprave vidijo v omrežju in v Tailscale. Izbrali ste ga med nastavitvijo in ga spremenite z _Nastavitev > Omrežje > Ime gostitelja_ v meniju Omarchy ali z `omarchy setup hostname workshop` v terminalu.

Ime lahko uporablja črke, številke in vezaje, dolgo do 63 znakov, in se ne sme začeti ali končati z vezajem.

## Požarni zid

Požarni zid je privzeto vklopljen in blokira ves dohodni promet, z eno izjemo: vrati 53317, tako da deljenje datotek z LocalSend (glejte [grafične vmesnike](20-guis.md)) deluje takoj po namestitvi.

SSH za oddaljeno prijavo v ta računalnik je izklopljen, dokler ga ne vklopite z _Nastavitev > Varnost > SSH > Dovoli prijave_, kar zažene storitev, odpre vrata 22 z omejitvijo hitrosti proti napadom z grobo silo in odobri ključ. Tudi Docker je zaklenjen, tako da vsebniki ne morejo pomotoma izpostaviti samih sebe svetu. Za celotno zgodbo si oglejte [varnost](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) je mrežni VPN, ki preprosto in varno omogoča doseganje vseh vaših računalnikov in strežnikov prek interneta. Namestite ga z _Namesti > Storitev > Tailscale_.

To vam da ploščo Tailscale v zgornji vrstici, ki povezuje in prekinja povezavo z vašim tailnetom (Tailscaleovo ime za vaše zasebno omrežje naprav), preklaplja račune in izbira izhodno vozlišče. Na tem seznamu se prikažejo tako vaše lastne naprave kot regije Mullvad.

Plošča brska tudi po vaših napravah in tam živi Taildrop, Tailscaleovo pošiljanje datotek:

| Tipka | Na izbrani napravi |
| --- | --- |
| `s` | Pošlji ji datoteke |
| `c` | Kopiraj njen IP |
| `n` | Kopiraj njeno ime |
| `d` | Kopiraj njeno polno ime DNS |

Ekvivalent v terminalu je `omarchy tailscale send <machine> [file...]`. Datoteke, poslane vam, samodejno pristanejo v `~/Downloads`, obvestilo, ki napoveduje prihod, pa počaka, dokler ga ne kliknete, da ga odprete, ali ga ne zavržete, tako da je datoteka, ki pride, ko vas ni, še vedno tam, ko se vrnete.

Namestitev doda tudi spletno aplikacijo za skrbniško konzolo Tailscale.

### Doseganje drugega tailneta

Tailscale je hkrati na enem tailnetu, zato doseganje službenih naprav z vašega domačega tailneta pomeni preklapljanje sem in tja. Most vam to prihrani. Na plošči Tailscale izberite drugo povezavo in pritisnite `b` (ali njen gumb za most), v brskalniku se prijavite vanjo in njene naprave odgovarjajo prek ssh na `<machine>.<tailnet>.local`, medtem ko Tailscale ostane, kjer je:

```
ssh server.example.com.local
```

To zajema vse, kar gre prek ssh, kot so git, rsync, scp in oddaljeni terminali. Delujejo tudi oddaljeni repozitoriji Git, kot je `https://server.example.com/app.git`, na standardnih vratih. Njegova spletna mesta se v Chromium, Chrome in Brave odprejo pod svojimi imeni, kot je `https://server.example.com` ali ime `ts.net` naprave, ko se brskalnik po vzpostavitvi mostu znova zažene, kar vam Omarchy ponudi namesto vas. Medtem ko je most izklopljen, se ta mesta povezujejo neposredno, tako da se še vedno odprejo, ko je Tailscale sam na tem tailnetu. Most se v drugem tailnetu prikaže kot naprava zase, poimenovana po tej z `-bridge` na koncu, in se pri vsaki prijavi znova zažene, dokler še enkrat ne pritisnete `b`. To ga odjavi, kar ga na seznamu naprav drugega tailneta pusti kot brez povezave, dokler ga nekdo ne odstrani v skrbniški konzoli. Njegove naprave se prikažejo tudi pod Stroje na plošči, pod imenom, pod katerim jih doseže ssh, Taildrop pa z vašimi lastnimi napravami tam deluje v obe smeri: pošljite jim datoteke s plošče in kar pošljejo mostu, pristane v `~/Downloads` kot vse drugo. Ekvivalent v terminalu je `omarchy tailscale bridge add|remove|list`.

## Drugi VPN-ji

Tailscale in NordVPN imata namestitvena programa v _Namesti > Storitev_ (glejte [komercialne aplikacije in storitve](22-commercial-apps-services.md)). Za VPN, ki vam ga delodajalec ali ponudnik izroči kot konfiguracijsko datoteko, NetworkManager uporabite neposredno iz terminala. Omrežna plošča povezav VPN ne navaja, zato jih tam tudi vklopite in izklopite.

**WireGuard** ne potrebuje ničesar nameščenega. Z datoteko `.conf`, ki ste jo prejeli:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Povezava je poimenovana po datoteki. NetworkManager za uvoženi tunel omogoči samodejno povezovanje. Za povezavo, ki jo želite zagnati ročno, zaženite `nmcli connection modify work connection.autoconnect no`. Izvirno konfiguracijsko datoteko hranite zasebno, ker vsebuje vaš zasebni ključ.

**OpenVPN** najprej potrebuje vtičnik za NetworkManager, ki ni prednameščen:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` pozove k vnosu uporabniškega imena in gesla, če ju VPN želi. `nmtui` lahko pod _Aktiviraj povezavo_ vklopi ali izklopi tudi katero koli vrsto.

## Ko preneha delovati

Pred ponovnim zagonom poskusite znova zagnati samo težavni del: _Posodobi > Strojna oprema > Wi-Fi_ v meniju Omarchy. Glejte [odpravljanje težav](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Če želite preveriti, ali strojna oprema Wi-Fi in Bluetooth sploh deluje, zaženite `omarchy rollcall`. Glejte [ali vsa moja strojna oprema deluje?](50-troubleshooting.md#is-all-my-hardware-working).
