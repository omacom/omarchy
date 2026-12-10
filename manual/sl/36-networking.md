# Omrežje

Če se želite povezati v Wi-Fi, kliknite ikono omrežja v [zgornji vrstici](09-the-top-bar.md) ali pritisnite `Super + Ctrl + N`. Ta plošča išče omrežja Wi-Fi, prikazuje moč signala in se povezuje. Pri Ethernetu ne potrebujete ničesar: priključite ga in deluje.

Če raje ostanete v terminalu, vam `nmtui` nudi enake kontrolnike, na voljo pa je tudi skupina ukazov `omarchy network`, ki je opisana [spodaj](#networking-from-the-terminal). Za vsem tem stoji NetworkManager, standardna storitev za omrežje v Linuxu.

## Prijava v hotelsko in letališko omrežje Wi-Fi

Hoteli, letališča in kavarne vam pogosto dovolijo, da se pridružite njihovemu omrežju Wi-Fi, vendar blokirajo internet, dokler se ne prijavite ali ne sprejmete njihovih pogojev na spletni strani. Omarchy opazi, ko omrežje to počne.

1. Kot običajno se povežite v omrežje s plošče omrežja (`Super + Ctrl + N`).
2. Omrežje je označeno kot _Zahtevana prijava_, plošča pa prikazuje gumb _Prijava v omrežje_. Kliknite ga.
3. Prijavna stran omrežja se odpre v majhnem plavajočem oknu. Prijavite se ali sprejmite pogoje.
4. Okno se samo zapre, ko ste na spletu.

Če uporabljate izhodno vozlišče [Tailscale](#tailscale), ga Omarchy med prijavo začasno ustavi, saj prijavne strani ni mogoče doseči skozi tunel, in isto izhodno vozlišče znova vklopi, ko ste na spletu. Obvestilo vam pove, ko naredi oboje.

Če plošča namesto tega pravi _Omejen dostop do interneta_, omrežje nima prijavne strani, ki bi jo lahko ponudilo. Povezano je, vendar internet za njim ne odgovarja.

## Deljenje vašega omrežja Wi-Fi

Namesto da na glas berete dolgo geslo, medtem ko ste v omrežju Wi-Fi, v meniju Omarchy (`Super + Space`) zaženite _Nastavitev > Omrežje > Koda QR_. To na zaslon postavi kodo QR, ki jo lahko optično prebere vsaka kamera telefona, da se pridruži. To je ena od tistih stvari, ki jo boste uporabljali pogosteje, kot bi pričakovali, ko enkrat veste, da je tam.

Če dejansko potrebujete samo geslo, ga `omarchy network password <interface>` izpiše.

## Službeno in univerzitetno omrežje Wi-Fi

Za eduroam ali službeni Wi-Fi sledite navodilom vaše ustanove za nastavitev v Linuxu. Uporabite profil povezave, ki ga zagotovi, ali v NetworkManagerju konfigurirajte način preverjanja pristnosti, zaupanja vredno potrdilo in ime strežnika, ki jih določi.

Plošča omrežja Omarchy in njen ukaz za Wi-Fi lahko iz uporabniškega imena in geselske fraze ustvarita profil PEAP/MSCHAPv2. Oba pustita nastavitve potrdila strežnika prazne, zato vaš računalnik ne more preveriti, ali omrežje pripada vaši ustanovi.

## Skrita omrežja

Omrežje, ki ne oddaja svojega imena, ne bo na seznamu, zato se mu pridružite po imenu iz terminala:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Če ste pozvani, vnesite geslo za Wi-Fi. NetworkManager shrani povezavo za naslednjič.

## Statični IP v Ethernetu

Ethernet svoj naslov dobi samodejno. Če potrebujete fiksnega, recimo za strežnik ali za omrežje brez DHCP, ga nastavite iz terminala:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` obnovi samodejno naslavljanje, `omarchy network ethernet status` pa prikazuje hitrost povezave in trenutni naslov. Če DNS nastavite z `--dns`, žični profil ohrani to nastavitev. Če želite v celotnem sistemu obnoviti samodejni DNS, izberite _Nastavitev > Omrežje > DNS > DHCP_.

## Omrežje iz terminala

Vse, kar počne plošča omrežja, ima ukaz, ki ga uporablja tudi vaš agent:

| Ukaz | Kaj naredi |
| --- | --- |
| `omarchy network wifi status` | Radijska enota, povezava, signal, pas in IP |
| `omarchy network wifi list --rescan` | Bližnja omrežja (`--known` za shranjena) |
| `omarchy network wifi connect <ssid>` | Pridružitev omrežju |
| `omarchy network wifi disconnect` | Zapusti trenutno omrežje |
| `omarchy network wifi forget <ssid>` | Izbriši shranjeno omrežje |
| `omarchy network wifi on`, `off`, `toggle` | Radijska enota Wi-Fi |
| `omarchy network ethernet status` | Žični vmesniki, hitrost povezave in IP |
| `omarchy network ethernet static`, `dhcp` | Fiksni ali samodejni naslov |

Večini dodajte `--json` za izhod, ki ga lahko prebere skript.

## DNS

Omarchy uporablja tisti DNS, ki mu ga vaše omrežje izroči prek DHCP. To lahko preglasite za celoten računalnik pod _Nastavitev > Omrežje > DNS_, kjer sta Cloudflare in Google oddaljena en klik. Izberite _Po meri_, da vnesete svoje strežnike.

Iz terminala `omarchy dns` izpiše trenutnega ponudnika, `omarchy dns Cloudflare` pa enega nastavi.

## Pritrditev pasu Wi-Fi

Če vaš usmerjevalnik pod isto ime omrežja postavi 2.4GHz, 5GHz in 6GHz, se bo vaš prenosnik včasih oklenil počasnega. `omarchy network band` prikazuje, na katerem pasu ste, `omarchy network band 5` pa ga pritrdi. Uporabite `auto`, da mu znova dovolite izbiro.

To pritrdi pas in ne določene dostopne točke, zato med AP-ji še naprej normalno gostujete.

## Kako hitro je?

_Sprožilec > Preizkus hitrosti > Preizkus hitrosti omrežja_ meri vašo dejansko hitrost navzgor in navzdol s parom številčnic. Iz terminala je to `omarchy network speedtest down` ali `up`. Meri glede na lastno storitev Omarchy in šteje samo svoje testne prenose, zato lahko drugi prenosi, ki tečejo hkrati, rezultat upočasnijo, a mu niso dodani. (V tem meniju poleg njega sedi preizkus hitrosti diska, če merite drugo ozko grlo.)

## Preimenovanje vašega računalnika

Ime vašega računalnika je tisto, kar druge naprave vidijo v omrežju in v Tailscale. Izbrali ste ga med nastavitvijo in ga spremenite z _Nastavitev > Omrežje > Ime gostitelja_ v meniju Omarchy ali z `omarchy setup hostname workshop` v terminalu.

Ime lahko uporablja črke, številke in vezaje, do 63 znakov, in se ne sme začeti ali končati z vezajem.

## Požarni zid

Požarni zid je privzeto vklopljen in blokira ves dohodni promet, z eno izjemo: vrata 53317, zato deljenje datotek z LocalSend (glejte [grafični vmesniki](20-guis.md)) deluje takoj po namestitvi.

SSH za oddaljeno prijavo v ta računalnik je izklopljen, dokler ga ne vklopite z _Nastavitev > Varnost > SSH > Dovoli prijave SSH_, kar zažene storitev, odpre vrata 22 z omejitvijo hitrosti proti napadom z grobo silo in odobri ključ. Tudi Docker je zaklenjen, zato se vsebniki ne morejo po nesreči izpostaviti svetu. Celotno zgodbo si oglejte v [varnost](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) je prepleteni VPN, ki poenostavi in zavaruje doseganje vseh vaših računalnikov in strežnikov prek interneta. Namestite ga z _Namesti > Storitev > Tailscale_.

To vam da ploščo Tailscale v zgornji vrstici, ki povezuje in prekinja vaš tailnet (Tailscalejevo ime za vaše zasebno omrežje naprav), preklaplja med računi in izbere izhodno vozlišče. Na tem seznamu se pojavijo tako vaše lastne naprave kot regije Mullvad.

Plošča tudi brska po vaših napravah in tam živi Taildrop, Tailscalejevo pošiljanje datotek:

| Tipka | Na izbrani napravi |
| --- | --- |
| `s` | Pošlji ji datoteke |
| `c` | Kopiraj njen IP |
| `n` | Kopiraj njeno ime |
| `d` | Kopiraj njeno polno ime DNS |

Ekvivalent v terminalu je `omarchy tailscale send <machine> [file...]`. Datoteke, poslane vam, samodejno pristanejo v `~/Downloads`, obvestilo, ki naznanja prihod, pa čaka, dokler ga ne kliknete, da ga odprete, ali ga ne opustite, zato je datoteka, ki se pojavi, ko vas ni, še vedno tam, ko se vrnete.

Namestitev doda tudi spletno aplikacijo za skrbniško konzolo Tailscale.

## Drugi VPN-ji

Tailscale in NordVPN imata namestitvena programa pod _Namesti > Storitev_ (glejte [komercialne aplikacije in storitve](22-commercial-apps-services.md)). Za VPN, ki vam ga delodajalec ali ponudnik izroči kot konfiguracijsko datoteko, NetworkManager uporabljate neposredno iz terminala. Plošča omrežja ne navaja povezav VPN, zato jih tam tudi vklapljate in izklapljate.

**WireGuard** ne potrebuje ničesar nameščenega. Z datoteko `.conf`, ki ste jo dobili:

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

`--ask` pozove k uporabniškemu imenu in geslu, če jih VPN želi. `nmtui` lahko katero koli vrsto prav tako vklopi in izklopi pod _Aktiviraj povezavo_.

## Ko preneha delovati

Pred ponovnim zagonom poskusite znova zagnati samo težavni del: _Posodobi > Strojna oprema > Wi-Fi_ v meniju Omarchy. Glejte [odpravljanje težav](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Če želite preveriti, ali strojna oprema za Wi-Fi in Bluetooth sploh deluje, zaženite `omarchy rollcall`. Glejte [ali vsa moja strojna oprema deluje?](50-troubleshooting.md#is-all-my-hardware-working).
