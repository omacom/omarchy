# Aplicații desktop

Acestea sunt aplicațiile grafice care vin cu Omarchy, pentru lucrurile pe care preferați să nu le faceți într-un terminal. Majoritatea pornesc din meniul Omarchy (`Super + Space`, apoi tastezi numele), iar cele pe care le vei folosi zilnic au o tastă rapidă proprie. Browserele au [propriul lor capitol](18-browsers.md), la fel și [aplicațiile web](19-web-apps.md) și [aplicațiile de terminal](29-tuis.md).

## Fișiere și discuri

### Files

Files (Folio) este managerul grafic de fișiere. `Super + Shift + F` îl deschide, iar `Super + Shift + Alt + F` îl deschide în directorul în care se află terminalul tău, ceea ce te scutește de o mulțime de clicuri. `Ctrl + L` îți permite să tastezi o cale, iar apăsarea tastei `Space` pe orice fișier îl previzualizează la dimensiune completă fără să îl deschidă.

![Files afișând folderul Pictures în coloane, cu o previzualizare și detalii ale imaginii selectate](images/guis-folio.webp)

Conectezi un stick USB sau un card SD și este montat automat, așa că apare pur și simplu în bara laterală. Pentru orice lucru mai complicat — formatarea unei unități, verificarea stării SMART, crearea partițiilor — lansează _Disks_ din meniul Omarchy (`Super + Space`). SMART este raportul propriu de sănătate al unității.

O unitate criptată își cere parola când este conectată. Ca una să se deblocheze singură:

1. Adaugă-i un fișier-cheie cu `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Găsește UUID-ul partiției criptate cu `lsblk -dno UUID /dev/sdX1`.
3. Pune fișierul-cheie la `~/.config/omarchy/drive-keys/<UUID>`, citibil doar de tine (`chmod 600`).

Dacă acel fișier-cheie lipsește sau este refuzat, ți se cere parola ca de obicei.

Dublu clic urmează valori implicite logice: imaginile, videoclipurile și muzica se deschid în Omaview, PDF-urile în Document Viewer, Markdown în Omawrite, iar textul simplu în editorul tău, Plain dacă nu alegi altul la _Setup > Defaults > Editor_.

#### Alte computere, partajări în rețea și telefoane

Mașinile din rețeaua ta [Tailscale](36-networking.md#tailscale) apar singure în bara laterală din Files și se deschid prin SFTP. Acesta este cel mai simplu mod de a ajunge la propriile tale computere.

O partajare Windows sau un NAS necesită mai întâi o comandă într-un terminal. Omarchy vine cu ce este necesar pentru a le monta, dar Files nu are un buton pentru asta:

```
gio mount smb://nas.local/photos
```

Cere un nume de utilizator și o parolă dacă partajarea le vrea. Partajarea apare apoi ca un folder sub `/run/user/$UID/gvfs/`, pe care îl poți deschide în Files apăsând `Ctrl + L` și tastând acea cale, și îl poți fixa cu `Ctrl + P` ca să fie la un clic data viitoare. NFS funcționează la fel cu `nfs://server/path`. `gio mount -u smb://nas.local/photos` o deconectează.

Un telefon Android funcționează la fel prin cablu USB. Setează telefonul la _File transfer_ când te întreabă pentru ce este cablul, apoi rulează `gio mount -li` ca să îi vezi adresa (începe cu `mtp://`), monteaz-o cu `gio mount`, iar stocarea lui apare în același folder.

iPhone-urile nu sunt acceptate prin cablu. Folosește în schimb [LocalSend](#localsend), care funcționează cu orice telefon din aceeași rețea Wi-Fi și nu are nevoie deloc de cablu.

#### Deschiderea unui fișier într-o altă aplicație

Pentru a deschide un fișier în ceva diferit de aplicația implicită, dă clic dreapta pe el în Files (sau apasă `Alt + Enter`) și alege să îl deschizi cu altă aplicație.

Browserul, terminalul și editorul tău se aleg la _Setup > Defaults_ în meniul Omarchy, iar fiecare aplicație urmează acea alegere.

Pentru orice alt tip de fișier, schimbi aplicația implicită dintr-un terminal. Să zicem că vrei ca PDF-urile să se deschidă în Chrome în loc de Document Viewer:

1. Întreabă ce tip de fișier este: `xdg-mime query filetype ~/Documents/report.pdf` răspunde `application/pdf`.
2. Găsește numele aplicației: `ls /usr/share/applications ~/.local/share/applications` listează fiecare aplicație ca fișier `.desktop`, iar al lui Chrome este `google-chrome.desktop`.
3. Pune cele două împreună: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` arată ce este setat chiar acum.

### Disktree

Când unitatea se umple și nu ai nicio idee ce o mănâncă, lansează [Disktree](https://github.com/tobi/disktree) din meniul Omarchy (`Super + Space`). Afișează o hartă arborescentă grafică a directorului tău home. Blocurile mai mari ocupă mai mult spațiu; intră în directoare cu tastatura sau mouse-ul, marchează ce trebuie să dispară și verifică selecțiile înainte de a șterge ceva. Rulează `disktree --disk` pentru a scana întregul disc.

## Scriere și birou

### Plain

[Plain](https://github.com/omacom/plain) este editorul de text propriu al lui Omarchy, extrem de simplu, pentru fișiere de configurare, cu taste obișnuite precum `Ctrl + S`, `Ctrl + Z` și `Ctrl + F`. Este editorul implicit la instalările noi, așa că el deschide fișierele de configurare și text dacă nu alegi altul la _Setup > Defaults > Editor_.

![Plain editând un fișier de configurare Lua, cu o listă de fișiere în bara laterală](images/guis-plain.webp)

Pornești Plain cu `Super + Shift + N` sau ca _Text Editor_ prin meniul Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) este aplicația de scriere Markdown proprie a lui Omarchy, extrem de simplă. Fără vault-uri, fără plugin-uri, doar tu și cuvintele.

Pornești Omawrite cu `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) este o aplicație gratuită și foarte extensibilă de luat notițe, care folosește fișiere Markdown simple pentru stocare.

Obsidian este gratuit pentru toate scopurile, inclusiv pentru uz personal, comercial și non-profit. Oferă și un [supliment comercial pentru sincronizare](https://obsidian.md/sync) cu aplicațiile mobile pe iOS și Android (vezi [prețurile](https://obsidian.md/pricing)).

Pornești Obsidian cu `Super + Shift + O`. Ca să urmeze tema ta Omarchy, selectează tema Omarchy la _Appearance > Themes_ în interiorul aplicației.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) este un pachet office complet, cu procesor de text, foi de calcul, prezentări, aplicație de desen și multe altele. Este compatibil cu fișierele din Microsoft Office, așa că acesta este un mod excelent de a putea deschide acele documente Word.

Pornești LibreOffice prin meniul Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) este aplicația de prezentări proprie a lui Omarchy. Prezentarea ta este un singur fișier Markdown, cu imaginile și videoclipurile lui lângă el: scrii fiecare diapozitiv sub o previzualizare live, tragi diapozitivele în ordine, apoi prezinți pe tot ecranul sau exporți în PDF și PowerPoint. Ba chiar preia tema ta Omarchy.

![Hype editând un diapozitiv, cu miniaturi ale diapozitivelor în stânga și Markdown-ul diapozitivului sub previzualizare](images/guis-hype.webp)

Pornești Hype prin meniul Omarchy (`Super + Space`). Apasă `?` în interiorul lui ca să vezi fiecare tastă rapidă.

### Signed

[Signed](https://github.com/omacom/signed) este modul propriu al lui Omarchy de a semna PDF-uri și de a le completa. Pune semnătura ta salvată, text și data de astăzi oriunde pe o pagină, apoi salvează o copie semnată lângă original. Vezi [Completarea PDF-urilor](21-filling-out-pdfs.md) pentru cum se face.

![Signed cu un contract de închiriere completat cu date și o semnătură](images/guis-signed.webp)

Pornești Signed prin meniul Omarchy (`Super + Space`) sau deschizi un PDF cu el din managerul de fișiere.

## Imagini, video și muzică

### Omaview

[Omaview](https://github.com/omacom/omaview) este vizualizatorul de imagini și playerul media propriu al lui Omarchy: o singură fereastră pentru fotografiile, videoclipurile și muzica ta. Deschizi o fotografie, iar tastele săgeți trec prin restul folderului ei, `N` și `P` fac asta pentru orice, iar `Ctrl + M` arată întregul folder ca o grilă. Afișează și fotografii HEIC, AVIF și JPEG XL și reia de unde ai rămas în orice lucru lung.

![Omaview afișând un folder de imagini ca o grilă de miniaturi](images/guis-omaview.webp)

Apasă `F` pentru ecran complet, `E` pentru a edita o imagine în Omasnap sau a tăia un videoclip în Omacut, `Ctrl + P` pentru a imprima o imagine și `Delete` pentru a muta un fișier în Trash (`Ctrl + Z` îl aduce înapoi). Apasă `?` în interiorul lui ca să vezi fiecare tastă rapidă.

Pornești Omaview ca _Media Viewer_ prin meniul Omarchy (`Super + Space`) sau pur și simplu dai dublu clic pe o imagine, un videoclip sau o melodie în managerul de fișiere.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) este instrumentul propriu al lui Omarchy pentru tăierea videoclipurilor. Când tot ce ai nevoie este să tai începutul și sfârșitul unui clip, bate pornirea unui editor video complet.

Pornești Omacut prin meniul Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) este recorderul de webcam propriu al lui Omarchy. Alege-ți camera și microfonul o singură dată, apoi apasă `Space` pentru a înregistra și din nou pentru a pune pauză și a relua aceeași înregistrare. Înregistrează întotdeauna la cea mai mare rezoluție a camerei tale, cu un indicator live al microfonului, ca să îți poți verifica nivelurile înainte să începi.

Oprești înregistrarea și ea se deschide imediat într-un editor integrat. Dă dublu clic pe un clip ca să îl împarți, trage mânerele ca să tai fiecare bucată și elimină părțile pe care nu le vrei. Apoi salvează-l ca MP4. Înregistrarea ta originală este păstrată până când o arunci, așa că poți oricând să revii și să o tai altfel.

Pornești Monologue prin meniul Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) creează imagini, clipuri video și melodii pe mașina ta, cu [modelele locale](32-ai.md#local-models) ale lui Omarchy. Descrie o imagine și privește-o cum apare, apoi schimb-o spunând ce ar trebui să se schimbe.

![Fantasi afișând o imagine generată, cu rezultate anterioare pe laterală](images/guis-fantasi.webp)

Pornești Fantasi prin meniul Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) redă muzică fără sfârșit în genul pe care îl alegi, creată pe mașina ta de modelul muzical local.

![Flowtunes redând o melodie lo-fi, cu o formă de undă și controale de redare](images/guis-flowtunes.webp)

Pornești Flowtunes prin meniul Omarchy (`Super + Space`).

## Partajare și mesagerie

### LocalSend

[LocalSend](https://localsend.org/) îți permite să trimiți fișiere către alte dispozitive din aceeași rețea care rulează aplicația, precum AirDrop de la Apple. Totuși, este multiplatformă, așa că poți trimite fișiere către și dinspre Windows, macOS, Android, iOS și, desigur, Linux.

Poți deschide meniul Share cu `Super + Ctrl + S` sau la _Trigger > Share_ în meniul Omarchy. Îți oferă patru opțiuni:

- **Clipboard** trimite tot ce ai copiat ca fișier text. Excelent pentru a duce un link sau un fragment pe telefon fără să îți trimiți e-mail ție însuți.
- **File** deschide un selector de fișiere în care poți selecta mai multe deodată.
- **Folder** trimite un director întreg.
- **Receive** deschide LocalSend propriu-zis, ca alt dispozitiv să îți poată trimite ceva.

Același lucru funcționează din terminal cu `omarchy share clipboard`, `omarchy share file [path]` și `omarchy share folder [path]`. Lasă calea deoparte și primești selectorul.

Poți trimite și direct din managerul de fișiere: dă clic dreapta pe orice selecție în Files și partajeaz-o cu LocalSend.

Firewall-ul lui Omarchy este închis implicit, cu excepția portului lui LocalSend, așa că asta funcționează din cutie la o instalare nouă. Vezi [securitatea](49-security.md).

### Signal

[Signal](https://signal.org/) este pionierul mesageriei criptate cap-la-cap și o opțiune excelentă de comunicare pentru oricine preferă să nu treacă printr-unul dintre marile conglomerate tech.

Pornești Signal cu `Super + Shift + G`. Nu face parte din instalarea de bază, așa că prima dată când apeși asta, Omarchy se va oferi să îl instaleze pentru tine (se află și la _Install > Service_ în meniul Omarchy).

## Utilitare și jocuri

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) este calculatorul propriu al lui Omarchy, care se deschide într-o fereastră plutitoare.

Pornești Omacalc cu `Super + Shift + Q` (sau cu tasta de calculator, dacă tastatura ta are una).

### Aether

[Aether](https://github.com/bjarneo/aether) este o aplicație de tematizare care poate extrage culori dintr-o imagine de fundal și le poate transforma într-o temă completă și coerentă. Este cel mai simplu mod de a-ți [face propria temă](43-making-your-own-theme.md).

Pornești Aether prin meniul Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, în meniul Omarchy (`Super + Space`), este locul unde trăiesc micile jocuri ale lui Omarchy. Fiecare este o singură pagină web care îți urmează tema:

![Lansatorul Game Vibes cu Cards selectat și mai multe jocuri în dreapta](images/guis-game-vibes.webp)

- **Checkmate** este un joc de șah 3D împotriva unui prieten sau a adversarului integrat.
- **Cards** este Klondike solitaire.
- **Death Wish** este un platformer precis la pixel, cu zece camere pline de țepi și fierăstraie.
- **Neon Swarm** este un shooter arcade.

Game Vibes se deschide pe tot ecranul: `Super + F` îl transformă într-o fereastră, iar `Super + W` îl închide.

| Tastă | Funcție |
| --- | --- |
| Săgeți și `Return` | Alege un joc |
| `Esc` de pe ecranul de titlu al unui joc sau `Q` cât timp este în pauză | Revino la listă |
| `N` în listă | Începe un joc nou cu [agentul](32-ai.md) tău |
| `T` în listă | Schimbă tema lansatorului: Cracktro, Synthwave, Arcade sau Terminal |
| `V` pe un joc | Deschide-l cu chatul agentului lângă el și continuă să lucrezi la el live |

Jocurile pe care le faci cu un agent apar și aici: alege _Make something cool > Game_ în panoul agenților și descrie unul sau numește un joc deja în Game Vibes ca să continui să lucrezi la el. Agentul îl copiază în `~/Games/vibes`, unde este al tău ca să îl schimbi, și îl deschide când este gata. Poți face acea copie tu însuți cu `omarchy games vibes copy <game>`.

Un joc pe care îl partajează altcineva se instalează ca o temă: alege _Install > Gaming > Game Vibes_ și lipește adresa lui git sau rulează `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ scoate unul din nou, iar _Update > Game Vibes Games_ aduce versiuni noi. Jocurile folosesc copia de three.js care vine cu Omarchy, așa că se joacă fără conexiune.
