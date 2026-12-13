# Desktopové aplikácie

Toto sú grafické aplikácie, ktoré sa dodávajú s Omarchy, na veci, ktoré radšej nerobíš v termináli. Väčšina sa spúšťa z ponuky Omarchy (`Super + Space`, potom napíš názov) a tie, ktoré budeš používať denne, majú vlastnú klávesovú skratku. Prehliadače majú [vlastnú kapitolu](18-browsers.md), rovnako aj [webové aplikácie](19-web-apps.md) a [terminálové aplikácie](29-tuis.md).

## Súbory a disky

### Files

Files (Folio) je grafický správca súborov. `Super + Shift + F` ho otvorí a `Super + Shift + Alt + F` ho otvorí v priečinku, v ktorom práve sedí tvoj terminál, čo ušetrí veľa klikania. Pomocou `Ctrl + L` môžeš napísať cestu a stlačením `Space` na ľubovoľnom súbore si ho pozrieš v plnej veľkosti bez toho, aby si ho otvoril.

![Files zobrazuje priečinok Pictures v stĺpcoch s náhľadom a podrobnosťami vybraného obrázka](images/guis-folio.webp)

Pripoj USB kľúč alebo SD kartu a automaticky sa pripojí, takže sa jednoducho zobrazí v bočnom paneli. Pri čomkoľvek zložitejšom — formátovaní disku, kontrole stavu SMART, vytváraní oddielov — spusti _Disks_ z ponuky Omarchy (`Super + Space`). SMART je vlastná správa disku o jeho stave.

Šifrovaný disk si pri pripojení vyžiada heslo. Ak chceš, aby sa jeden odomykal sám:

1. Pridaj k nemu súbor kľúča pomocou `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Zisti UUID šifrovaného oddielu pomocou `lsblk -dno UUID /dev/sdX1`.
3. Umiestni súbor kľúča do `~/.config/omarchy/drive-keys/<UUID>`, čitateľný len pre teba (`chmod 600`).

Ak tento súbor kľúča chýba alebo je odmietnutý, heslo sa od teba vyžiada ako zvyčajne.

Dvojité kliknutie sa riadi rozumnými predvoľbami: obrázky, videá a hudba sa otvárajú v Omaview, PDF v Document Viewer, Markdown v Omawrite a obyčajný text v tvojom editore, ktorým je Plain, pokiaľ si v časti _Setup > Defaults > Editor_ nevyberieš iný.

#### Iné počítače, sieťové zdieľania a telefóny

Počítače v tvojej sieti [Tailscale](36-networking.md#tailscale) sa v bočnom paneli Files zobrazia samy a otvárajú sa cez SFTP. To je najjednoduchší spôsob, ako sa dostať k vlastným počítačom.

Zdieľanie z Windowsu alebo NAS si najprv vyžaduje jeden príkaz v termináli. Omarchy sa dodáva so všetkým potrebným na ich pripojenie, ale Files na to nemá tlačidlo:

```
gio mount smb://nas.local/photos
```

Vyžiada si používateľské meno a heslo, ak ich zdieľanie vyžaduje. Zdieľanie sa potom zobrazí ako priečinok v `/run/user/$UID/gvfs/`, ktorý môžeš otvoriť vo Files stlačením `Ctrl + L` a napísaním tejto cesty a pripnúť pomocou `Ctrl + P`, aby bolo nabudúce na jedno kliknutie. NFS funguje rovnako s `nfs://server/path`. `gio mount -u smb://nas.local/photos` ho odpojí.

Telefón s Androidom funguje rovnako cez kábel USB. Keď sa telefón spýta, na čo má kábel slúžiť, nastav ho na _File transfer_, potom spusti `gio mount -li`, aby si videl jeho adresu (začína sa na `mtp://`), pripoj ju pomocou `gio mount` a jeho úložisko sa zobrazí v rovnakom priečinku.

iPhony cez kábel podporované nie sú. Namiesto toho použi [LocalSend](#localsend), ktorý funguje s akýmkoľvek telefónom v rovnakej Wi-Fi a kábel vôbec nepotrebuje.

#### Otvorenie súboru v inej aplikácii

Ak chceš jeden súbor otvoriť v niečom inom než v predvolenej aplikácii, klikni naň vo Files pravým tlačidlom (alebo stlač `Alt + Enter`) a zvol otvorenie v inej aplikácii.

Prehliadač, terminál a editor si vyberieš v časti _Setup > Defaults_ v ponuke Omarchy a každá aplikácia sa týmto výberom riadi.

Pri akomkoľvek inom type súboru zmeníš predvoľbu z terminálu. Povedzme, že chceš, aby sa PDF otvárali v Chrome namiesto Document Viewer:

1. Zisti, aký typ súboru to je: `xdg-mime query filetype ~/Documents/report.pdf` odpovie `application/pdf`.
2. Nájdi názov aplikácie: `ls /usr/share/applications ~/.local/share/applications` vypíše každú aplikáciu ako súbor `.desktop` a ten pre Chrome je `google-chrome.desktop`.
3. Spoj oboje dokopy: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` ukáže, čo je nastavené práve teraz.

### Disktree

Keď sa disk zaplní a nemáš ani tušenie, čo ho zapĺňa, spusti [Disktree](https://github.com/tobi/disktree) z ponuky Omarchy (`Super + Space`). Zobrazí grafickú stromovú mapu tvojho domovského priečinka. Väčšie bloky zaberajú viac miesta; do priečinkov vstupuj klávesnicou alebo myšou, označ, čo má ísť preč, a pred odstránením čohokoľvek si výber skontroluj. Spustením `disktree --disk` preskenuješ celý disk.

## Písanie a kancelária

### Plain

[Plain](https://github.com/omacom/plain) je vlastný, úplne jednoduchý textový editor Omarchy pre konfiguračné súbory, s bežnými klávesmi ako `Ctrl + S`, `Ctrl + Z` a `Ctrl + F`. Pri nových inštaláciách je predvoleným editorom, takže otvára konfiguračné a textové súbory, pokiaľ si v časti _Setup > Defaults > Editor_ nevyberieš iný.

![Plain upravuje konfiguračný súbor Lua so zoznamom súborov v bočnom paneli](images/guis-plain.webp)

Plain spustíš pomocou `Super + Shift + N` alebo ako _Text Editor_ cez ponuku Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) je vlastná, úplne jednoduchá aplikácia Omarchy na písanie v Markdowne. Žiadne vaulty, žiadne pluginy, len ty a slová.

Omawrite spustíš pomocou `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) je bezplatná a veľmi rozšíriteľná aplikácia na poznámky, ktorá na ukladanie používa jednoduché súbory Markdown.

Obsidian je bezplatný na všetky účely vrátane osobného, komerčného a neziskového použitia. Ponúka aj [komerčný doplnok na synchronizáciu](https://obsidian.md/sync) s mobilnými aplikáciami na iOS a Android (pozri [ceny](https://obsidian.md/pricing)).

Obsidian spustíš pomocou `Super + Shift + O`. Aby sa riadil tvojou témou Omarchy, vyber v aplikácii tému Omarchy v časti _Appearance > Themes_.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) je kompletný kancelársky balík s textovým procesorom, tabuľkovým kalkulátorom, prezentáciami, aplikáciou na kreslenie a ďalšími. Je kompatibilný so súbormi z Microsoft Office, takže je to skvelý spôsob, ako otvárať tie dokumenty z Wordu.

LibreOffice spustíš cez ponuku Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) je vlastná prezentačná aplikácia Omarchy. Tvoja prezentácia je jeden súbor Markdown s obrázkami a videami vedľa neho: každú snímku píš pod živým náhľadom, snímky potiahni do správneho poradia a potom prezentuj na celej obrazovke alebo exportuj do PDF a PowerPointu. Dokonca preberie aj tvoju tému Omarchy.

![Hype upravuje snímku, s miniatúrami snímok vľavo a Markdownom snímky pod náhľadom](images/guis-hype.webp)

Hype spustíš cez ponuku Omarchy (`Super + Space`). Stlačením `?` v ňom uvidíš všetky klávesové skratky.

### Signed

[Signed](https://github.com/omacom/signed) je vlastný spôsob Omarchy, ako podpisovať PDF a vypĺňať ich. Umiestni svoj uložený podpis, text a dnešný dátum kamkoľvek na stránku a potom ulož podpísanú kópiu vedľa originálu. Ako na to, nájdeš v časti [Vypĺňanie PDF](21-filling-out-pdfs.md).

![Signed s vyplnenou nájomnou zmluvou s dátumami a podpisom](images/guis-signed.webp)

Signed spustíš cez ponuku Omarchy (`Super + Space`) alebo s ním otvoríš PDF zo správcu súborov.

## Obrázky, video a hudba

### Omaview

[Omaview](https://github.com/omacom/omaview) je vlastný prehliadač obrázkov a prehrávač médií Omarchy: jedno okno pre tvoje fotografie, videá a hudbu. Otvor fotografiu a klávesy so šípkami ťa posunú cez zvyšok jej priečinka, `N` a `P` to robia pri čomkoľvek a `Ctrl + M` zobrazí celý priečinok ako mriežku. Zobrazuje aj fotografie HEIC, AVIF a JPEG XL a pri všetkom dlhom pokračuje tam, kde si prestal.

![Omaview zobrazuje priečinok obrázkov ako mriežku miniatúr](images/guis-omaview.webp)

Stlač `F` pre celú obrazovku, `E` na úpravu obrázka v Omasnap alebo orezanie videa v Omacut, `Ctrl + P` na tlač obrázka a `Delete` na presunutie súboru do Koša (`Ctrl + Z` ho vráti späť). Stlačením `?` v ňom uvidíš všetky klávesové skratky.

Omaview spustíš ako _Media Viewer_ cez ponuku Omarchy (`Super + Space`) alebo jednoducho dvakrát klikneš na obrázok, video či skladbu v správcovi súborov.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) je vlastný nástroj Omarchy na orezávanie videa. Keď potrebuješ len odrezať začiatok a koniec klipu, porazí to spúšťanie kompletného editora videa.

Omacut spustíš cez ponuku Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) je vlastný rekordér webkamery Omarchy. Raz si vyber kameru a mikrofón, potom stlač `Space` na nahrávanie a znova na pozastavenie a pokračovanie toho istého záberu. Vždy nahráva v najvyššom rozlíšení tvojej kamery, so živým ukazovateľom mikrofónu, aby si si mohol pred začatím skontrolovať úrovne.

Zastav záber a okamžite sa otvorí vo vstavanom editore. Dvojitým kliknutím klip rozdelíš, potiahnutím úchytov orežeš každý kus a odstrániš časti, ktoré nechceš. Potom ho ulož ako MP4. Tvoja pôvodná nahrávka zostane zachovaná, kým ju nezahodíš, takže sa k nej môžeš vždy vrátiť a zostrihať ju inak.

Monologue spustíš cez ponuku Omarchy (`Super + Space`).

### Pinta

[Pinta](https://www.pinta-project.com/) je základný nástroj na úpravu obrázkov, ktorý je skvelý na orezávanie, zmenu veľkosti a ďalšie základné úpravy. Len nečakaj alternatívu k Photoshopu. Ale stále má Magic Wand a vrstvy!

Pinta spustíš cez ponuku Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) vytvára obrázky, videoklipy a skladby na tvojom vlastnom počítači pomocou [lokálnych modelov](32-ai.md#local-models) Omarchy. Opíš obrázok a sleduj, ako sa objaví, potom ho zmeň tým, že povieš, čo sa má zmeniť.

![Fantasi zobrazuje vygenerovaný obrázok so skoršími výsledkami po strane](images/guis-fantasi.webp)

Fantasi spustíš cez ponuku Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) prehráva nekonečnú hudbu v žánri, ktorý si vyberieš, vytvorenú na tvojom vlastnom počítači lokálnym hudobným modelom.

![Flowtunes prehráva lo-fi skladbu s vlnovým priebehom a ovládacími prvkami prehrávania](images/guis-flowtunes.webp)

Flowtunes spustíš cez ponuku Omarchy (`Super + Space`).

## Zdieľanie a správy

### LocalSend

[LocalSend](https://localsend.org/) ti umožňuje posielať súbory do iných zariadení v rovnakej sieti, na ktorých beží táto aplikácia, podobne ako AirDrop od Apple. Je však multiplatformový, takže môžeš posielať súbory do a z Windows, macOS, Android, iOS a samozrejme Linuxu.

Ponuku Share môžeš otvoriť pomocou `Super + Ctrl + S` alebo v časti _Trigger > Share_ v ponuke Omarchy. Ponúka ti štyri možnosti:

- **Clipboard** pošle všetko, čo si skopíroval, ako textový súbor. Skvelé na to, aby si dostal odkaz alebo úryvok do telefónu bez toho, aby si si posielal e-mail.
- **File** otvorí výber súborov, kde ich môžeš vybrať niekoľko naraz.
- **Folder** pošle celý priečinok.
- **Receive** otvorí samotný LocalSend, aby ti iné zariadenie mohlo niečo poslať.

To isté funguje z terminálu pomocou `omarchy share clipboard`, `omarchy share file [path]` a `omarchy share folder [path]`. Vynechaj cestu a zobrazí sa výber súborov.

Môžeš posielať aj priamo zo správcu súborov: klikni pravým tlačidlom na ľubovoľný výber vo Files a zdieľaj ho pomocou LocalSend.

Firewall Omarchy je predvolene zatvorený okrem portu LocalSend, takže to funguje hneď po čerstvej inštalácii. Pozri [zabezpečenie](49-security.md).

### Signal

[Signal](https://signal.org/) je priekopníkom správ so šifrovaním end-to-end a skvelou možnosťou komunikácie pre každého, kto by radšej nešiel cez jeden z veľkých technologických konglomerátov.

Signal spustíš pomocou `Super + Shift + G`. Nie je súčasťou základnej inštalácie, takže keď to stlačíš prvýkrát, Omarchy ti ponúkne, že ho za teba nainštaluje (nachádza sa aj v časti _Install > Service_ v ponuke Omarchy).

## Nástroje a hry

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) je vlastná kalkulačka Omarchy, ktorá sa otvára v plávajúcom okne.

Omacalc spustíš pomocou `Super + Shift + Q` (alebo klávesom kalkulačky, ak ho tvoja klávesnica má).

### Aether

[Aether](https://github.com/bjarneo/aether) je aplikácia na tvorbu tém, ktorá dokáže extrahovať farby z obrázka na pozadí a premeniť ich na kompletnú, súdržnú tému. Je to najjednoduchší spôsob, ako si [vytvoriť vlastnú tému](43-making-your-own-theme.md).

Aether spustíš cez ponuku Omarchy (`Super + Space`).

### Game Vibes

Game Vibes v ponuke Omarchy (`Super + Space`) je miesto, kde žijú malé hry Omarchy. Každá je jedna webová stránka, ktorá sa riadi tvojou témou:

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
| `N` v zozname | Začať novú hru s tvojím [agentom](32-ai.md) |
| `V` na hre | Otvoriť ju s chatom agenta vedľa nej a ďalej na nej pracovať naživo |

Hry, ktoré vytvoríš s agentom, sa zobrazia aj tu: v paneli agentov vyber _Make something cool > Game_ a jednu opíš, alebo pomenuj hru, ktorá už je v Game Vibes, aby si na nej ďalej pracoval. Agent ju skopíruje do `~/Games/vibes`, kde je tvoja a môžeš ju meniť, a keď bude hotová, otvorí ju. Túto kópiu môžeš vytvoriť aj sám pomocou `omarchy games vibes copy <game>`.

Hra, ktorú zdieľa niekto iný, sa inštaluje ako téma: vyber _Install > Gaming > Game Vibes_ a vlož jej git adresu, alebo spusti `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ jednu znova odstráni a _Update > Game Vibes Games_ stiahne nové verzie. Hry používajú kópiu three.js, ktorá sa dodáva s Omarchy, takže sa hrajú bez pripojenia.
