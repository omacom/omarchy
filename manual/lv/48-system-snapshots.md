# Sistēmas momentuzņēmumi

Momentuzņēmums ir saglabāta jūsu sistēmas kopija, kurā varat atkal ielādēties, kad kaut kas sabojājas. Omarchy automātiski izveido vienu pirms katra atjauninājuma, tāpēc slikts atjauninājums nekad nav tālāk kā viena restartēšana no tā atsaukšanas. Savu varat izveidot jebkurā laikā ar `omarchy snapshot create`.

Momentuzņēmums aptver sistēmu, nevis jūsu pašu failus. Tas atjauno saknes failu sistēmu, kurā atrodas operētājsistēma un tās pakotnes, bet ne `/home`. Tātad tas ir labojums sabojātam sistēmas atjauninājumam, nevis veids, kā atgūt zaudētus personīgos failus. Tiem jums vajag savu dublējumu: skatiet [momentuzņēmumi nav dublējumi](#snapshots-are-not-backups).

## Kurš sāknēšanas ielādētājs jums ir?

Sāknēšanas ielādētājs ir maza programma, kas palaiž Omarchy, kad dators ieslēdzas, un tieši tur sāknēšanas laikā tiek uzskaitīti arī momentuzņēmumi. Omarchy izmanto vienu no diviem, un soļi atšķiras. Palaidiet `omarchy boot backend`, lai redzētu, kurš jums ir:

| Ko tas izvada | Jums ir | Sastopams |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Jaunās UEFI instalācijās |
| `limine` | Limine | Vecākās instalācijās, BIOS datoros un Intel Mac datoros |

## Ar systemd-boot

1. **Ielādējieties momentuzņēmumā.** Omarchy izvēlnē (`Super + Space`) izvēlieties _System > Snapshots_ un atlasiet momentuzņēmumu, kurā vēlaties ielādēties. Dators tajā vienreiz restartēsies. Ja sistēma nesākas pietiekami tālu, lai to izdarītu, datora startēšanas laikā turiet nospiestu `Space`, lai redzētu sāknēšanas izvēlni, kurā katrs momentuzņēmums ir uzskaitīts, sākot ar jaunāko, līdz ar tā Omarchy versiju un datumu.
2. **Izmēģiniet to.** Momentuzņēmums ielādējas ar pagaidu slāni virspusē, tāpēc varat to lietot kā parasti, bet viss, ko maināt, pie nākamās restartēšanas būs prom.
3. **Padariet to par savu sistēmu.** Noklikšķiniet uz paziņojuma, kas parādās, kad piesakāties, izvēlieties _System > Snapshots > Restore This Snapshot_ vai palaidiet `omarchy snapshot restore`. Atjaunošana notiek, kamēr dators restartējas.

Sistēma, kāda tā bija pirms atjaunošanas, sāknēšanas izvēlnē paliek kā _Before restore_, un `omarchy snapshot restore backup` to atgriež atpakaļ.

No termināļa:

| Komanda | Ko tā dara |
| --- | --- |
| `omarchy snapshot list` | Uzskaita momentuzņēmumus, kuros varat ielādēties |
| `omarchy snapshot boot 12` | Vienreiz restartējas momentuzņēmumā 12 |
| `omarchy snapshot restore 12` | Padara momentuzņēmumu 12 par sistēmu pie nākamās restartēšanas |
| `omarchy snapshot restore --cancel` | Pārdomāt pirms tās restartēšanas |

## Ar Limine

1. **Atveriet sāknēšanas izvēlni.** Pēc noklusējuma tā paliek paslēpta, tāpēc nospiediet jebkuru taustiņu, tiklīdz Limine sākas, lai to parādītu.
2. **Ielādējieties momentuzņēmumā.** Izvēlieties momentuzņēmumu, kurā vēlaties ielādēties, pēc datuma un versijas. Omarchy versija momentuzņēmuma izveides laikā ir parādīta apakšējā kreisajā stūrī.

   ![Limine sāknēšanas izvēlne ar datētu momentuzņēmumu sarakstu zem Omarchy](images/snapshots-bootloader.webp)

3. **Padariet to par savu sistēmu.** Kad esat pieteicies, parādās paziņojums, kas vēsta, ka atrodaties ielādējamā momentuzņēmumā. Noklikšķiniet uz tā, lai sāktu atjaunošanu, vai palaidiet `omarchy snapshot restore`.

   ![Paziņojums, kas vēsta, ka atrodaties momentuzņēmumā un ka tas jāatjauno pirms restartēšanas](images/snapshots-restore.webp)

Limine instalācija pāriet uz systemd-boot, kad palaižat _Setup > Security > Secure Boot_ (skatiet [Secure Boot](49-security.md#secure-boot)). Šo pāreju nevar atsaukt, un tā dzēš momentuzņēmumus, kas izveidoti pirms tās, tāpēc vispirms pārliecinieties, ka jums nevajag nevienu no tiem.

## Ko atjaunošana neskar

Tā kā `/home` netiek atgriezts atpakaļ, pēc atjaunošanas jūs var pārsteigt divas lietas:

- **Jūsu `~/.config` direktorijs tiek saglabāts tāds, kāds tas ir.** Ja atgriežaties pie agrākas bibliotēkas vai lietotnes versijas, kas savus konfigurācijas failus glabā jaunākā formātā, jums tas būs jāsakārto pašam.
- **Arī Omarchy ieraksts par to, kuras migrācijas ir izpildītas, tiek saglabāts.** Tas atrodas jūsu mājas direktorijā, tāpēc migrācijas, kas tika izpildītas pēc momentuzņēmuma izveides, paliek atzīmētas kā pabeigtas, lai gan izmaiņas, ko tās veica saknes failu sistēmā, ir atgrieztas atpakaļ, un nākamais `omarchy update` tās vairs neizpildīs. Tātad, ja pēc atjaunošanas atjaunināt vēlreiz un kaut kas, ko agrāks atjauninājums bija iestatījis, joprojām trūkst, tas, visticamāk, ir iemesls.

## Momentuzņēmumi nav dublējumi

Momentuzņēmumi aizsargā sistēmu, nevis jūsu darbu. Tie neietver jūsu mājas direktoriju, un tie atrodas tajā pašā diskā, kur viss pārējais, tāpēc tie nevar atgriezt izdzēstu failu, un tie būs prom, ja disks nomirst vai klēpjdators tiek nozagts. Omarchy nedublē jūsu failus jūsu vietā. Jums pašam jāizvēlas veids un tas jāiestata.

Lietas, ko ir vērts saglabāt, visas atrodas jūsu mājas direktorijā: jūsu dokumenti, attēli un projekti, jūsu iestatījumi mapē `~/.config` un jūsu atslēgas mapē `~/.ssh`. Trīs vienkārši veidi, kā saglabāt otru kopiju:

- **Sinhronizējiet ar mākoni.** Instalējiet Dropbox ar _Install > Service > Dropbox_ un glabājiet savus dokumentus tā mapē. Skatiet [komerciālās lietotnes un pakalpojumi](22-commercial-apps-services.md).
- **Kopējiet uz ārēju disku.** Pievienojiet to un pārbaudiet, kur tas parādās lietotnē Files. Ja tas piestiprinās kā `/run/media/$USER/Backup`, palaidiet `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Vēlākas palaišanas kopē mainītos failus un saglabā failus, ko esat izdzēsis no klēpjdatora. Izmantojiet šifrētu disku, ja kopējat sensitīvus failus, piemēram, SSH atslēgas.
- **Kopējiet uz citu datoru.** Tas pats `rsync` darbojas caur SSH: `rsync -a ~/Work/ nas:Work/`. Mapei, ko vēlaties darba laikā nepārtraukti spoguļot, skatiet `rsw` sadaļā [čaulas funkcijas](28-shell-functions.md).

Kods ir visdrošākais, kad tas ir nosūtīts uz git attālināto repozitoriju. Par to, kuri iestatījumu faili ir jūsu saglabājamie, skatiet [dotfiles](44-dotfiles.md).

Lai kuru jūs izvēlētos, dublējums, kas atrodas tajā pašā somā kā klēpjdators, sedz tikai pusi no tā, kas var noiet greizi.
