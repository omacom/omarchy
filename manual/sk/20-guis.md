# Desktopové aplikácie

Toto sú grafické aplikácie, ktoré sa dodávajú s Omarchy, na veci, ktoré radšej nerobíte v termináli. Väčšina sa spúšťa z menu Omarchy (`Super + Space`, potom napíšte názov) a tie, ktoré budete používať denne, majú vlastnú klávesovú skratku. Prehliadače majú [vlastnú kapitolu](18-browsers.md), rovnako ako [webové aplikácie](19-web-apps.md) a [terminálové aplikácie](29-tuis.md).

## Súbory a disky

### Files

Files (Folio) je grafický správca súborov. Otvoríte ho pomocou `Super + Shift + F` a pomocou `Super + Shift + Alt + F` ho otvoríte v adresári, v ktorom sa práve nachádza váš terminál, čo ušetrí veľa klikania. Pomocou `Ctrl + L` môžete napísať cestu a stlačením `Space` na ľubovoľnom súbore si ho zobrazíte v plnej veľkosti bez toho, aby ste ho otvorili.

![Files zobrazuje priečinok Pictures v stĺpcoch s náhľadom a podrobnosťami vybraného obrázka](images/guis-folio.webp)

Zapojte USB kľúč alebo SD kartu a automaticky sa pripojí, takže sa jednoducho zobrazí v bočnom paneli. Pre čokoľvek náročnejšie — formátovanie disku, kontrolu stavu SMART, vytváranie oddielov — spustite _Disks_ z menu Omarchy (`Super + Space`). SMART je správa o stave samotného disku.

Šifrovaný disk si pri zapojení vypýta heslo. Ak chcete, aby sa jeden odomykal sám:

1. Pridajte k nemu keyfile pomocou `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Zistite UUID šifrovaného oddielu pomocou `lsblk -dno UUID /dev/sdX1`.
3. Umiestnite keyfile do `~/.config/omarchy/drive-keys/<UUID>`, čitateľný len pre vás (`chmod 600`).

Ak tento keyfile chýba alebo je odmietnutý, heslo sa od vás vypýta ako zvyčajne.

Dvojité kliknutie sa riadi rozumnými predvolenými nastaveniami: obrázky, videá a hudba sa otvárajú v Omaview, PDF v Document Viewer, Markdown v Omawrite a obyčajný text vo vašom editore, Plain, pokiaľ si v _Setup > Defaults > Editor_ nevyberiete iný.

#### Ostatné počítače, sieťové zdieľania a telefóny

Počítače vo vašej sieti [Tailscale](36-networking.md#tailscale) sa v bočnom paneli Files zobrazia samy a otvárajú sa cez SFTP. To je najjednoduchší spôsob, ako sa dostať k vlastným počítačom.

Zdieľanie Windows alebo NAS si najprv vyžaduje jeden príkaz v termináli. Omarchy obsahuje všetko potrebné na ich pripojenie, ale Files na to nemá tlačidlo:

```
gio mount smb://nas.local/photos
```

Ak zdieľanie vyžaduje používateľské meno a heslo, vypýta si ich. Zdieľanie sa potom zobrazí ako priečinok v `/run/user/$UID/gvfs/`, ktorý môžete otvoriť vo Files stlačením `Ctrl + L` a napísaním tejto cesty, a pripnúť pomocou `Ctrl + P`, aby to nabudúce bolo na jedno kliknutie. NFS funguje rovnako s `nfs://server/path`. Príkaz `gio mount -u smb://nas.local/photos` ho odpojí.

Telefón s Androidom funguje rovnako cez USB kábel. Nastavte telefón na _File transfer_, keď sa spýta, na čo je kábel určený, potom spustite `gio mount -li`, aby ste videli jeho adresu (začína sa `mtp://`), pripojte ju pomocou `gio mount` a jeho úložisko sa zobrazí v rovnakom priečinku.

iPhony nie sú podporované cez kábel. Namiesto toho použite [LocalSend](#localsend), ktorý funguje s akýmkoľvek telefónom v rovnakej Wi-Fi a kábel vôbec nepotrebuje.

#### Otvorenie súboru v inej aplikácii

Ak chcete otvoriť jeden súbor v niečom inom než v predvolenej aplikácii, kliknite naň vo Files pravým tlačidlom (alebo stlačte `Alt + Enter`) a vyberte otvorenie v inej aplikácii.

Prehliadač, terminál a editor si vyberiete v _Setup > Defaults_ v menu Omarchy a každá aplikácia sa týmto výberom riadi.

Pri akomkoľvek inom type súboru zmeníte predvolenú aplikáciu z terminálu. Povedzme, že chcete, aby sa PDF otvárali v Chrome namiesto Document Viewer:

1. Spýtajte sa, aký typ súboru to je: `xdg-mime query filetype ~/Documents/report.pdf` odpovie `application/pdf`.
2. Nájdite názov aplikácie: `ls /usr/share/applications ~/.local/share/applications` vypíše každú aplikáciu ako súbor `.desktop` a Chrome má `google-chrome.desktop`.
3. Spojte obe: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` ukazuje, čo je nastavené práve teraz.

### Disktree

Keď sa disk zaplní a nemáte predstavu, čo ho zapĺňa, spustite [Disktree](https://github.com/tobi/disktree) z menu Omarchy (`Super + Space`). Zobrazí grafickú stromovú mapu vášho domovského adresára. Väčšie bloky zaberajú viac miesta; prechádzajte adresáre klávesnicou alebo myšou, označte, čo má ísť preč, a pred odstránením čohokoľvek si svoj výber skontrolujte. Spustite `disktree --disk`, aby ste preskenovali celý disk.

## Písanie a kancelária

### Plain

[Plain](https://github.com/omacom/plain) je vlastný, úplne jednoduchý textový editor Omarchy pre konfiguračné súbory, s bežnými klávesmi ako `Ctrl + S`, `Ctrl + Z` a `Ctrl + F`. Je predvoleným editorom pri nových inštaláciách, takže otvára konfiguračné a textové súbory, pokiaľ si v _Setup > Defaults > Editor_ nevyberiete iný.

![Plain upravuje konfiguračný súbor Lua so zoznamom súborov v bočnom paneli](images/guis-plain.webp)

Plain spustíte pomocou `Super + Shift + N` alebo ako _Text Editor_ cez menu Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) je vlastná, úplne jednoduchá aplikácia Omarchy na písanie v Markdowne. Žiadne vaulty, žiadne pluginy, len vy a slová.

Omawrite spustíte pomocou `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) je bezplatná a vysoko rozšíriteľná aplikácia na poznámky, ktorá na ukladanie používa jednoduché súbory Markdown.

Obsidian je bezplatný na všetky účely vrátane osobného, komerčného a neziskového použitia. Ponúka aj [komerčný doplnok na synchronizáciu](https://obsidian.md/sync) s mobilnými aplikáciami na iOS a Android (pozrite si [cenník](https://obsidian.md/pricing)).

Obsidian spustíte pomocou `Super + Shift + O`. Ak chcete, aby nasledoval vašu tému Omarchy, vyberte tému Omarchy v aplikácii cez _Appearance > Themes_.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) je kompletný kancelársky balík s textovým procesorom, tabuľkovým procesorom, prezentáciami, kresliacou aplikáciou a ďalšími. Je kompatibilný so súbormi z Microsoft Office, takže je to skvelý spôsob, ako otvárať tie dokumenty Word.

LibreOffice spustíte cez menu Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) je vlastná prezentačná aplikácia Omarchy. Vaša prezentácia je jeden súbor Markdown s obrázkami a videami vedľa neho: každý snímok píšete pod živým náhľadom, snímky presúvate do poradia, potom prezentujete na celej obrazovke alebo exportujete do PDF a PowerPoint. Dokonca preberie aj vašu tému Omarchy.

![Hype upravuje snímku, s miniatúrami snímok vľavo a Markdownom snímky pod náhľadom](images/guis-hype.webp)

Hype spustíte cez menu Omarchy (`Super + Space`). Stlačte v ňom `?`, aby ste videli každú klávesovú skratku.

### Signed

[Signed](https://github.com/omacom/signed) je vlastný spôsob Omarchy, ako podpisovať PDF a vypĺňať ich. Umiestnite svoj uložený podpis, text a dnešný dátum kamkoľvek na stránku, potom uložte podpísanú kópiu vedľa originálu. Ako na to, nájdete v [Vypĺňanie PDF](21-filling-out-pdfs.md).

![Signed s nájomnou zmluvou vyplnenou dátumami a podpisom](images/guis-signed.webp)

Signed spustíte cez menu Omarchy (`Super + Space`) alebo s ním otvoríte PDF zo správcu súborov.

## Obrázky, video a hudba

### Omaview

[Omaview](https://github.com/omacom/omaview) je vlastný prehliadač obrázkov a prehrávač médií Omarchy: jedno okno pre vaše fotografie, videá a hudbu. Otvorte fotografiu a klávesy so šípkami prechádzajú zvyškom jej priečinka, `N` a `P` to robia pre čokoľvek a `Ctrl + M` zobrazí celý priečinok ako mriežku. Zobrazuje aj fotografie HEIC, AVIF a JPEG XL a pri všetkom dlhom pokračuje tam, kde ste prestali.

![Omaview zobrazuje priečinok obrázkov ako mriežku miniatúr](images/guis-omaview.webp)

Stlačte `F` pre celú obrazovku, `E` na úpravu obrázka v Omasnap alebo orezanie videa v Omacut, `Ctrl + P` na tlač obrázka a `Delete` na presunutie súboru do koša (`Ctrl + Z` ho vráti späť). Stlačte v ňom `?`, aby ste videli každú klávesovú skratku.

Omaview spustíte ako _Media Viewer_ cez menu Omarchy (`Super + Space`) alebo jednoducho dvakrát kliknete na obrázok, video alebo skladbu v správcovi súborov.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) je vlastný strihač videa Omarchy. Keď potrebujete len odrezať začiatok a koniec klipu, je to lepšie než spúšťať plnohodnotný editor videa.

Omacut spustíte cez menu Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) je vlastný záznamník z webkamery Omarchy. Raz si vyberte kameru a mikrofón, potom stlačte `Space` na nahrávanie a znova na pozastavenie a pokračovanie toho istého záberu. Vždy nahráva v najvyššom rozlíšení vašej kamery, so živým meračom mikrofónu, aby ste si pred začiatkom mohli skontrolovať úrovne.

Zastavte záber a hneď sa otvorí vo vstavanom editore. Dvakrát kliknite na klip, aby ste ho rozdelili, ťahajte úchyty na orezanie každého kusu a odstráňte časti, ktoré nechcete. Potom ho uložte ako MP4. Vaše pôvodné nahrávanie zostane zachované, kým ho nezahodíte, takže sa vždy môžete vrátiť a zostrihať ho inak.

Monologue spustíte cez menu Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) vytvára obrázky, videoklipy a skladby na vašom vlastnom počítači pomocou [lokálnych modelov](32-ai.md#local-models) Omarchy. Opíšte obrázok a sledujte, ako sa objaví, potom ho zmeňte tým, že poviete, čo sa má zmeniť.

![Fantasi zobrazuje vygenerovaný obrázok s predchádzajúcimi výsledkami po boku](images/guis-fantasi.webp)

Fantasi spustíte cez menu Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) prehráva nekonečnú hudbu v žánri, ktorý si vyberiete, vytvorenú na vašom vlastnom počítači lokálnym hudobným modelom.

![Flowtunes prehráva lo-fi skladbu s priebehom vlny a ovládacími prvkami prehrávania](images/guis-flowtunes.webp)

Flowtunes spustíte cez menu Omarchy (`Super + Space`).

## Zdieľanie a správy

### LocalSend

[LocalSend](https://localsend.org/) vám umožňuje odosielať súbory do iných zariadení v rovnakej sieti, na ktorých beží táto aplikácia, podobne ako AirDrop od Apple. Je však multiplatformový, takže môžete odosielať súbory do a z Windows, macOS, Android, iOS a samozrejme Linuxu.

Menu Share môžete otvoriť pomocou `Super + Ctrl + S` alebo v _Trigger > Share_ v menu Omarchy. Ponúka vám štyri možnosti:

- **Clipboard** odošle všetko, čo ste skopírovali, ako textový súbor. Skvelé na to, aby ste dostali odkaz alebo úryvok do telefónu bez toho, aby ste si posielali e-mail.
- **File** otvorí výber súborov, v ktorom môžete vybrať niekoľko naraz.
- **Folder** odošle celý adresár.
- **Receive** otvorí samotný LocalSend, aby vám iné zariadenie mohlo niečo poslať.

To isté funguje z terminálu pomocou `omarchy share clipboard`, `omarchy share file [path]` a `omarchy share folder [path]`. Vynechajte cestu a dostanete výber.

Môžete tiež odosielať priamo zo správcu súborov: kliknite pravým tlačidlom na ľubovoľný výber vo Files a zdieľajte ho pomocou LocalSend.

Firewall Omarchy je predvolene zatvorený okrem portu LocalSend, takže to funguje hneď po čerstvej inštalácii. Pozrite si [zabezpečenie](49-security.md).

### Signal

[Signal](https://signal.org/) je priekopníkom šifrovaných správ typu end-to-end a skvelou možnosťou komunikácie pre každého, kto by radšej nešiel cez jeden z veľkých technologických konglomerátov.

Signal spustíte pomocou `Super + Shift + G`. Nie je súčasťou základnej inštalácie, takže keď to stlačíte prvýkrát, Omarchy vám ponúkne, že ho pre vás nainštaluje (nachádza sa aj v _Install > Service_ v menu Omarchy).

## Nástroje a hry

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) je vlastná kalkulačka Omarchy, ktorá sa otvára v plávajúcom okne.

Omacalc spustíte pomocou `Super + Shift + Q` (alebo klávesom kalkulačky, ak ho vaša klávesnica má).

### Aether

[Aether](https://github.com/bjarneo/aether) je aplikácia na tvorbu tém, ktorá dokáže extrahovať farby z obrázka na pozadí a premeniť ich na kompletnú, súdržnú tému. Je to najjednoduchší spôsob, ako si [vytvoriť vlastnú tému](43-making-your-own-theme.md).

Aether spustíte cez menu Omarchy (`Super + Space`).

### Game Vibes

Game Vibes v menu Omarchy (`Super + Space`) je miesto, kde žijú malé hry Omarchy. Každá je jedna webová stránka, ktorá nasleduje vašu tému:

![Spúšťač Game Vibes s vybranou hrou Cards a ďalšími hrami vpravo](images/guis-game-vibes.webp)

- **Checkmate** je 3D šachová hra proti priateľovi alebo vstavanému súperovi.
- **Cards** je solitaire Klondike.
- **Death Wish** je pixelovo presná plošinovka s desiatimi miestnosťami plnými ostňov a píl.
- **Neon Swarm** je arkádová strieľačka.

Game Vibes sa otvára na celej obrazovke: `Super + F` z neho urobí okno a `Super + W` ho zatvorí.

| Kláves | Funkcia |
| --- | --- |
| Šípky a `Return` | Výber hry |
| `Esc` z titulnej obrazovky hry alebo `Q`, keď je pozastavená | Návrat do zoznamu |
| `N` v zozname | Začatie novej hry s vaším [agentom](32-ai.md) |
| `V` na hre | Otvorenie s chatom agenta vedľa nej a ďalšia živá práca na nej |

Aj hry, ktoré vytvoríte s agentom, sa tu zobrazia: vyberte _Make something cool > Game_ v paneli agentov a opíšte jednu, alebo pomenujte hru, ktorá už je v Game Vibes, aby ste na nej ďalej pracovali. Agent ju skopíruje do `~/Games/vibes`, kde je vaša na úpravu, a po dokončení ju otvorí. Túto kópiu si môžete vytvoriť sami pomocou `omarchy games vibes copy <game>`.

Hra, ktorú zdieľa niekto iný, sa inštaluje ako téma: vyberte _Install > Gaming > Game Vibes_ a vložte jej git adresu, alebo spustite `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ jednu znova odstráni a _Update > Game Vibes Games_ stiahne nové verzie. Hry používajú kópiu three.js, ktorá sa dodáva s Omarchy, takže sa hrajú bez pripojenia.
