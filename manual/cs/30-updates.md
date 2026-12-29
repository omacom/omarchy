# Aktualizace

Omarchy a vaše balíčky udržujete aktuální pomocí _Aktualizace > Omarchy_ v nabídce Omarchy (`Super + Space`).

Samotné Omarchy je nainstalováno jako běžné balíčky pacman z [Repozitáře balíčků Omarchy](https://github.com/omacom-io/omarchy-pkgs), takže aktualizace nainstaluje [nejnovější vydání Omarchy](https://github.com/omacom/omarchy/releases), spustí všechny čekající migrace, aby byl váš systém v souladu s nejnovější verzí, a aktualizuje všechny systémové balíčky z [Arch mirroru Omarchy](https://github.com/omacom-io/omarchy-mirror) a [AUR](https://aur.archlinux.org/) (pokud máte nainstalované nějaké balíčky z AUR).

Když vyjdou nová vydání, napravo od vašich hodin se objeví ikona kruhové šipky. Klikněte na ni a proces aktualizace se spustí.

![update-available](images/update-available.webp)

### Čtyři kanály

Omarchy se aktualizuje prostřednictvím čtyř kanálů: stable, RC, edge a dev. Nové instalace začínají na kanálu stable (na Apple Silicon na edge, kde si pod _Aktualizace > Kanál_ můžete vybrat stable), který sleduje [oficiální vydání](https://github.com/omacom/omarchy/releases/) a také [stabilní Arch mirror Omarchy](https://github.com/omacom-io/omarchy-mirror), který běží o měsíc pozadu za nejnovějším, abychom mohli zachytit všechny nové nekompatibility, které vyžadují změny konfigurace, dříve než lidem způsobí problémy.

Pokud ale chcete pomoci tyto potenciální problémy odhalovat, můžete běžet na kanálu edge. Vaše balíčky Omarchy tak budou sledovat nejnovější vývojová sestavení a umožní vám aktualizovat na nejnovější balíčky Arch, jakmile budou k dispozici. Měli byste to dělat, jen pokud máte zkušenosti s Linuxem a víte, jak obnovit systém, který má problémy.

Před každým novým hlavním vydáním budeme provádět finální ověření pomocí kanálu RC. Pokud máte zájem pomoci s finálním laděním, přijďte pobýt do #omarchy-release-candidates na Discordu.

Nakonec je tu kanál dev, který propojuje Omarchy přímo s git checkoutem zdrojového kódu v `~/omarchy`, kombinovaným s balíčky edge. Tento kanál byste měli používat, jen pokud jste zkušený uživatel Linuxu, pracujete přímo na Omarchy a jste ochotni tolerovat rozbití.

Mezi kanály můžete přepínat pomocí _Aktualizace > Kanál_ z nabídky Omarchy (nebo `omarchy channel set <stable|rc|edge|dev>` v terminálu, přičemž `omarchy channel current` vám ukáže, kde jste).

### Přepínání jader

Omarchy bootuje své vlastní jádro `linux-omarchy`, ale vedle něj můžete mít nainstalovaná i další, jako je výchozí jádro Arch `linux` nebo experimentální sestavení, které testujete. Když jich je více než jedno, _Aktualizace > Jádro_ v nabídce Omarchy je vypíše se zaškrtnutím vedle toho, které se bootuje ve výchozím nastavení. Vyberte jiné, jednou zadejte své heslo a po příštím restartu se nabootuje. Ostatní jádra zůstanou v bootovací nabídce, takže si jedno stále můžete vybrat ručně, pokud vám nové výchozí bude dělat potíže. V terminálu slouží `omarchy kernel` k zobrazení aktuálního výchozího, `omarchy kernel list` k tomu, co je nainstalováno, a `omarchy kernel set <kernel>` k přepnutí.

### Aktualizace firmwaru

Nezastarávají jen vaše balíčky. Mnoho notebooků a periferií dodává firmware BIOS, SSD a doků prostřednictvím Linux Vendor Firmware Service a _Aktualizace > Firmware_ v nabídce Omarchy stáhne a nainstaluje vše, co na váš hardware čeká. Při prvním spuštění nainstaluje `fwupd`. Spoustu firmwaru lze zapsat pouze během restartu, takže se nedivte, když o něj budete požádáni.

Když potřebujete změnit nastavení v samotném BIOSu, podržte `Alt` v systémové nabídce (`Super + Escape`) a _Restartovat_ se změní na _Restartovat do BIOSu_, což restartuje přímo do nastavení firmwaru, aniž byste museli při bootování trefit správnou klávesu. Z terminálu je to `omarchy system firmware`.

### Varování ohledně přímých aktualizací přes pacman/yay

Pokud už Arch znáte, možná vás bude lákat prostě si sami spustit `pacman -Syu` nebo `yay -Syu`, ale pokud to uděláte, přijdete o snímek, migrace a aktualizace konfigurace, které Omarchy spouští společně s novými balíčky. Proto Omarchy přímou aktualizaci systému ve skutečnosti zastaví a místo toho vás odkáže na `omarchy update`. (Pokud opravdu víte, co děláte, ochrana vám řekne, jak ji pro jedinou transakci obejít.)

### Vracení špatných aktualizací zpět

Pokud budete mít po provedení aktualizace někdy problém, můžete svůj systém vrátit zpět ke snímku pořízenému před aktualizací. Na nových instalacích vyberte _Systém > Snímky_ v nabídce Omarchy, nebo podržte `Space`, zatímco se počítač spouští, a zvolte snímek z doby před aktualizací. Na starších instalacích, které bootují s Limine, stiskněte při spuštění Limine jakoukoli klávesu a vyberte snímek tam. Viz [snímky systému](47-system-snapshots.md), jak ze snímku znovu udělat svůj systém.

![bootloader](images/bootloader.webp)

Pokud se vaše konfigurační soubory nějak poškodily, můžete také provést přeinstalaci Omarchy pomocí `omarchy reinstall` v terminálu. Tím se přeinstalují všechny výchozí balíčky Omarchy, budete zařazeni na stable (na Apple Silicon na edge), všechny příliš nové balíčky se downgradují a resetují se všechny konfigurační soubory. Mějte na paměti, že tímto budou přepsány všechny vaše uživatelské změny konfigurace oproti výchozímu nastavení Omarchy!
