# Võrgundus

Wi-Fi kasutamiseks klõpsa võrguikoonil [ülemisel ribal](09-the-top-bar.md) või vajuta `Super + Ctrl + N`. See paneel otsib Wi-Fi-võrke, näitab signaalitugevust ja loob ühenduse. Ethernet ei vaja üldse midagi: ühenda kaabel ja see töötab.

Kui eelistad terminalis püsida, annab `nmtui` sulle samad juhtnupud ja olemas on ka käsurühm `omarchy network`, millest on juttu [allpool](#networking-from-the-terminal). Selle kõige taga on NetworkManager, standardne Linuxi võrguteenus.

## Hotelli- ja lennujaama-Wi-Fisse sisselogimine

Hotellid, lennujaamad ja kohvikud lasevad sul sageli nende Wi-Fi-ga ühineda, kuid blokeerivad interneti, kuni oled veebilehel sisse loginud või nende tingimustega nõustunud. Omarchy märkab, kui võrk nii teeb.

1. Ühendu võrguga tavapäraselt võrgupaneelilt (`Super + Ctrl + N`).
2. Võrk on märgitud kui _Sign-in required_ ja paneel näitab nuppu _Sign into network_. Klõpsa seda.
3. Võrgu sisselogimisleht avaneb väikeses hõljuvas aknas. Logi sisse või nõustu tingimustega.
4. Aken sulgub iseenesest, kui oled veebis.

Kui kasutad [Tailscale'i](#tailscale) väljumisõlme, peatab Omarchy selle ajaks, kuni sisse logid, sest sisselogimislehele ei pääse tunneli kaudu ligi, ja lülitab sama väljumisõlme uuesti sisse, kui oled veebis. Teavitus annab sulle mõlemast teada.

Kui paneel ütleb selle asemel _Limited internet access_, siis võrgul pole sisselogimislehte pakkuda. Ühendus on olemas, kuid selle taga olev internet ei vasta.

## Wi-Fi jagamine

Selle asemel, et pikka parooli valjusti ette lugeda, käivita Omarchy menüüs (`Super + Space`) _Seadistamine > Võrk > QR Code_, kui oled Wi-Fi-s. See paneb ekraanile QR-koodi, mida iga telefoni kaamera saab skannida, et võrguga ühineda. See on üks neist asjadest, mida kasutad rohkem, kui arvatagi oskad, kui tead, et see on olemas.

Kui vajad tegelikult parooli ennast, prindib `omarchy network password <interface>` selle välja.

## Töö- ja ülikooli-Wi-Fi

eduroami või töö-Wi-Fi puhul järgi oma asutuse Linuxi seadistusjuhiseid. Kasuta selle antud ühendusprofiili või seadista NetworkManageris selle määratud autentimismeetod, usaldusväärne sertifikaat ja serveri nimi.

Omarchy võrgupaneel ja selle Wi-Fi-käsk saavad luua PEAP/MSCHAPv2 profiili kasutajanimest ja paroolifraasist. Mõlemad jätavad serveri sertifikaadi seaded tühjaks, nii et su arvuti ei saa kontrollida, kas võrk kuulub su asutusele.

## Peidetud võrgud

Võrku, mis oma nime ei levita, loendis ei ole, nii et ühendud sellega nime järgi terminalist:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Kui küsitakse, sisesta Wi-Fi parool. NetworkManager salvestab ühenduse järgmiseks korraks.

## Staatiline IP Ethernetil

Ethernet saab oma aadressi automaatselt. Kui vajad kindlat aadressi, näiteks serveri jaoks või DHCP-ta võrgu puhul, seadista see terminalist:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` taastab automaatse adresseerimise ja `omarchy network ethernet status` näitab lingi kiirust ja praegust aadressi. Kui seadistad DNS-i valikuga `--dns`, säilitab juhtmega profiil selle seade. Automaatse DNS-i taastamiseks kogu süsteemis vali _Seadistamine > Võrk > DNS > DHCP_.

## Võrgundus terminalist

Kõigel, mida võrgupaneel teeb, on käsk, mida kasutab ka su agent:

| Käsk | Mida see teeb |
| --- | --- |
| `omarchy network wifi status` | Raadio, ühendus, signaal, sagedusriba ja IP |
| `omarchy network wifi list --rescan` | Läheduses olevad võrgud (`--known` salvestatud võrkude jaoks) |
| `omarchy network wifi connect <ssid>` | Ühendu võrguga |
| `omarchy network wifi disconnect` | Lahku praegusest võrgust |
| `omarchy network wifi forget <ssid>` | Kustuta salvestatud võrk |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi raadio |
| `omarchy network ethernet status` | Juhtmega liidesed, lingi kiirus ja IP |
| `omarchy network ethernet static`, `dhcp` | Kindel või automaatne aadress |

Lisa enamikule neist `--json`, et saada väljund, mida skript lugeda saab.

## DNS

Omarchy kasutab seda DNS-i, mille su võrk DHCP kaudu annab. Saad selle kogu masina jaoks üle kirjutada kohas _Seadistamine > Võrk > DNS_, kus Cloudflare ja Google on ühe klõpsu kaugusel. Vali _Custom_, et sisestada oma serverid.

Terminalist prindib `omarchy dns` praeguse pakkuja ja `omarchy dns Cloudflare` seadistab selle.

## Wi-Fi sagedusriba lukustamine

Kui su ruuter paneb 2.4GHz, 5GHz ja 6GHz sama võrgunime alla, klammerdub su sülearvuti mõnikord aeglase külge. `omarchy network band` näitab, millisel sagedusribal oled, ja `omarchy network band 5` lukustab selle. Kasuta valikut `auto`, et lasta sellel uuesti valida.

See lukustab sagedusriba, mitte konkreetse pääsupunkti, nii et rändad AP-de vahel edasi tavapäraselt.

## Kui kiire see on?

_Trigger > Speed Test > Network Speed Test_ mõõdab su tegelikku üles- ja allalaadimiskiirust paari näidikuga. Terminalist on see `omarchy network speedtest down` või `up`. See mõõdab Omarchy enda teenuse vastu ja loeb ainult oma testülekandeid, nii et samal ajal töötavad muud allalaadimised võivad tulemust aeglustada, kuid neid ei lisata selle hulka. (Selles menüüs on selle kõrval kettakiiruse test, kui mõõdad teist pudelikaela.)

## Arvuti ümbernimetamine

Su arvuti nimi on see, mida teised masinad võrgus ja Tailscale'is näevad. Valisid selle seadistamise ajal ja muudad seda Omarchy menüüs _Seadistamine > Võrk > Hostname_ või terminalis käsuga `omarchy setup hostname workshop`.

Nimi võib kasutada tähti, numbreid ja sidekriipse, kuni 63 tähemärki, ega või alata ega lõppeda sidekriipsuga.

## Tulemüür

Tulemüür on vaikimisi sisse lülitatud ja blokeerib kogu sissetuleva liikluse, ühe erandiga: port 53317, nii et LocalSendi failijagamine (vt [GUI-sid](20-guis.md)) töötab kohe karbist võttes.

SSH, selle masinasse kaugelt sisselogimiseks, on välja lülitatud, kuni lülitad selle sisse kohas _Seadistamine > Turvalisus > SSH > Allow SSH Logins_, mis käivitab teenuse, avab pordi 22 toore jõu rünnete vastu kiirusepiiranguga ja autoriseerib võtme. Docker on samuti lukustatud, nii et konteinerid ei saa end kogemata maailmale paljastada. Vt [turvalisust](49-security.md#the-firewall) kogu loo jaoks.

## Tailscale

[Tailscale](https://tailscale.com/) on mesh-VPN, mis muudab kõigi su arvutite ja serverite saavutamise interneti kaudu lihtsaks ja turvaliseks. Installi see kohas _Installimine > Teenus > Tailscale_.

See annab sulle ülemisele ribale Tailscale'i paneeli, mis ühendab ja lahutab su tailnet'i (Tailscale'i nimi sinu privaatsele masinate võrgule), vahetab kontosid ja valib väljumisõlme. Sinu enda masinad ja Mullvadi piirkonnad kuvatakse mõlemad selles loendis.

Paneel sirbib ka su masinaid ja seal elab Taildrop, Tailscale'i failide saatmine:

| Klahv | Valitud masinal |
| --- | --- |
| `s` | Saada sellele faile |
| `c` | Kopeeri selle IP |
| `n` | Kopeeri selle nimi |
| `d` | Kopeeri selle täielik DNS-nimi |

Terminali vaste on `omarchy tailscale send <machine> [file...]`. Sulle saadetud failid maanduvad automaatselt kaustas `~/Downloads` ja saabumisest teatav teavitus ootab, kuni klõpsad selle avamiseks või selle kõrvale lükkad, nii et fail, mis ilmub ajal, kui oled eemal, on ikka seal, kui tagasi tuled.

Selle installimine lisab ka veebirakenduse Tailscale'i halduskonsooli jaoks.

### Teise tailnet'ini jõudmine

Tailscale on korraga ühel tailnet'il, nii et kodusest tailnet'ist töömasinateni jõudmine tähendab edasi-tagasi vahetamist. Sild säästab sind sellest. Vali Tailscale'i paneelil teine ühendus ja vajuta `b` (või selle sildamisnuppu), logi sellesse brauseris sisse ja selle masinad vastavad ssh kaudu aadressil `<machine>.<tailnet>.local`, samal ajal kui Tailscale jääb sinna, kus see on:

```
ssh server.example.com.local
```

See hõlmab kõike, mis läheb ssh kaudu, näiteks git, rsync, scp ja kaugterminalid. Selle veebisaidid avanevad Chromiumis, Chrome'is ja Brave'is nende endi nimede järgi, näiteks `https://server.example.com` või masina `ts.net` nime järgi, kui brauser pärast sildamist taaskäivitub, mida Omarchy pakub sinu eest teha. Kui sild on maas, ühenduvad need saidid otse, nii et need avanevad ikka, kui Tailscale ise on sellel tailnet'il. Sild kuvatakse teises tailnet'is omaette masinana, mis on nimetatud selle masina järgi, lõpus `-bridge`, ja see käivitub igal sisselogimisel uuesti, kuni vajutad veel kord `b`. See logib selle välja, mis jätab selle teise tailnet'i masinate loendisse võrguühenduseta olekusse, kuni keegi selle halduskonsoolis eemaldab. Selle masinad kuvatakse ka paneelil jaotises Machines nime järgi, millega ssh nendeni jõuab, ja Taildrop töötab seal sinu enda seadmetega mõlemas suunas: saada neile paneelilt faile ja see, mida nad sillale saadavad, maandub kaustas `~/Downloads` nagu iga teinegi. Terminali vaste on `omarchy tailscale bridge add|remove|list`.

## Muud VPN-id

Tailscale'il ja NordVPN-il on installerid kohas _Installimine > Teenus_ (vt [ärilisi rakendusi ja teenuseid](22-commercial-apps-services.md)). VPN-i puhul, mille su tööandja või pakkuja annab sulle konfiguratsioonifailina, kasutad NetworkManagerit otse terminalist. Võrgupaneel ei loetle VPN-ühendusi, nii et nende sisse- ja väljalülitamine toimub samuti seal.

**WireGuard** ei vaja midagi installida. Sulle antud `.conf`-failiga:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Ühendus nimetatakse faili järgi. NetworkManager lubab imporditud tunneli jaoks automaatse ühenduse. Ühenduse puhul, mida soovid käsitsi käivitada, käivita `nmcli connection modify work connection.autoconnect no`. Hoia algset konfiguratsioonifaili privaatsena, sest see sisaldab su privaatvõtit.

**OpenVPN** vajab esmalt NetworkManageri pluginat, mis pole eelinstallitud:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` küsib kasutajanime ja parooli, kui VPN neid soovib. `nmtui` saab mõlemat liiki ka sisse ja välja lülitada, jaotises _Activate a connection_.

## Kui see lakkab töötamast

Enne taaskäivitamist proovi vigast osa eraldi taaskäivitada: Omarchy menüüs _Värskendamine > Riistvara > Wi-Fi_. Vt [tõrkeotsingut](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Et kontrollida, kas Wi-Fi ja Bluetoothi riistvara üldse töötab, käivita `omarchy rollcall`. Vt [kas kogu mu riistvara töötab?](50-troubleshooting.md#is-all-my-hardware-working).
