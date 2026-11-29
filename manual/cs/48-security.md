# Zabezpečení

Omarchy bere zabezpečení nesmírně vážně. Tohle má být operační systém, který můžete používat k _Opravdové práci_ ve _Skutečném světě_. Kde ztráta notebooku nemůže vést k bezpečnostní nouzi. Takže tady je, co děláme:

1. *Šifrování celého disku je ve výchozím nastavení zapnuté*: To je nejdůležitější krok k zabezpečení fyzické ochrany vašich dat. Pokud se váš počítač ztratí nebo vám ho ukradnou, data jsou plně zašifrovaná pomocí standardního LUKS (Linux Unified Key Setup). Instalační program vám u strojů na jedno použití umožní šifrování vypnout (viz [Začínáme](02-getting-started.md)); instalace bez šifrování žádnou takovou ochranu nemá a kdokoli, kdo drží disk, ho může přečíst.
2. *Firewall je ve výchozím nastavení povolený*: Veškerý příchozí provoz je ve výchozím nastavení blokovaný, s několika výjimkami: port 53317 pro [LocalSend](https://localsend.org/); dotazy DNS na vlastní resolver počítače na adrese mostu Dockeru (172.17.0.1), přijímané z privátních rozsahů adres, které Docker dává svým kontejnerům; a multicast DNS (port 5353), který umožňuje tiskárnám a dalším zařízením ve vaší síti, aby se navzájem našly, a také tam oznamuje název vašeho počítače. Kromě toho firewall zachovává standardní povolení UFW pro ping, získání adresy z vašeho routeru (DHCP) a zjišťování UPnP. Dokonce i ssh je vypnuté, dokud ho nezapnete přes _Nastavení > Zabezpečení > SSHD_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve potom otevře port 22 (s omezením rychlosti proti útokům hrubou silou). Dokonce zamykáme i přístup k Dockeru pomocí nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), abychom zabránili náhodnému vystavení vašich kontejnerů světu.
3. *Arch má vždy nejnovější aktualizace*: Arch, základní distribuce, na které je Omarchy postavené, je průběžně aktualizovaná distribuce. To znamená, že jakákoli bezpečnostní zranitelnost, která je objevena a opravena v jakémkoli balíčku, je rychle dostupná k instalaci pomocí `omarchy-update`. Tímto způsobem vždy používáte nejnovější, nejbezpečnější verze všeho.
4. *Omarchy udržuje vlastní balíčky a mirror*: Omarchy se ve výchozím nastavení spoléhá pouze na balíčky z vlastních repozitářů Archu core/extra/multilib (na strojích ARM z repozitářů Arch Linux ARM, plus Asahi ALARM na Apple Silicon) a ze svého vlastního Omarchy Package Repository. Software můžete instalovat přímo z AUR, ale základní instalace to nedělá — z AUR čerpá jen pár volitelných instalací, například prohlížeče třetích stran.
5. *Cloudflare nás chrání před DDoS*: Distribuční infrastruktura Omarchy — ISO obrazy, balíčky Omarchy, mirror Archu — je chráněna za impozantním štítem Cloudflare proti DDoS a hostovaná na jejich CDN. To poskytuje vynikající dostupnost.

## Změna vašich hesel

Na šifrované instalaci máte dvě hesla: jedno, které při spouštění odemyká disk, a jedno, kterým se přihlašujete a používáte `sudo`. Nastavení je nastaví jako stejná. _Aktualizace > Heslo_ v nabídce Omarchy změní obě najednou, takže zůstanou stejná: zeptá se na aktuální heslo disku, potom na nové, změní heslo disku a poté k němu přizpůsobí vaše přihlašovací heslo. Bez šifrování disku změní jen vaše přihlašovací heslo. Pokud je změna přerušena, spusťte _Aktualizace > Heslo_ znovu: zeptá se na heslo, které nyní odemyká disk, změnu dokončí a nastaví k němu vaše přihlašovací heslo. Chcete-li změnit heslo jiného šifrovaného disku, spusťte v terminálu `omarchy-drive-password`.

## Předání počítače, který jste už používali

Pokud svůj počítač předáváte někomu jinému, nemusíte ho přeinstalovávat. Spusťte _Odebrat > Obnovení do továrního nastavení_ v nabídce Omarchy, pro potvrzení napište `reset`, na výzvu zadejte heslo šifrování disku a restartujte. To smaže každý uživatelský účet a vše v `/home`, zahodí všechny balíčky a změny systému, které jste od instalace provedli, a vymaže identitu stroje — síťová připojení, klíče hostitele, prostě všechno. Po restartu naběhne průvodce nastavením z prvního spuštění, připravený, aby jeho nový vlastník zadal své vlastní jméno, heslo a heslo šifrování.

Funguje to obnovením základního snímku, který instalační program pořídí, takže je to dostupné pouze na strojích nainstalovaných z ISO obrazu Omarchy. A na disku bez šifrování je obnovení smazáním, nikoli bezpečným vymazáním, takže pokud data byla citlivá, proveďte místo toho čerstvou instalaci.

## sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás agent AI dělá dlouhý úsek systémové práce. _Nastavení > Zabezpečení > sudo bez hesla_ se zeptá, na jak dlouho přístup povolit: **15 minut**, **1 hodina**, **1 den** nebo **Trvale**. Zatímco je přístup aktivní, vedle ostatních indikátorů v pruhu nabídek se objeví červená výstražná ikona. Kliknutím na ni nebo opětovným spuštěním příkazu přístup vypnete. Můžete také zadat vlastní počet minut (od 1 do 1440) pomocí `omarchy-sudo-passwordless 30`, nebo použít `omarchy-sudo-passwordless permanent`.

Časově omezený přístup automaticky vyprší, a to i ihned po probuzení z režimu spánku, který překročil termín. Restartování počítače ho ukončí předčasně. Trvalý přístup přežije restarty a zůstává povolený, dokud ho nevypnete.

Aktualizace nebo odebrání balíčku nastavení Omarchy ukončí jakékoli dočasné povolení předtím, než se změní jeho podpora vypršení. Pokud příkaz nahlásí chybu autorizace nebo čištění, vyřešte ji, než se pokusíte povolit další povolení; chyba neznamená, že je přístup bez hesla neaktivní.

U tohoto mějte oči otevřené: zatímco je to zapnuté, cokoli běžící pod vaším uživatelem může jako root dělat cokoli, aniž by se ptalo. To je celý smysl, a také celé riziko.

## Podpisové klíče

Veřejný klíč pro všechny podpisy ISO obrazů a balíčky repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřte na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balíček `omarchy/omarchy-keyring` ho také obsahuje a bude použit k bezproblémovému zavedení případných aktualizací.

Podpis pro jakékoli vydání ISO obrazu najdete přidáním `.sig` k jeho URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
