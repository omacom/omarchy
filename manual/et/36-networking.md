# Võrk

Wi-Fi-sse saamiseks klõpsa [ülemisel ribal](09-the-top-bar.md) võrguikooni või vajuta `Super + Ctrl + N`. See paneel otsib Wi-Fi võrke, näitab signaali tugevust ja loob ühenduse. Ethernet ei vaja üldse midagi: ühenda kaabel ja kõik töötab.

Kui eelistad terminalis püsida, annab `nmtui` sulle samad juhtnupud, ja olemas on ka käsurühm `omarchy network`, millest on juttu [allpool](#networking-from-the-terminal). Kõige selle taga on NetworkManager, Linuxi standardne võrguteenus.

## Hotelli- ja lennujaama Wi-Fi-sse sisselogimine

Hotellid, lennujaamad ja kohvikud lasevad sind sageli oma Wi-Fi-ga liituda, kuid blokeerivad interneti, kuni oled veebilehel sisse loginud või nende tingimustega nõustunud. Omarchy märkab, kui võrk nii teeb.

1. Ühendu võrguga nagu tavaliselt võrgupaneelilt (`Super + Ctrl + N`).
2. Võrk on tähistatud tekstiga _Sisselogimine nõutav_ ja paneelil on nupp _Logi võrku sisse_. Klõpsa seda.
3. Võrgu sisselogimisleht avaneb väikeses hõljuvas aknas. Logi sisse või nõustu tingimustega.
4. Aken sulgub ise, kui oled võrgus.

Kui kasutad [Tailscale'i](#tailscale) väljundsolme, peatab Omarchy selle sisselogimise ajaks, sest sisselogimislehele ei pääse tunneli kaudu ligi, ja lülitab sama väljundsolme uuesti sisse, kui oled võrgus. Teavitus annab sulle mõlemast teada.

Kui paneel ütleb selle asemel _Piiratud internetiühendus_, pole võrgul pakkuda ühtki sisselogimislehte. Ühendus on olemas, kuid selle taga olev internet ei vasta.

## Wi-Fi jagamine

Selle asemel, et pikka parooli valjusti ette lugeda, käivita Wi-Fi-s olles Omarchy menüüs (`Super + Space`) _Seadistus > Võrk > QR Code_. See paneb ekraanile QR-koodi, mida iga telefoni kaamera saab liitumiseks skannida. See on üks neist asjadest, mida hakkad kasutama rohkem, kui arvatagi oskad, kui kord tead, et see olemas on.

Kui vajad siiski parooli ennast, prindib selle välja `omarchy network password <interface>`.

## Töö- ja ülikoolivõrgu Wi-Fi

eduroami või töökoha Wi-Fi puhul järgi oma asutuse Linuxi seadistusjuhiseid. Kasuta selle antud ühendusprofiili või seadista NetworkManageris selle määratud autentimismeetod, usaldusväärne sertifikaat ja serveri nimi.

Omarchy võrgupaneel ja selle Wi-Fi käsk saavad kasutajanimest ja paroolifraasist luua PEAP/MSCHAPv2 profiili. Mõlemad jätavad serveri sertifikaadi sätted tühjaks, nii et su arvuti ei saa kontrollida, kas võrk kuulub sinu asutusele.

## Peidetud võrgud

Võrku, mis oma nime ei levita, loendis ei ole, nii et liitud sellega nime järgi terminalist:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Kui küsitakse, sisesta Wi-Fi parool. NetworkManager salvestab ühenduse järgmiseks korraks.

## Staatiline IP Ethernetil

Ethernet saab oma aadressi automaatselt. Kui vajad kindlat aadressi, näiteks serveri jaoks või DHCP-ta võrgus, seadista see terminalist:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` taastab automaatse adresseerimise ja `omarchy network ethernet status` näitab lingi kiirust ja praegust aadressi. Kui seadistad DNS-i suvandiga `--dns`, jääb see säte kaabelühenduse profiili alles. Automaatse DNS-i taastamiseks kogu süsteemis vali _Seadistus > Võrk > DNS > DHCP_.

## Võrk terminalist

Kõigel, mida võrgupaneel teeb, on ka käsk, mida kasutab ka sinu agent:

| Käsk | Mida see teeb |
| --- | --- |
| `omarchy network wifi status` | Raadio, ühendus, signaal, sagedusriba ja IP |
| `omarchy network wifi list --rescan` | Läheduses olevad võrgud (`--known` salvestatud võrkude jaoks) |
| `omarchy network wifi connect <ssid>` | Võrguga liitumine |
| `omarchy network wifi disconnect` | Praegusest võrgust lahkumine |
| `omarchy network wifi forget <ssid>` | Salvestatud võrgu kustutamine |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi raadio |
| `omarchy network ethernet status` | Kaabelühenduse liidesed, lingi kiirus ja IP |
| `omarchy network ethernet static`, `dhcp` | Kindel või automaatne aadress |

Lisa enamikule neist `--json`, et saada väljund, mida skript lugeda saab.

## DNS

Omarchy kasutab seda DNS-i, mille sinu võrk DHCP kaudu annab. Saad selle kogu masina jaoks üle kirjutada kohas _Seadistus > Võrk > DNS_, kus Cloudflare ja Google on ühe klõpsu kaugusel. Vali _Kohandatud_, et sisestada oma serverid.

Terminalist prindib `omarchy dns` praeguse pakkuja ja `omarchy dns Cloudflare` seadistab selle.

## Wi-Fi sagedusriba kinnitamine

Kui sinu ruuter paneb 2.4GHz, 5GHz ja 6GHz sama võrgunime alla, klammerdub sülearvuti vahel aeglase külge. `omarchy network band` näitab, millisel ribal oled, ja `omarchy network band 5` kinnitab selle. Kasuta valikut `auto`, et lasta sel jälle ise valida.

See kinnitab sagedusriba, mitte konkreetse pääsupunkti, nii et rändled AP-de vahel edasi nagu tavaliselt.

## Kui kiire see on?

_Trigger > Speed Test > Network Speed Test_ mõõdab sinu tegelikku üles- ja allalaadimiskiirust paari näidikuga. Terminalist on see `omarchy network speedtest down` või `up`. See mõõdab Omarchy enda teenuse vastu ja loeb ainult oma testiedastusi, nii et muud samal ajal töötavad allalaadimised võivad tulemust aeglustada, kuid neid selle hulka ei lisata. (Selles menüüs on selle kõrval ka kettakiiruse test, kui võrdled teist pudelikaela.)

## Arvuti ümbernimetamine

Sinu arvuti nimi on see, mida teised masinad võrgus ja Tailscale'is näevad. Valisid selle seadistamise ajal ja muudad seda Omarchy menüüs kohas _Seadistus > Võrk > Hostname_ või terminalis käsuga `omarchy setup hostname workshop`.

Nimi võib kasutada tähti, numbreid ja sidekriipse, kuni 63 tähemärki, ning ei tohi alata ega lõppeda sidekriipsuga.

## Tulemüür

Tulemüür on vaikimisi sisse lülitatud ja blokeerib kogu sissetuleva liikluse ühe erandiga: port 53317, et LocalSendi failijagamine (vt [GUIs](20-guis.md)) töötaks kohe karbist võttes.

SSH, millega sellesse masinasse kaugelt sisse logida, on välja lülitatud, kuni lülitad selle sisse kohas _Seadistus > Turvalisus > SSH > Allow SSH Logins_, mis käivitab teenuse, avab pordi 22 toore jõu vastu kiirusepiiranguga ja autoriseerib võtme. Ka Docker on lukustatud, et konteinerid ei saaks end kogemata maailmale paljastada. Kogu loo leiad jaotisest [turvalisus](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) on mesh VPN, mis teeb kõigi sinu arvutite ja serveriteni interneti kaudu jõudmise lihtsaks ja turvaliseks. Installi see kohast _Installi > Teenus > Tailscale_.

See annab sulle ülemisele ribale Tailscale'i paneeli, mis ühendab ja lahutab sinu tailneti (Tailscale'i nimi sinu privaatsele masinate võrgule), vahetab kontosid ja valib väljundsolme. Selles loendis on nii sinu enda masinad kui ka Mullvadi piirkonnad.

Paneel sirvib ka sinu masinaid ja seal elab Taildrop, Tailscale'i failisaatmine:

| Klahv | Valitud masinal |
| --- | --- |
| `s` | Saada sellele faile |
| `c` | Kopeeri selle IP |
| `n` | Kopeeri selle nimi |
| `d` | Kopeeri selle täielik DNS-nimi |

Terminali vaste on `omarchy tailscale send <machine> [file...]`. Sulle saadetud failid maanduvad automaatselt kaustas `~/Downloads` ja saabumisest teatav teavitus ootab, kuni klõpsad selle lahti või selle sulged, nii et fail, mis sinu äraolekul saabub, on tagasi tulles ikka alles.

Selle installimine lisab ka veebirakenduse Tailscale'i halduskonsooli jaoks.

### Teise tailnetini jõudmine

Tailscale on korraga ühes tailnetis, nii et kodusest tailnetist töömasinateni jõudmine tähendab edasi-tagasi vahetamist. Sild säästab sind sellest. Vali Tailscale'i paneelil teine ühendus ja vajuta `b` (või selle sillanuppu), logi sellesse brauseris sisse ja selle masinad vastavad ssh kaudu aadressil `<machine>.<tailnet>.local`, samal ajal kui Tailscale jääb sinna, kus see on:

```
ssh server.example.com.local
```

See hõlmab kõike, mis ssh kaudu käib, nagu git, rsync, scp ja kaugterminalid. Ka Giti kaughoidlad nagu `https://server.example.com/app.git` töötavad standardsel pordil. Selle veebisaidid avanevad Chromiumis, Chrome'is ja Brave'is nende endi nimede järgi, nagu `https://server.example.com` või masina `ts.net` nimi, kui brauser on pärast sillastamist taaskäivitatud, mida Omarchy pakub sinu eest teha. Kui sild on maas, ühenduvad need saidid otse, nii et need avanevad ikka, kui Tailscale ise on selles tailnetis. Sild kuvatakse teises tailnetis omaette masinana, mis on nimetatud selle masina järgi nii, et lõpus on `-bridge`, ja see käivitub igal sisselogimisel uuesti, kuni vajutad veel kord `b`. See logib selle välja, mis jätab selle teise tailneti masinate loendisse võrguühenduseta masinana, kuni keegi selle halduskonsoolis eemaldab. Selle masinad kuvatakse ka paneelil jaotises Machines selle nime all, millega ssh nendeni jõuab, ja Taildrop töötab seal sinu enda seadmetega mõlemas suunas: saada neile paneelilt faile ja see, mida nemad sillale saadavad, maandub kaustas `~/Downloads` nagu kõik muu. Terminali vaste on `omarchy tailscale bridge add|remove|list`.

## Muud VPN-id

Tailscale'il ja NordVPN-il on installerid kohas _Installi > Teenus_ (vt [kaubanduslikud rakendused ja teenused](22-commercial-apps-services.md)). VPN-i puhul, mille tööandja või pakkuja annab sulle konfiguratsioonifailina, kasutad NetworkManagerit otse terminalist. Võrgupaneel VPN-ühendusi ei loetle, nii et nende sisse- ja väljalülitamine toimub samuti seal.

**WireGuard** ei vaja midagi installida. Sulle antud `.conf` failiga:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Ühendus nimetatakse faili järgi. NetworkManager lubab imporditud tunneli jaoks automaatse ühenduse. Ühenduse puhul, mida soovid käsitsi käivitada, käivita `nmcli connection modify work connection.autoconnect no`. Hoia algne konfiguratsioonifail privaatsena, sest see sisaldab sinu privaatvõtit.

**OpenVPN** vajab kõigepealt NetworkManageri pluginat, mis pole eelinstallitud:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` küsib kasutajanime ja parooli, kui VPN neid soovib. Ka `nmtui` saab mõlemat liiki jaotises _Aktiveeri ühendus_ sisse ja välja lülitada.

## Kui see lakkab töötamast

Enne taaskäivitamist proovi vigane osa eraldi taaskäivitada: Omarchy menüüs _Värskenda > Riistvara > Wi-Fi_. Vt [tõrkeotsing](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Et kontrollida, kas Wi-Fi ja Bluetoothi riistvara üldse töötab, käivita `omarchy rollcall`. Vt [kas kogu mu riistvara töötab?](50-troubleshooting.md#is-all-my-hardware-working).
