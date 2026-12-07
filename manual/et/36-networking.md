# Võrk

Wi-Fi-ga ühendamiseks klõpsa [ülemisel ribal](09-the-top-bar.md) võrguikooni või vajuta `Super + Ctrl + N`. See paneel otsib Wi-Fi-võrke, näitab signaali tugevust ja loob ühenduse. Ethernet ei vaja üldse midagi: ühenda kaabel ja see töötab.

Kui eelistad jääda terminali, annab `nmtui` sulle samad juhtnupud ja olemas on ka käsurühm `omarchy network`, mida käsitletakse [allpool](#networking-from-the-terminal). Kõige taga on NetworkManager, standardne Linuxi võrguteenus.

## Hotelli- ja lennujaama Wi-Fi-sse sisselogimine

Hotellid, lennujaamad ja kohvikud lubavad sul sageli nende Wi-Fi-ga liituda, kuid blokeerivad interneti, kuni oled veebilehel sisse loginud või nende tingimustega nõustunud. Omarchy märkab, kui võrk nii teeb.

1. Ühendu võrguga nagu tavaliselt võrgupaneelilt (`Super + Ctrl + N`).
2. Võrk on märgitud kui _Sisselogimine nõutav_ ja paneelil on nupp _Logi võrku sisse_. Klõpsa seda.
3. Võrgu sisselogimisleht avaneb väikeses hõljuvas aknas. Logi sisse või nõustu tingimustega.
4. Aken sulgub ise, kui oled võrgus.

Kui kasutad [Tailscale'i](#tailscale) väljundisõlme, peatab Omarchy selle sisselogimise ajaks, sest sisselogimisleheni ei pääse tunneli kaudu, ja lülitab sama väljundisõlme uuesti sisse, kui oled võrgus. Teade annab sulle mõlemast teada.

Kui paneel ütleb selle asemel _Piiratud internetiühendus_, ei ole võrgul pakkuda ühtki sisselogimislehte. Ühendus on olemas, kuid selle taga olev internet ei vasta.

## Wi-Fi jagamine

Selle asemel, et pikka parooli valjusti ette lugeda, käivita Wi-Fi-s olles Omarchy menüüs (`Super + Space`) _Seadistus > Võrk > QR-kood_. See kuvab ekraanile QR-koodi, mida iga telefonikaamera saab liitumiseks skannida. See on üks neist asjadest, mida kasutad rohkem, kui oodata oskad, kui tead, et see olemas on.

Kui vajad tegelikult parooli ennast, prindib `omarchy network password <interface>` selle välja.

## Töö- ja ülikooli Wi-Fi

eduroami või töö-Wi-Fi puhul järgi oma asutuse Linuxi seadistusjuhiseid. Kasuta selle antud ühendusprofiili või määra NetworkManageris selle määratud autentimismeetod, usaldusväärne sertifikaat ja serverinimi.

Omarchy võrgupaneel ja selle Wi-Fi-käsk saavad luua kasutajanimest ja paroolifraasist PEAP/MSCHAPv2 profiili. Mõlemad jätavad serveri sertifikaadi seaded tühjaks, nii et su arvuti ei saa kontrollida, kas võrk kuulub sinu asutusele.

## Peidetud võrgud

Võrk, mis oma nime ei levita, ei ole loendis, nii et liitud sellega terminalist nime järgi:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Kui küsitakse, sisesta Wi-Fi parool. NetworkManager salvestab ühenduse järgmiseks korraks.

## Staatiline IP Ethernetil

Ethernet saab oma aadressi automaatselt. Kui vajad fikseeritud aadressi, näiteks serveri jaoks või DHCP-ta võrgu jaoks, määra see terminalist:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` taastab automaatse adresseerimise ja `omarchy network ethernet status` näitab lingi kiirust ja praegust aadressi. Kui määrad DNS-i `--dns`-iga, säilitab juhtmega profiil selle seade. Automaatse DNS-i taastamiseks kogu süsteemis vali _Seadistus > Võrk > DNS > DHCP_.

## Võrk terminalist

Kõigel, mida võrgupaneel teeb, on käsk, mida kasutab ka sinu agent:

| Käsk | Mida see teeb |
| --- | --- |
| `omarchy network wifi status` | Raadio, ühendus, signaal, sagedusala ja IP |
| `omarchy network wifi list --rescan` | Lähedalolevad võrgud (`--known` salvestatute jaoks) |
| `omarchy network wifi connect <ssid>` | Võrguga liitumine |
| `omarchy network wifi disconnect` | Praegusest võrgust lahkumine |
| `omarchy network wifi forget <ssid>` | Salvestatud võrgu kustutamine |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi raadio |
| `omarchy network ethernet status` | Juhtmega liidesed, lingi kiirus ja IP |
| `omarchy network ethernet static`, `dhcp` | Fikseeritud või automaatne aadress |

Lisa enamikule neist `--json`, et saada väljund, mida skript lugeda saab.

## DNS

Omarchy kasutab seda DNS-i, mille sinu võrk DHCP kaudu annab. Saad selle kogu masina jaoks alistada jaotises _Seadistus > Võrk > DNS_, kus Cloudflare ja Google on ühe klõpsu kaugusel. Vali _Kohandatud_, et sisestada oma serverid.

Terminalist prindib `omarchy dns` praeguse pakkuja ja `omarchy dns Cloudflare` määrab selle.

## Wi-Fi sagedusala kinnitamine

Kui sinu ruuter paneb 2.4GHz, 5GHz ja 6GHz sama võrgunime alla, klammerdub sülearvuti mõnikord aeglase külge. `omarchy network band` näitab, millisel sagedusalal oled, ja `omarchy network band 5` kinnitab selle. Kasuta `auto`, et lasta sellel uuesti valida.

See kinnitab sagedusala, mitte konkreetset pääsupunkti, nii et liigud AP-de vahel edasi tavapäraselt.

## Kui kiire see on?

_Käivita > Kiirustest > Võrgukiiruse test_ mõõdab sinu tegelikku üles- ja allalaadimiskiirust paari näidikuga. Terminalist on see `omarchy network speedtest down` või `up`. See mõõdab Omarchy enda teenuse vastu ja loeb ainult oma testülekandeid, nii et samal ajal töötavad muud allalaadimised võivad tulemust aeglustada, kuid neid ei lisata sellele. (Selles menüüs on selle kõrval kettakiiruse test, kui võrdled teist pudelikaela.)

## Arvuti ümbernimetamine

Sinu arvuti nimi on see, mida teised masinad võrgus ja Tailscale'is näevad. Valisid selle seadistamise ajal ja muudad seda Omarchy menüüs valikuga _Seadistus > Võrk > Hostinimi_ või terminalis käsuga `omarchy setup hostname workshop`.

Nimi võib kasutada tähti, numbreid ja sidekriipse, kuni 63 tähemärki, ning ei tohi alata ega lõppeda sidekriipsuga.

## Tulemüür

Tulemüür on vaikimisi sisse lülitatud ja blokeerib kogu sissetuleva liikluse ühe erandiga: port 53317, et LocalSendi failijagamine (vt [graafilisi kasutajaliideseid](20-guis.md)) töötaks kohe karbist võttes.

SSH, selle masinasse kaugelt sisselogimiseks, on välja lülitatud, kuni lülitad selle sisse valikuga _Seadistus > Turvalisus > SSHD_, mis käivitab teenuse, avab pordi 22 toore jõu rünnete vastu kiirusepiiranguga ja autoriseerib võtme. Ka Docker on lukustatud, et konteinerid ei saaks end kogemata maailmale paljastada. Kogu loo leiad jaotisest [turvalisus](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) on mesh-VPN, mis muudab kõigi sinu arvutite ja serveriteni interneti kaudu jõudmise lihtsaks ja turvaliseks. Installi see valikuga _Installi > Teenus > Tailscale_.

See annab sulle ülemisele ribale Tailscale'i paneeli, mis ühendab ja lahutab sinu tailneti (Tailscale'i nimi sinu privaatsele masinate võrgule), vahetab kontosid ja valib väljundisõlme. Selles loendis on nii sinu enda masinad kui ka Mullvadi piirkonnad.

Paneel võimaldab ka sinu masinaid sirvida ja seal asub Taildrop, Tailscale'i failide saatmine:

| Klahv | Valitud masinal |
| --- | --- |
| `s` | Saada sellele faile |
| `c` | Kopeeri selle IP |
| `n` | Kopeeri selle nimi |
| `d` | Kopeeri selle täielik DNS-nimi |

Terminali vaste on `omarchy tailscale send <machine> [file...]`. Sulle saadetud failid jõuavad automaatselt kausta `~/Downloads` ja saabumisest teatav teade ootab, kuni klõpsad selle avamiseks või sellest loobud, nii et eemal olles saabunud fail on tagasi tulles ikka alles.

Selle installimine lisab ka Tailscale'i halduskonsooli veebirakenduse.

## Muud VPN-id

Tailscale'il ja NordVPN-il on installerid jaotises _Installi > Teenus_ (vt [ärirakendusi ja teenuseid](22-commercial-apps-services.md)). VPN-i puhul, mille tööandja või pakkuja annab sulle konfiguratsioonifailina, kasutad NetworkManageri otse terminalist. Võrgupaneel VPN-ühendusi ei loetle, nii et ka nende sisse- ja väljalülitamine toimub seal.

**WireGuard** ei vaja midagi installida. Sulle antud `.conf`-failiga:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Ühendus nimetatakse faili järgi. NetworkManager lubab imporditud tunneli jaoks automaatse ühenduse. Ühenduse puhul, mida soovid käsitsi käivitada, käivita `nmcli connection modify work connection.autoconnect no`. Hoia algne konfiguratsioonifail privaatsena, sest see sisaldab sinu privaatvõtit.

**OpenVPN** vajab esmalt NetworkManageri pluginat, mida ei ole eelinstallitud:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` küsib kasutajanime ja parooli, kui VPN neid soovib. Ka `nmtui` saab mõlemat liiki sisse ja välja lülitada jaotises _Aktiveeri ühendus_.

## Kui see lakkab töötamast

Enne taaskäivitamist proovi vigane osa eraldi taaskäivitada: Omarchy menüüs _Uuendus > Riistvara > Wi-Fi_. Vt [tõrkeotsingut](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Kontrollimaks, kas Wi-Fi- ja Bluetooth-riistvara üldse töötab, käivita `omarchy rollcall`. Vt [kas kogu mu riistvara töötab?](50-troubleshooting.md#is-all-my-hardware-working).
