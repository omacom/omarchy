# Omrežje

Za povezavo z Wi-Fi kliknite ikono omrežja v [zgornji vrstici](09-the-top-bar.md) ali pritisnite `Super + Ctrl + N`. Ta plošča poišče omrežja Wi-Fi, pokaže moč signala in se poveže. Pri Ethernetu ne potrebujete ničesar: priključite ga in deluje.

Če imate raje terminal, vam `nmtui` ponuja enake možnosti, na voljo pa je tudi skupina ukazov `omarchy network`, opisana [spodaj](#networking-from-the-terminal). Za vsem tem stoji NetworkManager, standardna storitev za omrežje v Linuxu.

## Prijava v hotelski in letališki Wi-Fi

Hoteli, letališča in kavarne vam pogosto dovolijo, da se pridružite njihovemu Wi-Fi, vendar blokirajo internet, dokler se ne prijavite ali ne sprejmete njihovih pogojev na spletni strani. Omarchy opazi, ko omrežje to počne.

1. Povežite se z omrežjem kot običajno z omrežne plošče (`Super + Ctrl + N`).
2. Omrežje je označeno kot _Zahtevana je prijava_, plošča pa pokaže gumb _Prijava v omrežje_. Kliknite ga.
3. Stran za prijavo v omrežje se odpre v majhnem plavajočem oknu. Prijavite se ali sprejmite pogoje.
4. Okno se samo zapre, ko ste na spletu.

Če uporabljate izhodno vozlišče [Tailscale](#tailscale), ga Omarchy med vašo prijavo začasno ustavi, saj strani za prijavo ni mogoče doseči skozi tunel, in isto izhodno vozlišče znova vklopi, ko ste na spletu. Obvestilo vam pove, ko naredi oboje.

Če plošča namesto tega pravi _Omejen dostop do interneta_, omrežje nima strani za prijavo, ki bi jo lahko ponudilo. Povezano je, vendar internet za njim ne odgovarja.

## Deljenje vašega Wi-Fi

Namesto da na glas berete dolgo geslo, medtem ko ste na Wi-Fi, v meniju Omarchy (`Super + Space`) zaženite _Nastavitve > Omrežje > QR Code_. Tako se na zaslonu prikaže koda QR, ki jo lahko optično prebere vsaka kamera telefona in se tako pridruži omrežju. To je ena tistih stvari, ki jo boste uporabljali pogosteje, kot bi pričakovali, ko enkrat veste, da je tam.

Če dejansko potrebujete samo geslo, ga `omarchy network password <interface>` izpiše.

## Službeni in univerzitetni Wi-Fi

Za eduroam ali službeni Wi-Fi sledite navodilom vaše ustanove za nastavitev v Linuxu. Uporabite profil povezave, ki ga zagotovi, ali v NetworkManagerju konfigurirajte način avtentikacije, zaupanja vredno potrdilo in ime strežnika, ki jih določi.

Omrežna plošča Omarchy in njen ukaz za Wi-Fi lahko ustvarita profil PEAP/MSCHAPv2 iz uporabniškega imena in gesla. Oba pustita nastavitve potrdila strežnika prazne, zato vaš računalnik ne more preveriti, ali omrežje pripada vaši ustanovi.

## Skrita omrežja

Omrežje, ki ne oddaja svojega imena, ne bo na seznamu, zato se mu iz terminala pridružite po imenu:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Če boste pozvani, vnesite geslo za Wi-Fi. NetworkManager shrani povezavo za naslednjič.

## Statični IP na Ethernetu

Ethernet naslov prejme samodejno. Če potrebujete fiksnega, na primer za strežnik ali omrežje brez DHCP, ga nastavite iz terminala:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` obnovi samodejno naslavljanje, `omarchy network ethernet status` pa pokaže hitrost povezave in trenutni naslov. Če DNS nastavite z `--dns`, žični profil to nastavitev obdrži. Za obnovitev samodejnega DNS po celotnem sistemu izberite _Nastavitve > Omrežje > DNS > DHCP_.

## Omrežje iz terminala

Vse, kar počne omrežna plošča, ima ukaz, ki ga uporablja tudi vaš agent:

| Ukaz | Kaj naredi |
| --- | --- |
| `omarchy network wifi status` | Radio, povezava, signal, pas in IP |
| `omarchy network wifi list --rescan` | Bližnja omrežja (`--known` za shranjena) |
| `omarchy network wifi connect <ssid>` | Pridružitev omrežju |
| `omarchy network wifi disconnect` | Zapusti trenutno omrežje |
| `omarchy network wifi forget <ssid>` | Izbriši shranjeno omrežje |
| `omarchy network wifi on`, `off`, `toggle` | Radio Wi-Fi |
| `omarchy network ethernet status` | Žični vmesniki, hitrost povezave in IP |
| `omarchy network ethernet static`, `dhcp` | Fiksni ali samodejni naslov |

Večini od njih dodajte `--json` za izhod, ki ga lahko prebere skripta.

## DNS

Omarchy uporablja kateri koli DNS, ki ga vaše omrežje ponudi prek DHCP. To lahko preglasite za celoten računalnik pod _Nastavitve > Omrežje > DNS_, kjer sta Cloudflare in Google oddaljena en klik. Izberite _Po meri_, da vnesete svoje strežnike.

Iz terminala `omarchy dns` izpiše trenutnega ponudnika, `omarchy dns Cloudflare` pa enega nastavi.

## Pripenjanje pasu Wi-Fi

Če vaš usmerjevalnik postavi 2.4GHz, 5GHz in 6GHz na isto ime omrežja, se bo vaš prenosnik včasih oklenil počasnega pasu. `omarchy network band` pokaže, na katerem pasu ste, `omarchy network band 5` pa ga pripne. Uporabite `auto`, da lahko znova izbira sam.

To pripne pas in ne določene dostopne točke, zato se še naprej normalno selite med AP-ji.

## Kako hiter je?

_Prožilec > Test hitrosti > Test hitrosti omrežja_ izmeri vašo dejansko hitrost nalaganja in prenosa z dvema številčnicama. Iz terminala je to `omarchy network speedtest down` ali `up`. Meritev opravi proti lastni storitvi Omarchy in šteje samo svoje testne prenose, zato lahko drugi prenosi, ki tečejo hkrati, rezultat upočasnijo, vendar mu niso dodani. (V tem meniju je tik zraven test hitrosti diska, če merite drugo ozko grlo.)

## Preimenovanje računalnika

Ime vašega računalnika je tisto, kar druge naprave vidijo v omrežju in v Tailscale. Izbrali ste ga med nastavitvijo, spremenite pa ga z _Nastavitve > Omrežje > Ime gostitelja_ v meniju Omarchy ali z `omarchy setup hostname workshop` v terminalu.

Ime lahko uporablja črke, številke in vezaje, do 63 znakov, in se ne sme začeti ali končati z vezajem.

## Požarni zid

Požarni zid je privzeto vklopljen in blokira ves dohodni promet, z eno izjemo: vrata 53317, tako da deljenje datotek z LocalSend (glejte [grafične vmesnike](20-guis.md)) deluje takoj po namestitvi.

SSH, za oddaljeno prijavo v ta računalnik, je izklopljen, dokler ga ne vklopite z _Nastavitve > Varnost > SSH > Dovoli prijave SSH_, kar zažene storitev, odpre vrata 22 z omejitvijo hitrosti proti napadom z grobo silo in avtorizira ključ. Tudi Docker je zaklenjen, zato se vsebniki ne morejo po nesreči izpostaviti svetu. Glejte [varnost](49-security.md#the-firewall) za celotno zgodbo.

## Tailscale

[Tailscale](https://tailscale.com/) je mrežni VPN, ki omogoča preprosto in varno doseganje vseh vaših računalnikov in strežnikov prek interneta. Namestite ga z _Namesti > Storitev > Tailscale_.

Tako dobite ploščo Tailscale v zgornji vrstici, ki povezuje in prekinja vaš tailnet (Tailscaleovo ime za vaše zasebno omrežje naprav), preklaplja med računi in izbira izhodno vozlišče. Na tem seznamu se prikažejo tako vaše naprave kot regije Mullvad.

Plošča tudi brska po vaših napravah in tam živi Taildrop, Tailscaleovo pošiljanje datotek:

| Ključ | Na izbrani napravi |
| --- | --- |
| `s` | Pošlji ji datoteke |
| `c` | Kopiraj njen IP |
| `n` | Kopiraj njeno ime |
| `d` | Kopiraj njeno celotno ime DNS |

Enakovredno v terminalu je `omarchy tailscale send <machine> [file...]`. Datoteke, poslane vam, samodejno pristanejo v `~/Downloads`, obvestilo o prihodu pa čaka, dokler ga ne kliknete, da ga odprete, ali ga ne zavržete, zato je datoteka, ki pride, ko vas ni, še vedno tam, ko se vrnete.

Namestitev doda tudi spletno aplikacijo za skrbniško konzolo Tailscale.

### Doseganje drugega tailneta

Tailscale je hkrati v enem tailnetu, zato doseganje službenih naprav iz vašega domačega tailneta pomeni preklapljanje sem in tja. Most vam to prihrani. Na plošči Tailscale izberite drugo povezavo in pritisnite `b` (ali njen gumb za most), prijavite se vanjo v brskalniku in njene naprave odgovarjajo prek ssh na `<machine>.<tailnet>.local`, medtem ko Tailscale ostane, kjer je:

```
ssh server.example.com.local
```

To zajema vse, kar gre prek ssh, kot so git, rsync, scp in oddaljeni terminali. Njegova spletna mesta se v Chromium, Chrome in Brave odprejo pod lastnimi imeni, kot je `https://server.example.com` ali ime `ts.net` naprave, ko se brskalnik po vzpostavitvi mostu znova zažene, kar Omarchy ponudi, da naredi namesto vas. Medtem ko most ne deluje, se ta mesta povežejo neposredno, zato se vseeno odprejo, ko je Tailscale sam v tem tailnetu. Most se v drugem tailnetu prikaže kot samostojna naprava, poimenovana po tej z dodatkom `-bridge` na koncu, in se ob vsaki prijavi znova zažene, dokler znova ne pritisnete `b`. To ga odjavi, kar ga v seznamu naprav drugega tailneta pusti kot brez povezave, dokler ga nekdo ne odstrani v skrbniški konzoli. Njegove naprave se prikažejo tudi pod Machines na plošči, pod imenom, pod katerim jih doseže ssh, Taildrop pa z vašimi napravami tam deluje v obe smeri: pošljite jim datoteke s plošče in kar pošljejo mostu, pristane v `~/Downloads` kot vse drugo. Enakovredno v terminalu je `omarchy tailscale bridge add|remove|list`.

## Drugi VPN-ji

Tailscale in NordVPN imata namestitvena programa pod _Namesti > Storitev_ (glejte [komercialne aplikacije in storitve](22-commercial-apps-services.md)). Za VPN, ki vam ga delodajalec ali ponudnik da kot konfiguracijsko datoteko, NetworkManager uporabite neposredno iz terminala. Omrežna plošča povezav VPN ne navaja, zato jih tam tudi vklapljate in izklapljate.

**WireGuard** ne potrebuje ničesar nameščenega. Z datoteko `.conf`, ki ste jo prejeli:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Povezava je poimenovana po datoteki. NetworkManager za uvoženi tunel omogoči samodejno povezavo. Za povezavo, ki jo želite zagnati ročno, zaženite `nmcli connection modify work connection.autoconnect no`. Izvirno konfiguracijsko datoteko hranite zasebno, ker vsebuje vaš zasebni ključ.

**OpenVPN** najprej potrebuje vtičnik za NetworkManager, ki ni prednameščen:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` vpraša za uporabniško ime in geslo, če ju VPN zahteva. `nmtui` lahko vklopi in izklopi obe vrsti tudi pod _Aktiviraj povezavo_.

## Ko preneha delovati

Pred ponovnim zagonom poskusite znova zagnati samo težavni del: _Posodobitev > Strojna oprema > Wi-Fi_ v meniju Omarchy. Glejte [odpravljanje težav](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Če želite preveriti, ali strojna oprema za Wi-Fi in Bluetooth sploh deluje, zaženite `omarchy rollcall`. Glejte [ali vsa moja strojna oprema deluje?](50-troubleshooting.md#is-all-my-hardware-working).
