# Tīklošana

Lai pieslēgtos Wi-Fi, noklikšķiniet uz tīkla ikonas [augšējā joslā](09-the-top-bar.md) vai nospiediet `Super + Ctrl + N`. Šis panelis meklē Wi-Fi tīklus, rāda signāla stiprumu un izveido savienojumu. Ethernet nekas nav vajadzīgs: vienkārši pievienojiet kabeli, un viss darbojas.

Ja labprātāk paliekat terminālī, `nmtui` piedāvā tās pašas vadīklas, un ir arī `omarchy network` komandu grupa, kas aprakstīta [tālāk](#networking-from-the-terminal). Aiz visa tā stāv NetworkManager — standarta Linux tīklošanas pakalpojums.

## Pierakstīšanās viesnīcu un lidostu Wi-Fi tīklos

Viesnīcas, lidostas un kafejnīcas bieži ļauj pievienoties savam Wi-Fi, bet bloķē internetu, līdz esat pierakstījies vai piekritis noteikumiem tīmekļa lapā. Omarchy pamana, kad tīkls tā dara.

1. Pievienojieties tīklam kā parasti no tīkla paneļa (`Super + Ctrl + N`).
2. Tīkls ir atzīmēts kā _Nepieciešama pierakstīšanās_, un panelī ir redzama poga _Pierakstīties tīklā_. Noklikšķiniet uz tās.
3. Tīkla pierakstīšanās lapa atveras nelielā peldošā logā. Pierakstieties vai piekrītiet noteikumiem.
4. Logs aizveras pats, tiklīdz esat tiešsaistē.

Ja izmantojat [Tailscale](#tailscale) izejas mezglu, Omarchy to aptur, kamēr pierakstāties, jo pierakstīšanās lapu caur tuneli nevar sasniegt, un ieslēdz to pašu izejas mezglu atpakaļ, tiklīdz esat tiešsaistē. Paziņojums pavēsta, kad tas izdara abus.

Ja panelī tā vietā ir rakstīts _Ierobežota piekļuve internetam_, tīklam nav pierakstīšanās lapas, ko piedāvāt. Savienojums ir izveidots, bet internets aiz tā neatbild.

## Wi-Fi kopīgošana

Tā vietā, lai skaļi nolasītu garu paroli, kamēr esat Wi-Fi tīklā, Omarchy izvēlnē (`Super + Space`) palaidiet _Iestatījumi > Tīkls > QR Code_. Tas ekrānā parāda QR kodu, ko jebkura tālruņa kamera var noskenēt, lai pievienotos. Tā ir viena no tām lietām, ko izmantosiet biežāk, nekā gaidāt, tiklīdz zināsiet, ka tā tur ir.

Ja jums patiešām vajadzīga pati parole, `omarchy network password <interface>` to izdrukā.

## Darba un universitātes Wi-Fi

eduroam vai darba Wi-Fi gadījumā ievērojiet savas iestādes Linux iestatīšanas norādījumus. Izmantojiet tās nodrošināto savienojuma profilu vai NetworkManager konfigurējiet tās norādīto autentifikācijas metodi, uzticamo sertifikātu un servera nosaukumu.

Omarchy tīkla panelis un tā Wi-Fi komanda var izveidot PEAP/MSCHAPv2 profilu no lietotājvārda un piekļuves frāzes. Abi atstāj servera sertifikāta iestatījumus tukšus, tāpēc jūsu dators nevar pārbaudīt, vai tīkls pieder jūsu iestādei.

## Slēptie tīkli

Tīkls, kas nepārraida savu nosaukumu, sarakstā neparādīsies, tāpēc pievienojieties tam pēc nosaukuma no termināļa:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ja tiek prasīts, ievadiet Wi-Fi paroli. NetworkManager saglabā savienojumu nākamajai reizei.

## Statiska IP adrese Ethernet tīklā

Ethernet adresi iegūst automātiski. Ja vajadzīga fiksēta, piemēram, serverim vai tīklam bez DHCP, iestatiet to no termināļa:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` atjauno automātisko adresēšanu, un `omarchy network ethernet status` parāda savienojuma ātrumu un pašreizējo adresi. Ja iestatāt DNS ar `--dns`, vadu profils šo iestatījumu saglabā. Lai atjaunotu automātisko DNS visā sistēmā, izvēlieties _Iestatījumi > Tīkls > DNS > DHCP_.

## Tīklošana no termināļa

Visam, ko dara tīkla panelis, ir komanda, un to izmanto arī jūsu aģents:

| Komanda | Ko tā dara |
| --- | --- |
| `omarchy network wifi status` | Radio, savienojums, signāls, josla un IP |
| `omarchy network wifi list --rescan` | Tuvumā esošie tīkli (`--known` saglabātajiem) |
| `omarchy network wifi connect <ssid>` | Pievienoties tīklam |
| `omarchy network wifi disconnect` | Pamest pašreizējo tīklu |
| `omarchy network wifi forget <ssid>` | Dzēst saglabātu tīklu |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi radio |
| `omarchy network ethernet status` | Vadu saskarnes, savienojuma ātrums un IP |
| `omarchy network ethernet static`, `dhcp` | Fiksēta vai automātiska adrese |

Pievienojiet `--json` lielākajai daļai no tām, lai iegūtu izvadi, ko skripts var nolasīt.

## DNS

Omarchy izmanto jebkuru DNS, ko jūsu tīkls izsniedz caur DHCP. To visai ierīcei varat aizstāt sadaļā _Iestatījumi > Tīkls > DNS_, kur Cloudflare un Google ir viena klikšķa attālumā. Izvēlieties _Pielāgots_, lai ievadītu savus serverus.

No termināļa `omarchy dns` izdrukā pašreizējo nodrošinātāju, un `omarchy dns Cloudflare` iestata vienu.

## Wi-Fi joslas piesaiste

Ja jūsu maršrutētājs 2.4GHz, 5GHz un 6GHz ievieto ar vienu un to pašu tīkla nosaukumu, jūsu klēpjdators dažreiz pieķersies lēnajai joslai. `omarchy network band` parāda, kurā joslā atrodaties, un `omarchy network band 5` to piesaista. Izmantojiet `auto`, lai tas atkal izvēlētos pats.

Tas piesaista joslu, nevis konkrētu piekļuves punktu, tāpēc jūs turpināt kā parasti pārvietoties starp APs.

## Cik ātrs tas ir?

_Palaidējs > Ātruma tests > Tīkls_ mēra jūsu faktisko augšupielādes un lejupielādes ātrumu ar pāri skalu. No termināļa tas ir `omarchy network speedtest down` vai `up`. Tas mēra pret Omarchy paša pakalpojumu un skaita tikai savus testa pārsūtījumus, tāpēc citas vienlaikus notiekošas lejupielādes var palēnināt rezultātu, bet netiek tam pieskaitītas. (Blakus šajā izvēlnē ir arī diska ātruma tests, ja mērāt otru sašaurinājumu.)

## Datora pārdēvēšana

Jūsu datora nosaukums ir tas, ko citas ierīces redz tīklā un Tailscale. Jūs to izvēlējāties iestatīšanas laikā, un maināt to Omarchy izvēlnē ar _Iestatījumi > Tīkls > Saimniekdatora nosaukums_ vai terminālī ar `omarchy setup hostname workshop`.

Nosaukumā var izmantot burtus, ciparus un defises, līdz 63 rakstzīmēm, un tas nevar sākties vai beigties ar defisi.

## Ugunsmūris

Ugunsmūris pēc noklusējuma ir ieslēgts un bloķē visu ienākošo datplūsmu ar vienu izņēmumu: ports 53317, lai LocalSend failu kopīgošana (skatiet [GUIs](20-guis.md)) darbotos uzreiz.

SSH, lai attālināti pierakstītos šajā ierīcē, ir izslēgts, līdz to ieslēdzat ar _Iestatījumi > Drošība > SSH > Atļaut pierakstīšanos_, kas palaiž pakalpojumu, atver 22. portu ar ierobežotu mēģinājumu ātrumu pret brutāla spēka uzbrukumiem un autorizē atslēgu. Arī Docker ir ierobežots, tāpēc konteineri nevar nejauši atklāt sevi pasaulei. Visu stāstu skatiet sadaļā [drošība](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) ir mesh VPN, kas padara visu jūsu datoru un serveru sasniegšanu internetā vienkāršu un drošu. Instalējiet to ar _Instalēšana > Pakalpojums > Tailscale_.

Tas augšējā joslā izveido Tailscale paneli, kas savieno un atvieno jūsu tailnet (Tailscale apzīmējums jūsu privātajam ierīču tīklam), pārslēdz kontus un izvēlas izejas mezglu. Šajā sarakstā parādās gan jūsu paša ierīces, gan Mullvad reģioni.

Panelis arī pārlūko jūsu ierīces, un tieši tur atrodas Taildrop, Tailscale failu sūtīšana:

| Taustiņš | Atlasītajā ierīcē |
| --- | --- |
| `s` | Nosūtīt tai failus |
| `c` | Kopēt tās IP |
| `n` | Kopēt tās nosaukumu |
| `d` | Kopēt tās pilno DNS nosaukumu |

Termināļa ekvivalents ir `omarchy tailscale send <machine> [file...]`. Jums nosūtītie faili automātiski nonāk `~/Downloads`, un paziņojums par pienākšanu gaida, līdz to noklikšķināt, lai atvērtu, vai noraidāt, tāpēc fails, kas pienāk jūsu prombūtnes laikā, joprojām būs tur, kad atgriezīsieties.

Instalēšana pievieno arī tīmekļa lietotni Tailscale administratora konsolei.

### Cita tailnet sasniegšana

Tailscale vienlaikus ir vienā tailnet, tāpēc darba ierīču sasniegšana no mājas tailnet nozīmē pārslēgšanos turp un atpakaļ. Tilts jūs no tā izglābj. Tailscale panelī izvēlieties otru savienojumu un nospiediet `b` (vai tā tilta pogu), pierakstieties tajā pārlūkprogrammā, un tā ierīces atbild caur ssh adresē `<machine>.<tailnet>.local`, kamēr Tailscale paliek, kur ir:

```
ssh server.example.com.local
```

Tas aptver visu, kas iet caur ssh, piemēram, git, rsync, scp un attālos termināļus. Arī Git attālie repozitoriji, piemēram, `https://server.example.com/app.git`, darbojas standarta portā. Tā vietnes Chromium, Chrome un Brave atveras ar saviem nosaukumiem, piemēram, `https://server.example.com` vai ierīces `ts.net` nosaukumu, tiklīdz pārlūkprogramma pēc tilta izveides restartējas, ko Omarchy piedāvā izdarīt jūsu vietā. Kamēr tilts nedarbojas, šīs vietnes savienojas tieši, tāpēc tās joprojām atveras, kad pats Tailscale ir tajā tailnet. Tilts otrā tailnet parādās kā atsevišķa ierīce, kas nosaukta šīs ierīces vārdā ar `-bridge` galā, un tas sākas no jauna katrā pierakstīšanās reizē, līdz vēlreiz nospiežat `b`. Tas to izraksta, un ierīce paliek otrā tailnet ierīču sarakstā kā bezsaistē, līdz kāds to noņem administratora konsolē. Tā ierīces panelī parādās arī sadaļā Ierīces ar nosaukumu, ar kuru tās sasniedz ssh, un Taildrop tur darbojas ar jūsu paša ierīcēm abos virzienos: sūtiet tām failus no paneļa, un tas, ko tās nosūta tiltam, nonāk `~/Downloads` kā jebkas cits. Termināļa ekvivalents ir `omarchy tailscale bridge add|remove|list`.

## Citi VPN

Tailscale un NordVPN instalētāji atrodas sadaļā _Instalēšana > Pakalpojums_ (skatiet [komerciālās lietotnes un pakalpojumi](22-commercial-apps-services.md)). VPN, ko darba devējs vai pakalpojumu sniedzējs jums iedod kā konfigurācijas failu, izmantojat NetworkManager tieši no termināļa. Tīkla panelis VPN savienojumus nerāda, tāpēc arī to ieslēgšana un izslēgšana notiek tur.

**WireGuard** nekas nav jāinstalē. Ar jums iedoto `.conf` failu:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Savienojums tiek nosaukts faila vārdā. NetworkManager importētajam tunelim iespējo automātisko savienojumu. Savienojumam, ko vēlaties palaist manuāli, izpildiet `nmcli connection modify work connection.autoconnect no`. Glabājiet oriģinālo konfigurācijas failu privātu, jo tajā ir jūsu privātā atslēga.

**OpenVPN** vispirms vajadzīgs NetworkManager spraudnis, kas nav iepriekš instalēts:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` prasa lietotājvārdu un paroli, ja VPN tos vēlas. Arī `nmtui` var ieslēgt un izslēgt abus veidus sadaļā _Aktivizēt savienojumu_.

## Kad tas pārstāj darboties

Pirms restartēšanas mēģiniet restartēt tikai vainīgo daļu: Omarchy izvēlnē _Atjauninājumi > Aparatūra > Wi-Fi_. Skatiet [problēmu novēršana](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Lai pārbaudītu, vai Wi-Fi un Bluetooth aparatūra vispār darbojas, palaidiet `omarchy rollcall`. Skatiet [vai visa mana aparatūra darbojas?](50-troubleshooting.md#is-all-my-hardware-working).
