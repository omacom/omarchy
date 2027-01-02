# Mac atbalsts

Omarchy darbojas uz abiem Mac veidiem, taču abām instalācijām ir maz kopīga:

- **[Apple Silicon Mac](#omarchy-for-apple-silicon)** (M1, M2, M3 un MacBook Neo) instalē no macOS, un Omarchy atrodas līdzās macOS.
- **[Intel Mac](#intel-macs)** instalē no USB atmiņas kā datoru, un Omarchy aizstāj macOS.

Saņēmi paziņojumu par Omarchy Mac? Dodies uz [Pārnākšana no Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy priekš Apple Silicon

Omarchy for Apple Silicon ir oficiāls Omacom risinājums. Tas instalējas līdzās macOS, un Mac startēšanās laikā tu izvēlies starp abiem.

Tas darbojas šajos Mac datoros:

| Mac | Mikroshēmas |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 un jaunāki Mac pagaidām netiek atbalstīti. M4 atbalsts tiek testēts edge kanālā un būs nākamais. Instalētājs pārbauda tavu Mac, pirms tas kaut ko maina.

Jebkurā Apple Silicon Mac, tostarp M4 un jaunākos, vari palaist Omarchy virtuālajā mašīnā ar [Try Omarchy](https://github.com/omacom/try-omarchy).

### Kas tev vajadzīgs

- macOS 15 Sequoia vai jaunāka versija un administratora konts
- Brīva vieta diskā Omarchy vajadzībām. Instalētājs iesaka lielumu un ļauj to mainīt.
- Mac dublējums, barošana un interneta savienojums. Instalēšanas laikā tiek lejupielādēti vairāki gigabaiti.

### Instalēšana

Tu instalē no macOS. macOS paliek diskā, un USB disks nav vajadzīgs.

1. Iegūsti Omarchy Installer. Vai nu instalē to ar [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Vai arī lejupielādē to no [omarchy.org](https://omarchy.org/#install) un atver.

2. Palaid instalētāju. Tas pārbauda tavu Mac, parāda plānu un atbrīvo vietu Omarchy, samazinot macOS nodalījumu.
3. Kad pirmais posms ir pabeigts, pabeidz iestatīšanu macOS Recovery, kā instalētājs tevi soli pa solim pavada: izslēdz datoru, turi barošanas pogu, līdz parādās "Loading startup options", izvēlies Omarchy un izpildi soļus.
4. Pirmajā startēšanās reizē izvēlies paroli, kas šifrē Omarchy disku. Atkopšanas atslēgas nav: ja aizmirsīsi paroli, tavus Omarchy failus nevarēs atgūt.

### Pārslēgšanās starp Omarchy un macOS

Izslēdz datoru, pēc tam turi barošanas pogu, līdz parādās startēšanas opcijas, un izvēlies vienu.

### Vērts zināt

- M1 un M2 MacBook datoros pamodinies no miega režīma, atverot vāku vai nospiežot barošanas pogu.
- Jaunas instalācijas sākas edge [kanālā](47-updates.md#four-channels). Ir arī stabilais kanāls kā katrā citā Omarchy datorā: pārslēdz to sadaļā _Update > Channel_ Omarchy izvēlnē.
- Hibernācija un Secure Boot Apple Silicon Mac datoros nav pieejami.
- Jautājumi vai problēmas: jautā [Discord](https://discord.gg/tXFUdasqhY).

[Instalētāja README](https://github.com/omacom/omarchy-mac-installer#readme) aptver izlaidumu kanālus, instalētāja atjaunināšanu un Omarchy noņemšanu.

## Intel Mac

Vienkāršā testā 2019. gada MacBook Pro ieguva 36% veiktspējas pieaugumu, vienkārši instalējot Omarchy.

![Tā pati testu kopa, kas macOS darbu pabeidz 396 sekundēs un Omarchy — 253 sekundēs](images/macbook-omarchy.webp)

Intel Mac datorā Omarchy ir jābūt **vienīgajai** instalētajai OS. Instalēšanas laikā disks tiek izdzēsts, un macOS vairs nebūs startējama. Ja vēlēsies, vēlāk macOS tomēr varēsi atjaunot, izmantojot Internet Recovery.

### Instalēšana Intel Mac datorā

Vispirms izlasi [Omarchy instalēšana](02-getting-started.md) un sagatavo USB atmiņu ar x86 ISO. Pēc tam ir divas Mac specifiskas daļas: ļaut Mac startēties no USB un startēt no atmiņas.

#### 1. Atspējo Secure Boot

Apple Secure Boot ir jābūt izslēgtam, lai startētu gan USB atmiņu, gan pašu Omarchy:

1. Izslēdz savu Mac.
2. Ieslēdz to un _nekavējoties_ nospied un turi `Cmd + R`, līdz redzi ielādes ekrānu.
3. Izvēlies savu lietotāju un ievadi paroli, ja tiek prasīts.
4. Kad esi atkopšanas ekrānā, izvēļņu joslā izvēlies _Utilities > Startup Security Utility_.
5. Ievadi paroli, kad tiek prasīts autentificēties.
6. Secure Boot opcijās izvēlies **No Security**.
7. External Boot opcijās izvēlies **Allow booting from external or removable media**.

#### 2. Sāc instalēšanu

1. Ievieto USB atmiņu.
2. Restartē savu Mac un _nekavējoties_ nospied un turi `Option`, līdz redzi startēšanas ierīču ekrānu.
3. Izvēlies oranžo EFI Boot ierīci.
4. Turpini ar [instalēšanu kā parasti](02-getting-started.md).

Instalētājs nosaka Mac aparatūru un automātiski piemēro vajadzīgos labojumus:

- Broadcom Wi-Fi draiverus un programmaparatūru.
- FaceTime HD kameras draiveri datoros ar Broadcom 1570. Tā programmaparatūra tiek lejupielādēta no Apple, tiklīdz Mac ir tiešsaistē, jo instalētājs darbojas bezsaistē.
- SPI tastatūras draiveri MacBook modeļos, kuriem tas vajadzīgs, un NVMe apturēšanas labojumu tiem pašiem modeļiem.

### Kuri Intel Mac darbojas un cik labi

Tas, kas darbojas, galvenokārt ir atkarīgs no tā, kura Apple drošības mikroshēma ir Mac datorā.

| Mac | Modelis | Mikroshēma | Ko sagaidīt |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2011) | A1278 (MacBookPro8,1) | Nav | Tiek iestatīts automātiski |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar un skaņa nedarbojas |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar un skaņa nedarbojas |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar un skaņa nedarbojas |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | Nav | Skatīt [tālāk](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Tiek iestatīts automātiski |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Tiek iestatīts automātiski |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Tiek iestatīts automātiski |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Tiek iestatīts automātiski |
| Mac mini (2018) | A1998 | T2 | Tiek iestatīts automātiski |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Tiek iestatīts automātiski |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Tiek iestatīts automātiski |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Tiek iestatīts automātiski |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Tiek iestatīts automātiski |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Tiek iestatīts automātiski |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Tiek iestatīts automātiski |

T1 mikroshēma tika lietota tikai pirmās paaudzes MacBook Pro modeļos ar Touch Bar, sākot no 2016. gada beigām. T2 mikroshēma sekoja 2017. gadā un palika līdz pārejai uz Apple Silicon 2020. gadā.

T2 modeļos instalētājs automātiski iestata ielāpoto `linux-t2` kodolu, T2 audio konfigurāciju, Apple Broadcom Wi-Fi/Bluetooth programmaparatūru un ventilatora vadību, izmantojot `t2fanrd`. Touch Bar darbojas ar kodolā iebūvēto Boot Camp stila atbalstu.

Kopiena pastāvīgi strādā pie atlikušajām nepilnībām, tāpēc, ja kāda no tām tev traucē, pievienojies #omarchy-on-other [Discord](https://discord.gg/tXFUdasqhY) un paskaties, vai nav aktuāla labojuma.

#### iMac Retina 5K (2017)

2017. gada 27 collu iMac nav T2 mikroshēmas, tāpēc instalētājs to iestata tāpat kā citus Intel Mac. Tam ir šīs zināmās problēmas:

- Displejs nedarbojas tā sākotnējā 5120×2880 izšķirtspējā: panelis ir divas flīzes, un standarta draiveris iedarbina tikai vienu.
- Skaņa nedarbojas.
- Spilgtuma vadībai nav efekta.
- Miega režīms uzkar datoru, un to atgūst tikai barošanas cikls.

Kopienas ielāpotājs šim modelim salabo displeju, skaņu un spilgtumu: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### FaceTime HD kamera

Divas lietas, kas jāzina par iebūvēto kameru Intel Mac datoros:

**Tā darbojas tikai tad, kad Mac ir bijis tiešsaistē.** Kameras programmaparatūra tiek lejupielādēta no Apple. Lejupielāde sākas startēšanās laikā un tiek mēģināta atkārtoti ik pēc 15 minūtēm, kamēr problēma ir tīkls; ja Apple fails ir mainījies, tā apstājas un gaida Omarchy atjauninājumu. Ja kamera neparādās:

| Komanda | Ko tā dara |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Pasaka, kāpēc lejupielāde neizdevās |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Mēģina lejupielādi vēlreiz |

Ja lejupielāde ir pabeigta, bet kameras joprojām nav, restartē datoru, lai ielādētu draiveri.

**Aizver kameras lietotnes, pirms hibernē.** Kameras draiveris uzkar datoru, ja tas ir ielādēts, kad Mac hibernē, tāpēc Omarchy to vispirms izlādē, un to nevar izlādēt, kamēr lietotnei ir atvērta kamera. Tādā gadījumā hibernācija tiek atcelta ar paziņojumu, kurā nosaukta lietotne: aizver to un hibernē vēlreiz. Tas attiecas arī uz automātisku hibernāciju kritiska akumulatora līmeņa gadījumā un uz suspend-then-hibernate, kas tiek atteikta, pirms tā aptur datoru. Parastu apturēšanu pats draiveris atsaka, kamēr kamera ir atvērta, bez paziņojuma.

## Pārnākšana no Omarchy Mac

Omarchy Mac, agrākais Omarchy priekš Apple Silicon Mac, tagad ir daļa no Omarchy for Apple Silicon, un katrs Mac, kurā tas darbojās, tiek atbalstīts. Tava pašreizējā instalācija turpina darboties, un tās sistēmas pakotnes joprojām tiek atjauninātas, taču tā vairs nesaņem Omarchy atjauninājumus.

Nav termiņa un nav jaunināšanas uz vietas: tu izveido dublējumu, noņem veco instalāciju, instalē no jauna un atjauno. 2. līdz 5. solis notiek macOS, tāpēc atver šo lapu savā tālrunī, pirms restartē.

1. **Izveido dublējumu no Omarchy, ārpus Mac.** Vecās instalācijas noņemšana to izdzēš, un macOS nevar nolasīt Omarchy disku. Nokopē savu mājas mapi uz ārējo disku vai citu datoru, tostarp SSH un GPG atslēgas, pārlūkprogrammu profilus un neiespiesto darbu. Saglabā savu pakotņu sarakstu ar `pacman -Qqe > ~/packages.txt`. Izveido dublējumu arī macOS, jo gan noņemšana, gan instalēšana maina tās diska lielumu.
2. **Startē savu Mac macOS sistēmā.** Izslēdz datoru, turi barošanas pogu, līdz parādās startēšanas opcijas, un izvēlies macOS.
3. **Instalē Omarchy Installer**, kā parādīts sadaļā [Instalēšana](#installing).
4. **Noņem veco instalāciju.** Atver Omarchy Installer un izvēlies _Installation > Remove Omarchy_. Tas parāda, ko tas izdzēsīs, un atgriež vietu macOS. Ja tas neatpazīst tavu instalāciju, tas apstājas, nemainot disku. Lūdz palīdzību [Discord](https://discord.gg/tXFUdasqhY), nevis dzēs nodalījumus ar roku, jo tā vari izdzēst macOS.
5. **Instalē Omarchy for Apple Silicon** ar instalētāju.
6. **Atjauno savus failus.** Atgriez savus iestatījumus pa gabaliņam, nevis kopē visu `~/.config` pāri jaunajiem noklusējumiem, jo vecie iestatījumi tos var pārrakstīt.
