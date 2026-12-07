# Tīkls

Lai izveidotu savienojumu ar Wi-Fi, noklikšķiniet uz tīkla ikonas [augšējā joslā](09-the-top-bar.md) vai nospiediet `Super + Ctrl + N`. Tajā panelī tiek meklēti Wi-Fi tīkli, parādīts signāla stiprums un izveidots savienojums. Ethernet nekas nav nepieciešams: pievienojiet kabeli, un tas darbojas.

Ja labāk vēlaties palikt terminālī, `nmtui` sniedz tās pašas vadīklas, un ir arī `omarchy network` komandu grupa, kas aprakstīta [tālāk](#networking-from-the-terminal). Aiz visa tā stāv NetworkManager, standarta Linux tīklošanas pakalpojums.

## Pieslēgšanās viesnīcu un lidostu Wi-Fi

Viesnīcas, lidostas un kafejnīcas bieži ļauj pievienoties savam Wi-Fi, bet bloķē internetu, līdz esat pieslēdzies vai piekritis to noteikumiem tīmekļa lapā. Omarchy pamana, kad tīkls tā dara.

1. Pievienojieties tīklam kā parasti no tīkla paneļa (`Super + Ctrl + N`).
2. Tīkls ir atzīmēts kā _Nepieciešama pieslēgšanās_, un panelī ir redzama poga _Pieslēgties tīklam_. Noklikšķiniet uz tās.
3. Tīkla pieslēgšanās lapa atveras nelielā peldošā logā. Pieslēdzieties vai piekrītiet noteikumiem.
4. Logs aizveras pats, tiklīdz esat tiešsaistē.

Ja izmantojat [Tailscale](#tailscale) izejas mezglu, Omarchy to aptur, kamēr pieslēdzaties, jo pieslēgšanās lapu nevar sasniegt caur tuneli, un ieslēdz to pašu izejas mezglu atpakaļ, tiklīdz esat tiešsaistē. Paziņojums informē jūs, kad tas dara abus.

Ja panelī tā vietā ir rakstīts _Ierobežota interneta piekļuve_, tīklam nav pieslēgšanās lapas, ko piedāvāt. Tas ir savienots, bet internets aiz tā neatbild.

## Wi-Fi koplietošana

Tā vietā, lai skaļi lasītu garu paroli, palaidiet _Iestatīšana > Tīkls > QR kods_ Omarchy izvēlnē (`Super + Space`), kamēr esat savienots ar Wi-Fi. Tādējādi ekrānā tiek parādīts QR kods, ko jebkura tālruņa kamera var skenēt, lai pievienotos. Tā ir viena no tām lietām, ko izmantosiet biežāk, nekā gaidāt, tiklīdz zināsiet, ka tā tur ir.

Ja jums patiešām ir nepieciešama pati parole, `omarchy network password <interface>` to izdrukā.

## Darba un universitātes Wi-Fi

Lai izmantotu eduroam vai darba Wi-Fi, ievērojiet savas iestādes Linux iestatīšanas norādījumus. Izmantojiet tās sniegto savienojuma profilu vai konfigurējiet NetworkManager tās norādīto autentifikācijas metodi, uzticamo sertifikātu un servera nosaukumu.

Omarchy tīkla panelis un tā Wi-Fi komanda var izveidot PEAP/MSCHAPv2 profilu no lietotājvārda un ieejas frāzes. Abi atstāj servera sertifikāta iestatījumus tukšus, tāpēc jūsu dators nevar pārbaudīt, vai tīkls pieder jūsu iestādei.

## Slēptie tīkli

Tīkls, kas nepārraida savu nosaukumu, sarakstā nebūs, tāpēc pievienojieties tam pēc nosaukuma no termināļa:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ja tiek prasīts, ievadiet Wi-Fi paroli. NetworkManager saglabā savienojumu nākamajai reizei.

## Statiska IP adrese Ethernet tīklā

Ethernet adresi saņem automātiski. Ja jums nepieciešama fiksēta adrese, piemēram, serverim vai tīklam bez DHCP, iestatiet to no termināļa:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` atjauno automātisko adresēšanu, un `omarchy network ethernet status` parāda saites ātrumu un pašreizējo adresi. Ja iestatāt DNS ar `--dns`, vadu profils saglabā šo iestatījumu. Lai atjaunotu automātisko DNS visā sistēmā, izvēlieties _Iestatīšana > Tīkls > DNS > DHCP_.

## Tīklošana no termināļa

Visam, ko dara tīkla panelis, ir komanda, ko izmanto arī jūsu aģents:

| Komanda | Ko tā dara |
| --- | --- |
| `omarchy network wifi status` | Radio, savienojums, signāls, josla un IP |
| `omarchy network wifi list --rescan` | Tuvumā esošie tīkli (`--known`, lai redzētu saglabātos) |
| `omarchy network wifi connect <ssid>` | Pievienoties tīklam |
| `omarchy network wifi disconnect` | Pamest pašreizējo tīklu |
| `omarchy network wifi forget <ssid>` | Dzēst saglabātu tīklu |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi radio |
| `omarchy network ethernet status` | Vadu saskarnes, saites ātrums un IP |
| `omarchy network ethernet static`, `dhcp` | Fiksēta vai automātiska adrese |

Pievienojiet `--json` lielākajai daļai no tām, lai iegūtu izvadi, ko skripts var nolasīt.

## DNS

Omarchy izmanto jebkuru DNS, ko jūsu tīkls izsniedz, izmantojot DHCP. To varat ignorēt visai iekārtai sadaļā _Iestatīšana > Tīkls > DNS_, kur Cloudflare un Google ir viena klikšķa attālumā. Izvēlieties _Pielāgots_, lai ievadītu savus serverus.

No termināļa `omarchy dns` izdrukā pašreizējo pakalpojumu sniedzēju, un `omarchy dns Cloudflare` iestata vienu.

## Wi-Fi joslas piesaiste

Ja jūsu maršrutētājs 2.4GHz, 5GHz un 6GHz ievieto ar vienu un to pašu tīkla nosaukumu, jūsu klēpjdators dažreiz pieķersies lēnajai joslai. `omarchy network band` parāda, kurā joslā atrodaties, un `omarchy network band 5` to piesaista. Izmantojiet `auto`, lai ļautu tai atkal izvēlēties pašai.

Tas piesaista joslu, nevis konkrētu piekļuves punktu, tāpēc jūs turpināt normāli pārvietoties starp APs.

## Cik ātrs tas ir?

_Palaišana > Ātruma tests > Tīkla ātruma tests_ mēra jūsu faktisko augšupielādes un lejupielādes ātrumu ar ciparnīcu pāri. No termināļa tas ir `omarchy network speedtest down` vai `up`. Tas mēra, izmantojot Omarchy paša pakalpojumu, un skaita tikai savas testa pārsūtīšanas, tāpēc citas lejupielādes, kas darbojas vienlaikus, var palēnināt rezultātu, bet netiek tam pieskaitītas. (Ja salīdzināt otru sašaurinājumu, blakus šajā izvēlnē atrodas diska ātruma tests.)

## Datora pārdēvēšana

Jūsu datora nosaukums ir tas, ko citas iekārtas redz tīklā un Tailscale. Jūs to izvēlējāties iestatīšanas laikā, un jūs to maināt ar _Iestatīšana > Tīkls > Hostname_ Omarchy izvēlnē vai ar `omarchy setup hostname workshop` terminālī.

Nosaukumā var izmantot burtus, ciparus un defises, līdz 63 rakstzīmēm, un tas nevar sākties vai beigties ar defisi.

## Ugunsmūris

Ugunsmūris pēc noklusējuma ir ieslēgts un bloķē visu ienākošo trafiku, ar vienu izņēmumu: ports 53317, lai LocalSend failu koplietošana (skatiet [GUIs](20-guis.md)) darbotos uzreiz.

SSH, kas paredzēts attālinātai pieslēgšanai šai iekārtai, ir izslēgts, līdz to ieslēdzat ar _Iestatīšana > Drošība > SSHD_, kas palaiž pakalpojumu, atver portu 22 ar ātruma ierobežojumu pret brutāla spēka uzbrukumiem un autorizē atslēgu. Docker arī ir ierobežots, lai konteineri nevarētu nejauši atklāt sevi pasaulei. Visu stāstu skatiet sadaļā [drošība](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) ir mesh VPN, kas padara visu jūsu datoru un serveru sasniegšanu internetā vienkāršu un drošu. Instalējiet to ar _Instalēšana > Pakalpojums > Tailscale_.

Tas sniedz jums Tailscale paneli augšējā joslā, kas savieno un atvieno jūsu tailnet (Tailscale nosaukums jūsu privātajam iekārtu tīklam), pārslēdz kontus un izvēlas izejas mezglu. Šajā sarakstā parādās gan jūsu pašu iekārtas, gan Mullvad reģioni.

Panelis arī pārlūko jūsu iekārtas, un tur atrodas Taildrop, Tailscale failu sūtīšana:

| Taustiņš | Ar atlasīto iekārtu |
| --- | --- |
| `s` | Sūtīt tai failus |
| `c` | Kopēt tās IP |
| `n` | Kopēt tās nosaukumu |
| `d` | Kopēt tās pilno DNS nosaukumu |

Termināļa ekvivalents ir `omarchy tailscale send <machine> [file...]`. Jums nosūtītie faili automātiski nonāk `~/Downloads`, un paziņojums, kas paziņo par ierašanos, gaida, līdz noklikšķināt uz tā, lai to atvērtu vai noraidītu, tāpēc fails, kas parādās jūsu prombūtnes laikā, joprojām būs tur, kad atgriezīsieties.

Tā instalēšana pievieno arī tīmekļa lietotni Tailscale administratora konsolei.

## Citi VPN

Tailscale un NordVPN ir instalētāji sadaļā _Instalēšana > Pakalpojums_ (skatiet [komerciālās lietotnes un pakalpojumi](22-commercial-apps-services.md)). VPN, ko jūsu darba devējs vai pakalpojumu sniedzējs jums sniedz kā konfigurācijas failu, jūs izmantojat NetworkManager tieši no termināļa. Tīkla panelī VPN savienojumi nav uzskaitīti, tāpēc arī to ieslēgšana un izslēgšana notiek tur.

**WireGuard** nekas nav jāinstalē. Ar jums doto `.conf` failu:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Savienojums tiek nosaukts faila vārdā. NetworkManager iespējo automātisku savienojumu importētajam tunelim. Savienojumam, ko vēlaties palaist manuāli, palaidiet `nmcli connection modify work connection.autoconnect no`. Saglabājiet sākotnējo konfigurācijas failu privātu, jo tas satur jūsu privāto atslēgu.

**OpenVPN** vispirms ir nepieciešams NetworkManager spraudnis, kas nav iepriekš instalēts:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` prasa lietotājvārdu un paroli, ja VPN tos vēlas. `nmtui` var ieslēgt un izslēgt arī abus veidus sadaļā _Aktivizēt savienojumu_.

## Kad tas pārstāj darboties

Pirms pārstartēšanas mēģiniet restartēt traucējošo daļu atsevišķi: _Atjaunināšana > Aparatūra > Wi-Fi_ Omarchy izvēlnē. Skatiet [problēmu novēršana](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Lai pārbaudītu, vai Wi-Fi un Bluetooth aparatūra vispār darbojas, palaidiet `omarchy rollcall`. Skatiet [vai visa mana aparatūra darbojas?](50-troubleshooting.md#is-all-my-hardware-working).
