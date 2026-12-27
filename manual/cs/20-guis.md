# Desktopové aplikace

Toto jsou grafické aplikace, které dostanete s Omarchy, na věci, které raději neděláte v terminálu. Většina se spouští z nabídky Omarchy (`Super + Space`, pak napíšete název) a ty, které budete používat denně, mají vlastní klávesovou zkratku. Prohlížeče mají [svoji vlastní kapitolu](18-browsers.md), stejně jako [webové aplikace](19-web-apps.md) a [terminálové aplikace](29-tuis.md).

## Soubory a disky

### Files

Files (Folio) je grafický správce souborů. `Super + Shift + F` ho otevře a `Super + Shift + Alt + F` ho otevře v adresáři, ve kterém právě sedí váš terminál, což ušetří spoustu klikání. `Ctrl + L` vám umožní napsat cestu a stisknutím klávesy `Space` na libovolném souboru si ho zobrazíte v plné velikosti, aniž byste ho otevřeli.

![Files zobrazující složku Obrázky ve sloupcích s náhledem a podrobnostmi vybraného obrázku](images/guis-folio.webp)

Zapojte USB flash disk nebo SD kartu a připojí se automaticky, takže se jen objeví v postranním panelu. Na cokoli složitějšího — formátování disku, kontrolu stavu SMART, vytváření oddílů — spusťte _Disks_ z nabídky Omarchy (`Super + Space`). SMART je vlastní zpráva disku o jeho stavu.

Šifrovaný disk při zapojení požádá o heslo. Aby se jeden odemykal sám:

1. Přidejte k němu soubor s klíčem pomocí `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Zjistěte UUID šifrovaného oddílu pomocí `lsblk -dno UUID /dev/sdX1`.
3. Umístěte soubor s klíčem do `~/.config/omarchy/drive-keys/<UUID>`, aby byl čitelný jen pro vás (`chmod 600`).

Pokud tento soubor s klíčem chybí nebo je odmítnut, budete jako obvykle požádáni o heslo.

Dvojklik se řídí rozumnými výchozími nastaveními: obrázky, videa a hudba se otevírají v Omaview, PDF v Document Viewer, Markdown v Omawrite a prostý text ve vašem editoru, v Plain, pokud si pod _Setup > Defaults > Editor_ nevyberete jiný.

#### Ostatní počítače, síťová sdílení a telefony

Počítače ve vaší síti [Tailscale](36-networking.md#tailscale) se samy zobrazí v postranním panelu Files a otevírají se přes SFTP. To je nejjednodušší způsob, jak se dostat k vlastním počítačům.

Sdílení z Windows nebo NAS vyžaduje nejdřív jeden příkaz v terminálu. Omarchy obsahuje vše potřebné k jejich připojení, ale Files na to nemá žádné tlačítko:

```
gio mount smb://nas.local/photos
```

Pokud sdílení vyžaduje uživatelské jméno a heslo, zeptá se na ně. Sdílení se pak objeví jako složka pod `/run/user/$UID/gvfs/`, kterou můžete otevřít ve Files stisknutím `Ctrl + L` a napsáním této cesty, a připnout pomocí `Ctrl + P`, abyste ji příště měli na jedno kliknutí. NFS funguje stejně s `nfs://server/path`. `gio mount -u smb://nas.local/photos` ji odpojí.

Telefon s Androidem funguje stejně přes USB kabel. Když se telefon zeptá, k čemu kabel slouží, nastavte ho na _File transfer_, pak spusťte `gio mount -li`, abyste viděli jeho adresu (začíná na `mtp://`), připojte ji pomocí `gio mount` a jeho úložiště se objeví ve stejné složce.

iPhony přes kabel podporované nejsou. Místo toho použijte [LocalSend](#localsend), který funguje s každým telefonem ve stejné Wi-Fi a žádný kabel vůbec nepotřebuje.

#### Otevření souboru v jiné aplikaci

Chcete-li jeden soubor otevřít v něčem jiném než ve výchozí aplikaci, klikněte na něj ve Files pravým tlačítkem (nebo stiskněte `Alt + Enter`) a zvolte otevření v jiné aplikaci.

Prohlížeč, terminál a editor si vybíráte pod _Setup > Defaults_ v nabídce Omarchy a každá aplikace tuto volbu respektuje.

U jakéhokoli jiného druhu souboru změníte výchozí aplikaci z terminálu. Řekněme, že chcete, aby se PDF otevírala v Chrome místo v Document Viewer:

1. Zeptejte se, o jaký druh souboru jde: `xdg-mime query filetype ~/Documents/report.pdf` odpoví `application/pdf`.
2. Najděte název aplikace: `ls /usr/share/applications ~/.local/share/applications` vypíše každou aplikaci jako soubor `.desktop` a ta od Chrome je `google-chrome.desktop`.
3. Dejte obojí dohromady: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` ukáže, co je právě nastavené.

### Disktree

Když se disk zaplní a vy netušíte, co ho žere, spusťte [Disktree](https://github.com/tobi/disktree) z nabídky Omarchy (`Super + Space`). Zobrazí grafickou stromovou mapu vašeho domovského adresáře. Větší bloky zabírají víc místa; procházejte adresáře klávesnicí nebo myší, označte, co má jít pryč, a než cokoli odstraníte, svůj výběr si zkontrolujte. Spuštěním `disktree --disk` prohledáte celý disk.

## Psaní a kancelář

### Plain

[Plain](https://github.com/omacom/plain) je vlastní naprosto jednoduchý textový editor Omarchy pro konfigurační soubory, s běžnými klávesami jako `Ctrl + S`, `Ctrl + Z` a `Ctrl + F`. Na nových instalacích je výchozím editorem, takže otevírá konfigurační a textové soubory, pokud si pod _Setup > Defaults > Editor_ nevyberete jiný.

![Plain upravující konfigurační soubor Lua se seznamem souborů v postranním panelu](images/guis-plain.webp)

Plain spustíte pomocí `Super + Shift + N`, nebo jako _Text Editor_ přes nabídku Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) je vlastní naprosto jednoduchá aplikace Omarchy pro psaní v Markdownu. Žádné trezory, žádné pluginy, jen vy a slova.

Omawrite spustíte pomocí `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) je bezplatná a vysoce rozšiřitelná aplikace na poznámky, která k ukládání používá jednoduché soubory Markdown.

Obsidian je zdarma pro všechny účely, včetně osobního, komerčního a neziskového použití. Nabízí také [komerční doplněk pro synchronizaci](https://obsidian.md/sync) s mobilními aplikacemi na iOS a Androidu (viz [ceny](https://obsidian.md/pricing)).

Obsidian spustíte pomocí `Super + Shift + O`. Aby se řídil vaším motivem Omarchy, vyberte motiv Omarchy přes _Appearance > Themes_ uvnitř aplikace.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) je kompletní kancelářský balík s textovým procesorem, tabulkami, prezentacemi, aplikací na kreslení a dalšími. Je kompatibilní se soubory z Microsoft Office, takže je to skvělý způsob, jak otevřít ty dokumenty z Wordu.

LibreOffice spustíte přes nabídku Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) je vlastní prezentační aplikace Omarchy. Vaše prezentace je jeden soubor Markdown a vedle něj jeho obrázky a videa: každý snímek píšete pod živým náhledem, snímky přetažením seřadíte, pak prezentujete na celé obrazovce nebo exportujete do PDF a PowerPointu. Dokonce převezme i váš motiv Omarchy.

![Hype upravující snímek, s miniaturami snímků vlevo a Markdownem snímku pod náhledem](images/guis-hype.webp)

Hype spustíte přes nabídku Omarchy (`Super + Space`). Stisknutím `?` uvnitř zobrazíte všechny klávesové zkratky.

### Signed

[Signed](https://github.com/omacom/signed) je vlastní způsob Omarchy, jak podepisovat PDF a vyplňovat je. Umístěte svůj uložený podpis, text a dnešní datum kamkoli na stránku, pak vedle originálu uložte podepsanou kopii. Jak na to, najdete v [Vyplňování PDF](21-filling-out-pdfs.md).

![Signed s vyplněnou nájemní smlouvou s daty a podpisem](images/guis-signed.webp)

Signed spustíte přes nabídku Omarchy (`Super + Space`), nebo s ním otevřete PDF ze správce souborů.

## Obrázky, video a hudba

### Omaview

[Omaview](https://github.com/omacom/omaview) je vlastní prohlížeč obrázků a přehrávač médií Omarchy: jedno okno pro vaše fotografie, videa i hudbu. Otevřete fotografii a klávesy se šipkami procházejí zbytek její složky, `N` a `P` to dělají pro cokoli a `Ctrl + M` zobrazí celou složku jako mřížku. Zobrazuje i fotografie HEIC, AVIF a JPEG XL a u všeho dlouhého naváže tam, kde jste přestali.

![Omaview zobrazující složku obrázků jako mřížku miniatur](images/guis-omaview.webp)

Stiskněte `F` pro celou obrazovku, `E` pro úpravu obrázku v Omasnap nebo oříznutí videa v Omacut, `Ctrl + P` pro tisk obrázku a `Delete` pro přesunutí souboru do Koše (`Ctrl + Z` ho vrátí zpět). Stisknutím `?` uvnitř zobrazíte všechny klávesové zkratky.

Omaview spustíte jako _Media Viewer_ přes nabídku Omarchy (`Super + Space`), nebo prostě ve správci souborů dvojklikem na obrázek, video nebo píseň.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) je vlastní stříhač videa Omarchy. Když potřebujete jen ustřihnout začátek a konec klipu, porazí spouštění plnohodnotného editoru videa.

Omacut spustíte přes nabídku Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) je vlastní záznamník z webkamery Omarchy. Jednou si vyberete kameru a mikrofon, pak stisknutím `Space` nahráváte a dalším stisknutím stejný záběr pozastavíte a znovu spustíte. Vždy nahrává v nejvyšším rozlišení vaší kamery, s živým měřičem mikrofonu, abyste si před začátkem mohli zkontrolovat úrovně.

Zastavte záběr a okamžitě se otevře ve vestavěném editoru. Dvojklikem klip rozdělíte, přetažením úchytů každou část oříznete a odstraníte části, které nechcete. Pak ho uložíte jako MP4. Původní nahrávka zůstane zachována, dokud ji nezahodíte, takže se k ní vždy můžete vrátit a sestříhat ji jinak.

Monologue spustíte přes nabídku Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) vytváří obrázky, videoklipy a písně na vašem vlastním počítači pomocí [lokálních modelů](32-ai.md#local-models) Omarchy. Popište obrázek a sledujte, jak se objeví, pak ho změňte tím, že řeknete, co se má změnit.

![Fantasi zobrazující vygenerovaný obrázek a dřívější výsledky podél strany](images/guis-fantasi.webp)

Fantasi spustíte přes nabídku Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) hraje nekonečnou hudbu v žánru, který si vyberete, vytvořenou na vašem vlastním počítači lokálním hudebním modelem.

![Flowtunes přehrávající lo-fi skladbu s průběhem vlny a ovládáním přehrávání](images/guis-flowtunes.webp)

Flowtunes spustíte přes nabídku Omarchy (`Super + Space`).

## Sdílení a zprávy

### LocalSend

[LocalSend](https://localsend.org/) vám umožní posílat soubory na jiná zařízení ve stejné síti, na kterých aplikace běží, podobně jako AirDrop od Applu. Je ale multiplatformní, takže soubory můžete posílat do Windows, macOS, Androidu, iOS a samozřejmě Linuxu i z nich.

Nabídku Share otevřete pomocí `Super + Ctrl + S` nebo pod _Trigger > Share_ v nabídce Omarchy. Nabízí čtyři možnosti:

- **Clipboard** pošle cokoli, co jste zkopírovali, jako textový soubor. Skvělé, když potřebujete dostat odkaz nebo úryvek do telefonu, aniž byste si posílali e-mail.
- **File** otevře výběr souborů, kde můžete vybrat několik najednou.
- **Folder** pošle celý adresář.
- **Receive** otevře samotný LocalSend, aby vám jiné zařízení mohlo něco poslat.

Totéž funguje z terminálu pomocí `omarchy share clipboard`, `omarchy share file [path]` a `omarchy share folder [path]`. Vynechte cestu a dostanete výběr.

Posílat můžete i přímo ze správce souborů: klikněte pravým tlačítkem na libovolný výběr ve Files a sdílejte ho pomocí LocalSend.

Firewall Omarchy je ve výchozím nastavení zavřený kromě portu LocalSendu, takže to na čerstvé instalaci funguje hned po vybalení. Viz [zabezpečení](49-security.md).

### Signal

[Signal](https://signal.org/) je průkopníkem šifrování zpráv koncovým šifrováním a skvělou volbou pro komunikaci pro každého, kdo by raději nešel přes jeden z velkých technologických konglomerátů.

Signal spustíte pomocí `Super + Shift + G`. Není součástí základní instalace, takže až to poprvé stisknete, Omarchy vám nabídne, že ho pro vás nainstaluje (je také pod _Install > Service_ v nabídce Omarchy).

## Nástroje a hry

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) je vlastní kalkulačka Omarchy, která se otevírá v plovoucím okně.

Omacalc spustíte pomocí `Super + Shift + Q` (nebo klávesou kalkulačky, pokud ji vaše klávesnice má).

### Aether

[Aether](https://github.com/bjarneo/aether) je aplikace na motivy, která umí z obrázku na pozadí vytáhnout barvy a proměnit je v kompletní, soudržný motiv. Je to nejjednodušší způsob, jak si [vytvořit vlastní motiv](43-making-your-own-theme.md).

Aether spustíte přes nabídku Omarchy (`Super + Space`).

### Game Vibes

Game Vibes v nabídce Omarchy (`Super + Space`) je místo, kde žijí malé hry Omarchy. Každá je jedna webová stránka, která se řídí vaším motivem:

![Spouštěč Game Vibes s vybranou hrou Cards a dalšími hrami vpravo](images/guis-game-vibes.webp)

- **Checkmate** je 3D šachová hra proti příteli nebo vestavěnému soupeři.
- **Cards** je solitaire Klondike.
- **Death Wish** je pixelově přesná skákačka o deseti místnostech plných bodců a pil.
- **Neon Swarm** je arkádová střílečka.

Game Vibes se otevře na celé obrazovce: `Super + F` z něj udělá okno a `Super + W` ho zavře.

| Klávesa | Funkce |
| --- | --- |
| Šipky a `Return` | Výběr hry |
| `Esc` z titulní obrazovky hry, nebo `Q`, když je pozastavená | Návrat do seznamu |
| `N` v seznamu | Začít novou hru s vaším [agentem](32-ai.md) |
| `T` v seznamu | Přepnout motiv spouštěče: Cracktro, Synthwave, Arcade, nebo Terminal |
| `V` na hře | Otevřít ji s chatem agenta vedle ní a dál na ní živě pracovat |

Hry, které vytvoříte s agentem, se tu objeví také: v panelu agentů zvolte _Vibe Studios > Game_ a jednu popište, nebo pojmenujte hru, která už v Game Vibes je, a dál na ní pracujte. Agent ji zkopíruje do `~/Games/vibes`, kde je vaše a můžete ji měnit, a až bude hotová, otevře ji. Tu kopii si můžete udělat sami pomocí `omarchy games vibes copy <game>`.

Hra, kterou sdílí někdo jiný, se instaluje jako motiv: zvolte _Install > Gaming > Game Vibes_ a vložte její git adresu, nebo spusťte `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ ji zase odstraní a _Update > Game Vibes Games_ stáhne nové verze. Hry používají kopii three.js, která je součástí Omarchy, takže se hrají bez připojení.
