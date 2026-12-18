# Aplikacije za radnu površinu

Ovo su grafičke aplikacije koje dolaze s Omarchyjem, za stvari koje radije ne biste radili u terminalu. Većina se pokreće iz Omarchy izbornika (`Super + Space`, zatim upišete naziv), a one koje ćete koristiti svaki dan imaju vlastitu tipkovnu prečac. Preglednici imaju [vlastito poglavlje](18-browsers.md), kao i [web aplikacije](19-web-apps.md) i [terminalske aplikacije](29-tuis.md).

## Datoteke i diskovi

### Files

Files (Folio) grafički je upravitelj datotekama. `Super + Shift + F` ga otvara, a `Super + Shift + Alt + F` otvara ga u direktoriju u kojem se vaš terminal trenutno nalazi, što štedi puno klikanja. `Ctrl + L` omogućuje vam upisivanje putanje, a pritiskom na `Space` na bilo kojoj datoteci prikazuje se njezin pregled u punoj veličini bez otvaranja.

![Files prikazuje mapu Pictures u stupcima s pregledom i detaljima odabrane slike](images/guis-folio.webp)

Priključite USB stick ili SD karticu i automatski će se montirati, pa će se jednostavno pojaviti u bočnoj traci. Za bilo što složenije — formatiranje pogona, provjeru SMART zdravlja, stvaranje particija — pokrenite _Disks_ iz Omarchy izbornika (`Super + Space`). SMART je vlastito izvješće pogona o njegovu zdravlju.

Šifrirani pogon traži svoju lozinku kad se priključi. Da bi se jedan otključavao sam od sebe:

1. Dodajte mu datoteku ključa naredbom `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Pronađite UUID šifrirane particije naredbom `lsblk -dno UUID /dev/sdX1`.
3. Stavite datoteku ključa u `~/.config/omarchy/drive-keys/<UUID>`, čitljivu samo vama (`chmod 600`).

Ako ta datoteka ključa nedostaje ili je odbijena, lozinka će se od vas tražiti kao i obično.

Dvostruki klik slijedi razumne zadane postavke: slike, videozapisi i glazba otvaraju se u Omaviewu, PDF-ovi u Document Vieweru, Markdown u Omawriteu, a običan tekst u vašem uređivaču, Plainu, osim ako ne odaberete drugi pod _Setup > Defaults > Editor_.

#### Druga računala, mrežni dijeljeni resursi i telefoni

Računala na vašoj [Tailscale](36-networking.md#tailscale) mreži sama se pojavljuju u bočnoj traci Filesa i otvaraju se preko SFTP-a. To je najlakši način da dođete do vlastitih računala.

Za Windows dijeljeni resurs ili NAS prvo je potrebna jedna naredba u terminalu. Omarchy dolazi sa svime što je potrebno za njihovo montiranje, ali Files za to nema gumb:

```
gio mount smb://nas.local/photos
```

Tražit će korisničko ime i lozinku ako ih dijeljeni resurs zahtijeva. Dijeljeni resurs zatim se pojavljuje kao mapa pod `/run/user/$UID/gvfs/`, koju možete otvoriti u Filesu pritiskom na `Ctrl + L` i upisivanjem te putanje te prikvačiti tipkama `Ctrl + P` kako bi sljedeći put bila na jedan klik. NFS radi na isti način s `nfs://server/path`. `gio mount -u smb://nas.local/photos` prekida vezu s njim.

Android telefon radi na isti način preko USB kabela. Postavite telefon na _File transfer_ kad vas pita čemu kabel služi, zatim pokrenite `gio mount -li` da vidite njegovu adresu (počinje s `mtp://`), montirajte je naredbom `gio mount` i njegova pohrana pojavit će se u istoj mapi.

iPhonei nisu podržani preko kabela. Umjesto toga upotrijebite [LocalSend](#localsend), koji radi s bilo kojim telefonom na istoj Wi-Fi mreži i uopće ne treba kabel.

#### Otvaranje datoteke u drugoj aplikaciji

Da biste jednu datoteku otvorili u nečemu drugom, a ne u zadanoj aplikaciji, kliknite je desnom tipkom miša u Filesu (ili pritisnite `Alt + Enter`) i odaberite da je otvorite drugom aplikacijom.

Vaš preglednik, terminal i uređivač odabiru se pod _Setup > Defaults_ u Omarchy izborniku i svaka aplikacija poštuje taj odabir.

Za bilo koju drugu vrstu datoteke zadanu aplikaciju mijenjate iz terminala. Recimo da želite da se PDF-ovi otvaraju u Chromeu umjesto u Document Vieweru:

1. Pitajte koja je to vrsta datoteke: `xdg-mime query filetype ~/Documents/report.pdf` odgovara `application/pdf`.
2. Pronađite naziv aplikacije: `ls /usr/share/applications ~/.local/share/applications` navodi svaku aplikaciju kao `.desktop` datoteku, a Chromeova je `google-chrome.desktop`.
3. Spojite to dvoje: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` pokazuje što je trenutno postavljeno.

### Disktree

Kad se pogon napuni, a nemate pojma što ga jede, pokrenite [Disktree](https://github.com/tobi/disktree) iz Omarchy izbornika (`Super + Space`). Prikazuje grafičku treemap kartu vašeg matičnog direktorija. Veći blokovi zauzimaju više prostora; krećite se kroz direktorije tipkovnicom ili mišem, označite što treba ukloniti i pregledajte svoje odabire prije nego što išta uklonite. Pokrenite `disktree --disk` za skeniranje cijelog diska.

## Pisanje i ured

### Plain

[Plain](https://github.com/omacom/plain) Omarchyjev je vlastiti mrtvački jednostavan uređivač teksta za konfiguracijske datoteke, s uobičajenim tipkama kao što su `Ctrl + S`, `Ctrl + Z` i `Ctrl + F`. Zadani je uređivač na novim instalacijama, pa otvara konfiguracijske i tekstualne datoteke, osim ako ne odaberete drugi pod _Setup > Defaults > Editor_.

![Plain uređuje Lua konfiguracijsku datoteku s popisom datoteka u bočnoj traci](images/guis-plain.webp)

Plain pokrećete tipkama `Super + Shift + N` ili kao _Text Editor_ putem Omarchy izbornika (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) Omarchyjeva je vlastita mrtvački jednostavna aplikacija za pisanje u Markdownu. Bez trezora, bez dodataka, samo vi i riječi.

Omawrite pokrećete tipkama `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) besplatna je i vrlo proširiva aplikacija za bilješke koja za pohranu koristi jednostavne Markdown datoteke.

Obsidian je besplatan za sve namjene, uključujući osobnu, komercijalnu i neprofitnu upotrebu. Također nudi [komercijalni dodatak za sinkronizaciju](https://obsidian.md/sync) s mobilnim aplikacijama na iOS-u i Androidu (pogledajte [cijene](https://obsidian.md/pricing)).

Obsidian pokrećete tipkama `Super + Shift + O`. Da bi slijedio vašu Omarchy temu, odaberite Omarchy temu putem _Appearance > Themes_ unutar aplikacije.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) potpuni je uredski paket s programom za obradu teksta, proračunskim tablicama, prezentacijama, aplikacijom za crtanje i još toga. Kompatibilan je s datotekama iz Microsoft Officea, pa je to odličan način da možete otvarati te Word dokumente.

LibreOffice pokrećete putem Omarchy izbornika (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) Omarchyjeva je vlastita aplikacija za prezentacije. Vaša prezentacija jedna je Markdown datoteka sa slikama i videozapisima pokraj nje: napišite svaki slajd ispod pregleda uživo, povucite slajdove u redoslijed, zatim prezentirajte preko cijelog zaslona ili izvezite u PDF i PowerPoint. Čak preuzima i vašu Omarchy temu.

![Hype uređuje slajd, sa sličicama slajdova na lijevoj strani i Markdownom slajda ispod pregleda](images/guis-hype.webp)

Hype pokrećete putem Omarchy izbornika (`Super + Space`). Pritisnite `?` unutar njega da vidite svaku tipkovnu prečac.

### Signed

[Signed](https://github.com/omacom/signed) Omarchyjev je vlastiti način za potpisivanje PDF-ova i njihovo ispunjavanje. Stavite svoj spremljeni potpis, tekst i današnji datum bilo gdje na stranicu, zatim spremite potpisanu kopiju pokraj izvornika. Pogledajte [Ispunjavanje PDF-ova](21-filling-out-pdfs.md) za upute kako to učiniti.

![Signed s ugovorom o najmu ispunjenim datumima i potpisom](images/guis-signed.webp)

Signed pokrećete putem Omarchy izbornika (`Super + Space`) ili njime otvorite PDF iz upravitelja datotekama.

## Slike, video i glazba

### Omaview

[Omaview](https://github.com/omacom/omaview) Omarchyjev je vlastiti preglednik slika i reproduktor medija: jedan prozor za vaše fotografije, videozapise i glazbu. Otvorite fotografiju i tipke sa strelicama kreću se kroz ostatak njezine mape, `N` i `P` to rade za bilo što, a `Ctrl + M` prikazuje cijelu mapu kao mrežu. Prikazuje i HEIC, AVIF i JPEG XL fotografije te nastavlja ondje gdje ste stali u bilo čemu dugom.

![Omaview prikazuje mapu slika kao mrežu sličica](images/guis-omaview.webp)

Pritisnite `F` za cijeli zaslon, `E` za uređivanje slike u Omasnapu ili skraćivanje videozapisa u Omacutu, `Ctrl + P` za ispis slike i `Delete` za premještanje datoteke u Trash (`Ctrl + Z` je vraća natrag). Pritisnite `?` unutar njega da vidite svaku tipkovnu prečac.

Omaview pokrećete kao _Media Viewer_ putem Omarchy izbornika (`Super + Space`) ili jednostavno dvaput kliknite sliku, videozapis ili pjesmu u upravitelju datotekama.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) Omarchyjev je vlastiti alat za skraćivanje videozapisa. Kad vam treba samo odrezati početak i kraj isječka, bolji je od pokretanja potpunog uređivača videozapisa.

Omacut pokrećete putem Omarchy izbornika (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) Omarchyjev je vlastiti snimač web-kamerom. Jednom odaberite svoju kameru i mikrofon, zatim pritisnite `Space` za snimanje i ponovno za pauziranje i nastavak istog snimanja. Uvijek snima u najvišoj razlučivosti vaše kamere, s mjeračem mikrofona uživo kako biste mogli provjeriti razine prije početka.

Zaustavite snimanje i odmah će se otvoriti u ugrađenom uređivaču. Dvaput kliknite isječak da ga podijelite, povucite ručke da skratite svaki dio i uklonite dijelove koje ne želite. Zatim ga spremite kao MP4. Vaša izvorna snimka čuva se dok je ne odbacite, pa se uvijek možete vratiti i izrezati je drugačije.

Monologue pokrećete putem Omarchy izbornika (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) stvara slike, videoisječke i pjesme na vašem vlastitom računalu s Omarchyjevim [lokalnim modelima](32-ai.md#local-models). Opišite sliku i gledajte kako se pojavljuje, zatim je promijenite tako da kažete što bi se trebalo promijeniti.

![Fantasi prikazuje generiranu sliku s ranijim rezultatima sa strane](images/guis-fantasi.webp)

Fantasi pokrećete putem Omarchy izbornika (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) reproducira beskonačnu glazbu u žanru koji odaberete, stvorenu na vašem vlastitom računalu lokalnim glazbenim modelom.

![Flowtunes reproducira lo-fi melodiju s valnim oblikom i kontrolama za reprodukciju](images/guis-flowtunes.webp)

Flowtunes pokrećete putem Omarchy izbornika (`Super + Space`).

## Dijeljenje i poruke

### LocalSend

[LocalSend](https://localsend.org/) omogućuje vam slanje datoteka drugim uređajima na istoj mreži na kojima radi aplikacija, poput Appleova AirDropa. Međutim, radi na više platformi, pa možete slati datoteke na Windows, macOS, Android, iOS i, naravno, Linux te ih primati s njih.

Izbornik Share možete otvoriti tipkama `Super + Ctrl + S` ili pod _Trigger > Share_ u Omarchy izborniku. Nudi vam četiri opcije:

- **Clipboard** šalje sve što ste kopirali kao tekstualnu datoteku. Odlično za prijenos poveznice ili isječka na vaš telefon bez slanja e-pošte samome sebi.
- **File** otvara birač datoteka u kojem možete odabrati nekoliko odjednom.
- **Folder** šalje cijeli direktorij.
- **Receive** otvara sam LocalSend kako bi vam drugi uređaj mogao nešto poslati.

Ista stvar radi iz terminala naredbama `omarchy share clipboard`, `omarchy share file [path]` i `omarchy share folder [path]`. Izostavite putanju i dobit ćete birač.

Možete slati i izravno iz upravitelja datotekama: kliknite desnom tipkom miša bilo koji odabir u Filesu i podijelite ga s LocalSendom.

Omarchyjev vatrozid zatvoren je prema zadanim postavkama, osim za LocalSendov port, pa ovo radi odmah nakon svježe instalacije. Pogledajte [sigurnost](49-security.md).

### Signal

[Signal](https://signal.org/) pionir je end-to-end šifriranih poruka i odlična opcija za komunikaciju za svakoga tko radije ne bi išao preko jednog od velikih tehnoloških konglomerata.

Signal pokrećete tipkama `Super + Shift + G`. Nije dio osnovne instalacije, pa će vam Omarchy prvi put kad pritisnete tu kombinaciju ponuditi da ga instalira za vas (također je pod _Install > Service_ u Omarchy izborniku).

## Uslužni programi i igre

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) Omarchyjev je vlastiti kalkulator, koji se otvara u plutajućem prozoru.

Omacalc pokrećete tipkama `Super + Shift + Q` (ili tipkom kalkulatora, ako je vaša tipkovnica ima).

### Aether

[Aether](https://github.com/bjarneo/aether) aplikacija je za teme koja može izvući boje iz pozadinske slike i pretvoriti ih u potpunu, skladnu temu. To je najlakši način da [napravite vlastitu temu](43-making-your-own-theme.md).

Aether pokrećete putem Omarchy izbornika (`Super + Space`).

### Game Vibes

Game Vibes, u Omarchy izborniku (`Super + Space`), mjesto je gdje žive Omarchyjeve male igre. Svaka je jedna web-stranica koja slijedi vašu temu:

![Pokretač Game Vibes s odabranim Cards i još igara zdesna](images/guis-game-vibes.webp)

- **Checkmate** je 3D šahovska igra protiv prijatelja ili ugrađenog protivnika.
- **Cards** je Klondike solitaire.
- **Death Wish** je platformer precizan do piksela s deset soba punih šiljaka i pila.
- **Neon Swarm** je arkadna pucačina.

Game Vibes otvara se preko cijelog zaslona: `Super + F` pretvara ga u prozor, a `Super + W` ga zatvara.

| Tipka | Funkcija |
| --- | --- |
| Strelice i `Return` | Odaberite igru |
| `Esc` s naslovnog zaslona igre ili `Q` dok je pauzirana | Vratite se na popis |
| `N` na popisu | Započnite novu igru sa svojim [agentom](32-ai.md) |
| `V` na igri | Otvorite je s agentovim chatom pokraj nje i nastavite raditi na njoj uživo |

Igre koje napravite s agentom također se pojavljuju ovdje: odaberite _Make something cool > Game_ na ploči agenata i opišite jednu ili navedite igru koja je već u Game Vibesu da nastavite raditi na njoj. Agent je kopira u `~/Games/vibes`, gdje je vaša da je mijenjate, i otvara je kad završi. Tu kopiju možete napraviti i sami naredbom `omarchy games vibes copy <game>`.

Igra koju netko drugi dijeli instalira se poput teme: odaberite _Install > Gaming > Game Vibes_ i zalijepite njezinu git adresu ili pokrenite `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ ponovno uklanja jednu, a _Update > Game Vibes Games_ dohvaća nove verzije. Igre koriste kopiju three.js koja dolazi s Omarchyjem, pa se igraju bez veze.
