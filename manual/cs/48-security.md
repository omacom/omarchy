# Zabezpečení

Omarchy bere zabezpečení extrémně vážně. Má to být operační systém, který můžete používat na _Skutečnou práci_ ve _Skutečném světě_. Kde ztráta notebooku nemůže vést k bezpečnostní nouzi. Takže tady je, co děláme:

1. *Šifrování celého disku je vždy zapnuté*: To je nejdůležitější krok k zabezpečení fyzické ochrany vašich dat. Pokud počítač ztratíte nebo vám ho ukradnou, data jsou plně zašifrovaná pomocí standardního LUKS (Linux Unified Key Setup).
2. *Firewall je ve výchozím nastavení zapnutý*: Veškerý příchozí provoz je ve výchozím nastavení blokovaný, s několika výjimkami: port 53317 pro [LocalSend](https://localsend.org/); dotazy DNS na vlastní resolver počítače na adrese mostu Dockeru (172.17.0.1), přijímané z rozsahů privátních adres, které Docker dává svým kontejnerům; a multicast DNS (port 5353), díky kterému se tiskárny a další zařízení ve vaší síti mohou navzájem najít a který tam také oznamuje jméno vašeho počítače. Kromě toho si firewall ponechává standardní povolení UFW pro ping, získání adresy z vašeho routeru (DHCP) a zjišťování UPnP. Dokonce i ssh je vypnuté, dokud ho nezapnete přes _Nastavení > Zabezpečení > SSHD_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve potom otevře port 22 (s omezením rychlosti proti útokům hrubou silou). Dokonce i přístup k Dockeru máme uzamčený pomocí nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nemohly být omylem vystavené světu.
3. *Arch má vždy nejnovější aktualizace*: Arch, základní distribuce, na které je Omarchy postavené, je průběžně aktualizovaná distribuce. To znamená, že jakákoli bezpečnostní zranitelnost, která je objevená a opravená v jakémkoli balíčku, je rychle dostupná k instalaci pomocí `omarchy-update`. Díky tomu vždy používáte nejnovější, nejbezpečnější verze všeho.
4. *Omarchy spravuje vlastní balíčky a mirror*: Omarchy ve výchozím nastavení spoléhá pouze na balíčky z vlastních repozitářů Archu core/extra/multilib (na počítačích ARM z repozitářů Arch Linux ARM) a z vlastního repozitáře balíčků Omarchy Package Repository. Software můžete instalovat přímo z AUR, ale základní instalace to nedělá — z AUR čerpá jen pár volitelných instalací, například prohlížeče třetích stran.
5. *Cloudflare nás chrání před DDoS*: Distribuční infrastruktura Omarchy — ISO soubory, balíčky Omarchy, mirror Archu — je chráněná za mohutným štítem Cloudflare proti DDoS a hostovaná na jejich CDN. To zajišťuje vynikající dostupnost.

## Změna hesel

Na šifrované instalaci máte dvě hesla: jedno, které při startu odemyká disk, a jedno, kterým se přihlašujete a používáte `sudo`. Nastavení je nastaví stejně. _Aktualizace > Heslo_ v nabídce Omarchy změní obě najednou, takže zůstanou stejná: zeptá se na aktuální heslo disku, potom na nové, změní heslo disku a potom nastaví vaše přihlašovací heslo tak, aby odpovídalo. Bez šifrování disku změní jen vaše přihlašovací heslo. Pokud je změna přerušená, spusťte _Aktualizace > Heslo_ znovu: zeptá se na heslo, které disk odemyká nyní, dokončí změnu a nastaví podle něj vaše přihlašovací heslo. Chcete-li změnit heslo jiného šifrovaného disku, spusťte v terminálu `omarchy-drive-password`.

## Předání počítače, který jste už používali

Pokud svůj počítač předáváte někomu jinému, nemusíte ho přeinstalovávat. Spusťte _Odebrat > Obnovení do továrního nastavení_ v nabídce Omarchy, pro potvrzení napište `reset`, na výzvu zadejte heslo šifrování disku a restartujte. Tím se smažou všechny uživatelské účty a všechno v `/home`, zahodí všechny balíčky a systémové změny, které jste od instalace provedli, a vymaže identita počítače — síťová připojení, hostitelské klíče, všechno. Co naběhne po restartu, je průvodce nastavením z prvního spuštění, připravený, aby jeho nový vlastník zadal vlastní jméno, heslo a heslo šifrování.

Funguje to obnovením výchozího snímku, který instalátor pořídí, takže je to dostupné pouze na počítačích nainstalovaných z ISO Omarchy. A na disku nainstalovaném bez šifrování, jak to starší instalátory umožňovaly, je obnovení smazáním spíše než bezpečným vymazáním, takže pokud byla data citlivá, proveďte místo toho čerstvou instalaci.

## Sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás AI agent dělá dlouhý úsek systémové práce. _Nastavení > Zabezpečení > Sudo bez hesla_ se zeptá, jak dlouho má přístup trvat: **15 minut**, **1 hodina**, **1 den** nebo **Trvale**. Zatímco je přístup aktivní, vedle ostatních indikátorů na panelu nabídek se zobrazí červená výstražná ikona. Kliknutím na ni nebo opětovným spuštěním příkazu přístup vypnete. Můžete také předat vlastní počet minut (od 1 do 1440) pomocí `omarchy-sudo-passwordless 30`, nebo použít `omarchy-sudo-passwordless permanent`.

Časově omezený přístup vyprší automaticky, a to i okamžitě po probuzení z uspání, které překročilo lhůtu. Restart počítače ho ukončí předčasně. Trvalý přístup přežije restarty a zůstane zapnutý, dokud ho nevypnete.

Aktualizace nebo odebrání balíčku nastavení Omarchy ukončí každé dočasné povolení ještě předtím, než se změní podpora jeho vypršení. Pokud příkaz nahlásí chybu autorizace nebo čištění, vyřešte ji, než se pokusíte povolit další povolení; chyba neznamená, že přístup bez hesla není aktivní.

Buďte v tomto ohledu střízliví: dokud je to zapnuté, cokoli spuštěné pod vaším uživatelem může dělat cokoli jako root, aniž by bylo požádáno. To je celý smysl, a také celé riziko.

## Přihlášení bez hesla

Některé počítače musí nastartovat, aniž by u nich někdo zadával heslo disku: vzdálený počítač, domácí server nebo počítač, který jste předali agentovi. _Nastavení > Zabezpečení > Přihlášení bez hesla_ vloží klíč, který odemyká disk, do startovacího obrazu, takže počítač naběhne rovnou na vaši plochu, pro **Příští start**, **Příští 3 starty** nebo **Vždy**. Probuzení ze spánku po vás také přestane žádat heslo. Opětovným spuštěním ho vypnete, čímž se klíč z disku odstraní.

Dokud je to zapnuté, šifrování už počítač nechrání před někým, kdo si ho vezme: klíč cestuje s ním. Zapínejte ho jen na tak dlouho, jak potřebujete.

## Podpisové klíče

Veřejný klíč pro všechny podpisy ISO a balíčky repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balíček `omarchy/omarchy-keyring` tento klíč také obsahuje a bude použit k hladkému zavedení případných aktualizací.

Podpis pro jakékoli vydání ISO najdete přidáním `.sig` k jeho URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
