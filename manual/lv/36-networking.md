# Tīklošana

Lai pieslēgtos Wi-Fi, noklikšķiniet uz tīkla ikonas [augšējā joslā](09-the-top-bar.md) vai nospiediet `Super + Ctrl + N`. Šis panelis meklē Wi-Fi tīklus, rāda signāla stiprumu un izveido savienojumu. Ethernet nekas nav vajadzīgs: vienkārši pievienojiet kabeli, un tas darbojas.

Ja labprātāk paliekat terminālī, `nmtui` piedāvā tās pašas vadīklas, un ir arī `omarchy network` komandu grupa, kas aprakstīta [tālāk](#networking-from-the-terminal). Aiz visa tā stāv NetworkManager, standarta Linux tīklošanas pakalpojums.

## Pierakstīšanās viesnīcu un lidostu Wi-Fi

Viesnīcas, lidostas un kafejnīcas bieži ļauj pievienoties savam Wi-Fi, bet bloķē internetu, līdz esat pierakstījies vai piekritis noteikumiem tīmekļa lapā. Omarchy pamana, kad tīkls tā dara.

1. Pievienojieties tīklam kā parasti no tīkla paneļa (`Super + Ctrl + N`).
2. Tīkls ir atzīmēts kā _Nepieciešama pierakstīšanās_, un panelī ir redzama poga _Pierakstīties tīklā_. Noklikšķiniet uz tās.
3. Tīkla pierakstīšanās lapa atveras nelielā peldošā logā. Pierakstieties vai piekrītiet noteikumiem.
4. Logs aizveras pats, tiklīdz esat tiešsaistē.

Ja izmantojat [Tailscale](#tailscale) izejas mezglu, Omarchy to pauzē, kamēr pierakstāties, jo pierakstīšanās lapu nevar sasniegt caur tuneli, un ieslēdz to pašu izejas mezglu atpakaļ, tiklīdz esat tiešsaistē. Paziņojums informē jūs, kad tas dara abus.

Ja panelī tā vietā ir rakstīts _Ierobežota piekļuve internetam_, tīkls nepiedāvā nevienu pierakstīšanās lapu. Tas ir savienots, bet internets aiz tā neatbild.

## Wi-Fi kopīgošana

Tā vietā, lai skaļi nolasītu garu paroli, kamēr esat Wi-Fi tīklā, Omarchy izvēlnē (`Super + Space`) palaidiet _Iestatīšana > Tīkls > QR kods_. Tas ekrānā parāda QR kodu, ko jebkura tālruņa kamera var noskenēt, lai pievienotos. Tā ir viena no tām lietām, ko izmantosiet biežāk, nekā gaidāt, tiklīdz zināt, ka tā tur ir.

Ja jums patiešām ir vajadzīga pati parole, `omarchy network password <interface>` to izdrukā.

## Darba un universitātes Wi-Fi

Eduroam vai darba Wi-Fi gadījumā izpildiet savas iestādes Linux iestatīšanas norādījumus. Izmantojiet tās nodrošināto savienojuma profilu vai NetworkManager konfigurējiet tās norādīto autentifikācijas metodi, uzticamo sertifikātu un servera nosaukumu.

Omarchy tīkla panelis un tā Wi-Fi komanda var izveidot PEAP/MSCHAPv2 profilu no lietotājvārda un paroles. Abi atstāj servera sertifikāta iestatījumus tukšus, tāpēc jūsu dators nevar pārbaudīt, vai tīkls pieder jūsu iestādei.

## Slēptie tīkli

Tīkls, kas nepārraida savu nosaukumu, sarakstā nebūs, tāpēc jūs pievienojaties tam pēc nosaukuma no termināļa:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ja tiek prasīts, ievadiet Wi-Fi paroli. NetworkManager saglabā savienojumu nākamajai reizei.

## Statiska IP adrese Ethernet tīklā

Ethernet savu adresi iegūst automātiski. Ja jums ir vajadzīga fiksēta adrese, piemēram, serverim vai tīklam bez DHCP, iestatiet to no termināļa:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` atjauno automātisko adresēšanu, un `omarchy network ethernet status` rāda savienojuma ātrumu un pašreizējo adresi. Ja iestatāt DNS ar `--dns`, vadu profils šo iestatījumu saglabā. Lai visā sistēmā atjaunotu automātisko DNS, izvēlieties _Iestatīšana > Tīkls > DNS > DHCP_.

## Tīklošana no termināļa

Visam, ko dara tīkla panelis, ir komanda, ko izmanto arī jūsu aģents:

| Komanda | Ko tā dara |
| --- | --- |
| `omarchy network wifi status` | Radio, savienojums, signāls, josla un IP |
| `omarchy network wifi list --rescan` | Tuvumā esošie tīkli (`--known` saglabātajiem) |
| `omarchy network wifi connect <ssid>` | Pievienoties tīklam |
| `omarchy network wifi disconnect` | Atvienoties no pašreizējā tīkla |
| `omarchy network wifi forget <ssid>` | Dzēst saglabātu tīklu |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi radio |
| `omarchy network ethernet status` | Vadu saskarnes, savienojuma ātrums un IP |
| `omarchy network ethernet static`, `dhcp` | Fiksēta vai automātiska adrese |

Pievienojiet `--json` lielākajai daļai no tām, lai iegūtu izvadi, ko var nolasīt skripts.

## DNS

Omarchy izmanto jebkuru DNS, ko jūsu tīkls izsniedz, izmantojot DHCP. To varat ignorēt visai ierīcei sadaļā _Iestatīšana > Tīkls > DNS_, kur Cloudflare un Google ir viena klikšķa attālumā. Izvēlieties _Pielāgots_, lai ievadītu savus serverus.

No termināļa `omarchy dns` izdrukā pašreizējo pakalpojumu sniedzēju, un `omarchy dns Cloudflare` iestata kādu no tiem.

## Wi-Fi joslas fiksēšana

Ja jūsu maršrutētājs 2.4GHz, 5GHz un 6GHz ievieto ar vienu un to pašu tīkla nosaukumu, jūsu klēpjdators dažreiz pieķersies lēnajai joslai. `omarchy network band` rāda, kurā joslā esat, un `omarchy network band 5` to fiksē. Izmantojiet `auto`, lai tas atkal izvēlētos pats.

Tas fiksē joslu, nevis konkrētu piekļuves punktu, tāpēc jūs turpināt normāli pārslēgties starp AP.

## Cik ātrs tas ir?

_Palaišana > Ātruma tests > Tīkla ātruma tests_ mēra jūsu faktisko augšupielādes un lejupielādes ātrumu ar diviem rādītājiem. No termināļa tas ir `omarchy network speedtest down` vai `up`. Tas veic mērījumus, izmantojot Omarchy paša pakalpojumu, un skaita tikai savas testa pārsūtīšanas, tāpēc citas vienlaikus notiekošas lejupielādes var palēnināt rezultātu, bet netiek tam pieskaitītas. (Ja salīdzināt otru sašaurinājumu, blakus šajā izvēlnē atrodas diska ātruma tests.)

## Datora pārdēvēšana

Jūsu datora nosaukums ir tas, ko citi datori redz tīklā un Tailscale. Jūs to izvēlējāties iestatīšanas laikā, un jūs to maināt Omarchy izvēlnē ar _Iestatīšana > Tīkls > Resursdatora nosaukums_ vai terminālī ar `omarchy setup hostname workshop`.

Nosaukumā var izmantot burtus, ciparus un defises, līdz 63 rakstzīmēm, un tas nevar sākties vai beigties ar defisi.

## Ugunsmūris

Ugunsmūris pēc noklusējuma ir ieslēgts un bloķē visu ienākošo datplūsmu ar vienu izņēmumu: ports 53317, tāpēc LocalSend failu kopīgošana (skatiet [grafiskās saskarnes](20-guis.md)) darbojas uzreiz, bez papildu iestatīšanas.

SSH, lai attālināti pieteiktos šajā datorā, ir izslēgts, līdz to ieslēdzat ar _Iestatīšana > Drošība > SSH > Atļaut SSH pieteikšanos_, kas palaiž pakalpojumu, atver 22. portu, ierobežojot mēģinājumu biežumu aizsardzībai pret brutāla spēka uzbrukumiem, un autorizē atslēgu. Arī Docker ir ierobežots, tāpēc konteineri nevar nejauši atklāt sevi pasaulei. Pilnu stāstu skatiet sadaļā [drošība](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) ir mesh VPN, kas padara visu jūsu datoru un serveru sasniegšanu internetā vienkāršu un drošu. Instalējiet to ar _Instalēšana > Pakalpojums > Tailscale_.

Tas augšējā joslā nodrošina Tailscale paneli, kas savieno un atvieno jūsu tailnet (Tailscale apzīmējums jūsu privātajam datoru tīklam), pārslēdz kontus un izvēlas izejas mezglu. Šajā sarakstā parādās gan jūsu pašu datori, gan Mullvad reģioni.

Panelis arī ļauj pārlūkot jūsu datorus, un tieši tur atrodas Taildrop, Tailscale failu sūtīšanas funkcija:

| Taustiņš | Atlasītajā datorā |
| --- | --- |
| `s` | Sūtīt tam failus |
| `c` | Kopēt tā IP |
| `n` | Kopēt tā nosaukumu |
| `d` | Kopēt tā pilno DNS nosaukumu |

Termināļa ekvivalents ir `omarchy tailscale send <machine> [file...]`. Jums nosūtītie faili automātiski nonāk `~/Downloads`, un paziņojums par pienākšanu gaida, līdz noklikšķināt, lai to atvērtu, vai noraidāt to, tāpēc fails, kas pienāk, kamēr esat prom, joprojām būs tur, kad atgriezīsieties.

Instalējot to, tiek pievienota arī tīmekļa lietotne Tailscale administrēšanas konsolei.

### Piekļuve citam tailnet

Tailscale vienlaikus ir tikai vienā tailnet, tāpēc darba datoru sasniegšana no mājas tailnet nozīmē pārslēgšanos turp un atpakaļ. Tilts jūs no tā pasargā. Tailscale panelī izvēlieties otru savienojumu un nospiediet `b` (vai tā tilta pogu), pierakstieties tajā pārlūkprogrammā, un tā datori atbild, izmantojot ssh, adresē `<machine>.<tailnet>.local`, kamēr Tailscale paliek tur, kur tas ir:

```
ssh server.example.com.local
```

Tas attiecas uz visu, kas notiek, izmantojot ssh, piemēram, git, rsync, scp un attālos termināļus. Arī Git attālās krātuves, piemēram, `https://server.example.com/app.git`, darbojas standarta portā. Tā datoru vietnes Chromium, Chrome un Brave atveras ar saviem nosaukumiem, piemēram, `https://server.example.com` vai datora `ts.net` nosaukumu, tiklīdz pārlūkprogramma pēc tilta izveides restartējas, ko Omarchy piedāvā izdarīt jūsu vietā. Kamēr tilts nedarbojas, šīs vietnes veido savienojumu tieši, tāpēc tās joprojām atveras, kad pats Tailscale ir šajā tailnet. Tilts otrā tailnet parādās kā atsevišķs dators, kas nosaukts šī datora vārdā ar `-bridge` galā, un tas startē no jauna pie katras pieteikšanās, līdz vēlreiz nospiežat `b`. Tas to izraksta, kā rezultātā tas otrā tailnet datoru sarakstā paliek kā bezsaistē, līdz kāds to noņem administrēšanas konsolē. Tā datori panelī parādās arī sadaļā Datori ar nosaukumu, ar kuru ssh tos sasniedz, un Taildrop tur darbojas ar jūsu pašu ierīcēm abos virzienos: sūtiet tām failus no paneļa, un tas, ko tās nosūta tiltam, nonāk `~/Downloads` tāpat kā jebkas cits. Termināļa ekvivalents ir `omarchy tailscale bridge add|remove|list`.

## Citi VPN

Tailscale un NordVPN ir instalētāji sadaļā _Instalēšana > Pakalpojums_ (skatiet [komerciālās lietotnes un pakalpojumus](22-commercial-apps-services.md)). VPN, ko darba devējs vai pakalpojumu sniedzējs jums nodod kā konfigurācijas failu, jūs izmantojat NetworkManager tieši no termināļa. Tīkla panelī VPN savienojumi nav uzskaitīti, tāpēc arī to ieslēgšana un izslēgšana notiek tur.

**WireGuard** nekas nav jāinstalē. Ar jums iedoto `.conf` failu:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Savienojums tiek nosaukts faila vārdā. NetworkManager importētajam tunelim iespējo automātisku savienojumu. Savienojumam, ko vēlaties startēt manuāli, palaidiet `nmcli connection modify work connection.autoconnect no`. Oriģinālo konfigurācijas failu glabājiet privāti, jo tas satur jūsu privāto atslēgu.

**OpenVPN** vispirms ir vajadzīgs NetworkManager spraudnis, kas nav iepriekš instalēts:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` prasa lietotājvārdu un paroli, ja VPN tos vēlas. Arī `nmtui` var ieslēgt vai izslēgt jebkuru no abiem veidiem sadaļā _Aktivizēt savienojumu_.

## Kad tas pārstāj darboties

Pirms pārstartēšanas mēģiniet restartēt tikai traucējošo daļu atsevišķi: Omarchy izvēlnē _Atjaunināšana > Aparatūra > Wi-Fi_. Skatiet [problēmu novēršanu](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Lai pārbaudītu, vai Wi-Fi un Bluetooth aparatūra vispār darbojas, palaidiet `omarchy rollcall`. Skatiet [vai visa mana aparatūra darbojas?](50-troubleshooting.md#is-all-my-hardware-working).
