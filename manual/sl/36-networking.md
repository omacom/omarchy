# Omrežje

Za povezavo na Wi-Fi kliknite ikono omrežja v [zgornji vrstici](09-the-top-bar.md) ali pritisnite `Super + Ctrl + N`. Ta plošča poišče omrežja Wi-Fi, pokaže moč signala in se poveže. Pri ethernetu ne potrebujete ničesar: priključite kabel in deluje.

Če raje ostanete v terminalu, vam `nmtui` ponuja iste možnosti upravljanja, na voljo pa je tudi skupina ukazov `omarchy network`, ki je obravnavana [spodaj](#networking-from-the-terminal). Za vsem tem stoji NetworkManager, standardna storitev za omrežje v Linuxu.

## Prijava v hotelski in letališki Wi-Fi

Hoteli, letališča in kavarne vam pogosto dovolijo, da se pridružite njihovemu omrežju Wi-Fi, vendar blokirajo internet, dokler se ne prijavite ali na spletni strani ne sprejmete njihovih pogojev. Omarchy opazi, kadar omrežje naredi to.

1. Kot običajno se povežite z omrežjem na plošči za omrežje (`Super + Ctrl + N`).
2. Omrežje je označeno z _Potrebna je prijava_, plošča pa pokaže gumb _Prijava v omrežje_. Kliknite ga.
3. Prijavna stran omrežja se odpre v majhnem plavajočem oknu. Prijavite se ali sprejmite pogoje.
4. Okno se samo zapre, ko ste povezani.

Če uporabljate izhodno vozlišče [Tailscale](#tailscale), ga Omarchy med prijavo začasno zaustavi, saj prijavne strani ni mogoče doseči skozi tunel, in isto izhodno vozlišče znova vklopi, ko ste povezani. Obvestilo vam pove, kadar naredi oboje.

Če plošča namesto tega pravi _Omejen dostop do interneta_, omrežje nima prijavne strani, ki bi jo lahko ponudilo. Povezava je vzpostavljena, vendar se internet za njo ne odziva.

## Skupna raba vašega omrežja Wi-Fi

Namesto da na glas berete dolgo geslo, medtem ko ste povezani na Wi-Fi, v meniju Omarchy (`Super + Space`) zaženite _Nastavitev > Omrežje > Koda QR_. To na zaslon postavi kodo QR, ki jo lahko za pridružitev optično prebere kamera katerega koli telefona. To je ena tistih stvari, ki jo boste uporabljali pogosteje, kot bi pričakovali, ko enkrat veste, da je tam.

Če dejansko potrebujete samo geslo, ga izpiše `omarchy network password <interface>`.

## Službeni in univerzitetni Wi-Fi

Za eduroam ali službeni Wi-Fi sledite navodilom svoje ustanove za nastavitev v Linuxu. Uporabite profil povezave, ki ga zagotovi, ali v NetworkManagerju konfigurirajte način preverjanja pristnosti, zaupanja vredno potrdilo in ime strežnika, ki jih določi.

Plošča za omrežje Omarchy in njen ukaz za Wi-Fi lahko iz uporabniškega imena in gesla ustvarita profil PEAP/MSCHAPv2. Oba pustita nastavitve potrdila strežnika prazne, zato vaš računalnik ne more preveriti, ali omrežje pripada vaši ustanovi.

## Skrita omrežja

Omrežja, ki ne oddaja svojega imena, ne bo na seznamu, zato se mu iz terminala pridružite po imenu:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Če ste pozvani, vnesite geslo za Wi-Fi. NetworkManager shrani povezavo za naslednjič.

## Statični IP na ethernetu

Ethernet svoj naslov pridobi samodejno. Če potrebujete fiksnega, recimo za strežnik ali za omrežje brez DHCP, ga nastavite iz terminala:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` obnovi samodejno naslavljanje, `omarchy network ethernet status` pa pokaže hitrost povezave in trenutni naslov. Če DNS nastavite z `--dns`, žični profil ohrani to nastavitev. Za obnovitev samodejnega DNS v celotnem sistemu izberite _Nastavitev > Omrežje > DNS > DHCP_.

## Omrežje iz terminala

Vse, kar počne plošča za omrežje, ima ukaz, ki ga uporablja tudi vaš agent:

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

Omarchy uporablja tisti DNS, ki mu ga vaše omrežje dodeli prek DHCP. To lahko preglasite za celoten računalnik pod _Nastavitev > Omrežje > DNS_, kjer sta Cloudflare in Google oddaljena en klik. Izberite _Po meri_, da vpišete svoje strežnike.

Iz terminala `omarchy dns` izpiše trenutnega ponudnika, `omarchy dns Cloudflare` pa enega nastavi.

## Pritrditev pasu Wi-Fi

Če vaš usmerjevalnik pod istim imenom omrežja združuje 2.4GHz, 5GHz in 6GHz, se bo vaš prenosnik včasih oklepal počasnega. `omarchy network band` pokaže, na katerem pasu ste, `omarchy network band 5` pa ga pritrdi. Uporabite `auto`, da znova izbira sam.

To pritrdi pas in ne določene dostopne točke, zato še naprej normalno gostujete med dostopnimi točkami.

## Kako hitro je?

_Sprožilec > Preizkus hitrosti > Preizkus hitrosti omrežja_ izmeri vašo dejansko hitrost pošiljanja in prejemanja s parom številčnic. Iz terminala je to `omarchy network speedtest down` ali `up`. Meri proti lastni storitvi Omarchy in šteje samo svoje preskusne prenose, zato ga lahko drugi prenosi, ki tečejo hkrati, upočasnijo, a se mu ne prištejejo. (V tem meniju je zraven še preizkus hitrosti diska, če merite drugo ozko grlo.)

## Preimenovanje računalnika

Ime vašega računalnika je tisto, kar drugi računalniki vidijo v omrežju in v Tailscale. Izbrali ste ga med nastavitvijo in ga spremenite z _Nastavitev > Omrežje > Ime gostitelja_ v meniju Omarchy ali z `omarchy setup hostname workshop` v terminalu.

Ime lahko uporablja črke, številke in vezaje, do 63 znakov, in se ne sme začeti ali končati z vezajem.

## Požarni zid

Požarni zid je privzeto vklopljen in blokira ves dohodni promet, z eno izjemo: vrati 53317, tako da skupna raba datotek LocalSend (glejte [Grafični vmesniki](20-guis.md)) deluje brez dodatnih nastavitev.

SSH za oddaljeno prijavo v ta računalnik je izklopljen, dokler ga ne vklopite z _Nastavitev > Varnost > SSHD_, kar zažene storitev, odpre vrata 22 z omejitvijo hitrosti proti napadom z grobo silo in odobri ključ. Tudi Docker je zaklenjen, tako da se vsebniki ne morejo po nesreči izpostaviti svetu. Celotno zgodbo si oglejte v [varnost](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) je mrežni VPN, ki preprosto in varno omogoča doseganje vseh vaših računalnikov in strežnikov prek interneta. Namestite ga z _Namestitev > Storitev > Tailscale_.

To vam da ploščo Tailscale v zgornji vrstici, ki povezuje in prekinja vaš tailnet (ime Tailscale za vaše zasebno omrežje naprav), preklaplja med računi in izbere izhodno vozlišče. Na tem seznamu se prikažejo tako vaše naprave kot regije Mullvad.

Plošča tudi brska po vaših napravah in tam živi Taildrop, pošiljanje datotek v Tailscale:

| Tipka | Na izbrani napravi |
| --- | --- |
| `s` | Pošlji ji datoteke |
| `c` | Kopiraj njen IP |
| `n` | Kopiraj njeno ime |
| `d` | Kopiraj njeno polno ime DNS |

Enakovredni ukaz v terminalu je `omarchy tailscale send <machine> [file...]`. Datoteke, poslane vam, samodejno pristanejo v `~/Downloads`, obvestilo o prihodu pa počaka, dokler ga ne kliknete ali opustite, tako da je datoteka, ki prispe, medtem ko vas ni, še vedno tam, ko se vrnete.

Namestitev doda tudi spletno aplikacijo za skrbniško konzolo Tailscale.

## Druga omrežja VPN

Tailscale in NordVPN imata namestitvena programa pod _Namestitev > Storitev_ (glejte [komercialne aplikacije in storitve](22-commercial-apps-services.md)). Za VPN, ki vam ga delodajalec ali ponudnik da kot konfiguracijsko datoteko, NetworkManager uporabljate neposredno iz terminala. Plošča za omrežje ne prikaže povezav VPN, zato jih tam tudi vklapljate in izklapljate.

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

`--ask` vas pozove k vnosu uporabniškega imena in gesla, če ju VPN zahteva. Obe vrsti lahko vklopite in izklopite tudi v `nmtui` pod _Aktivirajte povezavo_.

## Ko preneha delovati

Pred ponovnim zagonom poskusite znova zagnati samo povzročitelja težav: _Posodobitev > Strojna oprema > Wi-Fi_ v meniju Omarchy. Glejte [odpravljanje težav](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Če želite preveriti, ali strojna oprema za Wi-Fi in Bluetooth sploh deluje, zaženite `omarchy rollcall`. Glejte [ali vsa moja strojna oprema deluje?](50-troubleshooting.md#is-all-my-hardware-working).
