# Interfețe grafice

## Files

Files (Folio) este managerul grafic de fișiere. `Super + Shift + F` îl deschide, iar `Super + Shift + Alt + F` îl deschide în directorul în care se află terminalul tău, ceea ce te scutește de o mulțime de clicuri. `Ctrl + L` îți permite să tastezi o cale, iar apăsarea tastei `Space` pe orice fișier îl previzualizează la dimensiune completă, fără să-l deschizi.

Conectezi un stick USB sau un card SD și este montat automat, așa că apare pur și simplu în bara laterală. Pentru orice lucru mai complicat — formatarea unei unități, verificarea stării SMART, crearea de partiții — lansează _Disks_ din lansatorul de aplicații (`Super + Space`).

O unitate criptată își cere parola atunci când este conectată. Pentru ca una să se deblocheze singură, adaugă-i un fișier-cheie cu `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` și pune acel fișier-cheie la `~/.config/omarchy/drive-keys/<UUID>`, numit după UUID-ul pe care îl afișează `lsblk -dno UUID /dev/sdX1` pentru partiția criptată și care poate fi citit doar de tine (`chmod 600`). Dacă acel fișier-cheie lipsește sau este refuzat, ți se cere parola ca de obicei.

Dublu-clicul urmează valori implicite rezonabile: imaginile, videoclipurile și muzica se deschid în Omaview, PDF-urile în Document Viewer, Markdown în Omawrite, iar textul simplu în editorul tău, Plain dacă nu alegi altul la _Setup > Defaults > Editor_.

## Disktree

Când unitatea se umple și nu ai nicio idee ce o mănâncă, lansează [Disktree](https://github.com/tobi/disktree) din lansatorul de aplicații (`Super + Space`). Afișează o hartă arborescentă grafică a directorului tău personal. Blocurile mai mari ocupă mai mult spațiu; intră în directoare cu tastatura sau cu mouse-ul, marchează ce trebuie să dispară și verifică-ți selecțiile înainte să ștergi ceva. Rulează `disktree --disk` pentru a scana întregul disc.

## Obsidian

[Obsidian](https://obsidian.md/) este o aplicație gratuită și foarte extensibilă pentru luarea de notițe, care folosește fișiere Markdown simple pentru stocare.

Obsidian este gratuit pentru toate scopurile, inclusiv pentru uz personal, comercial și non-profit.

Obsidian oferă și un [supliment comercial pentru sincronizare](https://obsidian.md/sync) cu aplicațiile mobile pe iOS și Android. (https://obsidian.md/pricing).

Pornești Obsidian cu `Super + Shift + O`. Pentru a folosi sincronizarea temei, trebuie să selectezi tema `Omarchy` în setări.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) este propria aplicație de scris în Markdown a Omarchy, extrem de simplă. Fără vault-uri, fără pluginuri, doar tu și cuvintele.

Pornești Omawrite cu `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) este propriul editor de text al Omarchy, extrem de simplu, pentru fișiere de configurare, cu taste obișnuite precum `Ctrl + S`, `Ctrl + Z` și `Ctrl + F`. Este editorul implicit la instalările noi, așa că el este cel care deschide fișierele de configurare și de text, dacă nu alegi altul la _Setup > Defaults > Editor_.

Pornești Plain cu `Super + Shift + N` sau ca _Text Editor_ prin lansatorul de aplicații (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) creează imagini, clipuri video și melodii pe propriul tău computer, cu [modelele locale](17-ai.md#local-models) ale Omarchy. Descrie o imagine și o vezi cum apare, apoi o modifici spunând ce trebuie schimbat.

Pornești Fantasi prin lansatorul de aplicații (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) redă muzică fără sfârșit în genul ales de tine, creată pe propriul tău computer de modelul muzical local.

Pornești Flowtunes prin lansatorul de aplicații (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) este un instrument de bază pentru editarea imaginilor, excelent pentru decupare, redimensionare și alte manipulări de bază. Doar nu te aștepta la o alternativă la Photoshop. Dar tot are Magic Wand și straturi!

Pornești Pinta prin lansatorul de aplicații (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) este o aplicație de tematizare care poate extrage culori dintr-o imagine de fundal și le poate transforma într-o temă completă și coerentă. Este cel mai simplu mod de a-ți [crea propria temă](43-making-your-own-theme.md).

Pornești Aether prin lansatorul de aplicații (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) îți permite să trimiți fișiere către alte dispozitive din aceeași rețea care rulează aplicația, ca AirDrop de la Apple. Este însă multiplatformă, așa că poți trimite fișiere către și dinspre Windows, macOS, Android, iOS și, desigur, Linux.

Poți deschide meniul Share cu `Super + Ctrl + S` sau la _Trigger > Share_ în meniul Omarchy. Îți oferă patru opțiuni:

- **Clipboard** trimite tot ce ai copiat ca fișier text. Excelent pentru a trimite un link sau un fragment pe telefon, fără să-ți trimiți un e-mail.
- **File** deschide un selector de fișiere în care poți selecta mai multe deodată.
- **Folder** trimite un director întreg.
- **Receive** deschide LocalSend propriu-zis, astfel încât alt dispozitiv să-ți poată trimite ceva.

Același lucru funcționează din terminal cu `omarchy share clipboard`, `omarchy share file [path]` și `omarchy share folder [path]`. Omite calea și obții selectorul.

Poți trimite și direct din managerul de fișiere: fă clic dreapta pe orice selecție în Files și partajeaz-o cu LocalSend.

Firewall-ul Omarchy este închis în mod implicit, cu excepția portului LocalSend, așa că acest lucru funcționează din prima la o instalare proaspătă. Vezi [securitatea](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) este un pachet office complet, cu procesor de text, foi de calcul, prezentări, aplicație de desen și multe altele. Este compatibil cu fișierele din Microsoft Office, așa că este o modalitate excelentă de a putea deschide acele documente Word.

Pornești LibreOffice prin lansatorul de aplicații (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) este propria aplicație de prezentări a Omarchy, extrem de simplă. Prezentarea ta este un singur fișier Markdown, cu imaginile și videoclipurile lângă el: scrii fiecare diapozitiv sub o previzualizare live, tragi diapozitivele în ordine, apoi prezinți pe ecran complet sau exporți în PDF și PowerPoint. Îți preia chiar și tema Omarchy.

Pornești Hype prin lansatorul de aplicații (`Super + Space`). Apasă `?` în interiorul ei pentru a vedea toate scurtăturile.

## Signed

[Signed](https://github.com/omacom/signed) este propria modalitate a Omarchy, extrem de simplă, de a semna PDF-uri și de a le completa. Pune semnătura ta salvată, text și data de azi oriunde pe o pagină, apoi salvează o copie semnată lângă original. Vezi [Completarea PDF-urilor](27-filling-out-pdfs.md) pentru a afla cum.

Pornești Signed prin lansatorul de aplicații (`Super + Space`) sau deschizi un PDF cu ea din managerul de fișiere.

## Game Vibes

Game Vibes, în lansatorul de aplicații (`Super + Space`), este locul în care trăiesc micile jocuri ale Omarchy: Checkmate, un joc de șah 3D împotriva unui prieten sau a adversarului integrat; Cards, un solitaire Klondike; Death Wish, un platformer precis la nivel de pixel, cu zece camere pline de țepi și fierăstraie; și Neon Swarm, un shooter arcade. Fiecare este o singură pagină web care îți urmează tema. Alege unul cu săgețile și `Enter` și revino la listă cu `Esc` de pe ecranul de titlu al unui joc sau cu `Q` cât timp este în pauză. Se deschide pe ecran complet: `Super + F` îl transformă într-o fereastră, iar `Super + W` îl închide. Apasă `N` în listă pentru a începe un joc nou cu agentul tău sau `V` pe un joc pentru a-l deschide cu chatul cu agentul lângă el și pentru a continua să lucrezi la el live.

Jocurile pe care le faci cu un agent apar și ele aici: alege _Make something cool → Game_ în panoul agenților și descrie unul sau numește un joc deja existent în Game Vibes pentru a continua să lucrezi la el. Agentul îl copiază în `~/Games/vibes`, unde este al tău ca să-l modifici, și îl deschide când este gata. Poți face această copie singur cu `omarchy games vibes copy <game>`. Un joc pe care îl partajează altcineva se instalează ca o temă: alege _Install > Gaming > Game Vibes_ și lipește adresa lui git sau rulează `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ elimină unul din nou, iar _Update > Game Vibes Games_ preia versiunile noi. Jocurile folosesc copia de three.js care vine cu Omarchy, așa că se joacă fără conexiune.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) este propriul calculator al Omarchy, extrem de simplu, care se deschide într-o fereastră flotantă.

Pornești Omacalc cu `Super + Shift + Q` (sau cu tasta pentru calculator, dacă tastatura ta are una).

## Signal

[Signal](https://signal.org/) este pionierul mesageriei criptate E2E și o opțiune excelentă de comunicare pentru oricine preferă să nu treacă printr-unul dintre marile conglomerate tehnologice.

Pornești Signal cu `Super + Shift + G`. Nu face parte din instalarea de bază, așa că prima dată când apeși această combinație, Omarchy îți va oferi să-l instaleze pentru tine (se află și la _Install > Service_ în meniul Omarchy).

## Omaview

[Omaview](https://github.com/omacom/omaview) este propriul vizualizator de imagini și player media al Omarchy, extrem de simplu: o singură fereastră pentru fotografiile, videoclipurile și muzica ta. Deschide o fotografie și tastele săgeată trec prin restul directorului ei, `N` și `P` fac asta pentru orice, iar `Ctrl + M` afișează întregul director sub formă de grilă. Afișează și fotografii HEIC, AVIF și JPEG XL și continuă de unde ai rămas în orice conținut lung.

Apasă `F` pentru ecran complet, `E` pentru a edita o imagine în Omasnap sau pentru a tăia un videoclip în Omacut, `Ctrl + P` pentru a imprima o imagine și `Delete` pentru a muta un fișier în Coș (`Ctrl + Z` îl aduce înapoi). Apasă `?` în interiorul ei pentru a vedea toate scurtăturile.

Pornești Omaview ca _Media Viewer_ prin lansatorul de aplicații (`Super + Space`) sau pur și simplu faci dublu clic pe o imagine, un videoclip sau o melodie în managerul de fișiere.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) este propriul instrument de tăiere a videoclipurilor al Omarchy, extrem de simplu. Când tot ce ai nevoie este să tai începutul și sfârșitul unui clip, bate pornirea unui editor video complet.

Pornești Omacut prin lansatorul de aplicații (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) este propriul înregistrator cu camera web al Omarchy, extrem de simplu. Alege-ți camera și microfonul o dată, apoi apasă `Space` pentru a înregistra și din nou pentru a pune pauză și a relua aceeași înregistrare. Înregistrează întotdeauna la cea mai mare rezoluție a camerei tale, cu un indicator live al microfonului, ca să-ți poți verifica nivelurile înainte să începi.

Oprești înregistrarea și se deschide imediat într-un editor integrat. Fă dublu clic pe un clip pentru a-l împărți, trage de mânere pentru a tăia fiecare bucată și elimină părțile pe care nu le dorești. Apoi salvează-l ca MP4. Înregistrarea ta originală este păstrată până când o arunci, așa că poți reveni oricând și o poți tăia altfel.

Pornești Monologue prin lansatorul de aplicații (`Super + Space`).
