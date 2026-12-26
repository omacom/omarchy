# Aplikacije za radnu površinu

To su grafičke aplikacije koje dolaze s Omarchyjem, za stvari koje radije ne biste radili u terminalu. Većina se pokreće iz Omarchy izbornika (`Super + Space`, pa upišite naziv), a one koje ćete koristiti svaki dan imaju vlastitu tipkovničku prečicu. Preglednici imaju [svoje poglavlje](18-browsers.md), kao i [web aplikacije](19-web-apps.md) i [terminalske aplikacije](29-tuis.md).

## Datoteke i diskovi

### Datoteke

Files (Folio) je grafički upravitelj datoteka. `Super + Shift + F` ga otvara, a `Super + Shift + Alt + F` ga otvara u direktoriju u kojem se vaš terminal trenutno nalazi, što štedi puno klikanja. `Ctrl + L` omogućuje vam upisivanje putanje, a pritiskom na `Space` na bilo kojoj datoteci pregledavate je u punoj veličini bez otvaranja.

![Files prikazuje mapu Pictures u stupcima s pregledom i detaljima odabrane slike](images/guis-folio.webp)

Uključite USB stick ili SD karticu i automatski se montira, pa se jednostavno pojavi u bočnoj traci. Za bilo što složenije — formatiranje pogona, provjeru SMART zdravlja, stvaranje particija — pokrenite _Disks_ iz Omarchy izbornika (`Super + Space`). SMART je vlastito izvješće pogona o zdravlju.

Šifrirani pogon traži svoju lozinku kad se uključi. Da bi se jedan otključao sam od sebe:

1. Dodajte mu datoteku ključa pomoću `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Pronađite UUID šifrirane particije pomoću `lsblk -dno UUID /dev/sdX1`.
3. Stavite datoteku ključa u `~/.config/omarchy/drive-keys/<UUID>`, čitljivu samo vama (`chmod 600`).

Ako ta datoteka ključa nedostaje ili je odbijena, od vas će se kao i obično tražiti lozinka.

Dvoklik slijedi razumne zadane postavke: slike, videozapisi i glazba otvaraju se u Omaviewu, PDF-ovi u Document Vieweru, Markdown u Omawriteu, a običan tekst u vašem uređivaču, Plain osim ako ne odaberete drugi pod _Setup > Defaults > Editor_.

#### Ostala računala, mrežni dijeljeni resursi i telefoni

Računala na vašoj [Tailscale](36-networking.md#tailscale) mreži pojavljuju se sama od sebe u bočnoj traci Filesa i otvaraju se preko SFTP-a. To je najlakši način da dođete do vlastitih računala.

Windows dijeljeni resurs ili NAS prvo zahtijeva jednu naredbu u terminalu. Omarchy dolazi sa svime što je potrebno za njihovo montiranje, ali Files za to nema gumb:

```
gio mount smb://nas.local/photos
```

Traži korisničko ime i lozinku ako ih dijeljeni resurs zahtijeva. Dijeljeni resurs zatim se pojavljuje kao mapa pod `/run/user/$UID/gvfs/`, koju možete otvoriti u Filesu pritiskom na `Ctrl + L` i upisivanjem te putanje te prikvačiti s `Ctrl + P` kako bi sljedeći put bio jedan klik udaljen. NFS radi na isti način s `nfs://server/path`. `gio mount -u smb://nas.local/photos` ga odspaja.

Android telefon radi na isti način preko USB kabela. Postavite telefon na _File transfer_ kad vas pita za što služi kabel, zatim pokrenite `gio mount -li` da vidite njegovu adresu (počinje s `mtp://`), montirajte je s `gio mount` i njegova pohrana pojavit će se u istoj mapi.

iPhonei nisu podržani preko kabela. Umjesto toga upotrijebite [LocalSend](#localsend), koji radi s bilo kojim telefonom na istoj Wi-Fi mreži i uopće ne treba kabel.

#### Otvaranje datoteke u drugoj aplikaciji

Da biste jednu datoteku otvorili u nečemu drugom, a ne u zadanoj aplikaciji, kliknite je desnom tipkom u Filesu (ili pritisnite `Alt + Enter`) i odaberite da je otvorite drugom aplikacijom.

Vaš preglednik, terminal i uređivač biraju se pod _Setup > Defaults_ u Omarchy izborniku i svaka aplikacija slijedi taj odabir.

Za bilo koju drugu vrstu datoteke, zadanu aplikaciju mijenjate iz terminala. Recimo da želite da se PDF-ovi otvaraju u Chromeu umjesto u Document Vieweru:

1. Pitajte koja je vrsta datoteke: `xdg-mime query filetype ~/Documents/report.pdf` odgovara `application/pdf`.
2. Pronađite naziv aplikacije: `ls /usr/share/applications ~/.local/share/applications` navodi svaku aplikaciju kao `.desktop` datoteku, a Chromeova je `google-chrome.desktop`.
3. Spojite to dvoje: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` pokazuje što je trenutno postavljeno.

### Disktree

Kad se pogon napuni, a nemate pojma što ga jede, pokrenite [Disktree](https://github.com/tobi/disktree) iz Omarchy izbornika (`Super + Space`). Pokazuje grafičku mapu stabla vašeg matičnog direktorija. Veći blokovi zauzimaju više prostora; krećite se kroz direktorije tipkovnicom ili mišem, označite što treba ukloniti i pregledajte svoje odabire prije nego što išta uklonite. Pokrenite `disktree --disk` za skeniranje cijelog diska.

## Pisanje i ured

### Plain

[Plain](https://github.com/omacom/plain) je Omarchyjev vlastiti krajnje jednostavan uređivač teksta za konfiguracijske datoteke, s uobičajenim tipkama poput `Ctrl + S`, `Ctrl + Z` i `Ctrl + F`. To je zadani uređivač na novim instalacijama, pa je to ono što otvara konfiguracijske i tekstualne datoteke osim ako ne odaberete drugi pod _Setup > Defaults > Editor_.

![Plain uređuje Lua konfiguracijsku datoteku s popisom datoteka u bočnoj traci](images/guis-plain.webp)

Plain pokrećete s `Super + Shift + N` ili kao _Text Editor_ putem Omarchy izbornika (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) je Omarchyjeva vlastita krajnje jednostavna aplikacija za pisanje u Markdownu. Bez trezora, bez dodataka, samo vi i riječi.

Omawrite pokrećete s `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) je besplatna i vrlo proširiva aplikacija za bilješke koja za pohranu koristi jednostavne Markdown datoteke.

Obsidian je besplatan za sve namjene, uključujući osobnu, komercijalnu i neprofitnu upotrebu. Također nudi [komercijalni dodatak za sinkronizaciju](https://obsidian.md/sync) s mobilnim aplikacijama na iOS-u i Androidu (pogledajte [cijene](https://obsidian.md/pricing)).

Obsidian pokrećete s `Super + Shift + O`. Da bi slijedio vašu Omarchy temu, odaberite Omarchy temu putem _Appearance > Themes_ unutar aplikacije.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) je potpuni uredski paket s programom za obradu teksta, proračunskim tablicama, prezentacijama, aplikacijom za crtanje i još toga. Kompatibilan je s datotekama iz Microsoft Officea, pa je to sjajan način da možete otvarati te Word dokumente.

LibreOffice pokrećete putem Omarchy izbornika (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) je Omarchyjeva vlastita aplikacija za prezentacije. Vaša prezentacija je jedna Markdown datoteka sa slikama i videozapisima pokraj nje: pišite svaki slajd ispod pregleda uživo, povucite slajdove redom, zatim prezentirajte preko cijelog zaslona ili izvezite u PDF i PowerPoint. Čak preuzima i vašu Omarchy temu.

![Hype uređuje slajd, s minijaturama slajdova s lijeve strane i Markdownom slajda ispod pregleda](images/guis-hype.webp)

Hype pokrećete putem Omarchy izbornika (`Super + Space`). Pritisnite `?` unutar njega da vidite svaku tipkovničku prečicu.

### Signed

[Signed](https://github.com/omacom/signed) je Omarchyjev vlastiti način za potpisivanje PDF-ova i njihovo ispunjavanje. Postavite svoj spremljeni potpis, tekst i današnji datum bilo gdje na stranicu, zatim spremite potpisanu kopiju pokraj izvornika. Pogledajte [Ispunjavanje PDF-ova](21-filling-out-pdfs.md) za upute kako.

![Signed s ugovorom o najmu ispunjenim datumima i potpisom](images/guis-signed.webp)

Signed pokrećete putem Omarchy izbornika (`Super + Space`) ili s njim otvorite PDF iz upravitelja datoteka.

## Slike, video i glazba

### Omaview

[Omaview](https://github.com/omacom/omaview) je Omarchyjev vlastiti preglednik slika i reproduktor medija: jedan prozor za vaše fotografije, videozapise i glazbu. Otvorite fotografiju i tipke sa strelicama kreću se kroz ostatak njezine mape, `N` i `P` to rade za bilo što, a `Ctrl + M` prikazuje cijelu mapu kao mrežu. Prikazuje i HEIC, AVIF i JPEG XL fotografije te nastavlja tamo gdje ste stali u bilo čemu dugom.

![Omaview prikazuje mapu slika kao mrežu minijatura](images/guis-omaview.webp)

Pritisnite `F` za cijeli zaslon, `E` za uređivanje slike u Omasnapu ili obrezivanje videozapisa u Omacutu, `Ctrl + P` za ispis slike i `Delete` za premještanje datoteke u Otpad (`Ctrl + Z` je vraća natrag). Pritisnite `?` unutar njega da vidite svaku tipkovničku prečicu.

Omaview pokrećete kao _Media Viewer_ putem Omarchy izbornika (`Super + Space`) ili jednostavno dvokliknite sliku, videozapis ili pjesmu u upravitelju datoteka.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) je Omarchyjev vlastiti alat za obrezivanje videozapisa. Kad vam treba samo odrezati početak i kraj isječka, bolji je od pokretanja potpunog uređivača videozapisa.

Omacut pokrećete putem Omarchy izbornika (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) je Omarchyjev vlastiti snimač web-kamerom. Jednom odaberite kameru i mikrofon, zatim pritisnite `Space` za snimanje te ponovno za pauziranje i nastavak istog snimanja. Uvijek snima u najvišoj razlučivosti vaše kamere, s mjeračem mikrofona uživo kako biste mogli provjeriti razine prije početka.

Zaustavite snimanje i odmah se otvara u ugrađenom uređivaču. Dvokliknite isječak da ga podijelite, povucite ručke da obrežete svaki dio i uklonite dijelove koje ne želite. Zatim ga spremite kao MP4. Vaša izvorna snimka čuva se dok je ne odbacite, pa se uvijek možete vratiti i izrezati je drugačije.

Monologue pokrećete putem Omarchy izbornika (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) stvara slike, videoisječke i pjesme na vašem vlastitom računalu s Omarchyjevim [lokalnim modelima](32-ai.md#local-models). Opišite sliku i gledajte kako se pojavljuje, zatim je promijenite tako da kažete što se treba promijeniti.

![Fantasi prikazuje generiranu sliku s ranijim rezultatima sa strane](images/guis-fantasi.webp)

Fantasi pokrećete putem Omarchy izbornika (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) svira beskrajnu glazbu u žanru koji odaberete, stvorenu na vašem vlastitom računalu lokalnim glazbenim modelom.

![Flowtunes svira lo-fi melodiju s valnim oblikom i kontrolama za reprodukciju](images/guis-flowtunes.webp)

Flowtunes pokrećete putem Omarchy izbornika (`Super + Space`).

## Dijeljenje i razmjena poruka

### LocalSend

[LocalSend](https://localsend.org/) omogućuje vam slanje datoteka drugim uređajima na istoj mreži koji pokreću aplikaciju, poput Appleova AirDropa. Međutim, radi na više platformi, pa možete slati datoteke na Windows, macOS, Android, iOS i, naravno, Linux te ih primati s njih.

Izbornik Share možete otvoriti s `Super + Ctrl + S` ili pod _Trigger > Share_ u Omarchy izborniku. Nudi vam četiri mogućnosti:

- **Clipboard** šalje sve što ste kopirali kao tekstualnu datoteku. Sjajno za prebacivanje poveznice ili isječka na telefon bez slanja e-pošte samome sebi.
- **File** otvara birač datoteka u kojem možete odabrati nekoliko odjednom.
- **Folder** šalje cijeli direktorij.
- **Receive** otvara pravi LocalSend kako bi vam drugi uređaj mogao nešto poslati.

Isto radi iz terminala s `omarchy share clipboard`, `omarchy share file [path]` i `omarchy share folder [path]`. Izostavite putanju i dobit ćete birač.

Možete slati i izravno iz upravitelja datoteka: kliknite desnom tipkom bilo koji odabir u Filesu i podijelite ga s LocalSendom.

Omarchyjev vatrozid zatvoren je prema zadanim postavkama, osim za LocalSendov port, pa ovo radi odmah nakon svježe instalacije. Pogledajte [sigurnost](49-security.md).

### Signal

[Signal](https://signal.org/) je pionir razmjene poruka s end-to-end šifriranjem i sjajna mogućnost komunikacije za svakoga tko radije ne bi išao preko jednog od velikih tehnoloških konglomerata.

Signal pokrećete s `Super + Shift + G`. Nije dio osnovne instalacije, pa će vam Omarchy prvi put kad to pritisnete ponuditi da ga instalira za vas (nalazi se i pod _Install > Service_ u Omarchy izborniku).

## Uslužni programi i igre

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) je Omarchyjev vlastiti kalkulator, koji se otvara u plutajućem prozoru.

Omacalc pokrećete s `Super + Shift + Q` (ili tipkom kalkulatora, ako je vaša tipkovnica ima).

### Aether

[Aether](https://github.com/bjarneo/aether) je aplikacija za teme koja može izvući boje iz pozadinske slike i pretvoriti ih u potpunu, skladnu temu. To je najlakši način da [izradite vlastitu temu](43-making-your-own-theme.md).

Aether pokrećete putem Omarchy izbornika (`Super + Space`).

### Game Vibes

Game Vibes, u Omarchy izborniku (`Super + Space`), mjesto je gdje žive Omarchyjeve male igre. Svaka je jedna web-stranica koja slijedi vašu temu:

![Pokretač Game Vibes s odabranim Cards i još igara s desne strane](images/guis-game-vibes.webp)

- **Checkmate** je 3D šahovska igra protiv prijatelja ili ugrađenog protivnika.
- **Cards** je Klondike pasijans.
- **Death Wish** je platformer precizan do piksela s deset soba punih šiljaka i pila.
- **Neon Swarm** je arkadna pucačina.

Game Vibes otvara se preko cijelog zaslona: `Super + F` pretvara ga u prozor, a `Super + W` ga zatvara.

| Tipka | Funkcija |
| --- | --- |
| Strelice i `Return` | Odabir igre |
| `Esc` s naslovnog zaslona igre ili `Q` dok je pauzirana | Povratak na popis |
| `N` na popisu | Pokretanje nove igre s vašim [agentom](32-ai.md) |
| `T` na popisu | Promjena teme pokretača: Cracktro, Synthwave, Arcade ili Terminal |
| `V` na igri | Otvaranje s chatom agenta pokraj nje i nastavak rada na njoj uživo |

Igre koje izradite s agentom pojavljuju se i ovdje: odaberite _Vibe Studios > Game_ u panelu agenata i opišite jednu ili imenujte igru koja je već u Game Vibesu da nastavite raditi na njoj. Agent je kopira u `~/Games/vibes`, gdje je vaša da je mijenjate, i otvara je kad završi. Tu kopiju možete izraditi sami s `omarchy games vibes copy <game>`.

Igra koju netko drugi podijeli instalira se poput teme: odaberite _Install > Gaming > Game Vibes_ i zalijepite njezinu git adresu ili pokrenite `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ ponovno je uklanja, a _Update > Game Vibes Games_ dohvaća nove verzije. Igre koriste kopiju three.js koja dolazi s Omarchyjem, pa se igraju bez veze.
