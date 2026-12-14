# Tīklošana

Lai pieslēgtos Wi-Fi, noklikšķiniet uz tīkla ikonas [augšējā joslā](09-the-top-bar.md) vai nospiediet `Super + Ctrl + N`. Šis panelis meklē Wi-Fi tīklus, rāda signāla stiprumu un izveido savienojumu. Ethernet nevajag neko: pievienojiet to, un tas darbojas.

Ja labprātāk paliekat terminālī, `nmtui` sniedz tās pašas vadīklas, un ir arī `omarchy network` komandu grupa, kas aprakstīta [tālāk](#networking-from-the-terminal). Aiz visa tā stāv NetworkManager, standarta Linux tīkla pakalpojums.

## Pieteikšanās viesnīcu un lidostu Wi-Fi tīklos

Viesnīcas, lidostas un kafejnīcas bieži ļauj pievienoties savam Wi-Fi, bet bloķē internetu, līdz esat pieteikušies vai tīmekļa lapā piekrituši to noteikumiem. Omarchy pamana, kad tīkls tā dara.

1. Pievienojieties tīklam kā parasti no tīkla paneļa (`Super + Ctrl + N`).
2. Tīkls ir atzīmēts kā _Nepieciešama pieteikšanās_, un panelī ir redzama poga _Pieteikties tīklā_. Noklikšķiniet uz tās.
3. Tīkla pieteikšanās lapa atveras mazā peldošā logā. Piesakieties vai piekrītiet noteikumiem.
4. Logs aizveras pats, tiklīdz esat tiešsaistē.

Ja izmantojat [Tailscale](#tailscale) izejas mezglu, Omarchy to aptur, kamēr piesakāties, jo pieteikšanās lapu caur tuneli nevar sasniegt, un ieslēdz to pašu izejas mezglu atpakaļ, tiklīdz esat tiešsaistē. Paziņojums pavēsta, kad tas izdara abus.

Ja panelī tā vietā ir rakstīts _Ierobežota interneta piekļuve_, tīkls nepiedāvā pieteikšanās lapu. Tas ir savienots, bet internets aiz tā neatbild.

## Wi-Fi kopīgošana

Tā vietā, lai skaļi nolasītu garu paroli, Omarchy izvēlnē (`Super + Space`) palaidiet _Iestatīšana > Tīkls > QR Code_, kamēr esat pieslēdzies Wi-Fi. Tas ekrānā parāda QR kodu, ko jebkura tālruņa kamera var noskenēt, lai pievienotos. Tas ir viens no tiem sīkumiem, ko izmantosiet biežāk, nekā gaidāt, tiklīdz zināsiet, ka tas tur ir.

Ja jums patiešām vajadzīga pati parole, `omarchy network password <interface>` to izdrukā.

## Darba un universitātes Wi-Fi

Eduroam vai darba Wi-Fi gadījumā ievērojiet savas iestādes Linux iestatīšanas norādījumus. Izmantojiet tās nodrošināto savienojuma profilu vai NetworkManager konfigurējiet tās norādīto autentifikācijas metodi, uzticamo sertifikātu un servera nosaukumu.

Omarchy tīkla panelis un tā Wi-Fi komanda var izveidot PEAP/MSCHAPv2 profilu no lietotājvārda un paroles frāzes. Abi servera sertifikāta iestatījumus atstāj tukšus, tāpēc jūsu dators nevar pārbaudīt, vai tīkls pieder jūsu iestādei.

## Slēptie tīkli

Tīkls, kas neizplata savu nosaukumu, sarakstā nebūs, tāpēc no termināļa pievienojieties tam pēc nosaukuma:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ja tiek prasīts, ievadiet Wi-Fi paroli. NetworkManager saglabā savienojumu nākamajai reizei.

## Statiska IP adrese Ethernet tīklā

Ethernet savu adresi saņem automātiski. Ja jums vajadzīga fiksēta adrese, piemēram, serverim vai tīklam bez DHCP, iestatiet to no termināļa:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` atjauno automātisko adresēšanu, un `omarchy network ethernet status` parāda savienojuma ātrumu un pašreizējo adresi. Ja DNS iestatāt ar `--dns`, vadu profils šo iestatījumu saglabā. Lai visā sistēmā atjaunotu automātisko DNS, izvēlieties _Iestatīšana > Tīkls > DNS > DHCP_.

## Tīklošana no termināļa

Visam, ko dara tīkla panelis, ir komanda, un to izmanto arī jūsu aģents:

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

Lielākajai daļai no tām pievienojiet `--json`, lai iegūtu izvadi, ko skripts var nolasīt.

## DNS

Omarchy izmanto jebkuru DNS, ko jūsu tīkls izsniedz ar DHCP. To varat ignorēt visam datoram sadaļā _Iestatīšana > Tīkls > DNS_, kur Cloudflare un Google ir viena klikšķa attālumā. Izvēlieties _Pielāgots_, lai ierakstītu savus serverus.

No termināļa `omarchy dns` izdrukā pašreizējo pakalpojumu sniedzēju, un `omarchy dns Cloudflare` iestata kādu no tiem.

## Wi-Fi joslas piesaistīšana

Ja jūsu maršrutētājs 2.4GHz, 5GHz un 6GHz liek zem viena tīkla nosaukuma, jūsu klēpjdators dažreiz pieķersies lēnajai joslai. `omarchy network band` parāda, kurā joslā atrodaties, un `omarchy network band 5` to piesaista. Izmantojiet `auto`, lai ļautu tam atkal izvēlēties pašam.

Tas piesaista joslu, nevis konkrētu piekļuves punktu, tāpēc jūs joprojām parasti pārceļojat starp APs.

## Cik ātrs tas ir?

_Palaišana > Ātruma tests > Tīkla ātruma tests_ mēra jūsu faktisko augšupielādes un lejupielādes ātrumu ar divām skalām. No termināļa tas ir `omarchy network speedtest down` vai `up`. Tas mēra pret Omarchy paša pakalpojumu un skaita tikai savas testa pārraides, tāpēc citas vienlaikus notiekošas lejupielādes var rezultātu palēnināt, bet netiek tam pieskaitītas. (Šajā izvēlnē blakus atrodas diska ātruma tests, ja salīdzināt otru vājo vietu.)

## Datora pārdēvēšana

Jūsu datora nosaukums ir tas, ko citi datori redz tīklā un Tailscale. Jūs to izvēlējāties iestatīšanas laikā, un to maināt ar _Iestatīšana > Tīkls > Resursdatora nosaukums_ Omarchy izvēlnē vai ar `omarchy setup hostname workshop` terminālī.

Nosaukumā var izmantot burtus, ciparus un defises, līdz 63 rakstzīmēm, un tas nevar sākties vai beigties ar defisi.

## Ugunsmūris

Ugunsmūris pēc noklusējuma ir ieslēgts un bloķē visu ienākošo datplūsmu ar vienu izņēmumu: ports 53317, lai LocalSend failu kopīgošana (skatiet [GUIs](20-guis.md)) darbotos uzreiz.

SSH, kas paredzēts attālinātai pieteikšanai šajā datorā, ir izslēgts, līdz to ieslēdzat ar _Iestatīšana > Drošība > SSH > Atļaut SSH pieteikšanos_, kas palaiž pakalpojumu, atver portu 22 ar ātruma ierobežojumu pret brutāla spēka uzbrukumiem un autorizē atslēgu. Docker arī ir stingri ierobežots, tāpēc konteineri nevar nejauši atklāt sevi pasaulei. Visu stāstu skatiet sadaļā [drošība](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) ir mesh VPN, kas padara visu jūsu datoru un serveru sasniegšanu internetā vienkāršu un drošu. Instalējiet to ar _Instalēšana > Pakalpojums > Tailscale_.

Tas sniedz jums Tailscale paneli augšējā joslā, kas pievieno un atvieno jūsu tailnet (Tailscale nosaukums jūsu privātajam datoru tīklam), pārslēdz kontus un izvēlas izejas mezglu. Šajā sarakstā parādās gan jūsu pašu datori, gan Mullvad reģioni.

Panelis arī ļauj pārlūkot jūsu datorus, un tieši tur atrodas Taildrop, Tailscale failu sūtīšana:

| Taustiņš | Atlasītajā datorā |
| --- | --- |
| `s` | Nosūtīt tam failus |
| `c` | Kopēt tā IP |
| `n` | Kopēt tā nosaukumu |
| `d` | Kopēt tā pilno DNS nosaukumu |

Termināļa ekvivalents ir `omarchy tailscale send <machine> [file...]`. Jums nosūtītie faili automātiski nonāk `~/Downloads`, un paziņojums par pienākšanu gaida, līdz noklikšķināt, lai to atvērtu, vai to noraidāt, tāpēc fails, kas pienāk, kamēr esat prom, joprojām būs tur, kad atgriezīsieties.

Instalēšana pievieno arī tīmekļa lietotni Tailscale administratora konsolei.

## Citi VPN

Tailscale un NordVPN ir instalētāji sadaļā _Instalēšana > Pakalpojums_ (skatiet [komerciālās lietotnes un pakalpojumi](22-commercial-apps-services.md)). VPN, ko darba devējs vai pakalpojumu sniedzējs jums iedod kā konfigurācijas failu, jūs izmantojat NetworkManager tieši no termināļa. Tīkla panelis VPN savienojumus neuzskaita, tāpēc to ieslēgšana un izslēgšana arī notiek tur.

**WireGuard** nekas nav jāinstalē. Ar jums iedoto `.conf` failu:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Savienojums tiek nosaukts faila vārdā. NetworkManager importētajam tunelim iespējo automātisko savienojumu. Savienojumam, ko vēlaties palaist manuāli, izpildiet `nmcli connection modify work connection.autoconnect no`. Oriģinālo konfigurācijas failu glabājiet privāti, jo tas satur jūsu privāto atslēgu.

**OpenVPN** vispirms vajadzīgs NetworkManager spraudnis, kas nav iepriekš instalēts:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` prasa lietotājvārdu un paroli, ja VPN tos vēlas. `nmtui` arī var ieslēgt un izslēgt abus veidus sadaļā _Aktivizēt savienojumu_.

## Kad tas pārstāj darboties

Pirms pārstartēšanas mēģiniet atsevišķi restartēt vainīgo daļu: _Atjaunināšana > Aparatūra > Wi-Fi_ Omarchy izvēlnē. Skatiet [problēmu novēršana](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Lai pārbaudītu, vai Wi-Fi un Bluetooth aparatūra vispār darbojas, izpildiet `omarchy rollcall`. Skatiet [vai visa mana aparatūra darbojas?](50-troubleshooting.md#is-all-my-hardware-working).
