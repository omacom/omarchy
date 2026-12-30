# Võrk

Wi-Fi-ga ühendamiseks klõpsa [ülemisel ribal](09-the-top-bar.md) võrguikooni või vajuta `Super + Ctrl + N`. See paneel otsib Wi-Fi-võrke, näitab signaali tugevust ja loob ühenduse. Ethernet ei vaja üldse midagi: ühenda kaabel ja see töötab.

Kui eelistad jääda terminali, pakub `nmtui` sulle samu juhtelemente ja olemas on ka käsurühm `omarchy network`, mida käsitletakse [allpool](#networking-from-the-terminal). Kõige selle taga on NetworkManager, Linuxi standardne võrguteenus.

## Hotelli- ja lennujaama-Wi-Fi-sse sisselogimine

Hotellid, lennujaamad ja kohvikud lasevad sul sageli nende Wi-Fi-ga liituda, kuid blokeerivad interneti, kuni oled veebilehel sisse loginud või nende tingimustega nõustunud. Omarchy märkab, kui võrk nii teeb.

1. Ühendu võrguga tavapäraselt võrgupaneelilt (`Super + Ctrl + N`).
2. Võrk on tähistatud tekstiga _Sisselogimine nõutav_ ja paneelil on nupp _Logi võrku sisse_. Klõpsa seda.
3. Võrgu sisselogimisleht avaneb väikeses hõljuvas aknas. Logi sisse või nõustu tingimustega.
4. Aken sulgub iseenesest, kui oled võrgus.

Kui kasutad [Tailscale](#tailscale) väljundisõlme, peatab Omarchy selle sisselogimise ajaks, sest sisselogimisleht pole tunneli kaudu kättesaadav, ja lülitab sama väljundisõlme uuesti sisse, kui oled võrgus. Teavitus annab sulle mõlema toimingu korral teada.

Kui paneel ütleb selle asemel _Piiratud internetiühendus_, pole võrgul pakkuda ühtegi sisselogimislehte. Ühendus on loodud, kuid selle taga olev internet ei vasta.

## Oma Wi-Fi jagamine

Et pikka parooli valjusti ette ei peaks lugema, käivita Wi-Fi-s olles Omarchy menüüs (`Super + Space`) _Seaded > Võrk > QR Code_. See paneb ekraanile QR-koodi, mida iga telefonikaamera saab liitumiseks skannida. See on üks neist asjadest, mida hakkad kasutama rohkem, kui arvata oskad, kui oled selle olemasolu avastanud.

Kui vajad tegelikult parooli ennast, prindib `omarchy network password <interface>` selle välja.

## Töö- ja ülikooli-Wi-Fi

eduroami või töö-Wi-Fi puhul järgi oma asutuse Linuxi seadistusjuhiseid. Kasuta selle pakutavat ühenduse profiili või seadista NetworkManageris selle määratud autentimismeetod, usaldusväärne sertifikaat ja serveri nimi.

Omarchy võrgupaneel ja selle Wi-Fi-käsk saavad luua kasutajanimest ja paroolifraasist PEAP/MSCHAPv2 profiili. Mõlemad jätavad serveri sertifikaadi seaded tühjaks, nii et su arvuti ei saa kontrollida, kas võrk kuulub sinu asutusele.

## Peidetud võrgud

Võrku, mis oma nime ei levita, loendis pole, nii et liitud sellega terminalist nime järgi:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Kui küsitakse, sisesta Wi-Fi parool. NetworkManager salvestab ühenduse järgmiseks korraks.

## Etherneti staatiline IP

Ethernet saab oma aadressi automaatselt. Kui vajad kindlat aadressi, näiteks serveri jaoks või DHCP-ta võrgu puhul, määra see terminalist:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` taastab automaatse adresseerimise ja `omarchy network ethernet status` näitab ühenduse kiirust ja praegust aadressi. Kui määrad DNS-i suvandiga `--dns`, säilitab juhtmega profiil selle seade. Automaatse DNS-i taastamiseks kogu süsteemis vali _Seaded > Võrk > DNS > DHCP_.

## Võrgu haldamine terminalist

Kõigel, mida võrgupaneel teeb, on olemas käsk, ja seda kasutab ka sinu agent:

| Käsk | Mida see teeb |
| --- | --- |
| `omarchy network wifi status` | Raadio, ühendus, signaal, sagedusriba ja IP |
| `omarchy network wifi list --rescan` | Läheduses olevad võrgud (`--known` salvestatute jaoks) |
| `omarchy network wifi connect <ssid>` | Võrguga liitumine |
| `omarchy network wifi disconnect` | Lahku praegusest võrgust |
| `omarchy network wifi forget <ssid>` | Kustuta salvestatud võrk |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi raadio |
| `omarchy network ethernet status` | Juhtmega liidesed, ühenduse kiirus ja IP |
| `omarchy network ethernet static`, `dhcp` | Kindel või automaatne aadress |

Lisa enamikule neist `--json`, et saada väljund, mida skript lugeda saab.

## DNS

Omarchy kasutab seda DNS-i, mille sinu võrk DHCP kaudu väljastab. Saad selle kogu masina jaoks üle kirjutada kohas _Seaded > Võrk > DNS_, kus Cloudflare ja Google on ühe klõpsu kaugusel. Vali _Kohandatud_, et sisestada oma serverid.

Terminalist prindib `omarchy dns` praeguse pakkuja ja `omarchy dns Cloudflare` määrab selle.

## Wi-Fi sagedusriba lukustamine

Kui sinu ruuter paneb 2.4GHz, 5GHz ja 6GHz sama võrgunime alla, klammerdub sinu sülearvuti mõnikord aeglase külge. `omarchy network band` näitab, millisel sagedusribal oled, ja `omarchy network band 5` lukustab selle. Kasuta valikut `auto`, et lasta sellel uuesti valida.

See lukustab sagedusriba, mitte konkreetse pääsupunkti, nii et liigud AP-de vahel edasi tavapäraselt.

## Kui kiire see on?

_Käivita > Kiirustest > Võrk_ mõõdab sinu tegelikku üles- ja allalaadimiskiirust paari näidikuga. Terminalist on see `omarchy network speedtest down` või `up`. See mõõdab Omarchy enda teenuse vastu ja loeb ainult oma testiülekandeid, nii et samal ajal töötavad muud allalaadimised võivad tulemust aeglustada, kuid neid ei lisata selle hulka. (Selles menüüs on selle kõrval ka ketta kiirustest, kui mõõdad teist pudelikaela.)

## Arvuti ümbernimetamine

Sinu arvuti nimi on see, mida teised masinad võrgus ja Tailscale'is näevad. Valisid selle seadistamise ajal ja muudad seda Omarchy menüüs kohaga _Seaded > Võrk > Hostinimi_ või terminalis käsuga `omarchy setup hostname workshop`.

Nimi võib kasutada tähti, numbreid ja sidekriipse, kuni 63 tähemärki, ning see ei tohi alata ega lõppeda sidekriipsuga.

## Tulemüür

Tulemüür on vaikimisi sees ja blokeerib kogu sissetuleva liikluse ühe erandiga: port 53317, et LocalSendi failijagamine (vt [GUI-d](20-guis.md)) töötaks kohe karbist võttes.

SSH, millega sellesse masinasse kaugelt sisse logida, on väljas, kuni lülitad selle sisse kohaga _Seaded > Turvalisus > SSH > Luba sisselogimised_, mis käivitab teenuse, avab pordi 22 jõurünnakute vastu kiiruspiiranguga ja volitab võtme. Ka Docker on lukustatud, nii et konteinerid ei saa ennast kogemata maailmale paljastada. Kogu loo leiad jaotisest [turvalisus](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) on mesh-VPN, mis teeb kõigi sinu arvutite ja serveriteni interneti kaudu jõudmise lihtsaks ja turvaliseks. Installi see kohaga _Installi > Teenus > Tailscale_.

See annab sulle ülemisele ribale Tailscale'i paneeli, mis ühendab ja lahutab sinu tailneti (Tailscale'i nimetus sinu privaatsele masinate võrgule), vahetab kontosid ja valib väljundisõlme. Selles loendis kuvatakse nii sinu enda masinad kui ka Mullvadi piirkonnad.

Paneel sirbib ka sinu masinaid ja seal asub Taildrop, Tailscale'i failide saatmine:

| Klahv | Valitud masina puhul |
| --- | --- |
| `s` | Saada sellele faile |
| `c` | Kopeeri selle IP |
| `n` | Kopeeri selle nimi |
| `d` | Kopeeri selle täielik DNS-nimi |

Terminali vaste on `omarchy tailscale send <machine> [file...]`. Sulle saadetud failid maanduvad automaatselt kausta `~/Downloads` ja saabumisest teatav teavitus ootab, kuni klõpsad selle avamiseks või selle sulged, nii et fail, mis saabub sinu äraolekul, on tagasi tulles ikka alles.

Selle installimine lisab ka Tailscale'i administraatorikonsooli veebirakenduse.

### Teise tailnetini jõudmine

Tailscale on korraga ühel tailnetil, nii et töömasinateni jõudmine sinu kodu-tailnetilt tähendab edasi-tagasi vahetamist. Sild säästab sind sellest. Vali Tailscale'i paneelis teine ühendus ja vajuta `b` (või selle silla nuppu), logi brauseris sinna sisse ja selle masinad vastavad ssh kaudu aadressil `<machine>.<tailnet>.local`, samal ajal kui Tailscale jääb sinna, kus ta on:

```
ssh server.example.com.local
```

See hõlmab kõike, mis läheb läbi ssh, nagu git, rsync, scp ja kaugterminalid. Giti kaughoidlad nagu `https://server.example.com/app.git` töötavad ka standardsel pordil. Selle veebisaidid avanevad Chromiumis, Chrome'is ja Brave'is nende endi nimede järgi, nagu `https://server.example.com` või masina `ts.net` nimi, kui brauser pärast sillastamist taaskäivitub, mida Omarchy pakub sinu eest teha. Kui sild on maas, ühenduvad need saidid otse, nii et need avanevad ikka, kui Tailscale ise on sellel tailnetil. Sild kuvatakse teises tailnetis omaette masinana, nimetatuna selle masina järgi nii, et lõpus on `-bridge`, ja see käivitub igal sisselogimisel uuesti, kuni vajutad veel kord `b`. See logib selle välja, mis jätab selle teise tailneti masinate loendisse võrguühenduseta olekusse, kuni keegi selle administraatorikonsoolis eemaldab. Selle masinad kuvatakse paneelis ka jaotises Masinad nimega, mille kaudu ssh nendeni jõuab, ja Taildrop töötab seal sinu enda seadmetega mõlemas suunas: saada neile paneelist faile ja see, mida nad sillale saadavad, maandub kausta `~/Downloads` nagu iga teinegi. Terminali vaste on `omarchy tailscale bridge add|remove|list`.

## Muud VPN-id

Tailscale'il ja NordVPN-il on installerid kohas _Installi > Teenus_ (vt [kommertsrakendused ja -teenused](22-commercial-apps-services.md)). VPN-i puhul, mille sinu tööandja või pakkuja annab sulle konfiguratsioonifailina, kasutad NetworkManageri otse terminalist. Võrgupaneel VPN-ühendusi ei loetle, nii et nende sisse- ja väljalülitamine toimub samuti seal.

**WireGuard** ei vaja midagi installida. Sulle antud `.conf` failiga:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Ühendus nimetatakse faili järgi. NetworkManager lubab imporditud tunneli jaoks automaatse ühenduse. Ühenduse puhul, mida soovid käsitsi käivitada, käivita `nmcli connection modify work connection.autoconnect no`. Hoia algset konfiguratsioonifaili privaatsena, sest see sisaldab sinu privaatvõtit.

**OpenVPN** vajab esmalt NetworkManageri pluginat, mis pole eelinstallitud:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` küsib kasutajanime ja parooli, kui VPN neid soovib. `nmtui` saab ka mõlemat tüüpi ühendusi sisse ja välja lülitada jaotises _Aktiveeri ühendus_.

## Kui see lakkab töötamast

Enne taaskäivitamist proovi taaskäivitada ainult rikkis osa: Omarchy menüüs _Värskenda > Riistvara > Wi-Fi_. Vt [tõrkeotsing](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Et kontrollida, kas Wi-Fi ja Bluetoothi riistvara üldse töötab, käivita `omarchy rollcall`. Vt [kas kogu minu riistvara töötab?](50-troubleshooting.md#is-all-my-hardware-working).
