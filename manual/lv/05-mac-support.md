# Mac atbalsts

Omarchy darbojas abos Mac veidos, bet abām instalācijām ir maz kopīga:

- **[Apple Silicon Mac datori](#omarchy-for-apple-silicon)** (M1, M2, M3 un MacBook Neo) tiek instalēti no macOS, un Omarchy atrodas līdzās macOS.
- **[Intel Mac datori](#intel-macs)** tiek instalēti no USB zibatmiņas kā PC, un Omarchy aizstāj macOS.

Saņēmāt paziņojumu par Omarchy Mac? Dodieties uz [Pāreja no Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy Apple Silicon datoriem

Omarchy Apple Silicon datoriem ir oficiāls Omacom risinājums. Tas tiek instalēts līdzās macOS, un, startējot Mac, jūs izvēlaties starp abiem.

Tas darbojas šajos Mac datoros:

| Mac | Čipi |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 un jaunāki Mac datori vēl netiek atbalstīti. M4 atbalsts tiek testēts edge kanālā un būs nākamais. Instalētājs pārbauda jūsu Mac, pirms tas kaut ko maina.

Jebkurā Apple Silicon Mac datorā, tostarp M4 un jaunākos, varat palaist Omarchy virtuālajā mašīnā ar [Try Omarchy](https://github.com/omacom/try-omarchy).

### Kas jums nepieciešams

- macOS 15 Sequoia vai jaunāka versija un administratora konts
- Brīva vieta diskā Omarchy vajadzībām. Instalētājs iesaka izmēru un ļauj to mainīt.
- Mac rezerves kopija, barošana un interneta savienojums. Instalēšana lejupielādē vairākus gigabaitus.

### Instalēšana

Instalēšana notiek no macOS. macOS paliek diskā, un USB disks nav nepieciešams.

1. Iegūstiet Omarchy Installer. Vai nu instalējiet to ar [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Vai lejupielādējiet to no [omarchy.org](https://omarchy.org/#install) un atveriet to.

2. Palaidiet instalētāju. Tas pārbauda jūsu Mac, parāda plānu un atbrīvo vietu Omarchy, samazinot macOS nodalījumu.
3. Kad pirmais posms ir pabeigts, pabeidziet iestatīšanu macOS Recovery režīmā, kā instalētājs jūs ved cauri: izslēdziet datoru, turiet nospiestu barošanas pogu, līdz parādās "Loading startup options", izvēlieties Omarchy un izpildiet soļus.
4. Pirmajā startēšanās reizē izvēlieties paroli, kas šifrē Omarchy disku. Atkopšanas atslēgas nav: ja aizmirsīsiet paroli, jūsu Omarchy failus nevarēs atgūt.

### Pārslēgšanās starp Omarchy un macOS

Izslēdziet datoru, pēc tam turiet nospiestu barošanas pogu, līdz parādās startēšanas opcijas, un izvēlieties vienu.

### Noderīgi zināt

- M1 un M2 MacBook datoros pamodiniet datoru no miega režīma, atverot vāku vai nospiežot barošanas pogu.
- Jaunas instalācijas sākas edge [kanālā](47-updates.md#four-channels). Ir arī stabilais kanāls, tāpat kā katrā citā Omarchy datorā: pārslēdziet to sadaļā _Update > Channel_ Omarchy izvēlnē.
- Hibernācija un Secure Boot nav pieejami Apple Silicon Mac datoros.
- Jautājumi vai problēmas: jautājiet [Discord](https://discord.gg/tXFUdasqhY).

[Instalētāja README](https://github.com/omacom/omarchy-mac-installer#readme) apraksta izlaidumu kanālus, instalētāja atjaunināšanu un Omarchy noņemšanu.

## Intel Mac datori

Vienkāršā testā 2019. gada MacBook Pro ieguva 36% veiktspējas pieaugumu, vienkārši instalējot Omarchy.

![Tā pati testu kopa pabeidzas 396 sekundēs macOS un 253 sekundēs Omarchy](images/macbook-omarchy.webp)

Intel Mac datorā Omarchy ir jābūt **vienīgajai** instalētajai OS. Instalēšanas laikā disks tiek izdzēsts, un macOS vairs nebūs startējama. Ja vēlaties, vēlāk joprojām varat atjaunot macOS, izmantojot Internet Recovery.

### Instalēšana Intel Mac datorā

Vispirms izlasiet [Omarchy instalēšana](02-getting-started.md) un sagatavojiet USB zibatmiņu ar x86 ISO. Pēc tam ir divas Mac specifiskas daļas: ļaut Mac startēties no USB un startēt no zibatmiņas.

#### 1. Atspējojiet Secure Boot

Apple Secure Boot ir jābūt izslēgtam, lai startētu gan USB zibatmiņu, gan pašu Omarchy:

1. Izslēdziet savu Mac.
2. Ieslēdziet to un _nekavējoties_ nospiediet un turiet `Cmd + R`, līdz redzat ielādes ekrānu.
3. Atlasiet savu lietotāju un ievadiet paroli, ja tiek prasīts.
4. Kad esat atkopšanas ekrānā, izvēļņu joslā izvēlieties _Utilities > Startup Security Utility_.
5. Ievadiet paroli, kad tiek prasīts autentificēties.
6. Secure Boot opcijās izvēlieties **No Security**.
7. External Boot opcijās izvēlieties **Allow booting from external or removable media**.

#### 2. Sāciet instalēšanu

1. Ievietojiet USB zibatmiņu.
2. Restartējiet savu Mac un _nekavējoties_ nospiediet un turiet `Option`, līdz redzat startēšanas ierīču ekrānu.
3. Atlasiet oranžo EFI Boot ierīci.
4. Turpiniet ar [instalēšanu kā parasti](02-getting-started.md).

Instalētājs nosaka Mac aparatūru un automātiski piemēro nepieciešamos labojumus:

- Broadcom Wi-Fi draiveri un programmaparatūra.
- FaceTime HD kameras draiveris datoros ar Broadcom 1570. Tā programmaparatūra tiek lejupielādēta no Apple, tiklīdz Mac ir tiešsaistē, jo instalētājs darbojas bezsaistē.
- SPI tastatūras draiveris MacBook modeļos, kuriem tas nepieciešams, un NVMe apturēšanas labojums tiem pašiem modeļiem.

### Kuri Intel Mac datori darbojas un cik labi

Tas, kas darbojas, lielākoties ir atkarīgs no tā, kurš Apple drošības čips ir Mac datorā.

| Mac | Modelis | Čips | Ko sagaidīt |
| --- | --- | --- | --- |
| MacBook Pro 13 collu (2016, divi Thunderbolt 3 porti) | A1706 | T1 | Touch Bar un skaņa nedarbojas |
| MacBook Pro 13 collu (2016, četri Thunderbolt 3 porti) | A1708 | T1 | Touch Bar un skaņa nedarbojas |
| MacBook Pro 15 collu (2016) | A1707 | T1 | Touch Bar un skaņa nedarbojas |
| iMac (Retina 5K, 27 collu, 2017) | A1419 | Nav | Skatiet [tālāk](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Tiek iestatīts automātiski |
| MacBook Pro 13 collu (2018, četri Thunderbolt 3 porti) | A1989 | T2 | Tiek iestatīts automātiski |
| MacBook Pro 15 collu (2018) | A1990 | T2 | Tiek iestatīts automātiski |
| MacBook Air (Retina, 13 collu, 2018) | A1932 | T2 | Tiek iestatīts automātiski |
| Mac mini (2018) | A1998 | T2 | Tiek iestatīts automātiski |
| MacBook Pro 13 collu (2019, divi Thunderbolt 3 porti) | A2159 | T2 | Tiek iestatīts automātiski |
| MacBook Pro 13 collu (2019, četri Thunderbolt 3 porti) | A2178 | T2 | Tiek iestatīts automātiski |
| MacBook Pro 15 collu (2019) | A1990 | T2 | Tiek iestatīts automātiski |
| iMac (Retina 5K, 27 collu, 2020) | A2115 (iMac20,1 un iMac20,2) | T2 | Tiek iestatīts automātiski |
| MacBook Pro 13 collu (2020, divi Thunderbolt 3 porti) | A2265 | T2 | Tiek iestatīts automātiski |
| MacBook Pro 15 collu (2020) | A1990 | T2 | Tiek iestatīts automātiski |

T1 čips tika izmantots tikai pirmās paaudzes MacBook Pro modeļos ar Touch Bar, sākot no 2016. gada beigām. T2 čips sekoja 2017. gadā un tika izmantots līdz pārejai uz Apple Silicon 2020. gadā.

T2 modeļos instalētājs automātiski iestata ielāpoto `linux-t2` kodolu, T2 audio konfigurāciju, Apple Broadcom Wi-Fi/Bluetooth programmaparatūru un ventilatora vadību, izmantojot `t2fanrd`. Touch Bar darbojas ar kodolā iebūvēto Boot Camp stila atbalstu.

Kopiena pastāvīgi strādā pie atlikušajām nepilnībām, tāpēc, ja kāda no tām jums sagādā problēmas, pievienojieties #omarchy-on-other [Discord](https://discord.gg/tXFUdasqhY) un pārbaudiet, vai ir aktuāls labojums.

#### iMac Retina 5K (2017)

2017. gada 27 collu iMac nav T2 čipa, tāpēc instalētājs to iestata tāpat kā citus Intel Mac datorus. Tam ir šīs zināmās problēmas:

- Displejs nedarbojas tā sākotnējā 5120×2880 izšķirtspējā: panelis sastāv no divām flīzēm, un standarta draiveris izgaismo tikai vienu.
- Skaņa nedarbojas.
- Spilgtuma vadībai nav efekta.
- Miega režīms uzkar datoru, un tikai izslēgšana un atkārtota ieslēgšana to atjauno.

Šim modelim paredzēts kopienas ielāpotājs novērš displeja, skaņas un spilgtuma problēmas: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### FaceTime HD kamera

Divas lietas, kas jāzina par iebūvēto kameru Intel Mac datoros:

**Tā darbojas tikai pēc tam, kad Mac ir bijis tiešsaistē.** Kameras programmaparatūra tiek lejupielādēta no Apple. Lejupielāde sākas startēšanās laikā un tiek atkārtota ik pēc 15 minūtēm, kamēr problēma ir tīkls; ja Apple fails ir mainījies, tā apstājas un gaida Omarchy atjauninājumu. Ja kamera neparādās:

| Komanda | Ko tā dara |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Norāda, kāpēc lejupielāde neizdevās |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Mēģina lejupielādi vēlreiz |

Ja lejupielāde ir pabeigta, bet kameras joprojām nav, restartējiet datoru, lai ielādētu draiveri.

**Aizveriet kameras lietotnes, pirms ieslēdzat hibernāciju.** Kameras draiveris uzkar datoru, ja tas ir ielādēts, kad Mac pāriet hibernācijā, tāpēc Omarchy to vispirms izlādē, un to nevar izlādēt, kamēr lietotnei ir atvērta kamera. Tādā gadījumā hibernācija tiek atcelta ar paziņojumu, kurā nosaukta lietotne: aizveriet to un mēģiniet hibernēt vēlreiz. Tas attiecas arī uz automātisku hibernāciju kritiska akumulatora līmeņa gadījumā un uz suspend-then-hibernate, kas tiek atteikta, pirms dators tiek apturēts. Parastu apturēšanu pats draiveris atsaka, kamēr kamera ir atvērta, bez paziņojuma.

## Pāreja no Omarchy Mac

Omarchy Mac, agrākais Omarchy Apple Silicon Mac datoriem, tagad ir daļa no Omarchy Apple Silicon datoriem, un tiek atbalstīts katrs Mac, kurā tas darbojās. Jūsu pašreizējā instalācija turpina darboties, un tās sistēmas pakotnes joprojām tiek atjauninātas, bet tā vairs nesaņem Omarchy atjauninājumus.

Nav termiņa un nav jaunināšanas uz vietas: jūs izveidojat rezerves kopiju, noņemat veco instalāciju, instalējat no jauna un atjaunojat. 2.–5. solis notiek macOS, tāpēc pirms restartēšanas atveriet šo lapu savā tālrunī.

1. **Izveidojiet rezerves kopiju no Omarchy, ārpus Mac.** Vecās instalācijas noņemšana to izdzēš, un macOS nevar nolasīt Omarchy disku. Nokopējiet savu mājas mapi uz ārēju disku vai citu datoru, tostarp SSH un GPG atslēgas, pārlūkprogrammu profilus un darbu, kas vēl nav nosūtīts. Saglabājiet savu pakotņu sarakstu ar `pacman -Qqe > ~/packages.txt`. Izveidojiet rezerves kopiju arī macOS, jo gan noņemšana, gan instalēšana maina tā diska izmēru.
2. **Startējiet savu Mac macOS.** Izslēdziet datoru, turiet nospiestu barošanas pogu, līdz parādās startēšanas opcijas, un izvēlieties macOS.
3. **Instalējiet Omarchy Installer**, kā parādīts sadaļā [Instalēšana](#installing).
4. **Noņemiet veco instalāciju.** Atveriet Omarchy Installer un izvēlieties _Installation > Remove Omarchy_. Tas parāda, ko tas izdzēsīs, un atgriež vietu macOS. Ja tas neatpazīst jūsu instalāciju, tas apstājas, nemainot disku. Lūdziet palīdzību [Discord](https://discord.gg/tXFUdasqhY), nevis manuāli dzēsiet nodalījumus, kas var izdzēst macOS.
5. **Instalējiet Omarchy Apple Silicon datoriem** ar instalētāju.
6. **Atjaunojiet savus failus.** Atjaunojiet iestatījumus pa daļām, nevis kopējiet visu `~/.config` virs jaunajiem noklusējumiem, jo vecie iestatījumi var tos pārrakstīt.
