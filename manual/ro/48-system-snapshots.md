# Instantanee ale sistemului

Un instantaneu este o copie salvată a sistemului tău în care poți porni din nou atunci când ceva se strică. Omarchy creează unul automat înaintea fiecărei actualizări, așa că o actualizare nereușită nu este niciodată la mai mult de o repornire distanță de a fi anulată. Poți crea unul propriu oricând cu `omarchy snapshot create`.

Un instantaneu acoperă sistemul, nu fișierele tale. Readuce sistemul de fișiere rădăcină, unde se află sistemul de operare și pachetele lui, dar nu și `/home`. Așadar, este remediul pentru o actualizare de sistem stricată, nu o modalitate de a recupera fișiere personale pierdute. Pentru acelea ai nevoie de o copie de rezervă proprie: vezi [instantaneele nu sunt copii de rezervă](#snapshots-are-not-backups).

## Ce bootloader ai?

Bootloader-ul este micul program care pornește Omarchy atunci când mașina pornește și tot acolo sunt listate instantaneele la pornire. Omarchy folosește unul din două, iar pașii diferă. Rulează `omarchy boot backend` ca să vezi pe care îl ai:

| Afișează | Ai | Prezent pe |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Instalări UEFI noi |
| `limine` | Limine | Instalări mai vechi, mașini BIOS și Mac-uri Intel |

## Cu systemd-boot

1. **Pornește din instantaneu.** Alege _System > Snapshots_ în meniul Omarchy (`Super + Space`) și alege instantaneul în care vrei să pornești. Mașina repornește în el o singură dată. Dacă sistemul nu pornește suficient încât să poți face asta, ține apăsat `Space` în timp ce mașina pornește ca să vezi meniul de pornire, unde fiecare instantaneu este listat de la cel mai nou la cel mai vechi, împreună cu versiunea Omarchy și data lui.
2. **Încearcă-l.** Un instantaneu pornește cu un strat temporar deasupra, așa că îl poți folosi normal, dar tot ce schimbi dispare la următoarea repornire.
3. **Fă-l sistemul tău.** Dă clic pe notificarea care apare atunci când te autentifici, alege _System > Snapshots > Restore This Snapshot_ sau rulează `omarchy snapshot restore`. Restaurarea are loc în timp ce mașina repornește.

Sistemul așa cum era înainte de restaurare rămâne în meniul de pornire ca _Before restore_, iar `omarchy snapshot restore backup` îl readuce.

Din terminal:

| Comandă | Ce face |
| --- | --- |
| `omarchy snapshot list` | Listează instantaneele în care poți porni |
| `omarchy snapshot boot 12` | Repornește o singură dată în instantaneul 12 |
| `omarchy snapshot restore 12` | Face din instantaneul 12 sistemul la următoarea repornire |
| `omarchy snapshot restore --cancel` | Te răzgândești înainte de acea repornire |

## Cu Limine

1. **Deschide meniul de pornire.** Rămâne ascuns în mod implicit, așa că apasă orice tastă imediat ce pornește Limine ca să îl afișezi.
2. **Pornește din instantaneu.** Alege instantaneul în care vrei să pornești în funcție de dată și versiune. Versiunea Omarchy de la momentul instantaneului este afișată în colțul din stânga jos.

![Meniul de pornire Limine cu o listă de instantanee datate sub Omarchy](images/snapshots-bootloader.webp)

3. **Fă-l sistemul tău.** După ce te-ai autentificat, apare o notificare care îți spune că te afli într-un instantaneu din care se poate porni. Dă clic pe ea ca să începi restaurarea sau rulează `omarchy snapshot restore`.

![O notificare care spune că ești într-un instantaneu și că ar trebui să îl restaurezi înainte de a reporni](images/snapshots-restore.webp)

O instalare Limine trece la systemd-boot atunci când rulezi _Setup > Security > Secure Boot_ (vezi [Secure Boot](49-security.md#secure-boot)). Această trecere nu poate fi anulată și șterge instantaneele create înaintea ei, așa că mai întâi asigură-te că nu ai nevoie de niciunul dintre ele.

## Ce nu atinge o restaurare

Pentru că `/home` nu este readus la starea anterioară, două lucruri te pot surprinde după o restaurare:

- **Directorul tău `~/.config` este păstrat ca atare.** Dacă revii la o versiune anterioară a unei biblioteci sau aplicații care își stochează fișierele de configurare într-un format mai nou, va trebui să rezolvi asta manual.
- **Evidența Omarchy privind migrările care au fost rulate este păstrată și ea.** Se află în directorul tău personal, așa că migrările care au fost rulate după crearea instantaneului rămân marcate ca finalizate, chiar dacă modificările pe care le-au făcut în sistemul de fișiere rădăcină au fost anulate, iar următoarea `omarchy update` nu le va rula din nou. Așadar, dacă actualizezi din nou după o restaurare și încă lipsește ceva ce o actualizare anterioară configurase, acesta este motivul probabil.

## Instantaneele nu sunt copii de rezervă

Instantaneele protejează sistemul, nu munca ta. Nu includ directorul tău personal și se află pe aceeași unitate ca tot restul, așa că nu pot readuce un fișier pe care l-ai șters și dispar dacă unitatea moare sau laptopul este furat. Omarchy nu face copii de rezervă ale fișierelor tale pentru tine. Trebuie să alegi o modalitate și să o configurezi.

Lucrurile care merită păstrate se află toate în directorul tău personal: documentele, imaginile și proiectele tale, setările tale din `~/.config` și cheile tale din `~/.ssh`. Trei modalități simple de a păstra o a doua copie:

- **Sincronizează în cloud.** Instalează Dropbox cu _Install > Service > Dropbox_ și păstrează-ți documentele în folderul lui. Vezi [aplicații și servicii comerciale](22-commercial-apps-services.md).
- **Copiază pe o unitate externă.** Conecteaz-o și verifică unde apare în Files. Dacă se montează la `/run/media/$USER/Backup`, rulează `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Rulările ulterioare copiază fișierele modificate și păstrează fișierele pe care le-ai șters de pe laptop. Folosește o unitate criptată dacă copiezi fișiere sensibile, cum ar fi cheile SSH.
- **Copiază pe altă mașină.** Același `rsync` funcționează prin SSH: `rsync -a ~/Work/ nas:Work/`. Pentru un folder pe care vrei să îl oglindești continuu în timp ce lucrezi, vezi `rsw` în [funcții shell](28-shell-functions.md).

Codul este cel mai în siguranță atunci când este trimis către un remote git. Pentru care fișiere de setări sunt ale tale și merită păstrate, vezi [dotfiles](44-dotfiles.md).

Oricare ai alege, o copie de rezervă care stă în aceeași geantă cu laptopul acoperă doar jumătate din ce poate merge prost.
