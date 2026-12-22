# Omrežje

Za povezavo z Wi-Fi kliknite ikono omrežja v [zgornji vrstici](09-the-top-bar.md) ali pritisnite `Super + Ctrl + N`. Ta plošča poišče omrežja Wi-Fi, pokaže moč signala in se poveže. Ethernet ne potrebuje ničesar: priključite ga in deluje.

Če raje ostanete v terminalu, vam `nmtui` ponuja enake kontrolnike, na voljo pa je tudi skupina ukazov `omarchy network`, ki je opisana [spodaj](#networking-from-the-terminal). Za vsem tem stoji NetworkManager, standardna storitev za omrežje v sistemu Linux.

## Prijava v hotelski in letališki Wi-Fi

Hoteli, letališča in kavarne vam pogosto dovolijo, da se pridružite njihovemu omrežju Wi-Fi, vendar blokirajo internet, dokler se ne prijavite ali na spletni strani ne sprejmete njihovih pogojev. Omarchy opazi, ko omrežje to počne.

1. Kot običajno se povežite z omrežjem na plošči omrežja (`Super + Ctrl + N`).
2. Omrežje je označeno z _Zahtevana je prijava_, plošča pa pokaže gumb _Prijava v omrežje_. Kliknite ga.
3. Stran za prijavo v omrežje se odpre v majhnem plavajočem oknu. Prijavite se ali sprejmite pogoje.
4. Okno se samo zapre, ko ste na spletu.

Če uporabljate izhodno vozlišče [Tailscale](#tailscale), ga Omarchy med prijavo začasno ustavi, saj strani za prijavo ni mogoče doseči skozi tunel, in isto izhodno vozlišče znova vklopi, ko ste na spletu. Obvestilo vam pove, ko naredi oboje.

Če plošča namesto tega pravi _Omejen dostop do interneta_, omrežje nima strani za prijavo, ki bi jo lahko ponudilo. Povezano je, vendar se internet za njim ne odziva.

## Deljenje vaše povezave Wi-Fi

Namesto da dolgo geslo berete na glas, med povezavo z Wi-Fi zaženite _Nastavitev > Omrežje > Koda QR_ v meniju Omarchy (`Super + Space`). S tem se na zaslonu prikaže koda QR, ki jo lahko za pridružitev optično prebere katera koli kamera telefona. To je ena tistih stvari, ki jih boste uporabljali pogosteje, kot bi pričakovali, ko boste vedeli, da je tam.

Če dejansko potrebujete samo geslo, ga `omarchy network password <interface>` izpiše.

## Službeni in univerzitetni Wi-Fi

Pri omrežju eduroam ali službenem Wi-Fi sledite navodilom vaše ustanove za nastavitev za Linux. Uporabite profil povezave, ki ga zagotovi, ali v programu NetworkManager konfigurirajte način preverjanja pristnosti, zaupanja vredno potrdilo in ime strežnika, ki jih določi.

Plošča omrežja Omarchy in njen ukaz za Wi-Fi lahko iz uporabniškega imena in gesla ustvarita profil PEAP/MSCHAPv2. Oba pustita nastavitve potrdila strežnika prazne, zato vaš računalnik ne more preveriti, ali omrežje pripada vaši ustanovi.

## Skrita omrežja

Omrežja, ki ne oddaja svojega imena, ne bo na seznamu, zato se mu iz terminala pridružite po imenu:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Če ste pozvani, vnesite geslo za Wi-Fi. NetworkManager shrani povezavo za naslednjič.

## Statični IP na Ethernetu

Ethernet svoj naslov dobi samodejno. Če potrebujete fiksnega, recimo za strežnik ali omrežje brez DHCP, ga nastavite iz terminala:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` obnovi samodejno naslavljanje, `omarchy network ethernet status` pa pokaže hitrost povezave in trenutni naslov. Če DNS nastavite z `--dns`, žični profil to nastavitev obdrži. Za obnovitev samodejnega DNS v celotnem sistemu izberite _Nastavitev > Omrežje > DNS > DHCP_.

## Omrežje iz terminala

Vse, kar počne plošča omrežja, ima ukaz, ki ga uporablja tudi vaš agent.

| Ukaz | Kaj naredi |
| --- | --- |
| `omarchy network wifi status` | Radio, povezava, signal, pas in IP |
| `omarchy network wifi list --rescan` | Bližnja omrežja (`--known` za shranjena) |
| `omarchy network wifi connect <ssid>` | Pridružitev omrežju |
| `omarchy network wifi disconnect` | Zapustitev trenutnega omrežja |
| `omarchy network wifi forget <ssid>` | Izbris shranjenega omrežja |
| `omarchy network wifi on`, `off`, `toggle` | Radio Wi-Fi |
| `omarchy network ethernet status` | Žični vmesniki, hitrost povezave in IP |
| `omarchy network ethernet static`, `dhcp` | Fiksni ali samodejni naslov |

Večini dodajte `--json` za izhod, ki ga lahko prebere skript.

## DNS

Omarchy uporablja kateri koli DNS, ki ga vaše omrežje izroči prek DHCP. To lahko preglasite za celoten računalnik pod _Nastavitev > Omrežje > DNS_, kjer sta Cloudflare in Google en klik stran. Izberite _Po meri_, da vpišete svoje strežnike.

Iz terminala `omarchy dns` izpiše trenutnega ponudnika, `omarchy dns Cloudflare` pa ga nastavi.

## Pripetje pasu Wi-Fi

Če vaš usmerjevalnik da 2.4GHz, 5GHz in 6GHz pod isto ime omrežja, se bo vaš prenosnik včasih oklepal počasnega. `omarchy network band` pokaže, na katerem pasu ste, `omarchy network band 5` pa ga pripne. Uporabite `auto`, da znova prepustite izbiro njemu.

S tem pripnete pas namesto določene dostopne točke, zato še naprej normalno prehajate med AP-ji.

## Kako hitro je?

_Sprožilec > Preizkus hitrosti > Preizkus hitrosti omrežja_ z dvema številčnicama izmeri vašo dejansko hitrost navzgor in navzdol. Iz terminala je to `omarchy network speedtest down` ali `up`. Meri glede na lastno storitev Omarchy in šteje samo svoje preskusne prenose, zato lahko drugi prenosi, ki tečejo hkrati, rezultat upočasnijo, vendar mu niso dodani. (Zraven v tem meniju je preizkus hitrosti diska, če merite zmogljivost drugega ozkega grla.)

## Preimenovanje računalnika

Ime vašega računalnika je tisto, kar drugi računalniki vidijo v omrežju in v Tailscale. Izbrali ste ga med nastavitvijo in ga spremenite z _Nastavitev > Omrežje > Ime gostitelja_ v meniju Omarchy ali z `omarchy setup hostname workshop` v terminalu.

Ime lahko uporablja črke, številke in vezaje, do 63 znakov, in se ne sme začeti ali končati z vezajem.

## Požarni zid

Požarni zid je privzeto vklopljen in blokira ves dohodni promet, z eno izjemo: vrata 53317, zato deljenje datotek z LocalSend (glejte [grafične vmesnike](20-guis.md)) deluje takoj, brez dodatne nastavitve.

SSH, za oddaljeno prijavo v ta računalnik, je izklopljen, dokler ga ne vklopite z _Nastavitev > Varnost > SSH > Dovoli prijave SSH_, kar zažene storitev, odpre vrata 22 z omejitvijo hitrosti proti napadom s surovo silo in odobri ključ. Tudi Docker je zaklenjen, zato se vsebniki ne morejo pomotoma izpostaviti svetu. Za celotno zgodbo glejte [varnost](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) je mrežasti VPN, ki poenostavi in varno omogoči doseganje vseh vaših računalnikov in strežnikov prek interneta. Namestite ga z _Namesti > Storitev > Tailscale_.

S tem dobite ploščo Tailscale v zgornji vrstici, ki poveže in prekine povezavo z vašim tailnetom (izraz, s katerim Tailscale poimenuje vaše zasebno omrežje računalnikov), preklaplja med računi in izbere izhodno vozlišče. Na tem seznamu se prikažejo tako vaši računalniki kot regije Mullvad.

Plošča tudi brska po vaših računalnikih in tam živi Taildrop, pošiljanje datotek, ki ga omogoča Tailscale:

| Tipka | Na izbranem računalniku |
| --- | --- |
| `s` | Pošlji mu datoteke |
| `c` | Kopiraj njegov IP |
| `n` | Kopiraj njegovo ime |
| `d` | Kopiraj njegovo polno ime DNS |

Enakovredno v terminalu je `omarchy tailscale send <machine> [file...]`. Datoteke, poslane vam, samodejno pristanejo v `~/Downloads`, obvestilo, ki naznanja prihod, pa počaka, dokler ga ne kliknete, da ga odprete ali zavržete, zato je datoteka, ki prispe, medtem ko vas ni, še vedno tam, ko se vrnete.

Namestitev doda tudi spletno aplikacijo za skrbniško konzolo Tailscale.

### Doseganje drugega tailneta

Tailscale je hkrati na enem tailnetu, zato doseganje službenih računalnikov iz domačega tailneta pomeni preklapljanje sem in tja. Most vam to prihrani. Na plošči Tailscale izberite drugo povezavo in pritisnite `b` (ali njen gumb za most), prijavite se vanjo v brskalniku in njeni računalniki se odzivajo prek ssh na `<machine>.<tailnet>.local`, medtem ko Tailscale ostane, kjer je:

```
ssh server.example.com.local
```

To zajema vse, kar gre skozi ssh, kot so git, rsync, scp in oddaljeni terminali. Oddaljeni repozitoriji Git, kot je `https://server.example.com/app.git`, prav tako delujejo na standardnih vratih. Njegova spletna mesta se odprejo v brskalnikih Chromium, Chrome in Brave pod njihovimi lastnimi imeni, kot je `https://server.example.com` ali ime `ts.net` računalnika, ko se brskalnik po vzpostavitvi mostu znova zažene, kar vam Omarchy ponudi, da naredi namesto vas. Medtem ko most ne deluje, se ta mesta povežejo neposredno, zato se še vedno odprejo, ko je Tailscale sam na tem tailnetu. Most se v drugem tailnetu prikaže kot lasten računalnik, poimenovan po tem z `-bridge` na koncu, in se znova zažene ob vsaki prijavi, dokler znova ne pritisnete `b`. S tem ga odjavite, kar ga na seznamu računalnikov drugega tailneta pusti kot brez povezave, dokler ga nekdo ne odstrani v skrbniški konzoli. Njegovi računalniki se prikažejo tudi pod Računalniki na plošči, pod imenom, pod katerim jih ssh doseže, Taildrop pa tam deluje z vašimi napravami v obe smeri: pošljite jim datoteke s plošče in kar pošljejo mostu, pristane v `~/Downloads` kot vse drugo. Enakovredno v terminalu je `omarchy tailscale bridge add|remove|list`.

## Drugi VPN-ji

Tailscale in NordVPN imata namestitvena programa pod _Namesti > Storitev_ (glejte [komercialne aplikacije in storitve](22-commercial-apps-services.md)). Za VPN, ki vam ga delodajalec ali ponudnik izroči kot konfiguracijsko datoteko, NetworkManager uporabljate neposredno iz terminala. Plošča omrežja ne navaja povezav VPN, zato jih tudi tam vklapljate in izklapljate.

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

`--ask` pozove k vnosu uporabniškega imena in gesla, če ju VPN zahteva. `nmtui` lahko prav tako vklopi in izklopi obe vrsti pod _Aktiviraj povezavo_.

## Ko preneha delovati

Pred ponovnim zagonom poskusite znova zagnati samo težavni del: _Posodobitev > Strojna oprema > Wi-Fi_ v meniju Omarchy. Glejte [odpravljanje težav](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Če želite preveriti, ali strojna oprema Wi-Fi in Bluetooth sploh deluje, zaženite `omarchy rollcall`. Glejte [ali vsa moja strojna oprema deluje?](50-troubleshooting.md#is-all-my-hardware-working).
