# Grafické aplikace

## Files

Files (Folio) je grafický správce souborů. `Super + Shift + F` ho otevře a `Super + Shift + Alt + F` ho otevře v adresáři, ve kterém se právě nachází váš terminál, což ušetří spoustu klikání. `Ctrl + L` vám umožní napsat cestu a stisknutí `Space` na libovolném souboru ho zobrazí v náhledu v plné velikosti, aniž byste ho otevírali.

Připojte USB flash disk nebo SD kartu a připojí se automaticky, takže se prostě objeví v postranním panelu. Pro cokoli složitějšího — formátování disku, kontrolu stavu SMART, vytváření oddílů — spusťte _Disks_ ze spouštěče aplikací (`Super + Space`).

Šifrovaný disk si při připojení vyžádá heslo. Aby se odemykal sám, přidejte k němu soubor s klíčem pomocí `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` a umístěte tento soubor s klíčem do `~/.config/omarchy/drive-keys/<UUID>`, pojmenovaný podle UUID, které pro šifrovaný oddíl vytiskne `lsblk -dno UUID /dev/sdX1`, a čitelný pouze pro vás (`chmod 600`). Pokud tento soubor s klíčem chybí nebo je odmítnut, budete jako obvykle vyzváni k zadání hesla.

Dvojklik se řídí rozumnými výchozími nastaveními: obrázky, videa a hudba se otevírají v Omaview, PDF v Document Viewer, Markdown v Omawrite a prostý text ve vašem editoru, Plain, pokud si v _Setup > Defaults > Editor_ nevyberete jiný.

## Disktree

Když se disk zaplní a vy vůbec netušíte, co ho požírá, spusťte [Disktree](https://github.com/tobi/disktree) ze spouštěče aplikací (`Super + Space`). Zobrazuje grafickou treemapu vašeho domovského adresáře. Větší bloky zabírají více místa; procházejte adresáře klávesnicí nebo myší, označte, co má jít pryč, a před odstraněním čehokoli si svůj výběr zkontrolujte. Spuštěním `disktree --disk` prohledáte celý disk.

## Obsidian

[Obsidian](https://obsidian.md/) je bezplatná a vysoce rozšiřitelná aplikace na poznámky, která k ukládání používá jednoduché soubory Markdown.

Obsidian je zdarma pro všechny účely, včetně osobního, komerčního a neziskového použití.

Obsidian také nabízí [komerční doplněk pro synchronizaci](https://obsidian.md/sync) s mobilními aplikacemi na iOS a Android. (https://obsidian.md/pricing).

Obsidian spustíte pomocí `Super + Shift + O`. Chcete-li používat synchronizaci témat, musíte v nastavení vybrat téma `Omarchy`.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) je vlastní naprosto jednoduchá aplikace Omarchy na psaní v Markdownu. Žádné trezory, žádné pluginy, jen vy a slova.

Omawrite spustíte pomocí `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) je vlastní naprosto jednoduchý textový editor Omarchy pro konfigurační soubory, s běžnými klávesami jako `Ctrl + S`, `Ctrl + Z` a `Ctrl + F`. Je výchozím editorem v nových instalacích, takže právě on otevírá konfigurační a textové soubory, pokud si v _Setup > Defaults > Editor_ nevyberete jiný.

Plain spustíte pomocí `Super + Shift + N` nebo jako _Text Editor_ přes spouštěč aplikací (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) vytváří obrázky, videoklipy a písně přímo na vašem počítači pomocí [lokálních modelů](17-ai.md#local-models) Omarchy. Popište obrázek a sledujte, jak se objeví, a pak ho změňte tím, že řeknete, co se má změnit.

Fantasi spustíte přes spouštěč aplikací (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) přehrává nekonečnou hudbu v žánru, který si vyberete, vytvořenou přímo na vašem počítači lokálním hudebním modelem.

Flowtunes spustíte přes spouštěč aplikací (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) je základní nástroj na úpravu obrázků, který je skvělý na ořezávání, změnu velikosti a další základní manipulace. Jen nečekejte alternativu k Photoshopu. Ale pořád má Magic Wand a vrstvy!

Pintu spustíte přes spouštěč aplikací (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) je aplikace na tvorbu témat, která dokáže extrahovat barvy z obrázku na pozadí a proměnit je v kompletní, soudržné téma. Je to nejjednodušší způsob, jak [vytvořit vlastní téma](43-making-your-own-theme.md).

Aether spustíte přes spouštěč aplikací (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) vám umožňuje posílat soubory na jiná zařízení ve stejné síti, na kterých běží tato aplikace, podobně jako AirDrop od Applu. Je ale multiplatformní, takže můžete posílat soubory do a z Windows, macOS, Androidu, iOS a samozřejmě Linuxu.

Nabídku Share otevřete pomocí `Super + Ctrl + S` nebo v nabídce Omarchy pod _Trigger > Share_. Nabízí čtyři možnosti:

- **Clipboard** odešle vše, co jste zkopírovali, jako textový soubor. Skvělé, když chcete dostat odkaz nebo úryvek do telefonu, aniž byste si posílali e-mail.
- **File** otevře výběr souborů, kde jich můžete vybrat několik najednou.
- **Folder** odešle celý adresář.
- **Receive** otevře samotný LocalSend, aby vám jiné zařízení mohlo něco poslat.

Totéž funguje z terminálu pomocí `omarchy share clipboard`, `omarchy share file [path]` a `omarchy share folder [path]`. Cestu vynechte a dostanete výběr souborů.

Posílat můžete také přímo ze správce souborů: klikněte pravým tlačítkem na libovolný výběr v Files a sdílejte ho pomocí LocalSend.

Firewall Omarchy je ve výchozím nastavení zavřený s výjimkou portu LocalSend, takže to funguje hned po instalaci na čerstvé instalaci. Viz [zabezpečení](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) je kompletní kancelářský balík s textovým procesorem, tabulkami, prezentacemi, aplikací na kreslení a dalšími nástroji. Je kompatibilní se soubory z Microsoft Office, takže je to skvělý způsob, jak otevřít ty dokumenty ve Wordu.

LibreOffice spustíte přes spouštěč aplikací (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) je vlastní naprosto jednoduchá prezentační aplikace Omarchy. Vaše prezentace je jediný soubor Markdown, vedle kterého leží její obrázky a videa: každý snímek píšete pod živým náhledem, snímky přetažením seřadíte, a pak prezentujete na celou obrazovku nebo exportujete do PDF a PowerPointu. Dokonce převezme i vaše téma Omarchy.

Hype spustíte přes spouštěč aplikací (`Super + Space`). Stisknutím `?` uvnitř zobrazíte všechny zkratky.

## Signed

[Signed](https://github.com/omacom/signed) je vlastní naprosto jednoduchý způsob Omarchy, jak podepisovat PDF a vyplňovat je. Umístěte svůj uložený podpis, text a dnešní datum kamkoli na stránku a pak uložte podepsanou kopii vedle originálu. Jak na to, najdete v [Vyplňování PDF](27-filling-out-pdfs.md).

Signed spustíte přes spouštěč aplikací (`Super + Space`) nebo s ním otevřete PDF ze správce souborů.

## Game Vibes

Game Vibes ve spouštěči aplikací (`Super + Space`) je místo, kde žijí malé hry Omarchy: Checkmate, 3D šachová hra proti příteli nebo vestavěnému soupeři; Cards, solitaire Klondike; Death Wish, pixelově přesná plošinovka o deseti místnostech plných bodců a pil; a Neon Swarm, arkádová střílečka. Každá je jediná webová stránka, která se řídí vaším tématem. Vyberte jednu šipkami a `Enter` a zpět na seznam se vrátíte pomocí `Esc` z titulní obrazovky hry nebo `Q`, když je pozastavená. Otevírá se na celou obrazovku: `Super + F` z ní udělá okno a `Super + W` ji zavře. Stisknutím `N` v seznamu zahájíte novou hru se svým agentem, nebo stisknutím `V` na hře ji otevřete s chatem agenta vedle ní a budete na ní dál pracovat živě.

Hry, které vytvoříte s agentem, se tu také zobrazí: v panelu agentů zvolte _Make something cool → Game_ a jednu popište, nebo pojmenujte hru, která už v Game Vibes je, a pokračujte v práci na ní. Agent ji zkopíruje do `~/Games/vibes`, kde je vaše a můžete ji měnit, a po dokončení ji otevře. Tuto kopii si můžete vytvořit sami pomocí `omarchy games vibes copy <game>`. Hra, kterou sdílí někdo jiný, se instaluje jako téma: zvolte _Install > Gaming > Game Vibes_ a vložte její git adresu, nebo spusťte `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ ji zase odstraní a _Update > Game Vibes Games_ stáhne nové verze. Hry používají kopii three.js, která je součástí Omarchy, takže se hrají bez připojení.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) je vlastní naprosto jednoduchá kalkulačka Omarchy, která se otevírá v plovoucím okně.

Omacalc spustíte pomocí `Super + Shift + Q` (nebo klávesou kalkulačky, pokud ji vaše klávesnice má).

## Signal

[Signal](https://signal.org/) je průkopníkem E2E šifrované komunikace a skvělou komunikační volbou pro každého, kdo by raději nešel přes některý z velkých technologických konglomerátů.

Signal spustíte pomocí `Super + Shift + G`. Není součástí základní instalace, takže když to poprvé stisknete, Omarchy vám nabídne, že ho pro vás nainstaluje (je také v nabídce Omarchy pod _Install > Service_). 

## Omaview

[Omaview](https://github.com/omacom/omaview) je vlastní naprosto jednoduchý prohlížeč obrázků a přehrávač médií Omarchy: jedno okno pro vaše fotografie, videa a hudbu. Otevřete fotografii a klávesy šipek procházejí zbytek její složky, `N` a `P` to dělají pro cokoli a `Ctrl + M` zobrazí celou složku jako mřížku. Zobrazuje také fotografie HEIC, AVIF a JPEG XL a u všeho dlouhého pokračuje tam, kde jste skončili.

Stisknutím `F` přejdete na celou obrazovku, `E` upravíte obrázek v Omasnap nebo oříznete video v Omacut, `Ctrl + P` vytisknete obrázek a `Delete` přesunete soubor do Trash (`Ctrl + Z` ho přinese zpět). Stisknutím `?` uvnitř zobrazíte všechny zkratky.

Omaview spustíte jako _Media Viewer_ přes spouštěč aplikací (`Super + Space`) nebo prostě dvojklikem na obrázek, video nebo píseň ve správci souborů.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) je vlastní naprosto jednoduchý střihač videa Omarchy. Když potřebujete jen oříznout začátek a konec klipu, je to lepší než spouštět plnohodnotný editor videa.

Omacut spustíte přes spouštěč aplikací (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) je vlastní naprosto jednoduchý záznamník z webkamery Omarchy. Jednou si vyberte kameru a mikrofon, pak stiskněte `Space` pro nahrávání a znovu pro pozastavení a pokračování stejného záznamu. Vždy nahrává v nejvyšším rozlišení vaší kamery, s živým indikátorem mikrofonu, abyste si před spuštěním mohli zkontrolovat úrovně.

Zastavte záznam a okamžitě se otevře ve vestavěném editoru. Dvojklikem klip rozdělíte, přetažením úchytů oříznete každý kus a odstraníte části, které nechcete. Pak ho uložte jako MP4. Vaše původní nahrávka zůstane zachována, dokud ji nezahodíte, takže se k ní můžete vždy vrátit a sestříhat ji jinak.

Monologue spustíte přes spouštěč aplikací (`Super + Space`).
