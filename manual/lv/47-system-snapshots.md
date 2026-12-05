# Sistēmas momentuzņēmumi

Mēs automātiski izveidojam momentuzņēmumus katrā Omarchy atjauninājumā, bet, ja vēlies izveidot savu, vari izmantot `omarchy-snapshot create`.

Tas, kā tu ielādē un atjauno momentuzņēmumu, ir atkarīgs no sāknēšanas ielādētāja, ar kuru tava iekārta startējas. Jaunās UEFI instalācijas izmanto systemd-boot; vecākas instalācijas, BIOS iekārtas un Intel Mac izmanto Limine. `omarchy-boot-backend` pasaka, kurš no tiem tev ir. Vecāka instalācija pāriet uz systemd-boot, kad palaid _Setup > Security > Secure Boot_ (skatīt [Secure Boot](48-security.md#secure-boot)). Šo pāreju nevar atsaukt, un tā izdzēš pirms tās izveidotos momentuzņēmumus, tāpēc vispirms pārliecinies, ka tev nevienu no tiem nevajag.

## Ar systemd-boot

Omarchy izvēlnē izvēlies _System > Snapshots_ un izvēlies momentuzņēmumu, kurā vēlies ielādēties. Iekārta tajā vienreiz restartējas. Vai arī iekārtas startēšanās laikā turi nospiestu Space, lai redzētu sāknēšanas izvēlni, kurā katrs momentuzņēmums ir norādīts, sākot ar jaunāko, kopā ar tā Omarchy versiju un datumu.

Momentuzņēmums ielādējas ar pagaidu slāni pa virsu, tāpēc vari to izmantot kā parasti, bet viss, ko izmainīsi, nākamajā restartēšanā būs pazudis. Lai to saglabātu, padari to par savu sistēmu: noklikšķini uz paziņojuma, kas parādās, kad piesakies, izvēlies _System > Snapshots > Restore This Snapshot_ vai palaid `omarchy-snapshot restore`. Atjaunošana notiek, kamēr iekārta restartējas. Sistēma, kāda tā bija pirms tam, sāknēšanas izvēlnē paliek kā _Before restore_, un `omarchy-snapshot restore backup` to atgriež atpakaļ.

No termināļa:

- `omarchy-snapshot list` parāda momentuzņēmumus, kuros vari ielādēties;
- `omarchy-snapshot boot 12` vienreiz restartējas 12. momentuzņēmumā;
- `omarchy-snapshot restore 12` padara 12. momentuzņēmumu par sistēmu nākamajā restartēšanā, un `omarchy-snapshot restore --cancel` ļauj tev pirms šīs restartēšanās pārdomāt.

## Ar Limine

Lai ielādētu un atjaunotu momentuzņēmumu, tu to izvēlies no Limine sāknēšanas ielādētāja. Sāknēšanas izvēlne pēc noklusējuma paliek paslēpta, tāpēc nospied jebkuru taustiņu, tiklīdz Limine startējas, lai to parādītu.

Šajā ekrānā izvēlies momentuzņēmumu, kurā vēlies ielādēties, pēc datuma un versijas. Omarchy versiju momentuzņēmuma izveides brīdī var redzēt apakšējā kreisajā stūrī.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Kad esi tur nonācis, parādīsies paziņojums, kas tev paziņos, ka atrodies ielādējamā momentuzņēmumā, un, ja uz tā noklikšķināsi, tiks sākts atjaunošanas process. Alternatīvi vari izmantot `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## Ko aptver atjaunošana

Atjaunošana atgriež tavu saknes failu sistēmu, bet ne tavu `/home`. Tāpēc tā der salauzta sistēmas atjauninājuma atcelšanai, bet ne zaudētu personīgo failu atgūšanai.

Tas arī nozīmē, ka tava `~/.config` direktorija tiek saglabāta tāda, kāda tā ir. Tāpēc, ja atgriezies pie vecākas bibliotēkas vai lietojumprogrammas versijas, kas konfigurācijas failus glabā jaunā formātā, tev tas būs jārisina manuāli.

Tas pats attiecas uz paša Omarchy ierakstu par to, kuras migrācijas jau ir palaistas: tas atrodas tavā mājas direktorijā, tāpēc tas pēc atjaunošanas saglabājas. Migrācijas, kas tika palaistas pēc momentuzņēmuma izveides, paliek atzīmētas kā pabeigtas, lai gan to veiktās izmaiņas saknes failu sistēmā ir atceltas, un nākamais `omarchy update` tās vairs nepalaidīs. Tāpēc, ja pēc atjaunošanas atjaunināsi vēlreiz un kaut kas, ko iepriekšējais atjauninājums bija iestatījis, joprojām trūkst, tas, visticamāk, ir iemesls.
