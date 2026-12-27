# Aplicații desktop

Acestea sunt aplicațiile grafice care vin cu Omarchy, pentru lucrurile pe care preferi să nu le faci într-un terminal. Majoritatea pornesc din meniul Omarchy (`Super + Space`, apoi tastezi numele), iar cele pe care le vei folosi zilnic au propria lor tastă rapidă. Browserele au [propriul lor capitol](18-browsers.md), la fel și [aplicațiile web](19-web-apps.md) și [aplicațiile de terminal](29-tuis.md).

## Fișiere și discuri

### Files

Files (Folio) este managerul grafic de fișiere. `Super + Shift + F` îl deschide, iar `Super + Shift + Alt + F` îl deschide în directorul în care se află terminalul tău, ceea ce te scutește de o mulțime de clicuri. `Ctrl + L` îți permite să tastezi o cale, iar apăsarea tastei `Space` pe orice fișier îl previzualizează la dimensiune completă fără să-l deschidă.

![Files afișând folderul Pictures în coloane, cu o previzualizare și detalii ale imaginii selectate](images/guis-folio.webp)

Conectează un stick USB sau un card SD și este montat automat, așa că apare pur și simplu în bara laterală. Pentru orice lucru mai complicat — formatarea unei unități, verificarea stării SMART, crearea de partiții — lansează _Disks_ din meniul Omarchy (`Super + Space`). SMART este raportul propriu de sănătate al unității.

O unitate criptată îți cere parola când este conectată. Pentru ca una să se deblocheze singură:

1. Adaugă-i un fișier de cheie cu `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Găsește UUID-ul partiției criptate cu `lsblk -dno UUID /dev/sdX1`.
3. Pune fișierul de cheie la `~/.config/omarchy/drive-keys/<UUID>`, astfel încât să poată fi citit doar de tine (`chmod 600`).

Dacă acel fișier de cheie lipsește sau este refuzat, ți se cere parola ca de obicei.

Dublu-clicul urmează setări implicite sensibile: pozele, videoclipurile și muzica se deschid în Omaview, PDF-urile în Document Viewer, Markdown în Omawrite, iar textul simplu în editorul tău, Plain dacă nu alegi altul la _Setup > Defaults > Editor_.

#### Alte computere, partajări în rețea și telefoane

Computerele din rețeaua ta [Tailscale](36-networking.md#tailscale) apar singure în bara laterală din Files și se deschid prin SFTP. Acesta este cel mai simplu mod de a ajunge la propriile tale computere.

O partajare Windows sau un NAS necesită mai întâi o comandă într-un terminal. Omarchy vine cu tot ce este necesar pentru a le monta, dar Files nu are un buton pentru asta:

```
gio mount smb://nas.local/photos
```

Îți cere un nume de utilizator și o parolă dacă partajarea le vrea. Partajarea apare apoi ca un folder sub `/run/user/$UID/gvfs/`, pe care îl poți deschide în Files apăsând `Ctrl + L` și tastând acea cale, și îl poți fixa cu `Ctrl + P` ca data viitoare să fie la un clic distanță. NFS funcționează la fel cu `nfs://server/path`. `gio mount -u smb://nas.local/photos` îl deconectează.

Un telefon Android funcționează la fel printr-un cablu USB. Setează telefonul la _File transfer_ când te întreabă la ce folosește cablul, apoi rulează `gio mount -li` ca să-i vezi adresa (începe cu `mtp://`), monteaz-o cu `gio mount`, iar spațiul său de stocare apare în același folder.

iPhone-urile nu sunt acceptate printr-un cablu. Folosește în schimb [LocalSend](#localsend), care funcționează cu orice telefon din aceeași rețea Wi-Fi și nu are nevoie de niciun cablu.

#### Deschiderea unui fișier într-o altă aplicație

Pentru a deschide un fișier în altceva decât în aplicația implicită, dă clic dreapta pe el în Files (sau apasă `Alt + Enter`) și alege să îl deschizi cu o altă aplicație.

Browserul, terminalul și editorul tău se aleg la _Setup > Defaults_ în meniul Omarchy, iar fiecare aplicație urmează acea alegere.

Pentru orice alt tip de fișier, schimbi aplicația implicită dintr-un terminal. Să zicem că vrei ca PDF-urile să se deschidă în Chrome în loc de Document Viewer:

1. Întreabă ce tip de fișier este: `xdg-mime query filetype ~/Documents/report.pdf` răspunde `application/pdf`.
2. Găsește numele aplicației: `ls /usr/share/applications ~/.local/share/applications` listează fiecare aplicație ca fișier `.desktop`, iar cel al lui Chrome este `google-chrome.desktop`.
3. Pune-le împreună: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` arată ce este setat în acest moment.

### Disktree

Când unitatea se umple și nu ai nicio idee ce o mănâncă, lansează [Disktree](https://github.com/tobi/disktree) din meniul Omarchy (`Super + Space`). Îți arată o hartă arborescentă grafică a directorului tău personal. Blocurile mai mari ocupă mai mult spațiu; intră în directoare cu tastatura sau mouse-ul, marchează ce trebuie să dispară și verifică-ți selecțiile înainte să ștergi ceva. Rulează `disktree --disk` pentru a scana întregul disc.

## Scriere și birou

### Plain

[Plain](https://github.com/omacom/plain) este editorul de text propriu al lui Omarchy, simplu de tot, pentru fișiere de configurare, cu taste obișnuite precum `Ctrl + S`, `Ctrl + Z` și `Ctrl + F`. Este editorul implicit pe instalările noi, așa că este cel care deschide fișierele de configurare și de text dacă nu alegi altul la _Setup > Defaults > Editor_.

![Plain editând un fișier de configurare Lua, cu o listă de fișiere în bara laterală](images/guis-plain.webp)

Pornești Plain cu `Super + Shift + N` sau ca _Text Editor_ prin meniul Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) este aplicația proprie a lui Omarchy, simplă de tot, pentru scris în Markdown. Fără vault-uri, fără plugin-uri, doar tu și cuvintele.

Pornești Omawrite cu `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) este o aplicație gratuită și foarte extensibilă pentru luarea de notițe, care folosește fișiere Markdown simple pentru stocare.

Obsidian este gratuit în orice scop, inclusiv pentru uz personal, comercial și non-profit. Oferă și un [supliment comercial pentru sincronizare](https://obsidian.md/sync) cu aplicații mobile pe iOS și Android (vezi [prețurile](https://obsidian.md/pricing)).

Pornești Obsidian cu `Super + Shift + O`. Pentru ca acesta să urmeze tema ta Omarchy, selectează tema Omarchy prin _Appearance > Themes_ în interiorul aplicației.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) este un pachet office complet, cu procesor de text, foi de calcul, prezentări, aplicație de desen și multe altele. Este compatibil cu fișiere din Microsoft Office, așa că acesta este un mod excelent de a putea deschide acele documente Word.

Pornești LibreOffice prin meniul Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) este aplicația proprie de prezentări a lui Omarchy. Prezentarea ta este un singur fișier Markdown, cu imaginile și videoclipurile lui alături: scrii fiecare diapozitiv sub o previzualizare live, tragi diapozitivele în ordine, apoi prezinți pe tot ecranul sau exporți în PDF și PowerPoint. Ba chiar preia și tema ta Omarchy.

![Hype editând un diapozitiv, cu miniaturi ale diapozitivelor în stânga și Markdown-ul diapozitivului sub previzualizare](images/guis-hype.webp)

Pornești Hype prin meniul Omarchy (`Super + Space`). Apasă `?` în interior pentru a vedea toate tastele rapide.

### Signed

[Signed](https://github.com/omacom/signed) este modul propriu al lui Omarchy de a semna PDF-uri și de a le completa. Pune semnătura ta salvată, text și data de azi oriunde pe o pagină, apoi salvează o copie semnată alături de original. Vezi [Completarea PDF-urilor](21-filling-out-pdfs.md) pentru cum se face.

![Signed cu un contract de închiriere completat cu date și o semnătură](images/guis-signed.webp)

Pornești Signed prin meniul Omarchy (`Super + Space`) sau deschizi un PDF cu el din managerul de fișiere.

## Poze, video și muzică

### Omaview

[Omaview](https://github.com/omacom/omaview) este propriul vizualizator de poze și player media al lui Omarchy: o singură fereastră pentru fotografiile, videoclipurile și muzica ta. Deschide o fotografie și tastele săgeată parcurg restul folderului ei, `N` și `P` fac același lucru pentru orice, iar `Ctrl + M` arată întregul folder ca o grilă. Afișează și fotografii HEIC, AVIF și JPEG XL și continuă de unde ai rămas în orice lucru lung.

![Omaview afișând un folder de poze ca o grilă de miniaturi](images/guis-omaview.webp)

Apasă `F` pentru ecran complet, `E` pentru a edita o poză în Omasnap sau a tăia un videoclip în Omacut, `Ctrl + P` pentru a imprima o poză și `Delete` pentru a muta un fișier în Trash (`Ctrl + Z` îl aduce înapoi). Apasă `?` în interior pentru a vedea toate tastele rapide.

Pornești Omaview ca _Media Viewer_ prin meniul Omarchy (`Super + Space`) sau pur și simplu dai dublu clic pe o poză, un videoclip sau un cântec în managerul de fișiere.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) este propriul tăietor de videoclipuri al lui Omarchy. Când tot ce ai nevoie este să tai începutul și sfârșitul unui clip, bate pornirea unui editor video complet.

Pornești Omacut prin meniul Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) este propriul înregistrator cu webcam al lui Omarchy. Alege-ți camera și microfonul o dată, apoi apasă `Space` pentru a înregistra și din nou pentru a pune pauză și a relua aceeași înregistrare. Înregistrează întotdeauna la cea mai mare rezoluție a camerei tale, cu un indicator live al microfonului, ca să-ți poți verifica nivelurile înainte să începi.

Oprește înregistrarea și se deschide imediat într-un editor încorporat. Dă dublu clic pe un clip pentru a-l împărți, trage mânerele pentru a tăia fiecare bucată și elimină părțile pe care nu le vrei. Apoi salvează-l ca MP4. Înregistrarea ta originală este păstrată până când o arunci, așa că poți oricând să te întorci și să o tai altfel.

Pornești Monologue prin meniul Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) creează poze, clipuri video și cântece pe propria ta mașină, cu [modelele locale](32-ai.md#local-models) ale lui Omarchy. Descrie o poză și privește-o cum apare, apoi schimb-o spunând ce ar trebui să se schimbe.

![Fantasi afișând o imagine generată, cu rezultate anterioare pe laterală](images/guis-fantasi.webp)

Pornești Fantasi prin meniul Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) redă muzică nesfârșită în genul pe care îl alegi, creată pe propria ta mașină de modelul local de muzică.

![Flowtunes redând o melodie lo-fi, cu o formă de undă și controale de redare](images/guis-flowtunes.webp)

Pornești Flowtunes prin meniul Omarchy (`Super + Space`).

## Partajare și mesagerie

### LocalSend

[LocalSend](https://localsend.org/) îți permite să trimiți fișiere către alte dispozitive din aceeași rețea care rulează aplicația, ca AirDrop de la Apple. Totuși, este multiplatformă, așa că poți trimite fișiere către și dinspre Windows, macOS, Android, iOS și, desigur, Linux.

Poți deschide meniul Share pe `Super + Ctrl + S` sau la _Trigger > Share_ în meniul Omarchy. Îți oferă patru opțiuni:

- **Clipboard** trimite tot ce ai copiat ca fișier text. Excelent pentru a duce un link sau un fragment pe telefon fără să-ți trimiți un e-mail.
- **File** deschide un selector de fișiere în care poți selecta mai multe deodată.
- **Folder** trimite un întreg director.
- **Receive** deschide LocalSend propriu-zis, ca un alt dispozitiv să-ți poată trimite ceva.

Același lucru funcționează din terminal cu `omarchy share clipboard`, `omarchy share file [path]` și `omarchy share folder [path]`. Omite calea și obții selectorul.

Poți trimite și direct din managerul de fișiere: dă clic dreapta pe orice selecție în Files și partajeaz-o cu LocalSend.

Firewall-ul lui Omarchy este închis implicit, cu excepția portului lui LocalSend, așa că acest lucru funcționează din prima pe o instalare proaspătă. Vezi [securitatea](49-security.md).

### Signal

[Signal](https://signal.org/) este pionierul mesageriei criptate cap la cap și o opțiune excelentă de comunicare pentru oricine ar prefera să nu treacă printr-unul dintre marile conglomerate tech.

Pornești Signal cu `Super + Shift + G`. Nu face parte din instalarea de bază, așa că prima dată când apeși asta, Omarchy îți va oferi să îl instaleze pentru tine (se află și la _Install > Service_ în meniul Omarchy).

## Utilitare și jocuri

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) este propriul calculator al lui Omarchy, care se deschide într-o fereastră plutitoare.

Pornești Omacalc cu `Super + Shift + Q` (sau cu tasta de calculator, dacă tastatura ta are una).

### Aether

[Aether](https://github.com/bjarneo/aether) este o aplicație de tematizare care poate extrage culori dintr-o imagine de fundal și le poate transforma într-o temă completă și coerentă. Este cel mai simplu mod de a-ți [face propria temă](43-making-your-own-theme.md).

Pornești Aether prin meniul Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, în meniul Omarchy (`Super + Space`), este locul în care trăiesc micile jocuri ale lui Omarchy. Fiecare este o singură pagină web care urmează tema ta:

![Lansatorul Game Vibes cu Cards selectat și mai multe jocuri în dreapta](images/guis-game-vibes.webp)

- **Checkmate** este un joc de șah 3D împotriva unui prieten sau a adversarului încorporat.
- **Cards** este Klondike solitaire.
- **Death Wish** este un platformer precis la nivel de pixel, cu zece camere pline de țepi și fierăstraie.
- **Neon Swarm** este un shooter arcade.

Game Vibes se deschide pe tot ecranul: `Super + F` îl face fereastră, iar `Super + W` îl închide.

| Tastă | Funcție |
| --- | --- |
| Săgeți și `Return` | Alege un joc |
| `Esc` de pe ecranul de titlu al unui joc sau `Q` în timp ce este în pauză | Întoarce-te la listă |
| `N` în listă | Începe un joc nou cu [agentul](32-ai.md) tău |
| `T` în listă | Schimbă tema lansatorului: Cracktro, Synthwave, Arcade sau Terminal |
| `V` pe un joc | Deschide-l cu chatul agentului alături și continuă să lucrezi la el live |

Jocurile pe care le faci cu un agent apar și aici: alege _Vibe Studios > Game_ în panoul de agenți și descrie unul sau numește un joc deja existent în Game Vibes pentru a continua să lucrezi la el. Agentul îl copiază în `~/Games/vibes`, unde este al tău ca să-l schimbi, și îl deschide când a terminat. Poți face singur acea copie cu `omarchy games vibes copy <game>`.

Un joc pe care îl partajează altcineva se instalează ca o temă: alege _Install > Gaming > Game Vibes_ și lipește adresa lui git sau rulează `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ scoate unul din nou, iar _Update > Game Vibes Games_ aduce versiuni noi. Jocurile folosesc copia de three.js care vine cu Omarchy, așa că se joacă fără conexiune.
