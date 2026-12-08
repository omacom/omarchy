# Võrgundus

Wi-Fi-sse saamiseks klõpsa [ülemisel ribal](09-the-top-bar.md) võrguikooni või vajuta `Super + Ctrl + N`. See paneel otsib Wi-Fi-võrke, näitab signaali tugevust ja loob ühenduse. Ethernet ei vaja üldse midagi: ühenda kaabel ja see töötab.

Kui eelistad terminali jääda, annab `nmtui` sulle samad juhtelemendid ja olemas on ka käsurühm `omarchy network`, mida käsitletakse [allpool](#networking-from-the-terminal). Kõige selle taga on NetworkManager, standardne Linuxi võrguteenus.

## Hotelli- ja lennujaama-Wi-Fi-sse sisselogimine

Hotellid, lennujaamad ja kohvikud lubavad sul sageli nende Wi-Fi-ga liituda, kuid blokeerivad interneti, kuni oled veebilehel sisse loginud või nende tingimustega nõustunud. Omarchy märkab, kui võrk nii teeb.

1. Ühendu võrguga nagu tavaliselt võrgupaneelilt (`Super + Ctrl + N`).
2. Võrk on tähistatud tekstiga _Sisselogimine nõutav_ ja paneelil on nupp _Logi võrku sisse_. Klõpsa seda.
3. Võrgu sisselogimisleht avaneb väikeses hõljuvas aknas. Logi sisse või nõustu tingimustega.
4. Aken sulgub ise, kui oled võrgus.

Kui kasutad [Tailscale](#tailscale) väljundisõlme, peatab Omarchy selle sisselogimise ajaks, sest sisselogimislehte ei saa tunneli kaudu avada, ja lülitab sama väljundisõlme uuesti sisse, kui oled võrgus. Teade annab sulle mõlemal korral teada.

Kui paneel ütleb selle asemel _Piiratud internetiühendus_, ei ole võrgul pakkuda ühtegi sisselogimislehte. Ühendus on olemas, kuid selle taga olev internet ei vasta.

## Wi-Fi jagamine

Pika parooli valjusti ette lugemise asemel käivita Wi-Fi-s olles Omarchy menüüs (`Super + Space`) _Seadistamine > Võrk > QR Code_. See paneb ekraanile QR-koodi, mida iga telefonikaamera saab liitumiseks skannida. See on üks neist asjadest, mida hakkad kasutama rohkem, kui arvaksid, kui oled selle olemasolust teada saanud.

Kui vajad siiski parooli ennast, prindib selle `omarchy network password <interface>`.

## Töö- ja ülikooli-Wi-Fi

eduroam-i või töö-Wi-Fi puhul järgi oma asutuse Linuxi seadistusjuhiseid. Kasuta selle antud ühendusprofiili või määra NetworkManageris selle määratud autentimismeetod, usaldusväärne sertifikaat ja serverinimi.

Omarchy võrgupaneel ja selle Wi-Fi-käsk saavad kasutajanimest ja paroolifraasist luua PEAP/MSCHAPv2 profiili. Mõlemad jätavad serveri sertifikaadi sätted tühjaks, nii et sinu arvuti ei saa kontrollida, kas võrk kuulub sinu asutusele.

## Peidetud võrgud

Võrku, mis oma nime ei levita, loendis ei ole, nii et liitud sellega nime järgi terminalist:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Kui küsitakse, sisesta Wi-Fi parool. NetworkManager salvestab ühenduse järgmiseks korraks.

## Staatiline IP Ethernetis

Ethernet saab oma aadressi automaatselt. Kui vajad kindlat aadressi, näiteks serveri jaoks või DHCP-ta võrgus, määra see terminalist:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` taastab automaatse adresseerimise ja `omarchy network ethernet status` näitab lingi kiirust ja praegust aadressi. Kui määrad DNS-i valikuga `--dns`, säilitab juhtmega profiil selle sätte. Automaatse DNS-i taastamiseks kogu süsteemis vali _Seadistamine > Võrk > DNS > DHCP_.

## Võrgundus terminalist

Kõigel, mida võrgupaneel teeb, on käsk, mida kasutab ka sinu agent:

| Käsk | Mida see teeb |
| --- | --- |
| `omarchy network wifi status` | Raadio, ühendus, signaal, sagedusala ja IP |
| `omarchy network wifi list --rescan` | Läheduses olevad võrgud (`--known` salvestatute jaoks) |
| `omarchy network wifi connect <ssid>` | Võrguga liitumine |
| `omarchy network wifi disconnect` | Praegusest võrgust lahkumine |
| `omarchy network wifi forget <ssid>` | Salvestatud võrgu kustutamine |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi raadio |
| `omarchy network ethernet status` | Juhtmega liidesed, lingi kiirus ja IP |
| `omarchy network ethernet static`, `dhcp` | Kindel või automaatne aadress |

Lisa enamikule neist `--json`, et saada väljund, mida skript saab lugeda.

## DNS

Omarchy kasutab seda DNS-i, mille sinu võrk DHCP kaudu annab. Saad selle kogu masina jaoks üle kirjutada kohas _Seadistamine > Võrk > DNS_, kus Cloudflare ja Google on ühe klõpsu kaugusel. Vali _Kohandatud_, et sisestada oma serverid.

Terminalist prindib `omarchy dns` praeguse pakkuja ja `omarchy dns Cloudflare` määrab ühe.

## Wi-Fi sagedusala kinnitamine

Kui sinu ruuter paneb 2.4GHz, 5GHz ja 6GHz sama võrgunime alla, klammerdub sinu sülearvuti mõnikord aeglase külge. `omarchy network band` näitab, millisel sagedusalal sa oled, ja `omarchy network band 5` kinnitab selle. Kasuta valikut `auto`, et lasta sellel uuesti ise valida.

See kinnitab sagedusala, mitte konkreetset pääsupunkti, nii et liigud pääsupunktide vahel edasi tavapäraselt.

## Kui kiire see on?

_Käivita > Kiirustest > Võrgukiiruse test_ mõõdab sinu tegelikku üles- ja allalaadimiskiirust paari osutiga. Terminalist on see `omarchy network speedtest down` või `up`. See mõõdab Omarchy enda teenuse vastu ja loeb ainult oma testülekandeid, nii et teised samal ajal töötavad allalaadimised võivad tulemust aeglustada, kuid neid ei lisata selle hulka. (Selles menüüs on selle kõrval ketta kiirustest, kui võrdled teist pudelikaela.)

## Arvuti ümbernimetamine

Sinu arvuti nimi on see, mida teised masinad võrgus ja Tailscale'is näevad. Valisid selle seadistamise ajal ja muudad seda Omarchy menüüs kohas _Seadistamine > Võrk > Hostinimi_ või terminalis käsuga `omarchy setup hostname workshop`.

Nimi võib kasutada tähti, numbreid ja sidekriipse, kuni 63 märki, ning see ei tohi algada ega lõppeda sidekriipsuga.

## Tulemüür

Tulemüür on vaikimisi sisse lülitatud ja blokeerib kogu sissetuleva liikluse ühe erandiga: port 53317, et LocalSendi failijagamine (vt [GUI-d](20-guis.md)) töötaks kohe karbist võttes.

SSH sellele masinale kaugelt sisselogimiseks on välja lülitatud, kuni lülitad selle sisse kohas _Seadistamine > Turvalisus > SSH > Luba SSH-ga sisselogimised_, mis käivitab teenuse, avab pordi 22 toore jõu rünnete vastu kiirusepiiranguga ja autoriseerib võtme. Ka Docker on lukustatud, et konteinerid ei saaks end kogemata maailmale paljastada. Kogu loo leiad jaotisest [turvalisus](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) on mesh-VPN, mis muudab kõigi sinu arvutite ja serverite interneti kaudu saavutamise lihtsaks ja turvaliseks. Installi see kohas _Installimine > Teenus > Tailscale_.

See annab sulle ülemisele ribale Tailscale'i paneeli, mis ühendab sinu tailneti (Tailscale'i nimetus sinu privaatsele masinate võrgule) ja katkestab selle ühenduse, vahetab kontosid ja valib väljundisõlme. Selles loendis kuvatakse nii sinu enda masinad kui ka Mullvadi piirkonnad.

Paneel sirbib ka sinu masinaid ja seal elab Taildrop, Tailscale'i failide saatmine:

| Klahv | Valitud masina puhul |
| --- | --- |
| `s` | Saada sellele faile |
| `c` | Kopeeri selle IP |
| `n` | Kopeeri selle nimi |
| `d` | Kopeeri selle täielik DNS-nimi |

Terminali vaste on `omarchy tailscale send <machine> [file...]`. Sulle saadetud failid maanduvad automaatselt kausta `~/Downloads` ja saabumisest teatav teade ootab, kuni klõpsad selle avamiseks või sellest loobud, nii et fail, mis saabub sinu äraolekul, on tagasi jõudes ikka alles.

Selle installimine lisab ka Tailscale'i halduskonsooli veebirakenduse.

## Muud VPN-id

Tailscale'il ja NordVPN-il on installerid koha _Installimine > Teenus_ all (vt [kommertsrakendused ja -teenused](22-commercial-apps-services.md)). VPN-i puhul, mille tööandja või pakkuja annab sulle konfiguratsioonifailina, kasutad NetworkManageri otse terminalist. Võrgupaneel VPN-ühendusi ei loetle, nii et nende sisse- ja väljalülitamine toimub ka seal.

**WireGuard** ei vaja midagi installida. Sulle antud `.conf`-failiga:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Ühendus nimetatakse faili järgi. NetworkManager lubab imporditud tunneli jaoks automaatse ühenduse. Ühenduse puhul, mille tahad käsitsi käivitada, käivita `nmcli connection modify work connection.autoconnect no`. Hoia algset konfiguratsioonifaili privaatsena, sest see sisaldab sinu privaatvõtit.

**OpenVPN** vajab kõigepealt NetworkManageri pluginat, mis ei ole eelinstallitud:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` küsib kasutajanime ja parooli, kui VPN neid soovib. Ka `nmtui` saab mõlemat liiki ühendusi sisse ja välja lülitada jaotises _Ühenduse aktiveerimine_.

## Kui see lakkab töötamast

Enne taaskäivitamist proovi taaskäivitada vigane tükk omaette: Omarchy menüüs _Uuendamine > Riistvara > Wi-Fi_. Vt [tõrkeotsing](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Et kontrollida, kas Wi-Fi- ja Bluetooth-riistvara üldse töötab, käivita `omarchy rollcall`. Vt [kas kogu mu riistvara töötab?](50-troubleshooting.md#is-all-my-hardware-working).
