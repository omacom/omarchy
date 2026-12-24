# Aplikace pro plochu

Tohle jsou grafické aplikace, které dostanete s Omarchy, na věci, které raději neděláte v terminálu. Většina se spouští z nabídky Omarchy (`Super + Space`, pak napíšete název) a ty, které budete používat denně, mají vlastní klávesovou zkratku. Prohlížeče mají [vlastní kapitolu](18-browsers.md), stejně jako [webové aplikace](19-web-apps.md) a [terminálové aplikace](29-tuis.md).

## Soubory a disky

### Files

Files (Folio) je grafický správce souborů. `Super + Shift + F` ho otevře a `Super + Shift + Alt + F` ho otevře ve složce, ve které právě sedí váš terminál, což ušetří spoustu klikání. `Ctrl + L` vám umožní napsat cestu a stisknutí `Space` na libovolném souboru ho zobrazí v náhledu v plné velikosti, aniž byste ho otvírali.

![Files zobrazující složku Pictures ve sloupcích s náhledem a podrobnostmi vybraného obrázku](images/guis-folio.webp)

Zapojte USB flash disk nebo SD kartu a připojí se automaticky, takže se prostě objeví v postranním panelu. Pro cokoli náročnějšího — formátování disku, kontrolu stavu SMART, vytváření oddílů — spusťte _Disks_ z nabídky Omarchy (`Super + Space`). SMART je vlastní zpráva disku o jeho stavu.

Šifrovaný disk si při zapojení vyžádá heslo. Aby se jeden odemykal sám:

1. Přidejte k němu keyfile pomocí `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Zjistěte UUID šifrovaného oddílu pomocí `lsblk -dno UUID /dev/sdX1`.
3. Umístěte keyfile do `~/.config/omarchy/drive-keys/<UUID>`, aby byl čitelný jen pro vás (`chmod 600`).

Pokud ten keyfile chybí nebo je odmítnut, budete jako obvykle vyzváni k zadání hesla.

Dvojklik se řídí rozumnými výchozími volbami: obrázky, videa a hudba se otvírají v Omaview, PDF v Document Viewer, Markdown v Omawrite a prostý text ve vašem editoru, v Plain, pokud si pod _Setup > Defaults > Editor_ nevyberete jiný.

#### Ostatní počítače, síťová sdílení a telefony

Počítače ve vaší síti [Tailscale](36-networking.md#tailscale) se v postranním panelu Files objeví samy od sebe a otvírají se přes SFTP. To je nejjednodušší způsob, jak se dostat ke svým vlastním počítačům.

Sdílení z Windows nebo NAS vyžaduje nejdřív jeden příkaz v terminálu. Omarchy dodává vše potřebné k jejich připojení, ale Files na to nemá žádné tlačítko:

```
gio mount smb://nas.local/photos
```

Pokud sdílení vyžaduje uživatelské jméno a heslo, vyžádá si je. Sdílení se pak objeví jako složka pod `/run/user/$UID/gvfs/`, kterou můžete ve Files otevřít stisknutím `Ctrl + L` a zadáním této cesty a připnout pomocí `Ctrl + P`, takže příště stačí jedno kliknutí. NFS funguje stejně s `nfs://server/path`. `gio mount -u smb://nas.local/photos` ho odpojí.

Telefon s Androidem funguje stejně přes USB kabel. Když se telefon zeptá, k čemu kabel slouží, nastavte ho na _File transfer_, pak spusťte `gio mount -li`, abyste viděli jeho adresu (začíná na `mtp://`), připojte ji pomocí `gio mount` a jeho úložiště se objeví ve stejné složce.

iPhony přes kabel podporované nejsou. Použijte místo toho [LocalSend](#localsend), který funguje s jakýmkoli telefonem na stejné Wi-Fi a žádný kabel vůbec nepotřebuje.

#### Otevření souboru v jiné aplikaci

Chcete-li jeden soubor otevřít v něčem jiném než ve výchozí aplikaci, klikněte na něj ve Files pravým tlačítkem (nebo stiskněte `Alt + Enter`) a zvolte otevření v jiné aplikaci.

Svůj prohlížeč, terminál a editor si vybíráte pod _Setup > Defaults_ v nabídce Omarchy a každá aplikace se touto volbou řídí.

U jakéhokoli jiného druhu souboru změníte výchozí aplikaci z terminálu. Řekněme, že chcete, aby se PDF otvírala v Chrome místo v Document Viewer:

1. Zeptejte se, o jaký druh souboru jde: `xdg-mime query filetype ~/Documents/report.pdf` odpoví `application/pdf`.
2. Najděte název aplikace: `ls /usr/share/applications ~/.local/share/applications` vypíše každou aplikaci jako soubor `.desktop` a Chrome má `google-chrome.desktop`.
3. Dejte obojí dohromady: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` ukáže, co je právě nastavené.

### Disktree

Když se disk zaplní a vy vůbec netušíte, co ho požírá, spusťte [Disktree](https://github.com/tobi/disktree) z nabídky Omarchy (`Super + Space`). Zobrazí grafickou stromovou mapu vašeho domovského adresáře. Větší bloky zabírají víc místa; procházejte složky klávesnicí nebo myší, označte, co má jít pryč, a než cokoli odstraníte, svůj výběr si zkontrolujte. Spusťte `disktree --disk`, pokud chcete proskenovat celý disk.

## Psaní a kancelář

### Plain

[Plain](https://github.com/omacom/plain) je vlastní, naprosto jednoduchý textový editor Omarchy pro konfigurační soubory, s běžnými klávesami jako `Ctrl + S`, `Ctrl + Z` a `Ctrl + F`. Na nových instalacích je výchozím editorem, takže právě on otvírá konfigurační a textové soubory, pokud si pod _Setup > Defaults > Editor_ nevyberete jiný.

![Plain upravující konfigurační soubor Lua se seznamem souborů v postranním panelu](images/guis-plain.webp)

Plain spustíte pomocí `Super + Shift + N` nebo jako _Text Editor_ přes nabídku Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) je vlastní, naprosto jednoduchá aplikace Omarchy na psaní v Markdownu. Žádné trezory, žádné pluginy, jen vy a slova.

Omawrite spustíte pomocí `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) je bezplatná a vysoce rozšiřitelná aplikace na poznámky, která k ukládání používá jednoduché soubory Markdown.

Obsidian je zdarma pro všechny účely, včetně osobního, komerčního a neziskového použití. Nabízí také [komerční doplněk pro synchronizaci](https://obsidian.md/sync) s mobilními aplikacemi na iOS a Androidu (viz [ceník](https://obsidian.md/pricing)).

Obsidian spustíte pomocí `Super + Shift + O`. Aby se řídil vaším motivem Omarchy, vyberte uvnitř aplikace motiv Omarchy přes _Appearance > Themes_.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) je kompletní kancelářský balík s textovým procesorem, tabulkami, prezentacemi, kreslicí aplikací a dalšími nástroji. Je kompatibilní se soubory z Microsoft Office, takže je to skvělý způsob, jak moct otvírat ty dokumenty z Wordu.

LibreOffice spustíte přes nabídku Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) je vlastní prezentační aplikace Omarchy. Vaše prezentace je jediný soubor Markdown s obrázky a videi vedle něj: každý snímek píšete pod živým náhledem, snímky přetažením seřadíte, pak prezentujete na celé obrazovce nebo exportujete do PDF a PowerPointu. Dokonce převezme i váš motiv Omarchy.

![Hype upravující snímek s miniaturami snímků vlevo a Markdownem snímku pod náhledem](images/guis-hype.webp)

Hype spustíte přes nabídku Omarchy (`Super + Space`). Stiskněte uvnitř `?`, abyste viděli všechny klávesové zkratky.

### Signed

[Signed](https://github.com/omacom/signed) je vlastní způsob Omarchy, jak podepisovat PDF a vyplňovat je. Umístěte svůj uložený podpis, text a dnešní datum kamkoli na stránku a potom uložte podepsanou kopii vedle originálu. Jak na to, najdete v [Vyplňování PDF](21-filling-out-pdfs.md).

![Signed s nájemní smlouvou vyplněnou daty a podpisem](images/guis-signed.webp)

Signed spustíte přes nabídku Omarchy (`Super + Space`) nebo s ním otevřete PDF ze správce souborů.

## Obrázky, video a hudba

### Omaview

[Omaview](https://github.com/omacom/omaview) je vlastní prohlížeč obrázků a přehrávač médií Omarchy: jedno okno pro vaše fotografie, videa a hudbu. Otevřete fotografii a klávesy se šipkami procházejí zbytek její složky, `N` a `P` to dělají pro cokoli a `Ctrl + M` zobrazí celou složku jako mřížku. Zobrazuje také fotografie HEIC, AVIF a JPEG XL a u čehokoli dlouhého pokračuje tam, kde jste skončili.

![Omaview zobrazující složku obrázků jako mřížku miniatur](images/guis-omaview.webp)

Stiskněte `F` pro celou obrazovku, `E` pro úpravu obrázku v Omasnap nebo oříznutí videa v Omacut, `Ctrl + P` pro vytištění obrázku a `Delete` pro přesunutí souboru do koše (`Ctrl + Z` ho vrátí zpět). Stiskněte uvnitř `?`, abyste viděli všechny klávesové zkratky.

Omaview spustíte jako _Media Viewer_ přes nabídku Omarchy (`Super + Space`) nebo prostě dvakrát kliknete na obrázek, video nebo skladbu ve správci souborů.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) je vlastní střihač videa Omarchy. Když potřebujete jen oříznout začátek a konec klipu, je to lepší než spouštět plnohodnotný editor videa.

Omacut spustíte přes nabídku Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) je vlastní záznamník z webkamery od Omarchy. Jednou vyberete kameru a mikrofon, pak stisknete `Space` pro nahrávání a znovu pro pozastavení a pokračování stejného záběru. Vždy nahrává v nejvyšším rozlišení vaší kamery, s živým měřičem mikrofonu, takže si před začátkem můžete zkontrolovat úrovně.

Zastavte záběr a hned se otevře ve vestavěném editoru. Dvojklikem klip rozdělíte, přetažením úchytů oříznete každý kus a odstraníte části, které nechcete. Pak ho uložíte jako MP4. Vaše původní nahrávka zůstane zachovaná, dokud ji nezahodíte, takže se k ní můžete vždy vrátit a sestříhat ji jinak.

Monologue spustíte přes nabídku Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) vytváří obrázky, videoklipy a skladby na vašem vlastním počítači pomocí [místních modelů](32-ai.md#local-models) Omarchy. Popište obrázek a sledujte, jak se objeví, pak ho změňte tím, že řeknete, co se má změnit.

![Fantasi zobrazující vygenerovaný obrázek s dřívějšími výsledky po straně](images/guis-fantasi.webp)

Fantasi spustíte přes nabídku Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) hraje nekonečnou hudbu v žánru, který si vyberete, vytvořenou na vašem vlastním počítači místním hudebním modelem.

![Flowtunes přehrávající lo-fi skladbu s průběhem vlny a ovládáním přehrávání](images/guis-flowtunes.webp)

Flowtunes spustíte přes nabídku Omarchy (`Super + Space`).

## Sdílení a zprávy

### LocalSend

[LocalSend](https://localsend.org/) vám umožňuje posílat soubory na jiná zařízení ve stejné síti, na kterých běží tato aplikace, podobně jako AirDrop od Applu. Je ale multiplatformní, takže můžete posílat soubory do Windows, macOS, Androidu, iOS a samozřejmě Linuxu i z nich.

Nabídku sdílení otevřete pomocí `Super + Ctrl + S` nebo pod _Trigger > Share_ v nabídce Omarchy. Nabízí čtyři možnosti:

- **Clipboard** odešle cokoli, co jste zkopírovali, jako textový soubor. Skvělé, když chcete dostat odkaz nebo úryvek do telefonu, aniž byste si psali e-mail sami sobě.
- **File** otevře výběr souborů, kde jich můžete vybrat několik najednou.
- **Folder** odešle celou složku.
- **Receive** otevře samotný LocalSend, aby vám jiné zařízení mohlo něco poslat.

Totéž funguje z terminálu pomocí `omarchy share clipboard`, `omarchy share file [path]` a `omarchy share folder [path]`. Cestu vynechte a dostanete výběr souborů.

Posílat můžete také rovnou ze správce souborů: klikněte pravým tlačítkem na libovolný výběr ve Files a sdílejte ho pomocí LocalSend.

Firewall Omarchy je ve výchozím nastavení zavřený kromě portu LocalSend, takže to na čerstvé instalaci funguje hned po instalaci. Viz [zabezpečení](49-security.md).

### Signal

[Signal](https://signal.org/) je průkopníkem zpráv se šifrováním koncovým šifrováním a skvělou možností komunikace pro každého, kdo by raději nešel přes některý z velkých technologických konglomerátů.

Signal spustíte pomocí `Super + Shift + G`. Není součástí základní instalace, takže když to stisknete poprvé, Omarchy vám nabídne, že ho pro vás nainstaluje (je také pod _Install > Service_ v nabídce Omarchy).

## Nástroje a hry

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) je vlastní kalkulačka Omarchy, která se otvírá v plovoucím okně.

Omacalc spustíte pomocí `Super + Shift + Q` (nebo klávesou kalkulačky, pokud ji vaše klávesnice má).

### Aether

[Aether](https://github.com/bjarneo/aether) je aplikace na motivy, která umí vytáhnout barvy z obrázku na pozadí a proměnit je v kompletní, soudržný motiv. Je to nejjednodušší způsob, jak si [vytvořit vlastní motiv](43-making-your-own-theme.md).

Aether spustíte přes nabídku Omarchy (`Super + Space`).

### Game Vibes

Game Vibes v nabídce Omarchy (`Super + Space`) je místo, kde žijí malé hry Omarchy. Každá je jediná webová stránka, která se řídí vaším motivem:

![Spouštěč Game Vibes s vybranou hrou Cards a dalšími hrami vpravo](images/guis-game-vibes.webp)

- **Checkmate** je 3D šachová hra proti příteli nebo vestavěnému soupeři.
- **Cards** je solitaire Klondike.
- **Death Wish** je plošinovka přesná na pixel s deseti místnostmi plnými bodců a pil.
- **Neon Swarm** je arkádová střílečka.

Game Vibes se otvírá na celé obrazovce: `Super + F` z něj udělá okno a `Super + W` ho zavře.

| Klávesa | Funkce |
| --- | --- |
| Šipky a `Return` | Vybrat hru |
| `Esc` z titulní obrazovky hry nebo `Q`, když je pozastavená | Vrátit se zpět na seznam |
| `N` v seznamu | Začít novou hru se svým [agentem](32-ai.md) |
| `T` v seznamu | Přepnout motiv spouštěče: Cracktro, Synthwave, Arcade nebo Terminal |
| `V` na hře | Otevřít ji s chatem agenta vedle ní a dál na ní pracovat živě |

Hry, které vytvoříte s agentem, se tu objeví také: v panelu agentů zvolte _Make something cool > Game_ a jednu popište, nebo pojmenujte hru, která už v Game Vibes je, a pokračujte na ní v práci. Agent ji zkopíruje do `~/Games/vibes`, kde je vaše a můžete ji měnit, a až bude hotová, otevře ji. Tuto kopii si můžete udělat sami pomocí `omarchy games vibes copy <game>`.

Hra, kterou sdílí někdo jiný, se instaluje jako motiv: zvolte _Install > Gaming > Game Vibes_ a vložte její git adresu, nebo spusťte `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ ji zase odstraní a _Update > Game Vibes Games_ stáhne nové verze. Hry používají kopii three.js, která se dodává s Omarchy, takže se hrají bez připojení.
