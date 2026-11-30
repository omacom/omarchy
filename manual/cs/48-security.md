# Zabezpečení

Omarchy bere zabezpečení nesmírně vážně. Má to být operační systém, který můžete používat na _Skutečnou práci_ ve _Skutečném světě_. Kde ztráta notebooku nemůže vést k bezpečnostní nouzi. Takže tady je, co děláme:

1. *Šifrování celého disku je vždy zapnuté*: Toto je nejdůležitější krok k zabezpečení fyzické ochrany vašich dat. Pokud se váš počítač ztratí nebo vám ho ukradnou, data jsou plně zašifrovaná pomocí standardního LUKS (Linux Unified Key Setup).
2. *Firewall je ve výchozím nastavení povolený*: Veškerý příchozí provoz je ve výchozím nastavení blokovaný, s několika výjimkami: port 53317 pro [LocalSend](https://localsend.org/); dotazy DNS na vlastní resolver počítače na adrese mostu Dockeru (172.17.0.1), přijímané z privátních rozsahů adres, které Docker dává svým kontejnerům; a multicast DNS (port 5353), které umožňuje tiskárnám a dalším zařízením ve vaší síti, aby se navzájem našla, a také tam oznamuje název vašeho počítače. Kromě toho firewall zachovává standardní povolení UFW pro ping, získání adresy od vašeho routeru (DHCP) a zjišťování UPnP. Dokonce i ssh je vypnuté, dokud ho nezapnete přes _Nastavení > Zabezpečení > SSHD_, což autorizuje váš klíč SSH, vypne přihlašování heslem a teprve potom otevře port 22 (s omezením rychlosti proti útokům hrubou silou). Dokonce zabezpečujeme přístup k Dockeru pomocí nastavení [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontejnery nebyly náhodou vystaveny světu.
3. *Arch má vždy nejnovější aktualizace*: Arch, základní distro, na kterém je Omarchy postavené, je průběžně aktualizovaná distribuce. To znamená, že jakákoli bezpečnostní zranitelnost, která je objevena a opravena v kterémkoli balíčku, je rychle dostupná k instalaci pomocí `omarchy-update`. Tímto způsobem vždy používáte nejnovější, nejbezpečnější verze všeho.
4. *Omarchy spravuje vlastní balíčky a mirror*: Omarchy se ve výchozím nastavení spoléhá pouze na balíčky z vlastních repozitářů Archu core/extra/multilib (na počítačích ARM z Arch Linux ARM, plus Asahi ALARM na Apple Silicon) a na vlastní Omarchy Package Repository. Software můžete instalovat přímo z AUR, ale základní instalace to nedělá — pouze několik volitelných instalací, jako jsou prohlížeče třetích stran, čerpá z AUR.
5. *Cloudflare nás chrání před DDoS*: Distribuční infrastruktura Omarchy — ISO, balíčky Omarchy, mirror Archu — je chráněna za ohromným DDoS štítem Cloudflare a hostovaná na jejich CDN. To poskytuje vynikající dostupnost.

## Změna vašich hesel

Na zašifrované instalaci máte dvě hesla: jedno, které odemyká disk při spuštění, a druhé, kterým se přihlašujete a používáte `sudo`. Nastavení při instalaci je nastaví jako stejná. _Aktualizace > Heslo_ v nabídce Omarchy změní obě najednou, takže zůstanou stejná: zeptá se na aktuální heslo disku, pak na nové, změní heslo disku a potom nastaví vaše přihlašovací heslo tak, aby odpovídalo. Bez šifrování disku změní jen vaše přihlašovací heslo. Pokud je změna přerušena, spusťte _Aktualizace > Heslo_ znovu: zeptá se na heslo, které nyní odemyká disk, dokončí změnu a nastaví vaše přihlašovací heslo na něj. Chcete-li změnit heslo jiného zašifrovaného disku, spusťte v terminálu `omarchy-drive-password`.

## Předání počítače, který jste už používali

Pokud svůj počítač předáváte někomu jinému, nemusíte ho přeinstalovat. Spusťte _Odebrat > Obnovení do továrního nastavení_ v nabídce Omarchy, pro potvrzení napište `reset`, na požádání zadejte heslo pro šifrování disku a restartujte. Tím se smaže každý uživatelský účet a vše v `/home`, zahodí se všechny balíčky a systémové změny, které jste od instalace provedli, a vymaže se identita počítače — síťová připojení, klíče hostitele, prostě všechno. Co naběhne, je průvodce nastavením z prvního spuštění, připravený, aby jeho nový majitel zadal své vlastní jméno, heslo a šifrovací heslo.

Funguje to tak, že obnoví výchozí snímek, který instalační program pořídí, takže je dostupné pouze na počítačích nainstalovaných z Omarchy ISO. A na disku nainstalovaném bez šifrování, jak to starší instalační programy umožňovaly, je obnovení smazáním, nikoli bezpečným vymazáním, takže pokud byla data citlivá, proveďte místo toho čistou instalaci.

## Sudo bez hesla

Někdy chcete, aby `sudo` přestalo žádat o heslo, nejčastěji když za vás AI agent dělá dlouhý kus systémové práce. _Nastavení > Zabezpečení > Sudo bez hesla_ se zeptá, na jak dlouho přístup povolit: **15 minut**, **1 hodina**, **1 den** nebo **Trvale**. Dokud je přístup aktivní, objeví se vedle ostatních indikátorů na panelu nabídky červená varovná ikona. Kliknutím na ni nebo opětovným spuštěním příkazu přístup vypnete. Můžete také zadat vlastní počet minut (od 1 do 1440) pomocí `omarchy-sudo-passwordless 30`, nebo použít `omarchy-sudo-passwordless permanent`.

Časově omezený přístup automaticky vyprší, a to i okamžitě po probuzení z pozastavení, které překročilo lhůtu. Restartování počítače ho ukončí předčasně. Trvalý přístup přežije restarty a zůstane povolený, dokud ho nevypnete.

Aktualizace nebo odebrání balíčku nastavení Omarchy ukončí každé dočasné oprávnění dříve, než se změní jeho podpora vypršení platnosti. Pokud příkaz ohlásí chybu autorizace nebo čištění, vyřešte ji, než se pokusíte povolit další oprávnění; chyba neznamená, že přístup bez hesla není aktivní.

Buďte v tomto ohledu střízliví: dokud je to zapnuté, cokoli běžící pod vaším uživatelem může dělat cokoli jako root, aniž by se to ptalo. To je celý smysl, a také celé riziko.

## Přihlášení bez hesla

Některé počítače se musí spustit, aniž by tam někdo byl a zadal heslo disku: vzdálený počítač, domácí server nebo počítač, který jste předali agentovi. _Nastavení > Zabezpečení > Přihlášení bez hesla_ vloží klíč, který odemyká disk, do spouštěcího obrazu, takže počítač nabootuje rovnou na vaši plochu, pro **Příští spuštění**, **Příští 3 spuštění** nebo **Vždy**. Probouzení z režimu spánku také přestane žádat o vaše heslo. Spusťte to znovu, abyste to vypnuli, čímž se klíč z disku odstraní.

Dokud je to zapnuté, šifrování už počítač nechrání před někým, kdo si ho vezme: klíč cestuje s ním. Zapínejte to jen na tak dlouho, jak to potřebujete.

## Podpisové klíče

Veřejný klíč pro všechny podpisy ISO a balíček repozitáře Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ověřit na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balíček `omarchy/omarchy-keyring` ho také obsahuje a bude použit k bezproblémovému zavedení případných aktualizací.

Podpis pro kterékoli vydání ISO najdete přidáním `.sig` k jeho URL, například `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` nebo `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
