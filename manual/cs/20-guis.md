# Desktopové aplikace

Tohle jsou grafické aplikace, které dostanete s Omarchy, na věci, které raději neděláte v terminálu. Většina se spouští z nabídky Omarchy (`Super + Space`, pak napište název) a ty, které budete používat denně, mají vlastní klávesovou zkratku. Prohlížeče mají [vlastní kapitolu](18-browsers.md), stejně jako [webové aplikace](19-web-apps.md) a [terminálové aplikace](29-tuis.md).

## Soubory a disky

### Files

Files (Folio) je grafický správce souborů. Otevřete ho zkratkou `Super + Shift + F` a zkratka `Super + Shift + Alt + F` ho otevře ve složce, ve které se právě nachází váš terminál, což ušetří spoustu klikání. Pomocí `Ctrl + L` můžete napsat cestu a stisknutím `Space` na libovolném souboru si ho zobrazíte v plné velikosti bez otevření.

![Files zobrazující složku Obrázky ve sloupcích s náhledem a podrobnostmi vybraného obrázku](images/guis-folio.webp)

Připojte USB flash disk nebo SD kartu a automaticky se připojí, takže se prostě objeví v postranním panelu. Na cokoli složitějšího — formátování disku, kontrolu stavu SMART, vytváření oddílů — spusťte _Disks_ z nabídky Omarchy (`Super + Space`). SMART je vlastní zpráva disku o jeho stavu.

Šifrovaný disk si při připojení vyžádá heslo. Aby se jeden odemykal sám:

1. Přidejte k němu soubor klíče pomocí `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Najděte UUID šifrovaného oddílu pomocí `lsblk -dno UUID /dev/sdX1`.
3. Umístěte soubor klíče do `~/.config/omarchy/drive-keys/<UUID>`, čitelný jen pro vás (`chmod 600`).

Pokud ten soubor klíče chybí nebo je odmítnut, budete jako obvykle vyzváni k zadání hesla.

Dvojité kliknutí se řídí rozumnými výchozími nastaveními: obrázky, videa a hudba se otevírají v Omaview, PDF v Document Viewer, Markdown v Omawrite a prostý text ve vašem editoru, tedy Plain, pokud si pod _Setup > Defaults > Editor_ nevyberete jiný.

#### Ostatní počítače, síťová sdílení a telefony

Počítače ve vaší síti [Tailscale](36-networking.md#tailscale) se samy objeví v postranním panelu Files a otevírají se přes SFTP. To je nejjednodušší způsob, jak se dostat ke svým vlastním počítačům.

Sdílení Windows nebo NAS vyžaduje nejdřív jeden příkaz v terminálu. Omarchy obsahuje vše potřebné k jejich připojení, ale Files na to žádné tlačítko nemá:

```
gio mount smb://nas.local/photos
```

Pokud sdílení vyžaduje uživatelské jméno a heslo, vyžádá si je. Sdílení se pak objeví jako složka pod `/run/user/$UID/gvfs/`, kterou můžete otevřít ve Files stisknutím `Ctrl + L` a zadáním té cesty a připnout zkratkou `Ctrl + P`, takže příště stačí jedno kliknutí. NFS funguje stejně s `nfs://server/path`. Příkaz `gio mount -u smb://nas.local/photos` ho odpojí.

Telefon s Androidem funguje stejně přes USB kabel. Když se telefon zeptá, k čemu kabel slouží, nastavte ho na _File transfer_, pak spusťte `gio mount -li` a podívejte se na jeho adresu (začíná `mtp://`), připojte ji pomocí `gio mount` a jeho úložiště se objeví ve stejné složce.

iPhony přes kabel podporované nejsou. Místo toho použijte [LocalSend](#localsend), který funguje s libovolným telefonem ve stejné Wi-Fi a kabel vůbec nepotřebuje.

#### Otevření souboru v jiné aplikaci

Chcete-li jeden soubor otevřít v něčem jiném než ve výchozí aplikaci, klikněte na něj pravým tlačítkem ve Files (nebo stiskněte `Alt + Enter`) a zvolte otevření v jiné aplikaci.

Prohlížeč, terminál a editor si vyberete pod _Setup > Defaults_ v nabídce Omarchy a každá aplikace se tím výběrem řídí.

U jakéhokoli jiného druhu souboru změníte výchozí nastavení z terminálu. Řekněme, že chcete, aby se PDF otevírala v Chrome místo v Document Viewer:

1. Zjistěte, o jaký druh souboru jde: `xdg-mime query filetype ~/Documents/report.pdf` odpoví `application/pdf`.
2. Najděte název aplikace: `ls /usr/share/applications ~/.local/share/applications` vypíše každou aplikaci jako soubor `.desktop` a ten od Chrome je `google-chrome.desktop`.
3. Dejte to dohromady: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` ukáže, co je nastavené právě teď.

### Disktree

Když se disk zaplní a vy netušíte, co ho požírá, spusťte [Disktree](https://github.com/tobi/disktree) z nabídky Omarchy (`Super + Space`). Ukáže grafickou treemapu vaší domovské složky. Větší bloky zabírají více místa; procházejte složky klávesnicí nebo myší, označte, co má jít pryč, a před odstraněním čehokoli si výběr zkontrolujte. Spuštěním `disktree --disk` proskenujete celý disk.

## Psaní a kancelář

### Plain

[Plain](https://github.com/omacom/plain) je vlastní, naprosto jednoduchý textový editor Omarchy na konfigurační soubory, s běžnými klávesami jako `Ctrl + S`, `Ctrl + Z` a `Ctrl + F`. V nových instalacích je to výchozí editor, takže právě on otevírá konfigurační a textové soubory, pokud si pod _Setup > Defaults > Editor_ nevyberete jiný.

![Plain při úpravě konfiguračního souboru Lua se seznamem souborů v postranním panelu](images/guis-plain.webp)

Plain spustíte zkratkou `Super + Shift + N` nebo jako _Text Editor_ přes nabídku Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) je vlastní, naprosto jednoduchá aplikace Omarchy na psaní v Markdownu. Žádné sejfy, žádné pluginy, jen vy a slova.

Omawrite spustíte zkratkou `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) je bezplatná a vysoce rozšiřitelná aplikace na poznámky, která k ukládání používá jednoduché soubory Markdown.

Obsidian je zdarma pro všechny účely, včetně osobního, komerčního a neziskového použití. Nabízí také [komerční doplněk pro synchronizaci](https://obsidian.md/sync) s mobilními aplikacemi na iOS a Androidu (viz [ceny](https://obsidian.md/pricing)).

Obsidian spustíte zkratkou `Super + Shift + O`. Aby se řídil vaším motivem Omarchy, vyberte uvnitř aplikace motiv Omarchy přes _Appearance > Themes_.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) je kompletní kancelářský balík s textovým procesorem, tabulkovým kalkulátorem, prezentacemi, aplikací na kreslení a dalšími nástroji. Je kompatibilní se soubory z Microsoft Office, takže je to skvělý způsob, jak otevřít ty dokumenty z Wordu.

LibreOffice spustíte přes nabídku Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) je vlastní prezentační aplikace Omarchy. Vaše prezentace je jediný soubor Markdown s obrázky a videi vedle něj: každý snímek píšete pod živým náhledem, přetažením snímky seřadíte, pak prezentujete na celé obrazovce nebo exportujete do PDF a PowerPointu. Dokonce převezme i váš motiv Omarchy.

![Hype při úpravě snímku, s miniaturami snímků vlevo a Markdownem snímku pod náhledem](images/guis-hype.webp)

Hype spustíte přes nabídku Omarchy (`Super + Space`). Uvnitř stiskněte `?` a zobrazí se všechny klávesové zkratky.

### Signed

[Signed](https://github.com/omacom/signed) je vlastní způsob Omarchy, jak podepisovat PDF a vyplňovat je. Umístěte svůj uložený podpis, text a dnešní datum kamkoli na stránku, pak uložte podepsanou kopii vedle originálu. Jak na to, najdete ve [Vyplňování PDF](21-filling-out-pdfs.md).

![Signed s nájemní smlouvou vyplněnou daty a podpisem](images/guis-signed.webp)

Signed spustíte přes nabídku Omarchy (`Super + Space`) nebo v něm otevřete PDF ze správce souborů.

## Obrázky, video a hudba

### Omaview

[Omaview](https://github.com/omacom/omaview) je vlastní prohlížeč obrázků a přehrávač médií Omarchy: jedno okno pro vaše fotografie, videa a hudbu. Otevřete fotografii a klávesy se šipkami procházejí zbytek její složky, `N` a `P` to dělají u čehokoli a `Ctrl + M` zobrazí celou složku jako mřížku. Zobrazuje i fotografie HEIC, AVIF a JPEG XL a u všeho dlouhého pokračuje tam, kde jste skončili.

![Omaview zobrazující složku obrázků jako mřížku miniatur](images/guis-omaview.webp)

Stiskněte `F` pro celou obrazovku, `E` pro úpravu obrázku v Omasnap nebo oříznutí videa v Omacut, `Ctrl + P` pro tisk obrázku a `Delete` pro přesunutí souboru do koše (`Ctrl + Z` ho vrátí zpět). Uvnitř stiskněte `?` a zobrazí se všechny klávesové zkratky.

Omaview spustíte jako _Media Viewer_ přes nabídku Omarchy (`Super + Space`) nebo prostě dvakrát klikněte na obrázek, video či skladbu ve správci souborů.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) je vlastní nástroj Omarchy na stříhání videa. Když potřebujete jen useknout začátek a konec klipu, porazí spuštění plnohodnotného editoru videa.

Omacut spustíte přes nabídku Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) je vlastní záznamník webkamery Omarchy. Jednou si vyberte kameru a mikrofon, pak stiskněte `Space` pro nahrávání a znovu pro pozastavení a pokračování téhož záběru. Vždy nahrává v nejvyšším rozlišení vaší kamery, s živým ukazatelem mikrofonu, abyste si před spuštěním mohli zkontrolovat úrovně.

Zastavte záběr a hned se otevře ve vestavěném editoru. Dvojitým kliknutím klip rozdělíte, přetažením úchytů oříznete každý kus a odstraníte části, které nechcete. Pak ho uložte jako MP4. Původní záznam zůstane zachován, dokud ho nezahodíte, takže se k němu můžete vždy vrátit a sestříhat ho jinak.

Monologue spustíte přes nabídku Omarchy (`Super + Space`).

### Pinta

[Pinta](https://www.pinta-project.com/) je základní nástroj na úpravu obrázků, který je skvělý na ořezávání, změnu velikosti a další základní úpravy. Jen nečekejte alternativu k Photoshopu. Ale kouzelnou hůlku a vrstvy má pořád!

Pintu spustíte přes nabídku Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) vytváří obrázky, videoklipy a skladby na vašem vlastním počítači pomocí [lokálních modelů](32-ai.md#local-models) Omarchy. Popište obrázek a sledujte, jak se objeví, pak ho změňte tím, že řeknete, co se má změnit.

![Fantasi zobrazující vygenerovaný obrázek s dřívějšími výsledky podél strany](images/guis-fantasi.webp)

Fantasi spustíte přes nabídku Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) přehrává nekonečnou hudbu v žánru, který si vyberete, vytvořenou na vašem vlastním počítači lokálním hudebním modelem.

![Flowtunes přehrávající lo-fi skladbu s průběhem vlny a ovládáním přehrávání](images/guis-flowtunes.webp)

Flowtunes spustíte přes nabídku Omarchy (`Super + Space`).

## Sdílení a zprávy

### LocalSend

[LocalSend](https://localsend.org/) vám umožní posílat soubory na další zařízení ve stejné síti, na kterých běží tato aplikace, podobně jako AirDrop od Applu. Je ale multiplatformní, takže můžete posílat soubory do a z Windows, macOS, Androidu, iOS a samozřejmě Linuxu.

Nabídku Share otevřete zkratkou `Super + Ctrl + S` nebo pod _Trigger > Share_ v nabídce Omarchy. Nabízí čtyři možnosti:

- **Clipboard** odešle cokoli, co jste zkopírovali, jako textový soubor. Skvělé, když potřebujete dostat odkaz nebo úryvek do telefonu, aniž byste si posílali e-mail sami sobě.
- **File** otevře výběr souborů, kde jich můžete vybrat několik najednou.
- **Folder** odešle celou složku.
- **Receive** otevře samotný LocalSend, aby vám jiné zařízení mohlo něco poslat.

Totéž funguje z terminálu pomocí `omarchy share clipboard`, `omarchy share file [path]` a `omarchy share folder [path]`. Vynechte cestu a zobrazí se výběr.

Můžete také posílat přímo ze správce souborů: klikněte pravým tlačítkem na libovolný výběr ve Files a sdílejte ho pomocí LocalSend.

Firewall Omarchy je ve výchozím nastavení zavřený kromě portu LocalSend, takže to v čerstvé instalaci funguje hned po vybalení. Viz [zabezpečení](49-security.md).

### Signal

[Signal](https://signal.org/) je průkopníkem zpráv s koncovým šifrováním a skvělou volbou komunikace pro každého, kdo by raději nešel přes některý z velkých technologických konglomerátů.

Signal spustíte zkratkou `Super + Shift + G`. Není součástí základní instalace, takže když ji stisknete poprvé, Omarchy vám nabídne, že ho za vás nainstaluje (je také pod _Install > Service_ v nabídce Omarchy).

## Nástroje a hry

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) je vlastní kalkulačka Omarchy, která se otevírá v plovoucím okně.

Omacalc spustíte zkratkou `Super + Shift + Q` (nebo klávesou kalkulačky, pokud ji vaše klávesnice má).

### Aether

[Aether](https://github.com/bjarneo/aether) je aplikace na motivy, která umí extrahovat barvy z obrázku pozadí a proměnit je v kompletní, soudržný motiv. Je to nejjednodušší způsob, jak si [vytvořit vlastní motiv](43-making-your-own-theme.md).

Aether spustíte přes nabídku Omarchy (`Super + Space`).

### Game Vibes

Game Vibes v nabídce Omarchy (`Super + Space`) je místo, kde žijí malé hry Omarchy. Každá je jediná webová stránka, která se řídí vaším motivem:

![Spouštěč Game Vibes s vybranou hrou Cards a dalšími hrami vpravo](images/guis-game-vibes.webp)

- **Checkmate** je 3D šachová hra proti kamarádovi nebo vestavěnému soupeři.
- **Cards** je solitaire Klondike.
- **Death Wish** je pixelově přesná plošinovka o deseti místnostech plných bodců a pil.
- **Neon Swarm** je arkádová střílečka.

Game Vibes se otevírá na celou obrazovku: `Super + F` z něj udělá okno a `Super + W` ho zavře.

| Klávesa | Funkce |
| --- | --- |
| Šipky a `Return` | Vybrat hru |
| `Esc` z úvodní obrazovky hry nebo `Q`, když je pozastavená | Vrátit se na seznam |
| `N` v seznamu | Zahájit novou hru se svým [agentem](32-ai.md) |
| `V` na hře | Otevřít ji s chatem agenta vedle ní a dál na ní pracovat živě |

Hry, které vytvoříte s agentem, se tu objeví také: zvolte _Make something cool > Game_ v panelu agentů a jednu popište, nebo pojmenujte hru, která už v Game Vibes je, a dál na ní pracujte. Agent ji zkopíruje do `~/Games/vibes`, kde je vaše a můžete ji měnit, a po dokončení ji otevře. Tu kopii si můžete udělat sami pomocí `omarchy games vibes copy <game>`.

Hra, kterou sdílí někdo jiný, se instaluje jako motiv: zvolte _Install > Gaming > Game Vibes_ a vložte její git adresu, nebo spusťte `omarchy games vibes install <git-repo-url>`. Přes _Remove > Gaming_ ji zase odeberete a _Update > Game Vibes Games_ stáhne nové verze. Hry používají kopii three.js, která je součástí Omarchy, takže se hrají i bez připojení.
