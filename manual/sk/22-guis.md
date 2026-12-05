# Grafické rozhrania

## Súbory

Files (Folio) je grafický správca súborov. `Super + Shift + F` ho otvorí a `Super + Shift + Alt + F` ho otvorí v adresári, v ktorom sa práve nachádza váš terminál, čo ušetrí veľa klikania. `Ctrl + L` vám umožní zadať cestu a stlačením klávesu `Space` na ľubovoľnom súbore si ho zobrazíte v plnej veľkosti bez toho, aby ste ho otvorili.

Zapojte USB kľúč alebo SD kartu a automaticky sa pripojí, takže sa jednoducho zobrazí v bočnom paneli. Pre čokoľvek zložitejšie — formátovanie disku, kontrolu stavu SMART, vytváranie oddielov — spustite _Disks_ zo spúšťača aplikácií (`Super + Space`).

Zašifrovaný disk si pri zapojení vyžiada heslo. Ak chcete, aby sa jeden odomykal sám, pridajte doň súbor s kľúčom pomocou `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` a umiestnite tento súbor s kľúčom do `~/.config/omarchy/drive-keys/<UUID>`, pomenovaný podľa UUID, ktoré pre zašifrovaný oddiel vypíše `lsblk -dno UUID /dev/sdX1`, a čitateľný len pre vás (`chmod 600`). Ak tento súbor s kľúčom chýba alebo je odmietnutý, heslo sa od vás vyžiada ako zvyčajne.

Dvojité kliknutie dodržiava rozumné predvolené nastavenia: obrázky, videá a hudba sa otvoria v Omaview, PDF v Document Viewer, Markdown v Omawrite a obyčajný text vo vašom editore, Plain, pokiaľ si v _Setup > Defaults > Editor_ nevyberiete iný.

## Disktree

Keď sa disk zaplní a nemáte tušenie, čo ho zapĺňa, spustite [Disktree](https://github.com/tobi/disktree) zo spúšťača aplikácií (`Super + Space`). Zobrazí grafickú stromovú mapu vášho domovského adresára. Väčšie bloky zaberajú viac miesta; do adresárov vstupujte pomocou klávesnice alebo myši, označte, čo má ísť preč, a pred odstránením čohokoľvek si svoje výbery skontrolujte. Spustite `disktree --disk`, ak chcete naskenovať celý disk.

## Obsidian

[Obsidian](https://obsidian.md/) je bezplatná a veľmi rozšíriteľná aplikácia na písanie poznámok, ktorá na ukladanie používa jednoduché súbory Markdown.

Obsidian je bezplatný na všetky účely vrátane osobného, komerčného a neziskového použitia.

Obsidian ponúka aj [komerčný doplnok na synchronizáciu](https://obsidian.md/sync) s mobilnými aplikáciami pre iOS a Android. (https://obsidian.md/pricing).

Obsidian spustíte klávesmi `Super + Shift + O`. Ak chcete používať synchronizáciu tém, musíte v nastaveniach vybrať tému `Omarchy`.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) je vlastná mŕtvolne jednoduchá aplikácia Omarchy na písanie v Markdowne. Žiadne trezory, žiadne pluginy, len vy a slová.

Omawrite spustíte klávesmi `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) je vlastný mŕtvolne jednoduchý textový editor Omarchy na konfiguračné súbory, s bežnými klávesmi ako `Ctrl + S`, `Ctrl + Z` a `Ctrl + F`. Je predvoleným editorom v nových inštaláciách, takže je to to, čo otvára konfiguračné a textové súbory, pokiaľ si v _Setup > Defaults > Editor_ nevyberiete iný.

Plain spustíte klávesmi `Super + Shift + N`, alebo ako _Text Editor_ cez spúšťač aplikácií (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) vytvára obrázky, videoklipy a piesne na vašom vlastnom počítači pomocou [lokálnych modelov](17-ai.md#local-models) Omarchy. Popíšte obrázok a sledujte, ako sa objaví, potom ho zmeňte tým, že poviete, čo sa má zmeniť.

Fantasi spustíte cez spúšťač aplikácií (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) prehráva nekonečnú hudbu v žánri, ktorý si vyberiete, vytvorenú na vašom vlastnom počítači lokálnym hudobným modelom.

Flowtunes spustíte cez spúšťač aplikácií (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) je základný nástroj na úpravu obrázkov, ktorý je skvelý na orezávanie, zmenu veľkosti a iné základné manipulácie. Len nečakajte alternatívu k Photoshopu. Ale stále má Magic Wand a vrstvy!

Pinta sa spúšťa cez spúšťač aplikácií (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) je aplikácia na tvorbu tém, ktorá dokáže extrahovať farby z obrázka na pozadí a premeniť ich na kompletnú, súdržnú tému. Je to najjednoduchší spôsob, ako [si vytvoriť vlastnú tému](43-making-your-own-theme.md).

Aether spustíte cez spúšťač aplikácií (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) vám umožňuje posielať súbory do iných zariadení v tej istej sieti, na ktorých beží táto aplikácia, podobne ako AirDrop od Apple. Je však multiplatformový, takže môžete posielať súbory do a z Windows, macOS, Android, iOS a samozrejme Linuxu.

Menu Zdieľať môžete otvoriť klávesmi `Super + Ctrl + S` alebo pod _Trigger > Share_ v menu Omarchy. Ponúka vám štyri možnosti:

- **Clipboard** odošle všetko, čo ste skopírovali, ako textový súbor. Skvelé na to, ako dostať odkaz alebo úryvok do telefónu bez toho, aby ste si posielali e-mail.
- **File** otvorí výber súborov, kde môžete vybrať niekoľko naraz.
- **Folder** odošle celý adresár.
- **Receive** otvorí samotný LocalSend, aby vám iné zariadenie mohlo niečo poslať.

Rovnaká vec funguje z terminálu pomocou `omarchy share clipboard`, `omarchy share file [path]` a `omarchy share folder [path]`. Cestu vynechajte a zobrazí sa výber súborov.

Posielať môžete aj priamo zo správcu súborov: kliknite pravým tlačidlom na ľubovoľný výber v Files a zdieľajte ho cez LocalSend.

Firewall v Omarchy je predvolene zatvorený okrem portu LocalSend, takže to funguje hneď po čerstvej inštalácii. Pozrite si [zabezpečenie](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) je kompletný kancelársky balík s textovým procesorom, tabuľkovým procesorom, prezentáciami, aplikáciou na kreslenie a ďalšími. Je kompatibilný so súbormi z Microsoft Office, takže je to skvelý spôsob, ako môcť otvárať tie dokumenty z Wordu.

LibreOffice spustíte cez spúšťač aplikácií (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) je vlastná mŕtvolne jednoduchá prezentačná aplikácia Omarchy. Vaša prezentácia je jeden súbor Markdown s obrázkami a videami vedľa neho: každý snímok napíšte pod živý náhľad, snímky potiahnutím usporiadajte, potom prezentujte na celú obrazovku alebo exportujte do PDF a PowerPointu. Dokonca preberie aj vašu tému Omarchy.

Hype spustíte cez spúšťač aplikácií (`Super + Space`). Stlačte `?` vnútri, ak chcete vidieť všetky skratky.

## Signed

[Signed](https://github.com/omacom/signed) je vlastný mŕtvolne jednoduchý spôsob Omarchy, ako podpisovať PDF a vyplňovať ich. Umiestnite svoj uložený podpis, text a dnešný dátum kamkoľvek na stránku, potom uložte podpísanú kópiu vedľa originálu. Pozrite si [Vyplňovanie PDF](27-filling-out-pdfs.md), ako na to.

Signed spustíte cez spúšťač aplikácií (`Super + Space`), alebo s ním otvorte PDF zo správcu súborov.

## Game Vibes

Game Vibes v spúšťači aplikácií (`Super + Space`) je miesto, kde žijú malé hry Omarchy: Checkmate, 3D šachová hra proti priateľovi alebo vstavanému súperovi; Cards, solitaire Klondike; Death Wish, pixelovo presný platformer s desiatimi miestnosťami plnými ostňov a píl; a Neon Swarm, arkádová strieľačka. Každá je jedna webová stránka, ktorá nasleduje vašu tému. Vyberte jednu šípkami a klávesom `Enter` a vráťte sa do zoznamu klávesom `Esc` z titulnej obrazovky hry alebo `Q`, keď je pozastavená. Otvára sa na celú obrazovku: `Super + F` z nej urobí okno a `Super + W` ju zatvorí. Stlačte `N` v zozname, ak chcete začať novú hru so svojím agentom, alebo `V` na hre, ak ju chcete otvoriť s chatom agenta vedľa nej a naživo na nej ďalej pracovať.

Hry, ktoré vytvoríte s agentom, sa tu tiež zobrazia: vyberte _Make something cool → Game_ v paneli agentov a jednu popíšte, alebo pomenujte hru, ktorá už je v Game Vibes, aby ste na nej pokračovali v práci. Agent ju skopíruje do `~/Games/vibes`, kde je vaša na úpravy, a po dokončení ju otvorí. Túto kópiu si môžete urobiť sami pomocou `omarchy games vibes copy <game>`. Hra, ktorú zdieľa niekto iný, sa inštaluje ako téma: vyberte _Install > Gaming > Game Vibes_ a vložte jej git adresu, alebo spustite `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ jednu zase odstráni a _Update > Game Vibes Games_ stiahne nové verzie. Hry používajú kópiu three.js, ktorá je súčasťou Omarchy, takže sa hrajú bez pripojenia.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) je vlastná mŕtvolne jednoduchá kalkulačka Omarchy, ktorá sa otvára v plávajúcom okne.

Omacalc spustíte klávesmi `Super + Shift + Q` (alebo klávesom kalkulačky, ak ho vaša klávesnica má).

## Signal

[Signal](https://signal.org/) je priekopníkom šifrovanej komunikácie E2E a skvelou možnosťou komunikácie pre každého, kto by radšej nešiel cez jeden z veľkých technologických konglomerátov.

Signal spustíte klávesmi `Super + Shift + G`. Nie je súčasťou základnej inštalácie, takže keď to prvýkrát stlačíte, Omarchy vám ponúkne, že ho za vás nainštaluje (je tiež pod _Install > Service_ v menu Omarchy).

## Omaview

[Omaview](https://github.com/omacom/omaview) je vlastný mŕtvolne jednoduchý prehliadač obrázkov a prehrávač médií Omarchy: jedno okno pre vaše fotografie, videá a hudbu. Otvorte fotografiu a šípky prechádzajú zvyškom jej priečinka, `N` a `P` to robia pre čokoľvek a `Ctrl + M` zobrazí celý priečinok ako mriežku. Zobrazuje aj fotografie HEIC, AVIF a JPEG XL a pokračuje tam, kde ste pri čomkoľvek dlhom prestali.

Stlačte `F` pre celú obrazovku, `E` na úpravu obrázka v Omasnap alebo orezanie videa v Omacut, `Ctrl + P` na tlač obrázka a `Delete` na presunutie súboru do koša (`Ctrl + Z` ho vráti späť). Stlačte `?` vnútri, ak chcete vidieť všetky skratky.

Omaview spustíte ako _Media Viewer_ cez spúšťač aplikácií (`Super + Space`), alebo jednoducho dvakrát kliknite na obrázok, video alebo pieseň v správcovi súborov.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) je vlastný mŕtvolne jednoduchý strihač videa Omarchy. Keď potrebujete len odrezať začiatok a koniec klipu, je to lepšie ako spúšťať plnohodnotný editor videa.

Omacut spustíte cez spúšťač aplikácií (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) je vlastný mŕtvolne jednoduchý záznamník z webkamery Omarchy. Vyberte si kameru a mikrofón raz, potom stlačte `Space` na nahrávanie a znova na pozastavenie a pokračovanie toho istého záberu. Vždy nahráva v najvyššom rozlíšení vašej kamery, so živým ukazovateľom mikrofónu, aby ste si pred začatím mohli skontrolovať úrovne.

Zastavte záber a hneď sa otvorí vo vstavanom editore. Dvakrát kliknite na klip, aby ste ho rozdelili, potiahnite úchyty na orezanie každého kúska a odstráňte časti, ktoré nechcete. Potom ho uložte ako MP4. Vaše pôvodné nahrávanie sa zachová, kým ho nezahodíte, takže sa vždy môžete vrátiť a zostrihať ho inak.

Monologue spustíte cez spúšťač aplikácií (`Super + Space`).
