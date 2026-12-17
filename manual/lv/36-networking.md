# Tīklošana

Lai pieslēgtos Wi-Fi, noklikšķiniet uz tīkla ikonas [augšējā joslā](09-the-top-bar.md) vai nospiediet `Super + Ctrl + N`. Šis panelis meklē Wi-Fi tīklus, rāda signāla stiprumu un izveido savienojumu. Ethernet gadījumā nekas nav jādara: vienkārši pievienojiet to, un viss darbojas.

Ja labprātāk paliekat terminālī, `nmtui` piedāvā tās pašas vadīklas, un ir arī `omarchy network` komandu grupa, kas aprakstīta [zemāk](#networking-from-the-terminal). Aiz visa tā stāv NetworkManager, standarta Linux tīklošanas pakalpojums.

## Pierakstīšanās viesnīcu un lidostu Wi-Fi

Viesnīcas, lidostas un kafejnīcas bieži ļauj pievienoties savam Wi-Fi, bet bloķē internetu, līdz tīmekļa lapā esat pierakstījušies vai piekrituši to noteikumiem. Omarchy pamana, kad tīkls tā dara.

1. Kā parasti pievienojieties tīklam no tīkla paneļa (`Super + Ctrl + N`).
2. Tīkls ir atzīmēts kā _Sign-in required_, un panelī ir redzama poga _Sign into network_. Noklikšķiniet uz tās.
3. Nelielā peldošā logā atveras tīkla pierakstīšanās lapa. Pierakstieties vai piekrītiet noteikumiem.
4. Tiklīdz esat tiešsaistē, logs aizveras pats.

Ja lietojat [Tailscale](#tailscale) izejas mezglu, Omarchy to uz pierakstīšanās laiku aptur, jo pierakstīšanās lapu caur tuneli nevar sasniegt, un ieslēdz to pašu izejas mezglu atpakaļ, tiklīdz esat tiešsaistē. Paziņojums jums par to paziņo abos gadījumos.

Ja panelī tā vietā ir rakstīts _Limited internet access_, tīkls nepiedāvā nevienu pierakstīšanās lapu. Savienojums ir izveidots, bet internets aiz tā neatbild.

## Wi-Fi kopīgošana

Tā vietā, lai garu paroli skaļi lasītu priekšā, kamēr esat Wi-Fi tīklā, Omarchy izvēlnē (`Super + Space`) palaidiet _Setup > Network > QR Code_. Tad ekrānā parādās QR kods, ko jebkura tālruņa kamera var noskenēt, lai pievienotos. Tas ir viens no tiem sīkumiem, ko izmantosiet biežāk, nekā gaidāt, tiklīdz zināsiet, ka tas tur ir.

Ja jums patiešām vajag pašu paroli, `omarchy network password <interface>` to izdrukā.

## Darba un universitātes Wi-Fi

Lai pieslēgtos eduroam vai darba Wi-Fi, ievērojiet savas iestādes Linux iestatīšanas norādījumus. Izmantojiet tās nodrošināto savienojuma profilu vai NetworkManager iestatiet tās norādīto autentifikācijas metodi, uzticamo sertifikātu un servera nosaukumu.

Omarchy tīkla panelis un tā Wi-Fi komanda var izveidot PEAP/MSCHAPv2 profilu no lietotājvārda un paroles frāzes. Abi atstāj servera sertifikāta iestatījumus tukšus, tāpēc jūsu dators nevar pārbaudīt, vai tīkls patiešām pieder jūsu iestādei.

## Slēptie tīkli

Tīkls, kas neraida savu nosaukumu, sarakstā nebūs, tāpēc pievienojieties tam pēc nosaukuma no termināļa:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ja tiek prasīts, ievadiet Wi-Fi paroli. NetworkManager saglabā savienojumu nākamajai reizei.

## Statiska IP adrese Ethernet tīklā

Ethernet adresi saņem automātiski. Ja jums vajag fiksētu adresi, piemēram, serverim vai tīklā bez DHCP, iestatiet to no termināļa:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` atjauno automātisko adresēšanu, un `omarchy network ethernet status` parāda savienojuma ātrumu un pašreizējo adresi. Ja DNS iestatāt ar `--dns`, vadu profils šo iestatījumu saglabā. Lai visā sistēmā atjaunotu automātisku DNS, izvēlieties _Setup > Network > DNS > DHCP_.

## Tīklošana no termināļa

Visam, ko dara tīkla panelis, ir sava komanda, kas ir arī tas, ko izmanto jūsu aģents:

| Komanda | Ko tā dara |
| --- | --- |
| `omarchy network wifi status` | Radio, savienojums, signāls, josla un IP |
| `omarchy network wifi list --rescan` | Tuvējie tīkli (`--known` saglabātajiem) |
| `omarchy network wifi connect <ssid>` | Pievienoties tīklam |
| `omarchy network wifi disconnect` | Atvienoties no pašreizējā tīkla |
| `omarchy network wifi forget <ssid>` | Dzēst saglabātu tīklu |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi radio |
| `omarchy network ethernet status` | Vadu saskarnes, savienojuma ātrums un IP |
| `omarchy network ethernet static`, `dhcp` | Fiksēta vai automātiska adrese |

Pievienojiet `--json` lielākajai daļai no tām, lai iegūtu izvadi, ko var nolasīt skripts.

## DNS

Omarchy izmanto jebkuru DNS, ko jūsu tīkls izsniedz ar DHCP. To visam datoram varat mainīt sadaļā _Setup > Network > DNS_, kur Cloudflare un Google ir viena klikšķa attālumā. Izvēlieties _Custom_, lai ievadītu savus serverus.

No termināļa `omarchy dns` izdrukā pašreizējo pakalpojumu sniedzēju, un `omarchy dns Cloudflare` tādu iestata.

## Wi-Fi joslas piesaistīšana

Ja jūsu maršrutētājs 2.4GHz, 5GHz un 6GHz tīklus piedāvā ar vienu un to pašu tīkla nosaukumu, jūsu klēpjdators dažkārt pieķersies lēnajam. `omarchy network band` parāda, kurā joslā esat, un `omarchy network band 5` to piesaista. Izmantojiet `auto`, lai tas atkal izvēlētos pats.

Tas piesaista joslu, nevis konkrētu piekļuves punktu, tāpēc jūs kā parasti turpināt pārslēgties starp AP.

## Cik ātrs tas ir?

_Trigger > Speed Test > Network Speed Test_ ar diviem rādītājiem mēra jūsu faktisko augšupielādes un lejupielādes ātrumu. No termināļa tā ir komanda `omarchy network speedtest down` vai `up`. Tas mēra ātrumu pret Omarchy paša pakalpojumu un skaita tikai savas testa pārraides, tāpēc citas vienlaikus notiekošas lejupielādes var rezultātu palēnināt, bet netiek tam pieskaitītas. (Ja salīdzināt otru sašaurinājumu, tajā pašā izvēlnē blakus atrodas diska ātruma tests.)

## Datora pārdēvēšana

Jūsu datora nosaukums ir tas, ko pārējie datori redz tīklā un Tailscale. Jūs to izvēlējāties iestatīšanas laikā, un to maināt Omarchy izvēlnē ar _Setup > Network > Hostname_ vai terminālī ar `omarchy setup hostname workshop`.

Nosaukumā var būt burti, cipari un defises, līdz 63 rakstzīmēm, un tas nedrīkst sākties vai beigties ar defisi.

## Ugunsmūris

Ugunsmūris pēc noklusējuma ir ieslēgts un bloķē visu ienākošo datplūsmu ar vienu izņēmumu: ports 53317, lai LocalSend failu kopīgošana (skatiet [grafiskās saskarnes](20-guis.md)) darbotos uzreiz.

SSH, kas paredzēts, lai attālināti pierakstītos šajā datorā, ir izslēgts, līdz to ieslēdzat ar _Setup > Security > SSH > Allow SSH Logins_, kas palaiž pakalpojumu, atver 22. portu ar ierobežotu mēģinājumu skaitu pret brutāla spēka uzbrukumiem un autorizē atslēgu. Arī Docker ir ierobežots, tāpēc konteineri nevar nejauši atklāt sevi pasaulei. Visu stāstu skatiet sadaļā [drošība](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) ir mesh VPN, kas padara visu jūsu datoru un serveru sasniegšanu internetā vienkāršu un drošu. Instalējiet to ar _Install > Service > Tailscale_.

Tas augšējā joslā pievieno Tailscale paneli, kas savieno un atvieno jūsu tailnet (Tailscale nosaukums jūsu privātajam datoru tīklam), pārslēdz kontus un izvēlas izejas mezglu. Šajā sarakstā parādās gan jūsu pašu datori, gan Mullvad reģioni.

Panelī varat arī pārlūkot savus datorus, un tieši tur atrodas Taildrop, Tailscale failu sūtīšana:

| Taustiņš | Ar atlasīto datoru |
| --- | --- |
| `s` | Nosūtīt tam failus |
| `c` | Kopēt tā IP |
| `n` | Kopēt tā nosaukumu |
| `d` | Kopēt tā pilno DNS nosaukumu |

Termināļa ekvivalents ir `omarchy tailscale send <machine> [file...]`. Jums nosūtītie faili automātiski nonāk `~/Downloads`, un paziņojums par pienākšanu gaida, līdz to noklikšķināt, lai atvērtu, vai noraidāt, tāpēc fails, kas pienāk jūsu prombūtnes laikā, joprojām būs tur, kad atgriezīsieties.

Instalējot to, tiek pievienota arī tīmekļa lietotne Tailscale administrēšanas konsolei.

### Cita tailnet sasniegšana

Tailscale vienlaikus ir tikai vienā tailnet, tāpēc darba datoru sasniegšana no mājas tailnet nozīmē pārslēgšanos šurpu turpu. Tilts jums to ietaupa. Tailscale panelī izvēlieties otru savienojumu un nospiediet `b` (vai tā tilta pogu), pierakstieties tajā pārlūkprogrammā, un tā datori atbildēs ar ssh adresē `<machine>.<tailnet>.local`, kamēr Tailscale paliek, kur tas ir:

```
ssh server.example.com.local
```

Tas attiecas uz visu, kas notiek caur ssh, piemēram, git, rsync, scp un attālinātajiem termināļiem. Tā vietnes Chromium, Chrome un Brave atveras ar saviem nosaukumiem, piemēram, `https://server.example.com` vai datora `ts.net` nosaukumu, tiklīdz pēc tilta izveides pārlūkprogramma restartējas, ko Omarchy piedāvā izdarīt jūsu vietā. Kamēr tilts nedarbojas, šīs vietnes pieslēdzas tieši, tāpēc tās joprojām atveras, kad pats Tailscale ir tajā tailnet. Tilts otrā tailnet parādās kā atsevišķs dators, kas nosaukts šī datora vārdā ar `-bridge` galā, un tas palaižas no jauna pie katras pierakstīšanās, līdz vēlreiz nospiežat `b`. Tas to izraksta, kā rezultātā tas otrā tailnet datoru sarakstā paliek kā bezsaistē esošs, līdz kāds to noņem administrēšanas konsolē. Tā datori panelī parādās arī sadaļā Machines ar nosaukumu, ar kuru tos sasniedz ssh, un Taildrop tur darbojas ar jūsu pašu ierīcēm abos virzienos: sūtiet tām failus no paneļa, un tas, ko tās nosūta tiltam, nonāk `~/Downloads` kā jebkas cits. Termināļa ekvivalents ir `omarchy tailscale bridge add|remove|list`.

## Citi VPN

Tailscale un NordVPN ir instalētāji sadaļā _Install > Service_ (skatiet [komerciālās lietotnes un pakalpojumi](22-commercial-apps-services.md)). VPN, ko darba devējs vai pakalpojumu sniedzējs jums iedod kā konfigurācijas failu, izmantojiet NetworkManager tieši no termināļa. Tīkla panelī VPN savienojumi nav uzskaitīti, tāpēc arī to ieslēgšana un izslēgšana notiek tur.

**WireGuard** nekas nav jāinstalē. Ar jums iedoto `.conf` failu:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Savienojums tiek nosaukts faila vārdā. NetworkManager importētajam tunelim iespējo automātisku savienojumu. Savienojumam, ko vēlaties palaist manuāli, izpildiet `nmcli connection modify work connection.autoconnect no`. Turiet sākotnējo konfigurācijas failu privātu, jo tajā ir jūsu privātā atslēga.

**OpenVPN** vispirms vajag NetworkManager spraudni, kas nav iepriekš instalēts:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` prasa lietotājvārdu un paroli, ja VPN tos vēlas. Arī `nmtui` var ieslēgt un izslēgt abu veidu savienojumus sadaļā _Activate a connection_.

## Kad tas pārstāj darboties

Pirms restartēšanas mēģiniet atsevišķi restartēt tikai vainīgo daļu: Omarchy izvēlnē _Update > Hardware > Wi-Fi_. Skatiet [problēmu novēršana](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Lai pārbaudītu, vai Wi-Fi un Bluetooth aparatūra vispār darbojas, izpildiet `omarchy rollcall`. Skatiet [vai visa mana aparatūra darbojas?](50-troubleshooting.md#is-all-my-hardware-working).
