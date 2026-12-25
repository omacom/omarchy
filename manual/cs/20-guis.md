# Desktopové aplikace

Tohle jsou grafické aplikace, které dostanete s Omarchy, pro věci, které raději neděláte v terminálu. Většina se spouští z menu Omarchy (`Super + Space`, pak napište název), a ty, které budete používat denně, mají vlastní klávesovou zkratku. Prohlížeče mají [svou vlastní kapitolu](18-browsers.md), stejně jako [webové aplikace](19-web-apps.md) a [terminálové aplikace](29-tuis.md).

## Soubory a disky

### Files

Files (Folio) je grafický správce souborů. `Super + Shift + F` ho otevře a `Super + Shift + Alt + F` ho otevře v adresáři, ve kterém právě sedí váš terminál, což ušetří spoustu klikání. `Ctrl + L` vám umožní napsat cestu a stisknutí `Space` na libovolném souboru ho zobrazí náhledem v plné velikosti, aniž byste ho otevřeli.

![Files zobrazující složku Pictures ve sloupcích s náhledem a podrobnostmi vybraného obrázku](images/guis-folio.webp)

Zapojte USB flash disk nebo SD kartu a připojí se automaticky, takže se prostě objeví v postranním panelu. Pro cokoli složitějšího — formátování disku, kontrolu stavu SMART, vytváření oddílů — spusťte _Disks_ z menu Omarchy (`Super + Space`). SMART je vlastní zdravotní zpráva disku.

Zašifrovaný disk při připojení požádá o heslo. Aby se jeden odemykal sám:

1. Přidejte k němu soubor s klíčem pomocí `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Najděte UUID zašifrovaného oddílu pomocí `lsblk -dno UUID /dev/sdX1`.
3. Umístěte soubor s klíčem do `~/.config/omarchy/drive-keys/<UUID>`, čitelný pouze pro vás (`chmod 600`).

Pokud tento soubor s klíčem chybí nebo je odmítnut, budete jako obvykle požádáni o heslo.

Dvojklik se řídí rozumnými výchozími nastaveními: obrázky, videa a hudba se otevírají v Omaview, PDF v Document Viewer, Markdown v Omawrite a prostý text ve vašem editoru, Plain, pokud si pod _Setup > Defaults > Editor_ nevyberete jiný.

#### Ostatní počítače, síťová sdílení a telefony

Počítače ve vaší síti [Tailscale](36-networking.md#tailscale) se v postranním panelu Files objeví samy a otevírají se přes SFTP. To je nejjednodušší způsob, jak se dostat ke svým vlastním počítačům.

Sdílení z Windows nebo NAS vyžaduje nejprve jeden příkaz v terminálu. Omarchy dodává vše potřebné k jejich připojení, ale Files na to nemá žádné tlačítko:

```
gio mount smb://nas.local/photos
```

Pokud sdílení vyžaduje, zeptá se na uživatelské jméno a heslo. Sdílení se pak objeví jako složka pod `/run/user/$UID/gvfs/`, kterou můžete otevřít ve Files stisknutím `Ctrl + L` a zadáním této cesty, a připnout pomocí `Ctrl + P`, aby to příště bylo na jedno kliknutí. NFS funguje stejně s `nfs://server/path`. `gio mount -u smb://nas.local/photos` ho odpojí.

Telefon s Androidem funguje stejně přes kabel USB. Když se telefon zeptá, k čemu kabel je, nastavte ho na _File transfer_, pak spusťte `gio mount -li`, abyste viděli jeho adresu (začíná na `mtp://`), připojte ji pomocí `gio mount` a jeho úložiště se objeví ve stejné složce.

iPhony nejsou přes kabel podporovány. Místo toho použijte [LocalSend](#localsend), které funguje s jakýmkoli telefonem na stejné Wi-Fi a nepotřebuje vůbec žádný kabel.

#### Otevření souboru v jiné aplikaci

Chcete-li otevřít jeden soubor v něčem jiném než ve výchozí aplikaci, klikněte na něj ve Files pravým tlačítkem (nebo stiskněte `Alt + Enter`) a zvolte otevření v jiné aplikaci.

Prohlížeč, terminál a editor si vybíráte pod _Setup > Defaults_ v menu Omarchy a každá aplikace tuto volbu respektuje.

U jakéhokoli jiného druhu souboru měníte výchozí nastavení z terminálu. Řekněme, že chcete, aby se PDF otevírala v Chrome místo v Document Viewer:

1. Zeptejte se, o jaký druh souboru jde: `xdg-mime query filetype ~/Documents/report.pdf` odpoví `application/pdf`.
2. Najděte název aplikace: `ls /usr/share/applications ~/.local/share/applications` vypíše každou aplikaci jako soubor `.desktop` a ten od Chrome je `google-chrome.desktop`.
3. Dejte obojí dohromady: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` ukáže, co je právě nastaveno.

### Disktree

Když se disk zaplní a vy netušíte, co ho požírá, spusťte [Disktree](https://github.com/tobi/disktree) z menu Omarchy (`Super + Space`). Ukazuje grafickou stromovou mapu vašeho domovského adresáře. Větší bloky zabírají více místa; procházejte adresáře klávesnicí nebo myší, označte, co má jít pryč, a před odstraněním čehokoli zkontrolujte svůj výběr. Spuštěním `disktree --disk` prohledáte celý disk.

## Psaní a kancelář

### Plain

[Plain](https://github.com/omacom/plain) je vlastní zatraceně jednoduchý textový editor Omarchy pro konfigurační soubory, s běžnými klávesami jako `Ctrl + S`, `Ctrl + Z` a `Ctrl + F`. Je to výchozí editor na nových instalacích, takže právě on otevírá konfigurační a textové soubory, pokud si pod _Setup > Defaults > Editor_ nevyberete jiný.

![Plain upravující konfigurační soubor Lua se seznamem souborů v postranním panelu](images/guis-plain.webp)

Plain spustíte pomocí `Super + Shift + N`, nebo jako _Text Editor_ přes menu Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) je vlastní zatraceně jednoduchá aplikace Omarchy pro psaní v Markdownu. Žádné trezory, žádné pluginy, jen vy a slova.

Omawrite spustíte pomocí `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) je bezplatná a vysoce rozšiřitelná aplikace na poznámky, která k ukládání používá jednoduché soubory Markdown.

Obsidian je zdarma pro všechny účely, včetně osobního, komerčního i neziskového použití. Nabízí také [komerční doplněk pro synchronizaci](https://obsidian.md/sync) s mobilními aplikacemi na iOS a Android (viz [ceny](https://obsidian.md/pricing)).

Obsidian spustíte pomocí `Super + Shift + O`. Aby následoval vaše téma Omarchy, vyberte téma Omarchy uvnitř aplikace přes _Appearance > Themes_.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) je kompletní kancelářský balík s textovým procesorem, tabulkami, prezentacemi, aplikací na kreslení a dalšími. Je kompatibilní se soubory z Microsoft Office, takže je to skvělý způsob, jak otevřít ty dokumenty z Wordu.

LibreOffice spustíte přes menu Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) je vlastní prezentační aplikace Omarchy. Váš balíček slajdů je jediný soubor Markdown s obrázky a videi vedle něj: každý slajd napište pod živý náhled, přetáhněte slajdy do pořadí, pak prezentujte na celé obrazovce nebo exportujte do PDF a PowerPointu. Dokonce přebírá vaše téma Omarchy.

![Hype upravující slajd, s miniaturami slajdů vlevo a Markdownem slajdu pod náhledem](images/guis-hype.webp)

Hype spustíte přes menu Omarchy (`Super + Space`). Stiskněte v něm `?`, abyste viděli všechny klávesové zkratky.

### Signed

[Signed](https://github.com/omacom/signed) je vlastní způsob Omarchy, jak podepisovat PDF a vyplňovat je. Umístěte svůj uložený podpis, text a dnešní datum kamkoli na stránku, pak uložte podepsanou kopii vedle originálu. Jak na to, najdete v části [Vyplňování PDF](21-filling-out-pdfs.md).

![Signed s vyplněnou nájemní smlouvou s daty a podpisem](images/guis-signed.webp)

Signed spustíte přes menu Omarchy (`Super + Space`), nebo s ním otevřete PDF ze správce souborů.

## Obrázky, video a hudba

### Omaview

[Omaview](https://github.com/omacom/omaview) je vlastní prohlížeč obrázků a přehrávač médií Omarchy: jedno okno pro vaše fotografie, videa a hudbu. Otevřete fotografii a šipky procházejí zbytek její složky, `N` a `P` to dělají pro cokoli a `Ctrl + M` zobrazí celou složku jako mřížku. Zobrazuje také fotografie HEIC, AVIF a JPEG XL a pokračuje tam, kde jste u čehokoli dlouhého přestali.

![Omaview zobrazující složku obrázků jako mřížku miniatur](images/guis-omaview.webp)

Stiskněte `F` pro celou obrazovku, `E` pro úpravu obrázku v Omasnap nebo oříznutí videa v Omacut, `Ctrl + P` pro tisk obrázku a `Delete` pro přesunutí souboru do koše (`Ctrl + Z` ho vrátí zpět). Stiskněte v něm `?`, abyste viděli všechny klávesové zkratky.

Omaview spustíte jako _Media Viewer_ přes menu Omarchy (`Super + Space`), nebo prostě dvakrát klikněte na obrázek, video či píseň ve správci souborů.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) je vlastní stříhač videa Omarchy. Když potřebujete jen oříznout začátek a konec klipu, je to lepší než spouštět plnohodnotný editor videa.

Omacut spustíte přes menu Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) je vlastní záznamník webkamery Omarchy. Jednou si vyberte kameru a mikrofon, pak stiskněte `Space` pro nahrávání a znovu pro pozastavení a pokračování téhož záběru. Vždy nahrává v nejvyšším rozlišení vaší kamery, s živým měřičem mikrofonu, abyste si mohli před začátkem zkontrolovat úrovně.

Zastavte záběr a hned se otevře ve vestavěném editoru. Dvojklikem klip rozdělíte, přetažením úchytů oříznete každý kousek a odstraníte části, které nechcete. Pak ho uložíte jako MP4. Vaše původní nahrávka zůstane zachována, dokud ji nezahodíte, takže se k ní můžete vždy vrátit a sestříhat ji jinak.

Monologue spustíte přes menu Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) vytváří obrázky, videoklipy a písně na vašem vlastním počítači pomocí [lokálních modelů](32-ai.md#local-models) Omarchy. Popište obrázek a sledujte, jak se objeví, pak ho změňte tím, že řeknete, co se má změnit.

![Fantasi zobrazující vygenerovaný obrázek s dřívějšími výsledky podél strany](images/guis-fantasi.webp)

Fantasi spustíte přes menu Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) hraje nekonečnou hudbu v žánru, který si vyberete, vytvořenou na vašem vlastním počítači lokálním hudebním modelem.

![Flowtunes přehrávající lo-fi skladbu s průběhem vlny a ovládáním přehrávání](images/guis-flowtunes.webp)

Flowtunes spustíte přes menu Omarchy (`Super + Space`).

## Sdílení a zprávy

### LocalSend

[LocalSend](https://localsend.org/) vám umožňuje posílat soubory jiným zařízením ve stejné síti, na kterých běží tato aplikace, podobně jako AirDrop od Applu. Je ale multiplatformní, takže můžete posílat soubory do a z Windows, macOS, Androidu, iOS a samozřejmě Linuxu.

Menu Share můžete otevřít pomocí `Super + Ctrl + S` nebo pod _Trigger > Share_ v menu Omarchy. Nabízí čtyři možnosti:

- **Clipboard** odešle cokoli, co jste zkopírovali, jako textový soubor. Skvělé, když chcete dostat odkaz nebo úryvek do telefonu, aniž byste si posílali e-mail.
- **File** otevře výběr souborů, kde jich můžete vybrat několik najednou.
- **Folder** odešle celý adresář.
- **Receive** otevře samotný LocalSend, aby vám jiné zařízení mohlo něco poslat.

Totéž funguje z terminálu pomocí `omarchy share clipboard`, `omarchy share file [path]` a `omarchy share folder [path]`. Cestu vynechte a dostanete výběr.

Posílat můžete i přímo ze správce souborů: klikněte pravým tlačítkem na libovolný výběr ve Files a sdílejte ho pomocí LocalSend.

Firewall Omarchy je ve výchozím nastavení zavřený kromě portu LocalSendu, takže to na čerstvé instalaci funguje hned po instalaci. Viz [zabezpečení](49-security.md).

### Signal

[Signal](https://signal.org/) je průkopníkem šifrované komunikace end-to-end a skvělou komunikační volbou pro každého, kdo by raději nešel přes jeden z velkých technologických konglomerátů.

Signal spustíte pomocí `Super + Shift + G`. Není součástí základní instalace, takže když to stisknete poprvé, Omarchy vám nabídne jeho instalaci (je také pod _Install > Service_ v menu Omarchy).

## Nástroje a hry

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) je vlastní kalkulačka Omarchy, která se otevírá v plovoucím okně.

Omacalc spustíte pomocí `Super + Shift + Q` (nebo klávesou kalkulačky, pokud ji vaše klávesnice má).

### Aether

[Aether](https://github.com/bjarneo/aether) je aplikace na tvorbu témat, která umí vytáhnout barvy z obrázku na pozadí a proměnit je v kompletní, soudržné téma. Je to nejjednodušší způsob, jak [si vytvořit vlastní téma](43-making-your-own-theme.md).

Aether spustíte přes menu Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, v menu Omarchy (`Super + Space`), je místo, kde žijí malé hry Omarchy. Každá je jediná webová stránka, která následuje vaše téma:

![Spouštěč Game Vibes s vybranou hrou Cards a dalšími hrami vpravo](images/guis-game-vibes.webp)

- **Checkmate** je 3D šachová hra proti příteli nebo vestavěnému soupeři.
- **Cards** je solitaire Klondike.
- **Death Wish** je pixelově přesná plošinovka o deseti místnostech plných bodců a pil.
- **Neon Swarm** je arkádová střílečka.

Game Vibes se otevírá na celé obrazovce: `Super + F` z něj udělá okno a `Super + W` ho zavře.

| Klávesa | Funkce |
| --- | --- |
| Šipky a `Return` | Vybrat hru |
| `Esc` z titulní obrazovky hry, nebo `Q`, když je pozastavena | Vrátit se do seznamu |
| `N` v seznamu | Začít novou hru se svým [agentem](32-ai.md) |
| `V` na hře | Otevřít ji s chatem agenta vedle ní a dál na ní pracovat naživo |

Hry, které vytvoříte s agentem, se tu objeví také: v panelu agentů zvolte _Make something cool > Game_ a jednu popište, nebo pojmenujte hru, která už v Game Vibes je, a dál na ní pracujte. Agent ji zkopíruje do `~/Games/vibes`, kde je vaše a můžete ji měnit, a když je hotovo, otevře ji. Tu kopii si můžete udělat sami pomocí `omarchy games vibes copy <game>`.

Hra, kterou sdílí někdo jiný, se instaluje jako téma: zvolte _Install > Gaming > Game Vibes_ a vložte její adresu gitu, nebo spusťte `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ ji zase odstraní a _Update > Game Vibes Games_ stáhne nové verze. Hry používají kopii three.js, která je součástí Omarchy, takže se hrají bez připojení.
