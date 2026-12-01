# Zabezpečení

Omarchy bere zabezpečení nesmírně vážně. Má to být operační systém, který můžete používat na _Skutečnou práci_ ve _Skutečném světě_. Kde ztráta notebooku nemůže vést k bezpečnostní nouzi. Takže tady je, co děláme:

1. *Šifrování celého disku je vždy zapnuté*: Toto je nejdůležitější krok k zabezpečení fyzické ochrany vašich dat. Pokud počítač ztratíte nebo vám ho ukradnou, data jsou plně zašifrovaná pomocí standardního LUKS (Linux Unified Key Setup).
2. *Firewall je ve výchozím nastavení povolený*: Veškerý příchozí provoz je ve výchozím nastavení blokovaný, s několika výjimkami: port 53317 pro [LocalSend](https://localsend.org/); dotazy DNS na vlastní resolver počítače na adrese mostu Dockeru (172.17.0.1), přijímané z rozsahů privátních adres, které Docker přiděluje svým kontejnerům; a multicast DNS (port 5353), který umožňuje tiskárnám a dalším zařízením ve vaší síti najít se navzájem a také tam oznamuje název vašeho počítače. Kromě toho firewall zachovává standardní povolení UFW pro ping, získání adresy od vašeho routeru (DHCP) a vyhledávání UPnP. Dokonce i ssh je vypnuté, dokud ho nezapnete přes _Nastavení > Zabezpečení > SSHD_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve potom otevře port 22 (s omezením rychlosti proti útokům hrubou silou). Dokonce i přístup k Dockeru zamykáme pomocí nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly omylem vystavené světu.
3. *Arch má vždy nejnovější aktualizace*: Arch, základní distro, na kterém je Omarchy postavené, je rolling distribuce. To znamená, že jakákoli bezpečnostní zranitelnost, která je objevena a opravena v kterémkoli balíčku, je rychle dostupná k instalaci pomocí `omarchy-update`. Tak máte vždy spuštěné nejnovější, nejbezpečnější verze všeho.
4. *Omarchy spravuje vlastní balíčky a mirror*: Omarchy se ve výchozím nastavení spoléhá pouze na balíčky z vlastních repozitářů Archu core/extra/multilib (na počítačích ARM z Arch Linux ARM) a z vlastního repozitáře balíčků Omarchy. Software můžete instalovat přímo z AUR, ale základní instalace to nedělá — pouze několik volitelných instalací, jako prohlížeče třetích stran, čerpá z AUR.
5. *Cloudflare nás chrání před DDoS*: Distribuční infrastruktura Omarchy — ISO soubory, balíčky Omarchy, mirror Archu — je chráněná za mohutným štítem Cloudflare proti DDoS a hostovaná na jejich CDN. To zajišťuje vynikající dostupnost.

## Změna vašich hesel

Na zašifrované instalaci máte dvě hesla: jedno, které odemyká disk při startu, a druhé, kterým se přihlašujete a používáte `sudo`. Průvodce nastavením je nastaví na stejnou hodnotu. _Aktualizace > Heslo_ v nabídce Omarchy změní obě najednou, takže zůstanou stejná: zeptá se na aktuální heslo disku, potom na nové, změní heslo disku a potom nastaví vaše přihlašovací heslo tak, aby odpovídalo. Bez šifrování disku změní pouze vaše přihlašovací heslo. Pokud je změna přerušena, spusťte _Aktualizace > Heslo_ znovu: zeptá se na heslo, které nyní odemyká disk, dokončí změnu a nastaví vaše přihlašovací heslo na něj. Chcete-li změnit heslo jiného zašifrovaného disku, spusťte v terminálu `omarchy-drive-password`.

## Předání počítače, který jste už používali

Pokud svůj počítač předáváte někomu jinému, nemusíte ho přeinstalovávat. Spusťte v nabídce Omarchy _Odebrat > Obnovení do továrního nastavení_, potvrďte zadáním `reset`, na požádání zadejte heslo šifrování disku a restartujte počítač. Tím se smaže každý uživatelský účet a vše v `/home`, zahodí se všechny balíčky a systémové změny, které jste od instalace provedli, a vymaže se identita počítače — síťová připojení, klíče hostitele, prostě všechno. Po restartu se objeví průvodce nastavením z prvního spuštění, připravený pro nového majitele, aby zadal své vlastní jméno a heslo, které také odemyká disk, pokud je zašifrovaný.

Funguje to obnovením základního snímku, který instalační program pořídí, takže je to dostupné pouze na počítačích nainstalovaných z ISO Omarchy. A na disku nainstalovaném bez šifrování, jak to umožňovaly starší instalační programy, je obnovení spíše smazáním než bezpečným vymazáním, takže pokud byla data citlivá, proveďte místo toho čistou instalaci.

## Sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás agent AI dělá dlouhý úsek systémové práce. _Nastavení > Zabezpečení > Sudo bez hesla_ se zeptá, na jak dlouho přístup povolit: **15 minut**, **1 hodina**, **1 den** nebo **Trvale**. Červená výstražná ikona se objeví vedle ostatních indikátorů na liště nabídek, dokud je přístup aktivní. Kliknutím na ni nebo opětovným spuštěním příkazu přístup vypnete. Můžete také zadat vlastní počet minut (od 1 do 1440) pomocí `omarchy-sudo-passwordless 30` nebo použít `omarchy-sudo-passwordless permanent`.

Časově omezený přístup automaticky vyprší, a to i ihned po obnovení z režimu spánku, který překročil lhůtu. Restartování počítače ho ukončí předčasně. Trvalý přístup přežije restarty a zůstane povolený, dokud ho nevypnete.

Aktualizace nebo odstranění balíčku nastavení Omarchy ukončí každé dočasné oprávnění dříve, než se změní podpora jeho vypršení. Pokud příkaz nahlásí chybu autorizace nebo čištění, vyřešte ji, než se pokusíte povolit další oprávnění; chyba neznamená, že přístup bez hesla je neaktivní.

U tohoto si nedělejte iluze: dokud je to zapnuté, cokoli běžící pod vaším uživatelem může dělat cokoli jako root, aniž by se ptalo. To je celý smysl, a také celé riziko.

## Přihlášení bez hesla

Některé počítače se musí spustit, aniž by tam byl někdo, kdo zadá heslo disku: vzdálený počítač, domácí server nebo počítač, který jste svěřili agentovi. _Nastavení > Zabezpečení > Přihlášení bez hesla_ vloží do zaváděcího obrazu klíč, který odemyká disk, takže se počítač spustí rovnou na vaši plochu, a to pro **Příští spuštění**, **Příští 3 spuštění** nebo **Vždy**. Probouzení z režimu spánku také přestane žádat o vaše heslo. Opětovným spuštěním to vypnete, čímž se klíč z disku odstraní.

Dokud je to zapnuté, šifrování už počítač nechrání před někým, kdo se ho zmocní: klíč cestuje s ním. Zapínejte to jen na tak dlouho, jak potřebujete.

## Podpisové klíče

Veřejný klíč pro všechny podpisy ISO a balíčky repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balíček `omarchy/omarchy-keyring` ho také obsahuje a bude použit k bezproblémovému zavedení případných aktualizací.

Podpis pro kterékoli vydání ISO najdete přidáním `.sig` k jeho URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
