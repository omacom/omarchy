# Sistēmas momentuzņēmumi

Momentuzņēmums ir saglabāta jūsu sistēmas kopija, kurā varat atkal ielādēties, kad kaut kas sabojājas. Omarchy automātiski izveido vienu pirms katra atjauninājuma, tāpēc sliktu atjauninājumu nekad nevar atsaukt tālāk par vienu restartēšanu. Savu momentuzņēmumu varat izveidot jebkurā laikā ar `omarchy snapshot create`.

Momentuzņēmums aptver sistēmu, nevis jūsu pašu failus. Tas atjauno saknes failu sistēmu, kurā dzīvo operētājsistēma un tās pakotnes, bet ne `/home`. Tāpēc tas ir labojums salauztam sistēmas atjauninājumam, nevis veids, kā atgūt zaudētus personīgos failus. Tiem jums nepieciešams savs dublējums: skatiet [momentuzņēmumi nav dublējumi](#snapshots-are-not-backups).

## Kurš sāknēšanas ielādētājs jums ir?

Sāknēšanas ielādētājs ir maza programma, kas palaiž Omarchy, kad iekārta ieslēdzas, un tieši tur sāknēšanas laikā tiek uzskaitīti arī momentuzņēmumi. Omarchy izmanto vienu no diviem, un darbības atšķiras. Palaidiet `omarchy boot backend`, lai redzētu, kurš ir jums:

| Ko tas izvada | Kas jums ir | Kur sastopams |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Jaunās UEFI instalācijās |
| `limine` | Limine | Vecākās instalācijās, BIOS iekārtās un Intel Mac datoros |

## Ar systemd-boot

1. **Ielādējieties momentuzņēmumā.** Omarchy izvēlnē (`Super + Space`) izvēlieties _Sistēma > Momentuzņēmumi_ un izvēlieties momentuzņēmumu, kurā vēlaties ielādēties. Iekārta tajā vienreiz restartēsies. Ja sistēma nesākas pietiekami tālu, lai to izdarītu, iekārtas startēšanas laikā turiet `Space`, lai redzētu sāknēšanas izvēlni, kurā katrs momentuzņēmums ir uzskaitīts no jaunākā līdz vecākajam kopā ar tā Omarchy versiju un datumu.
2. **Izmēģiniet to.** Momentuzņēmums ielādējas ar pagaidu slāni virsū, tāpēc varat to lietot kā parasti, bet viss, ko maināt, nākamajā restartēšanā būs pazudis.
3. **Padariet to par savu sistēmu.** Noklikšķiniet uz paziņojuma, kas parādās, kad piesakāties, izvēlieties _Sistēma > Momentuzņēmumi > Atjaunot šo momentuzņēmumu_ vai palaidiet `omarchy snapshot restore`. Atjaunošana notiek, kamēr iekārta restartējas.

Sistēma, kāda tā bija pirms atjaunošanas, sāknēšanas izvēlnē paliek kā _Pirms atjaunošanas_, un `omarchy snapshot restore backup` to atjauno atpakaļ.

No termināļa:

| Komanda | Ko tā dara |
| --- | --- |
| `omarchy snapshot list` | Uzskaita momentuzņēmumus, kuros varat ielādēties |
| `omarchy snapshot boot 12` | Vienreiz restartējas momentuzņēmumā 12 |
| `omarchy snapshot restore 12` | Padara momentuzņēmumu 12 par sistēmu nākamajā restartēšanā |
| `omarchy snapshot restore --cancel` | Maina jūsu domas pirms šīs restartēšanas |

## Ar Limine

1. **Atveriet sāknēšanas izvēlni.** Pēc noklusējuma tā paliek paslēpta, tāpēc, tiklīdz Limine startējas, nospiediet jebkuru taustiņu, lai to atvērtu.
2. **Ielādējieties momentuzņēmumā.** Izvēlieties momentuzņēmumu, kurā vēlaties ielādēties, pamatojoties uz datumu un versiju. Omarchy versija momentuzņēmuma izveides laikā ir parādīta apakšējā kreisajā stūrī.

![Limine sāknēšanas izvēlne ar datētu momentuzņēmumu sarakstu zem Omarchy](images/snapshots-bootloader.webp)

3. **Padariet to par savu sistēmu.** Kad esat pieteicies, parādās paziņojums, kas informē, ka atrodaties sāknējamā momentuzņēmumā. Noklikšķiniet uz tā, lai sāktu atjaunošanu, vai palaidiet `omarchy snapshot restore`.

![Paziņojums, kas saka, ka atrodaties momentuzņēmumā un ka tas jāatjauno pirms restartēšanas](images/snapshots-restore.webp)

Limine instalācija pāriet uz systemd-boot, kad palaižat _Iestatīšana > Drošība > Secure Boot_ (skatiet [Secure Boot](49-security.md#secure-boot)). Šo pāreju nevar atsaukt, un tā izdzēš momentuzņēmumus, kas izveidoti pirms tās, tāpēc vispirms pārliecinieties, ka neviens no tiem jums nav vajadzīgs.

## Ko atjaunošana neskar

Tā kā `/home` netiek atgriezts atpakaļ, pēc atjaunošanas jūs var pārsteigt divas lietas:

- **Jūsu `~/.config` direktorijs tiek saglabāts tāds, kāds tas ir.** Ja atgriežaties pie agrākas bibliotēkas vai lietojumprogrammas versijas, kas savus konfigurācijas failus glabā jaunākā formātā, jums tas būs jāsakārto pašam.
- **Tiek saglabāts arī Omarchy ieraksts par to, kuras migrācijas ir izpildītas.** Tas dzīvo jūsu mājas direktorijā, tāpēc migrācijas, kas tika izpildītas pēc momentuzņēmuma izveides, paliek atzīmētas kā pabeigtas, lai gan izmaiņas, ko tās veica saknes failu sistēmā, ir atgrieztas atpakaļ, un nākamais `omarchy update` tās vairs neizpildīs. Tāpēc, ja pēc atjaunošanas atjaunināt vēlreiz un kaut kas, ko agrāks atjauninājums bija iestatījis, joprojām trūkst, tas, visticamāk, ir iemesls.

## Momentuzņēmumi nav dublējumi

Momentuzņēmumi aizsargā sistēmu, nevis jūsu darbu. Tie neietver jūsu mājas direktoriju un dzīvo tajā pašā diskā, kur viss pārējais, tāpēc tie nevar atjaunot failu, ko izdzēsāt, un tie ir pazuduši, ja disks nomirst vai klēpjdators tiek nozagts. Omarchy nedublē jūsu failus jūsu vietā. Jums jāizvēlas veids un tas jāiestata.

Lietas, ko ir vērts saglabāt, visas ir jūsu mājas direktorijā: jūsu dokumenti, attēli un projekti, jūsu iestatījumi `~/.config` un jūsu atslēgas `~/.ssh`. Trīs vienkārši veidi, kā saglabāt otru kopiju:

- **Sinhronizējiet ar mākoni.** Instalējiet Dropbox ar _Instalēt > Pakalpojums > Dropbox_ un glabājiet savus dokumentus tā mapē. Skatiet [komerciālās lietotnes un pakalpojumi](22-commercial-apps-services.md).
- **Kopējiet uz ārējo disku.** Pievienojiet to un pārbaudiet, kur tas parādās Files. Ja tas tiek piemontēts `/run/media/$USER/Backup`, palaidiet `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Vēlākas palaišanas kopē mainītos failus un saglabā failus, ko esat izdzēsis no klēpjdatora. Izmantojiet šifrētu disku, ja kopējat sensitīvus failus, piemēram, SSH atslēgas.
- **Kopējiet uz citu iekārtu.** Tas pats `rsync` darbojas arī caur SSH: `rsync -a ~/Work/ nas:Work/`. Mapei, ko vēlaties nepārtraukti spoguļot darba laikā, skatiet `rsw` sadaļā [apvalka funkcijas](28-shell-functions.md).

Kods ir visdrošākais, kad tas ir nosūtīts uz git attālo krātuvi. Par to, kuri iestatījumu faili ir jūsu saglabājamie, skatiet [dotfiles](44-dotfiles.md).

Lai kuru jūs izvēlētos, dublējums, kas atrodas tajā pašā somā, kur klēpjdators, sedz tikai pusi no tā, kas var noiet greizi.
