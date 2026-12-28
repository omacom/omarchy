# Desktopové aplikácie

Toto sú grafické aplikácie, ktoré dostanete s Omarchy, na veci, ktoré radšej nerobíte v termináli. Väčšina sa spúšťa z menu Omarchy (`Super + Space`, potom napíšte názov) a tie, ktoré budete používať denne, majú vlastnú klávesovú skratku. Prehliadače majú [vlastnú kapitolu](18-browsers.md), rovnako ako [webové aplikácie](19-web-apps.md) a [terminálové aplikácie](29-tuis.md).

## Súbory a disky

### Files

Files (Folio) je grafický správca súborov. Otvoríte ho pomocou `Super + Shift + F` a `Super + Shift + Alt + F` ho otvorí v adresári, v ktorom sa práve nachádza váš terminál, čo ušetrí veľa klikania. Pomocou `Ctrl + L` môžete zadať cestu a stlačením `Space` na ľubovoľnom súbore si ho zobrazíte v ukážke v plnej veľkosti bez toho, aby ste ho otvorili.

![Files zobrazujúce priečinok Pictures v stĺpcoch s ukážkou a podrobnosťami o vybranom obrázku](images/guis-folio.webp)

Pripojte USB kľúč alebo SD kartu a automaticky sa pripojí, takže sa jednoducho zobrazí v bočnom paneli. Na čokoľvek zložitejšie — formátovanie disku, kontrolu stavu SMART, vytváranie oddielov — spustite _Disks_ z menu Omarchy (`Super + Space`). SMART je vlastná správa disku o jeho stave.

Šifrovaný disk si pri pripojení vyžiada heslo. Ak chcete, aby sa jeden odomykal sám:

1. Pridajte k nemu keyfile pomocou `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Zistite UUID šifrovaného oddielu pomocou `lsblk -dno UUID /dev/sdX1`.
3. Umiestnite keyfile do `~/.config/omarchy/drive-keys/<UUID>`, čitateľný len pre vás (`chmod 600`).

Ak tento keyfile chýba alebo je odmietnutý, heslo sa od vás vyžiada ako zvyčajne.

Dvojité kliknutie sa riadi rozumnými predvolenými nastaveniami: obrázky, videá a hudba sa otvárajú v Omaview, PDF v Document Viewer, Markdown v Omawrite a obyčajný text vo vašom editore, v Plain, pokiaľ si nevyberiete iný v _Setup > Defaults > Editor_.

#### Iné počítače, sieťové zdieľania a telefóny

Počítače vo vašej sieti [Tailscale](36-networking.md#tailscale) sa v bočnom paneli Files zobrazia samy a otvárajú sa cez SFTP. Je to najjednoduchší spôsob, ako sa dostať k vlastným počítačom.

Zdieľanie Windows alebo NAS si najprv vyžaduje jeden príkaz v termináli. Omarchy obsahuje všetko potrebné na ich pripojenie, ale Files na to nemá tlačidlo:

```
gio mount smb://nas.local/photos
```

Ak zdieľanie vyžaduje používateľské meno a heslo, vyžiada si ich. Zdieľanie sa potom zobrazí ako priečinok v `/run/user/$UID/gvfs/`, ktorý môžete otvoriť vo Files stlačením `Ctrl + L` a zadaním tejto cesty, a pripnúť pomocou `Ctrl + P`, aby to bolo nabudúce na jedno kliknutie. NFS funguje rovnako s `nfs://server/path`. Príkaz `gio mount -u smb://nas.local/photos` ho odpojí.

Telefón s Androidom funguje rovnako cez USB kábel. Keď sa telefón opýta, na čo má kábel slúžiť, nastavte ho na _File transfer_, potom spustite `gio mount -li`, aby ste videli jeho adresu (začína sa `mtp://`), pripojte ju pomocou `gio mount` a jeho úložisko sa zobrazí v tom istom priečinku.

iPhony cez kábel podporované nie sú. Namiesto toho použite [LocalSend](#localsend), ktorý funguje s akýmkoľvek telefónom v rovnakej Wi-Fi a nepotrebuje vôbec žiadny kábel.

#### Otvorenie súboru v inej aplikácii

Ak chcete otvoriť jeden súbor v niečom inom než v predvolenej aplikácii, kliknite naň vo Files pravým tlačidlom (alebo stlačte `Alt + Enter`) a vyberte, že ho chcete otvoriť v inej aplikácii.

Svoj prehliadač, terminál a editor si vyberiete v _Setup > Defaults_ v menu Omarchy a každá aplikácia sa týmto výberom riadi.

Pri akomkoľvek inom type súboru zmeníte predvolenú aplikáciu z terminálu. Povedzme, že chcete, aby sa PDF otvárali v Chrome namiesto Document Viewer:

1. Opýtajte sa, o aký typ súboru ide: `xdg-mime query filetype ~/Documents/report.pdf` odpovie `application/pdf`.
2. Zistite názov aplikácie: `ls /usr/share/applications ~/.local/share/applications` vypíše každú aplikáciu ako súbor `.desktop` a ten pre Chrome je `google-chrome.desktop`.
3. Spojte oboje dokopy: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` ukáže, čo je nastavené práve teraz.

### Disktree

Keď sa disk zaplní a vy netušíte, čo ho zapĺňa, spustite [Disktree](https://github.com/tobi/disktree) z menu Omarchy (`Super + Space`). Zobrazí grafickú stromovú mapu vášho domovského adresára. Väčšie bloky zaberajú viac miesta; do adresárov vstupujte klávesnicou alebo myšou, označte, čo má ísť preč, a pred odstránením čohokoľvek si svoj výber skontrolujte. Spustite `disktree --disk`, ak chcete preskenovať celý disk.

## Písanie a kancelária

### Plain

[Plain](https://github.com/omacom/plain) je vlastný, úplne jednoduchý textový editor Omarchy pre konfiguračné súbory, s bežnými klávesmi ako `Ctrl + S`, `Ctrl + Z` a `Ctrl + F`. Na nových inštaláciách je predvoleným editorom, takže práve on otvára konfiguračné a textové súbory, pokiaľ si nevyberiete iný v _Setup > Defaults > Editor_.

![Plain pri úprave konfiguračného súboru Lua so zoznamom súborov v bočnom paneli](images/guis-plain.webp)

Plain spustíte pomocou `Super + Shift + N` alebo ako _Text Editor_ cez menu Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) je vlastná, úplne jednoduchá aplikácia Omarchy na písanie v Markdowne. Žiadne vaulty, žiadne pluginy, len vy a slová.

Omawrite spustíte pomocou `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) je bezplatná a vysoko rozšíriteľná aplikácia na poznámky, ktorá na ukladanie používa jednoduché súbory Markdown.

Obsidian je bezplatný na všetky účely vrátane osobného, komerčného a neziskového použitia. Ponúka aj [komerčný doplnok na synchronizáciu](https://obsidian.md/sync) s mobilnými aplikáciami pre iOS a Android (pozrite si [ceny](https://obsidian.md/pricing)).

Obsidian spustíte pomocou `Super + Shift + O`. Aby sa riadil vašou témou Omarchy, vyberte tému Omarchy v aplikácii cez _Appearance > Themes_.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) je kompletný kancelársky balík s textovým procesorom, tabuľkovým procesorom, prezentáciami, aplikáciou na kreslenie a ďalšími. Je kompatibilný so súbormi z Microsoft Office, takže je to skvelý spôsob, ako otvárať tie dokumenty Word.

LibreOffice spustíte cez menu Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) je vlastná prezentačná aplikácia Omarchy. Vaša prezentácia je jeden súbor Markdown s obrázkami a videami vedľa neho: každý slide napíšte pod živou ukážkou, slidy potiahnutím usporiadajte do poradia a potom prezentujte na celej obrazovke alebo exportujte do PDF a PowerPoint. Dokonca prevezme aj vašu tému Omarchy.

![Hype pri úprave slidu, s miniatúrami slidov vľavo a Markdownom slidu pod ukážkou](images/guis-hype.webp)

Hype spustíte cez menu Omarchy (`Super + Space`). Stlačte v ňom `?`, ak chcete vidieť všetky klávesové skratky.

### Signed

[Signed](https://github.com/omacom/signed) je vlastný spôsob Omarchy, ako podpisovať PDF a vypĺňať ich. Umiestnite svoj uložený podpis, text a dnešný dátum kamkoľvek na stránku a potom uložte podpísanú kópiu vedľa originálu. Ako na to, nájdete v [Vypĺňanie PDF](21-filling-out-pdfs.md).

![Signed s nájomnou zmluvou vyplnenou dátumami a podpisom](images/guis-signed.webp)

Signed spustíte cez menu Omarchy (`Super + Space`) alebo s ním otvorte PDF zo správcu súborov.

## Obrázky, video a hudba

### Omaview

[Omaview](https://github.com/omacom/omaview) je vlastný prehliadač obrázkov a prehrávač médií Omarchy: jedno okno pre vaše fotografie, videá a hudbu. Otvorte fotografiu a klávesy so šípkami prechádzajú zvyškom jej priečinka, `N` a `P` to robia pri čomkoľvek a `Ctrl + M` zobrazí celý priečinok ako mriežku. Zobrazuje aj fotografie HEIC, AVIF a JPEG XL a pri čomkoľvek dlhom pokračuje tam, kde ste prestali.

![Omaview zobrazujúce priečinok obrázkov ako mriežku miniatúr](images/guis-omaview.webp)

Stlačte `F` pre celú obrazovku, `E`, ak chcete upraviť obrázok v Omasnap alebo zostrihať video v Omacut, `Ctrl + P`, ak chcete obrázok vytlačiť, a `Delete`, ak chcete súbor presunúť do koša Trash (`Ctrl + Z` ho vráti späť). Stlačte v ňom `?`, ak chcete vidieť všetky klávesové skratky.

Omaview spustíte ako _Media Viewer_ cez menu Omarchy (`Super + Space`) alebo jednoducho dvakrát kliknite na obrázok, video alebo skladbu v správcovi súborov.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) je vlastný strihač videa Omarchy. Keď potrebujete len odrezať začiatok a koniec klipu, je to lepšie než spúšťať plnohodnotný editor videa.

Omacut spustíte cez menu Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) je vlastný záznamník z webkamery Omarchy. Raz si vyberte kameru a mikrofón, potom stlačte `Space`, ak chcete nahrávať, a znova, ak chcete ten istý záber pozastaviť a pokračovať v ňom. Vždy nahráva v najvyššom rozlíšení vašej kamery, so živým meračom mikrofónu, aby ste si pred začatím mohli skontrolovať úrovne.

Zastavte záber a okamžite sa otvorí vo vstavanom editore. Dvojitým kliknutím klip rozdelíte, potiahnutím úchytov každý kus zostriháte a časti, ktoré nechcete, odstránite. Potom ho uložte ako MP4. Vaša pôvodná nahrávka sa zachová, kým ju nezahodíte, takže sa k nej môžete vždy vrátiť a zostrihať ju inak.

Monologue spustíte cez menu Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) vytvára obrázky, videoklipy a skladby na vašom vlastnom počítači pomocou [lokálnych modelov](32-ai.md#local-models) Omarchy. Opíšte obrázok a sledujte, ako sa objaví, potom ho zmeňte tým, že poviete, čo sa má zmeniť.

![Fantasi zobrazujúce vygenerovaný obrázok so staršími výsledkami po strane](images/guis-fantasi.webp)

Fantasi spustíte cez menu Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) prehráva nekonečnú hudbu v žánri, ktorý si vyberiete, vytvorenú na vašom vlastnom počítači lokálnym hudobným modelom.

![Flowtunes prehrávajúce lo-fi skladbu s tvarom vlny a ovládacími prvkami prehrávania](images/guis-flowtunes.webp)

Flowtunes spustíte cez menu Omarchy (`Super + Space`).

## Zdieľanie a správy

### LocalSend

[LocalSend](https://localsend.org/) vám umožňuje posielať súbory do iných zariadení v rovnakej sieti, na ktorých beží táto aplikácia, podobne ako AirDrop od Apple. Je však multiplatformový, takže môžete posielať súbory do a z Windows, macOS, Android, iOS a samozrejme Linuxu.

Menu Share môžete otvoriť pomocou `Super + Ctrl + S` alebo v _Trigger > Share_ v menu Omarchy. Ponúka vám štyri možnosti:

- **Clipboard** odošle všetko, čo ste skopírovali, ako textový súbor. Skvelé na to, aby ste dostali odkaz alebo úryvok do telefónu bez toho, aby ste si posielali e-mail.
- **File** otvorí výber súborov, v ktorom môžete vybrať niekoľko naraz.
- **Folder** odošle celý adresár.
- **Receive** otvorí samotný LocalSend, aby vám iné zariadenie mohlo niečo poslať.

To isté funguje z terminálu pomocou `omarchy share clipboard`, `omarchy share file [path]` a `omarchy share folder [path]`. Vynechajte cestu a zobrazí sa vám výber.

Môžete tiež odosielať priamo zo správcu súborov: kliknite pravým tlačidlom na ľubovoľný výber vo Files a zdieľajte ho pomocou LocalSend.

Firewall Omarchy je predvolene zatvorený okrem portu LocalSend, takže to na čerstvej inštalácii funguje hneď po nainštalovaní. Pozrite si [zabezpečenie](49-security.md).

### Signal

[Signal](https://signal.org/) je priekopníkom správ s koncovým šifrovaním a skvelou možnosťou komunikácie pre každého, kto by radšej nešiel cez jeden z veľkých technologických konglomerátov.

Signal spustíte pomocou `Super + Shift + G`. Nie je súčasťou základnej inštalácie, takže keď to prvýkrát stlačíte, Omarchy vám ponúkne, že ho za vás nainštaluje (nachádza sa aj v _Install > Service_ v menu Omarchy).

## Nástroje a hry

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) je vlastná kalkulačka Omarchy, ktorá sa otvára v plávajúcom okne.

Omacalc spustíte pomocou `Super + Shift + Q` (alebo klávesom kalkulačky, ak ho vaša klávesnica má).

### Aether

[Aether](https://github.com/bjarneo/aether) je aplikácia na tvorbu tém, ktorá dokáže extrahovať farby z obrázka na pozadí a premeniť ich na kompletnú, súdržnú tému. Je to najjednoduchší spôsob, ako si [vytvoriť vlastnú tému](43-making-your-own-theme.md).

Aether spustíte cez menu Omarchy (`Super + Space`).

### Game Vibes

Game Vibes v menu Omarchy (`Super + Space`) je miesto, kde žijú malé hry Omarchy. Každá je jedna webová stránka, ktorá sa riadi vašou témou:

![Spúšťač Game Vibes s vybranou hrou Cards a ďalšími hrami vpravo](images/guis-game-vibes.webp)

- **Checkmate** je 3D šachová hra proti priateľovi alebo vstavanému súperovi.
- **Cards** je solitaire Klondike.
- **Death Wish** je pixelovo presná plošinovka s desiatimi miestnosťami plnými ostňov a píl.
- **Neon Swarm** je arkádová strieľačka.

Game Vibes sa otvára na celej obrazovke: `Super + F` z nej urobí okno a `Super + W` ju zatvorí.

| Kláves | Funkcia |
| --- | --- |
| Šípky a `Return` | Vybrať hru |
| `Esc` z titulnej obrazovky hry alebo `Q`, keď je pozastavená | Vrátiť sa do zoznamu |
| `N` v zozname | Začať novú hru s vaším [agentom](32-ai.md) |
| `T` v zozname | Prepnúť tému spúšťača: Cracktro, Synthwave, Arcade alebo Terminal |
| `V` na hre | Otvoriť ju s chatom agenta vedľa nej a ďalej na nej pracovať naživo |

Hry, ktoré vytvoríte s agentom, sa tu zobrazia tiež: vyberte _Vibe Studios > Game_ v paneli agentov a jednu opíšte, alebo pomenujte hru, ktorá už je v Game Vibes, ak chcete na nej ďalej pracovať. Agent ju skopíruje do `~/Games/vibes`, kde je vaša a môžete ju meniť, a keď bude hotový, otvorí ju. Túto kópiu môžete urobiť sami pomocou `omarchy games vibes copy <game>`.

Hra, ktorú zdieľa niekto iný, sa inštaluje ako téma: vyberte _Install > Gaming > Game Vibes_ a vložte jej git adresu, alebo spustite `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ ju znova odstráni a _Update > Game Vibes Games_ stiahne nové verzie. Hry používajú kópiu three.js, ktorá sa dodáva s Omarchy, takže sa hrajú bez pripojenia.
