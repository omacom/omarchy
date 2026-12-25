# Grafické aplikácie

Toto sú grafické aplikácie, ktoré sa dodávajú s Omarchy, na veci, ktoré radšej nerobíte v termináli. Väčšina sa spúšťa z ponuky Omarchy (`Super + Space`, potom napíšte názov) a tie, ktoré budete používať denne, majú vlastnú klávesovú skratku. Prehliadače majú [vlastnú kapitolu](18-browsers.md), rovnako ako [webové aplikácie](19-web-apps.md) a [terminálové aplikácie](29-tuis.md).

## Súbory a disky

### Files

Files (Folio) je grafický správca súborov. `Super + Shift + F` ho otvorí a `Super + Shift + Alt + F` ho otvorí v adresári, v ktorom sa práve nachádza váš terminál, čo ušetrí veľa klikania. `Ctrl + L` vám umožní zadať cestu a stlačením klávesu `Space` na ľubovoľnom súbore si ho zobrazíte v plnej veľkosti bez toho, aby ste ho otvorili.

![Files zobrazujúce priečinok Pictures v stĺpcoch s náhľadom a podrobnosťami vybratej fotografie](images/guis-folio.webp)

Zapojte USB kľúč alebo SD kartu a pripojí sa automaticky, takže sa jednoducho objaví v bočnom paneli. Na niečo zložitejšie — formátovanie disku, kontrolu stavu SMART, vytváranie oddielov — spustite _Disks_ z ponuky Omarchy (`Super + Space`). SMART je vlastná správa disku o jeho stave.

Zašifrovaný disk si pri zapojení vypýta heslo. Ak chcete, aby sa jeden odomykal sám:

1. Pridajte k nemu súbor s kľúčom pomocou `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Zistite UUID zašifrovaného oddielu pomocou `lsblk -dno UUID /dev/sdX1`.
3. Umiestnite súbor s kľúčom do `~/.config/omarchy/drive-keys/<UUID>`, čitateľný iba vami (`chmod 600`).

Ak tento súbor s kľúčom chýba alebo je odmietnutý, heslo sa od vás vypýta ako obvykle.

Dvojité kliknutie dodržiava rozumné predvolené nastavenia: obrázky, videá a hudba sa otvárajú v Omaview, PDF v Document Viewer, Markdown v Omawrite a obyčajný text vo vašom editore, Plain, pokiaľ si pod _Setup > Defaults > Editor_ nevyberiete iný.

#### Iné počítače, sieťové zdieľania a telefóny

Počítače vo vašej sieti [Tailscale](36-networking.md#tailscale) sa v bočnom paneli Files objavia samy a otvárajú sa cez SFTP. To je najjednoduchší spôsob, ako sa dostať k vlastným počítačom.

Zdieľanie Windows alebo NAS si najprv vyžaduje jeden príkaz v termináli. Omarchy obsahuje všetko potrebné na ich pripojenie, ale Files na to nemá žiadne tlačidlo:

```
gio mount smb://nas.local/photos
```

Ak zdieľanie vyžaduje používateľské meno a heslo, vypýta si ich. Zdieľanie sa potom objaví ako priečinok pod `/run/user/$UID/gvfs/`, ktorý môžete otvoriť vo Files stlačením `Ctrl + L` a zadaním tejto cesty a pripnúť pomocou `Ctrl + P`, aby bolo nabudúce na jedno kliknutie. NFS funguje rovnako s `nfs://server/path`. `gio mount -u smb://nas.local/photos` ho odpojí.

Telefón s Androidom funguje rovnako cez USB kábel. Keď sa telefón spýta, na čo má kábel slúžiť, nastavte ho na _File transfer_, potom spustite `gio mount -li`, aby ste videli jeho adresu (začína sa na `mtp://`), pripojte ju pomocou `gio mount` a jeho úložisko sa objaví v rovnakom priečinku.

iPhony nie sú cez kábel podporované. Namiesto toho použite [LocalSend](#localsend), ktorý funguje s akýmkoľvek telefónom v rovnakej Wi-Fi a vôbec nepotrebuje kábel.

#### Otvorenie súboru v inej aplikácii

Ak chcete otvoriť jeden súbor v niečom inom než v predvolenej aplikácii, kliknite naň vo Files pravým tlačidlom (alebo stlačte `Alt + Enter`) a vyberte, že ho chcete otvoriť inou aplikáciou.

Prehliadač, terminál a editor si vyberáte pod _Setup > Defaults_ v ponuke Omarchy a každá aplikácia sa touto voľbou riadi.

Pri akomkoľvek inom druhu súboru zmeníte predvolenú aplikáciu z terminálu. Povedzme, že chcete, aby sa PDF otvárali v Chrome namiesto Document Viewer:

1. Spýtajte sa, aký druh súboru to je: `xdg-mime query filetype ~/Documents/report.pdf` odpovie `application/pdf`.
2. Nájdite názov aplikácie: `ls /usr/share/applications ~/.local/share/applications` zobrazí každú aplikáciu ako súbor `.desktop` a Chrome má `google-chrome.desktop`.
3. Spojte obe: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` ukáže, čo je práve nastavené.

### Disktree

Keď sa disk zaplní a vy netušíte, čo ho zapĺňa, spustite [Disktree](https://github.com/tobi/disktree) z ponuky Omarchy (`Super + Space`). Zobrazí grafickú stromovú mapu vášho domovského adresára. Väčšie bloky zaberajú viac miesta; prechádzajte adresármi klávesnicou alebo myšou, označte, čo má ísť preč, a pred odstránením čohokoľvek si svoj výber skontrolujte. Spustite `disktree --disk`, ak chcete preskenovať celý disk.

## Písanie a kancelária

### Plain

[Plain](https://github.com/omacom/plain) je vlastný úplne jednoduchý textový editor Omarchy na konfiguračné súbory, s bežnými klávesmi ako `Ctrl + S`, `Ctrl + Z` a `Ctrl + F`. Je predvoleným editorom v nových inštaláciách, takže práve on otvára konfiguračné a textové súbory, pokiaľ si pod _Setup > Defaults > Editor_ nevyberiete iný.

![Plain upravujúci konfiguračný súbor Lua so zoznamom súborov v bočnom paneli](images/guis-plain.webp)

Plain spustíte pomocou `Super + Shift + N` alebo ako _Text Editor_ cez ponuku Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) je vlastná úplne jednoduchá aplikácia Omarchy na písanie v Markdowne. Žiadne trezory, žiadne doplnky, len vy a slová.

Omawrite spustíte pomocou `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) je bezplatná a veľmi rozšíriteľná aplikácia na poznámky, ktorá na ukladanie používa jednoduché súbory Markdown.

Obsidian je bezplatný na všetky účely vrátane osobného, komerčného a neziskového použitia. Ponúka tiež [komerčný doplnok na synchronizáciu](https://obsidian.md/sync) s mobilnými aplikáciami pre iOS a Android (pozri [ceny](https://obsidian.md/pricing)).

Obsidian spustíte pomocou `Super + Shift + O`. Ak chcete, aby sa riadil vašou témou Omarchy, vyberte tému Omarchy v aplikácii cez _Appearance > Themes_.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) je kompletný kancelársky balík s textovým procesorom, tabuľkovým procesorom, prezentáciami, aplikáciou na kreslenie a ďalšími. Je kompatibilný so súbormi z Microsoft Office, takže je to skvelý spôsob, ako otvárať tie dokumenty Word.

LibreOffice spustíte cez ponuku Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) je vlastná prezentačná aplikácia Omarchy. Vaša prezentácia je jeden súbor Markdown s obrázkami a videami vedľa neho: každú snímku píšete pod živým náhľadom, snímky presúvaním zoradíte, potom prezentujete na celej obrazovke alebo exportujete do PDF a PowerPoint. Dokonca prevezme aj vašu tému Omarchy.

![Hype upravujúci snímku, s miniatúrami snímok vľavo a Markdownom snímky pod náhľadom](images/guis-hype.webp)

Hype spustíte cez ponuku Omarchy (`Super + Space`). Stlačte v ňom `?`, aby ste videli všetky klávesové skratky.

### Signed

[Signed](https://github.com/omacom/signed) je vlastný spôsob Omarchy, ako podpisovať PDF a vypĺňať ich. Umiestnite svoj uložený podpis, text a dnešný dátum kamkoľvek na stránku, potom uložte podpísanú kópiu vedľa originálu. Ako na to, nájdete vo [Vypĺňaní PDF](21-filling-out-pdfs.md).

![Signed so zmluvou o prenájme vyplnenou dátumami a podpisom](images/guis-signed.webp)

Signed spustíte cez ponuku Omarchy (`Super + Space`) alebo s ním otvoríte PDF zo správcu súborov.

## Obrázky, video a hudba

### Omaview

[Omaview](https://github.com/omacom/omaview) je vlastný prehliadač obrázkov a prehrávač médií Omarchy: jedno okno pre vaše fotografie, videá a hudbu. Otvorte fotografiu a klávesy so šípkami prechádzajú zvyškom jej priečinka, `N` a `P` to robia pre čokoľvek a `Ctrl + M` zobrazí celý priečinok ako mriežku. Zobrazuje aj fotografie HEIC, AVIF a JPEG XL a pri všetkom dlhom pokračuje tam, kde ste prestali.

![Omaview zobrazujúci priečinok obrázkov ako mriežku miniatúr](images/guis-omaview.webp)

Stlačte `F` pre celú obrazovku, `E` na úpravu obrázka v Omasnap alebo orezanie videa v Omacut, `Ctrl + P` na vytlačenie obrázka a `Delete` na presunutie súboru do koša (`Ctrl + Z` ho vráti späť). Stlačte v ňom `?`, aby ste videli všetky klávesové skratky.

Omaview spustíte ako _Media Viewer_ cez ponuku Omarchy (`Super + Space`) alebo jednoducho dvakrát kliknete na obrázok, video či skladbu v správcovi súborov.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) je vlastný strihač videa Omarchy. Keď potrebujete len odrezať začiatok a koniec klipu, porazí spúšťanie kompletného editora videa.

Omacut spustíte cez ponuku Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) je vlastný záznamník z webkamery Omarchy. Raz si vyberte kameru a mikrofón, potom stlačte `Space` na nahrávanie a znova na pozastavenie a pokračovanie toho istého záberu. Vždy nahráva v najvyššom rozlíšení vašej kamery, so živým meračom mikrofónu, aby ste si pred začiatkom mohli skontrolovať úrovne.

Zastavte záber a okamžite sa otvorí vo vstavanom editore. Dvakrát kliknite na klip, aby ste ho rozdelili, ťahaním úchytov orežte každý kus a odstráňte časti, ktoré nechcete. Potom ho uložte ako MP4. Pôvodný záznam sa zachová, kým ho nezahodíte, takže sa k nemu môžete vždy vrátiť a zostrihať ho inak.

Monologue spustíte cez ponuku Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) vytvára obrázky, videoklipy a skladby na vašom vlastnom počítači pomocou [lokálnych modelov](32-ai.md#local-models) Omarchy. Opíšte obrázok a sledujte, ako sa objaví, potom ho zmeňte tým, že poviete, čo sa má zmeniť.

![Fantasi zobrazujúci vygenerovaný obrázok so staršími výsledkami po boku](images/guis-fantasi.webp)

Fantasi spustíte cez ponuku Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) hrá nekonečnú hudbu v žánri, ktorý si vyberiete, vytvorenú na vašom vlastnom počítači lokálnym hudobným modelom.

![Flowtunes hrajúci lo-fi skladbu s priebehom vlny a ovládacími prvkami prehrávania](images/guis-flowtunes.webp)

Flowtunes spustíte cez ponuku Omarchy (`Super + Space`).

## Zdieľanie a správy

### LocalSend

[LocalSend](https://localsend.org/) vám umožňuje posielať súbory do iných zariadení v rovnakej sieti, v ktorých beží táto aplikácia, podobne ako AirDrop od Apple. Je však multiplatformový, takže môžete posielať súbory do a z Windows, macOS, Android, iOS a samozrejme Linux.

Ponuku Share môžete otvoriť pomocou `Super + Ctrl + S` alebo pod _Trigger > Share_ v ponuke Omarchy. Ponúka vám štyri možnosti:

- **Clipboard** pošle čokoľvek, čo ste skopírovali, ako textový súbor. Skvelé na to, aby ste dostali odkaz alebo úryvok do telefónu bez toho, aby ste si posielali e-mail.
- **File** otvorí výber súborov, kde môžete vybrať niekoľko naraz.
- **Folder** pošle celý adresár.
- **Receive** otvorí samotný LocalSend, aby vám iné zariadenie mohlo niečo poslať.

To isté funguje z terminálu pomocou `omarchy share clipboard`, `omarchy share file [path]` a `omarchy share folder [path]`. Vynechajte cestu a dostanete výber.

Posielať môžete aj priamo zo správcu súborov: kliknite pravým tlačidlom na ľubovoľný výber vo Files a zdieľajte ho pomocou LocalSend.

Firewall Omarchy je predvolene zatvorený okrem portu LocalSend, takže to na čerstvej inštalácii funguje hneď po vybalení. Pozri [zabezpečenie](49-security.md).

### Signal

[Signal](https://signal.org/) je priekopníkom šifrovaných správ typu end-to-end a skvelou možnosťou komunikácie pre každého, kto by radšej nešiel cez jeden z veľkých technologických konglomerátov.

Signal spustíte pomocou `Super + Shift + G`. Nie je súčasťou základnej inštalácie, takže keď to stlačíte prvýkrát, Omarchy vám ponúkne, že ho za vás nainštaluje (je tiež pod _Install > Service_ v ponuke Omarchy).

## Pomôcky a hry

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) je vlastná kalkulačka Omarchy, ktorá sa otvára v plávajúcom okne.

Omacalc spustíte pomocou `Super + Shift + Q` (alebo klávesom kalkulačky, ak ho vaša klávesnica má).

### Aether

[Aether](https://github.com/bjarneo/aether) je aplikácia na tvorbu tém, ktorá dokáže extrahovať farby z obrázka na pozadí a premeniť ich na kompletnú, súdržnú tému. Je to najjednoduchší spôsob, ako si [vytvoriť vlastnú tému](43-making-your-own-theme.md).

Aether spustíte cez ponuku Omarchy (`Super + Space`).

### Game Vibes

Game Vibes v ponuke Omarchy (`Super + Space`) je miesto, kde žijú malé hry Omarchy. Každá je jedna webová stránka, ktorá sa riadi vašou témou:

![Spúšťač Game Vibes s vybratou hrou Cards a ďalšími hrami vpravo](images/guis-game-vibes.webp)

- **Checkmate** je 3D šachová hra proti priateľovi alebo vstavanému súperovi.
- **Cards** je solitaire Klondike.
- **Death Wish** je pixelovo presná plošinovka s desiatimi miestnosťami plnými ostňov a píl.
- **Neon Swarm** je arkádová strieľačka.

Game Vibes sa otvára na celej obrazovke: `Super + F` z neho urobí okno a `Super + W` ho zatvorí.

| Kláves | Funkcia |
| --- | --- |
| Šípky a `Return` | Výber hry |
| `Esc` z titulnej obrazovky hry alebo `Q`, keď je pozastavená | Návrat do zoznamu |
| `N` v zozname | Začať novú hru s vaším [agentom](32-ai.md) |
| `T` v zozname | Prepnúť tému spúšťača: Cracktro, Synthwave, Arcade alebo Terminal |
| `V` na hre | Otvoriť ju s chatom agenta vedľa nej a naživo na nej ďalej pracovať |

Hry, ktoré vytvoríte s agentom, sa objavia aj tu: vyberte _Make something cool > Game_ v paneli agentov a jednu opíšte, alebo pomenujte hru, ktorá už je v Game Vibes, aby ste na nej pokračovali. Agent ju skopíruje do `~/Games/vibes`, kde ju môžete meniť, a po dokončení ju otvorí. Túto kópiu môžete urobiť sami pomocou `omarchy games vibes copy <game>`.

Hra, ktorú zdieľa niekto iný, sa inštaluje ako téma: vyberte _Install > Gaming > Game Vibes_ a vložte jej adresu git, alebo spustite `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ ju znova odstráni a _Update > Game Vibes Games_ stiahne nové verzie. Hry používajú kópiu three.js, ktorá sa dodáva s Omarchy, takže sa hrajú bez pripojenia.
