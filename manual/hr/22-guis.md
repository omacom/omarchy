# Grafička sučelja

## Files

Files (Folio) je grafički upravitelj datoteka. `Super + Shift + F` ga otvara, a `Super + Shift + Alt + F` ga otvara u direktoriju u kojem se nalazi vaš terminal, što štedi puno klikanja. `Ctrl + L` omogućuje vam upisivanje putanje, a pritisak na `Space` na bilo kojoj datoteci prikazuje je u punoj veličini bez otvaranja.

Umetnite USB stick ili SD karticu i automatski se montira, pa se samo pojavi u bočnoj traci. Za bilo što složenije — formatiranje pogona, provjeru SMART zdravlja, stvaranje particija — pokrenite _Disks_ iz pokretača aplikacija (`Super + Space`).

Šifrirani pogon traži svoju lozinku kad se priključi. Da bi se jedan otključao sam, dodajte mu datoteku ključa s `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` i stavite tu datoteku ključa u `~/.config/omarchy/drive-keys/<UUID>`, nazvanu prema UUID-u koji `lsblk -dno UUID /dev/sdX1` ispisuje za šifriranu particiju, i čitljivu samo vama (`chmod 600`). Ako ta datoteka ključa nedostaje ili bude odbijena, lozinka će se od vas tražiti kao i obično.

Dvoklik slijedi razumne zadane postavke: slike, videozapisi i glazba otvaraju se u Omaview, PDF-ovi u Document Viewer, Markdown u Omawrite, a običan tekst u vašem uređivaču, Plain osim ako ne odaberete drugi pod _Setup > Defaults > Editor_.

## Disktree

Kad se pogon napuni i nemate pojma što ga jede, pokrenite [Disktree](https://github.com/tobi/disktree) iz pokretača aplikacija (`Super + Space`). Prikazuje grafičku treemapu vašeg početnog direktorija. Veći blokovi zauzimaju više prostora; ulazite u direktorije tipkovnicom ili mišem, označite što treba ukloniti i pregledajte svoje odabire prije nego što bilo što uklonite. Pokrenite `disktree --disk` za skeniranje cijelog diska.

## Obsidian

[Obsidian](https://obsidian.md/) je besplatna i vrlo proširiva aplikacija za vođenje bilješki koja za pohranu koristi jednostavne Markdown datoteke.

Obsidian je besplatan za sve namjene, uključujući osobnu, komercijalnu i neprofitnu upotrebu.

Obsidian nudi i [komercijalni dodatak za sinkronizaciju](https://obsidian.md/sync) s mobilnim aplikacijama na iOS-u i Androidu. (https://obsidian.md/pricing).

Obsidian pokrećete s `Super + Shift + O`. Da biste koristili sinkronizaciju teme, morate odabrati temu `Omarchy` u postavkama.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) je Omarchyjeva vlastita krajnje jednostavna aplikacija za pisanje u Markdownu. Bez trezora, bez dodataka, samo vi i riječi.

Omawrite pokrećete s `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) je Omarchyjev vlastiti krajnje jednostavan uređivač teksta za konfiguracijske datoteke, s uobičajenim tipkama poput `Ctrl + S`, `Ctrl + Z` i `Ctrl + F`. To je zadani uređivač na novim instalacijama, pa otvara konfiguracijske i tekstualne datoteke osim ako ne odaberete drugi pod _Setup > Defaults > Editor_.

Plain pokrećete s `Super + Shift + N`, ili kao _Text Editor_ putem pokretača aplikacija (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) stvara slike, videoisječke i pjesme na vašem vlastitom računalu s Omarchyjevim [lokalnim modelima](17-ai.md#local-models). Opišite sliku i gledajte kako se pojavljuje, a zatim je mijenjajte govoreći što bi se trebalo promijeniti.

Fantasi pokrećete putem pokretača aplikacija (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) svira beskrajnu glazbu u žanru koji odaberete, stvorenu na vašem vlastitom računalu lokalnim glazbenim modelom.

Flowtunes pokrećete putem pokretača aplikacija (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) je osnovni alat za uređivanje slika koji je odličan za obrezivanje, promjenu veličine i druge osnovne manipulacije. Samo nemojte očekivati alternativu Photoshopu. Ali i dalje ima Magic Wand i slojeve!

Pinta pokrećete putem pokretača aplikacija (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) je aplikacija za teme koja može izvući boje iz pozadinske slike i pretvoriti ih u cjelovitu, skladnu temu. To je najlakši način da [izradite vlastitu temu](43-making-your-own-theme.md).

Aether pokrećete putem pokretača aplikacija (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) omogućuje vam slanje datoteka drugim uređajima na istoj mreži koji pokreću aplikaciju, poput Appleova AirDropa. Međutim, radi na više platformi, pa datoteke možete slati na Windows, macOS, Android, iOS i, naravno, Linux te ih primati s njih.

Izbornik Share možete otvoriti na `Super + Ctrl + S` ili pod _Trigger > Share_ u izborniku Omarchy. Nudi vam četiri mogućnosti:

- **Clipboard** šalje sve što ste kopirali kao tekstualnu datoteku. Odlično za prijenos poveznice ili isječka na telefon bez slanja e-pošte samome sebi.
- **File** otvara birač datoteka u kojem ih možete odabrati nekoliko odjednom.
- **Folder** šalje cijeli direktorij.
- **Receive** otvara pravi LocalSend kako bi vam drugi uređaj mogao nešto poslati.

Isto radi i iz terminala s `omarchy share clipboard`, `omarchy share file [path]` i `omarchy share folder [path]`. Izostavite putanju i dobit ćete birač.

Možete slati i izravno iz upravitelja datoteka: desnom tipkom miša kliknite bilo koji odabir u Files i podijelite ga s LocalSend.

Omarchyjev vatrozid zatvoren je prema zadanim postavkama, osim za port LocalSenda, pa ovo radi odmah nakon svježe instalacije. Pogledajte [sigurnost](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) je cjelovit uredski paket s programom za obradu teksta, proračunskim tablicama, prezentacijama, aplikacijom za crtanje i još mnogo toga. Kompatibilan je s datotekama iz Microsoft Officea, pa je to odličan način da možete otvarati te Word dokumente.

LibreOffice pokrećete putem pokretača aplikacija (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) je Omarchyjeva vlastita krajnje jednostavna aplikacija za prezentacije. Vaša prezentacija je jedna Markdown datoteka sa slikama i videozapisima pokraj nje: svaki slajd pišete ispod pregleda uživo, slajdove povlačenjem slažete u redoslijed, a zatim prezentirate preko cijelog zaslona ili izvozite u PDF i PowerPoint. Čak preuzima i vašu Omarchy temu.

Hype pokrećete putem pokretača aplikacija (`Super + Space`). Pritisnite `?` unutar njega da vidite sve prečace.

## Signed

[Signed](https://github.com/omacom/signed) je Omarchyjev vlastiti krajnje jednostavan način potpisivanja PDF-ova i njihova ispunjavanja. Postavite svoj spremljeni potpis, tekst i današnji datum bilo gdje na stranicu, a zatim spremite potpisanu kopiju pokraj izvornika. Pogledajte [Ispunjavanje PDF-ova](27-filling-out-pdfs.md) za upute kako to učiniti.

Signed pokrećete putem pokretača aplikacija (`Super + Space`), ili njime otvorite PDF iz upravitelja datoteka.

## Game Vibes

Game Vibes, u pokretaču aplikacija (`Super + Space`), mjesto je gdje žive male igre Omarchyja: Checkmate, 3D igra šaha protiv prijatelja ili ugrađenog protivnika; Cards, pasijans Klondike; Death Wish, platformer precizan do piksela s deset soba punih šiljaka i pila; i Neon Swarm, arkadna pucačina. Svaka je jedna web-stranica koja slijedi vašu temu. Odaberite jednu strelicama i `Enter`, a na popis se vratite s `Esc` s naslovnog zaslona igre ili s `Q` dok je pauzirana. Otvara se preko cijelog zaslona: `Super + F` pretvara je u prozor, a `Super + W` je zatvara. Pritisnite `N` na popisu za početak nove igre s vašim agentom ili `V` na igri da je otvorite s razgovorom s agentom pokraj nje i nastavite na njoj raditi uživo.

Igre koje izradite s agentom također se pojavljuju ovdje: odaberite _Make something cool → Game_ u ploči agenata i opišite jednu, ili imenujte igru koja je već u Game Vibes da nastavite raditi na njoj. Agent je kopira u `~/Games/vibes`, gdje je vaša i možete je mijenjati, i otvara je kad završi. Tu kopiju možete izraditi sami s `omarchy games vibes copy <game>`. Igra koju netko drugi dijeli instalira se poput teme: odaberite _Install > Gaming > Game Vibes_ i zalijepite njezinu git adresu ili pokrenite `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ ponovno uklanja jednu, a _Update > Game Vibes Games_ dohvaća nove verzije. Igre koriste kopiju three.js koja dolazi s Omarchyjem, pa se igraju bez veze.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) je Omarchyjev vlastiti krajnje jednostavan kalkulator koji se otvara u plutajućem prozoru.

Omacalc pokrećete s `Super + Shift + Q` (ili tipkom kalkulatora, ako je vaša tipkovnica ima).

## Signal

[Signal](https://signal.org/) je pionir E2E šifrirane razmjene poruka i odlična komunikacijska mogućnost za svakoga tko radije ne bi išao preko jednog od velikih tehnoloških konglomerata.

Signal pokrećete s `Super + Shift + G`. Nije dio osnovne instalacije, pa će vam Omarchy prvi put kad to pritisnete ponuditi da ga instalira za vas (nalazi se i pod _Install > Service_ u izborniku Omarchy).

## Omaview

[Omaview](https://github.com/omacom/omaview) je Omarchyjev vlastiti krajnje jednostavan preglednik slika i reproduktor medija: jedan prozor za vaše fotografije, videozapise i glazbu. Otvorite fotografiju i tipke sa strelicama kreću se kroz ostatak njezine mape, `N` i `P` to rade za bilo što, a `Ctrl + M` prikazuje cijelu mapu kao mrežu. Prikazuje i HEIC, AVIF i JPEG XL fotografije te nastavlja gdje ste stali u bilo čemu dugom.

Pritisnite `F` za cijeli zaslon, `E` za uređivanje slike u Omasnap ili obrezivanje videozapisa u Omacut, `Ctrl + P` za ispis slike i `Delete` za premještanje datoteke u Trash (`Ctrl + Z` je vraća). Pritisnite `?` unutar njega da vidite sve prečace.

Omaview pokrećete kao _Media Viewer_ putem pokretača aplikacija (`Super + Space`), ili jednostavno dvokliknite sliku, videozapis ili pjesmu u upravitelju datoteka.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) je Omarchyjev vlastiti krajnje jednostavan alat za obrezivanje videozapisa. Kad vam treba samo odrezati početak i kraj isječka, bolji je od pokretanja potpunog uređivača videozapisa.

Omacut pokrećete putem pokretača aplikacija (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) je Omarchyjev vlastiti krajnje jednostavan snimač web-kamerom. Jednom odaberite svoju kameru i mikrofon, zatim pritisnite `Space` za snimanje i ponovno za pauziranje i nastavak istog snimanja. Uvijek snima u najvišoj razlučivosti vaše kamere, s mjeračem mikrofona uživo kako biste mogli provjeriti svoje razine prije početka.

Zaustavite snimanje i odmah se otvara u ugrađenom uređivaču. Dvokliknite isječak da ga podijelite, povucite ručke za obrezivanje svakog dijela i uklonite dijelove koje ne želite. Zatim ga spremite kao MP4. Vaša izvorna snimka čuva se dok je ne odbacite, pa se uvijek možete vratiti i izrezati je drugačije.

Monologue pokrećete putem pokretača aplikacija (`Super + Space`).
