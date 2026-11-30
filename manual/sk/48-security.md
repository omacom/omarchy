# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžete používať na _skutočnú prácu_ v _skutočnom svete_. Kde strata notebooku nemôže viesť k bezpečnostnej núdzi. Takže tu je, čo robíme:

1. *Úplné šifrovanie disku je vždy zapnuté*: Toto je najdôležitejší krok k zabezpečeniu fyzickej ochrany vašich údajov. Ak počítač stratíte alebo vám ho ukradnú, údaje sú úplne zašifrované pomocou štandardného LUKS (Linux Unified Key Setup).
2. *Firewall je predvolene zapnutý*: Všetka prichádzajúca prevádzka je predvolene blokovaná, s niekoľkými výnimkami: port 53317 pre [LocalSend](https://localsend.org/); DNS dotazy na vlastný resolver počítača na adrese Docker bridge (172.17.0.1), prijímané z rozsahov súkromných adries, ktoré Docker prideľuje svojim kontajnerom; a multicast DNS (port 5353), ktorý umožňuje tlačiarňam a iným zariadeniam vo vašej sieti nájsť sa navzájom a zároveň tam ohlasuje názov vášho počítača. Okrem toho firewall zachováva štandardné povolenia UFW pre ping, získanie adresy z vášho routera (DHCP) a zisťovanie UPnP. Dokonca aj ssh je vypnuté, kým ho nezapnete cez _Setup > Security > SSHD_, čo autorizuje váš SSH kľúč, vypne prihlasovanie heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti brute force). Dokonca obmedzujeme prístup k Dockeru pomocou nastavenia [ufw-docker](https://github.com/chaifeng/ufw-docker), aby sme zabránili tomu, aby boli vaše kontajnery náhodou vystavené svetu.
3. *Arch má vždy najnovšie aktualizácie*: Arch, základná distribúcia, na ktorej je Omarchy postavené, je rolling distribúcia. To znamená, že každá bezpečnostná zraniteľnosť, ktorá sa objaví a opraví v ktoromkoľvek balíku, je rýchlo k dispozícii na inštaláciu pomocou `omarchy-update`. Takto máte vždy spustené najnovšie, najbezpečnejšie verzie všetkého.
4. *Omarchy spravuje vlastné balíky a mirror*: Omarchy sa predvolene spolieha iba na balíky z vlastných repozitárov Arch core/extra/multilib (na ARM počítačoch Arch Linux ARM, plus Asahi ALARM na Apple Silicon) a na svoj vlastný Omarchy Package Repository. Softvér môžete inštalovať priamo z AUR, ale základná inštalácia to nerobí — z AUR čerpá len niekoľko voliteľných inštalácií, napríklad prehliadače tretích strán.
5. *Cloudflare nás chráni pred DDoS*: Distribučná infraštruktúra Omarchy — ISO súbory, balíky Omarchy, Arch mirror — je chránená za mohutným DDoS štítom Cloudflare a hostovaná na ich CDN. To poskytuje vynikajúcu dostupnosť.

## Zmena vašich hesiel

Na zašifrovanej inštalácii máte dve heslá: jedno, ktoré odomyká disk pri štarte, a druhé, ktorým sa prihlasujete a používate `sudo`. Nastavenie ich urobí rovnakými. _Update > Password_ v menu Omarchy zmení obe naraz, takže zostanú rovnaké: požiada o aktuálne heslo disku, potom o nové, zmení heslo disku a potom nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo. Bez šifrovania disku zmení len vaše prihlasovacie heslo. Ak sa zmena preruší, spustite _Update > Password_ znova: požiada o heslo, ktoré teraz odomyká disk, dokončí zmenu a nastaví k nemu vaše prihlasovacie heslo. Ak chcete zmeniť heslo iného zašifrovaného disku, spustite v termináli `omarchy-drive-password`.

## Odovzdanie počítača, ktorý ste už používali

Ak počítač odovzdávate niekomu inému, nemusíte ho preinštalovať. Spustite _Remove > Factory Reset_ v menu Omarchy, napíšte `reset` na potvrdenie, zadajte heslo šifrovania disku, ak budete požiadaní, a reštartujte. Tým sa vymažú všetky používateľské účty a všetko v `/home`, zahodia sa všetky balíky a systémové zmeny, ktoré ste od inštalácie urobili, a vymaže sa identita počítača — sieťové pripojenia, host keys a všetko. Čo sa spustí, je sprievodca nastavením z prvého štartu, pripravený pre nového majiteľa, aby zadal svoje vlastné meno, heslo a heslo šifrovania.

Funguje to obnovením základného snapshotu, ktorý inštalátor vytvorí, takže je k dispozícii iba na počítačoch nainštalovaných z Omarchy ISO. A na disku nainštalovanom bez šifrovania, ako to umožňovali staršie inštalátory, je reset vymazaním, nie bezpečným zmazaním, takže ak boli údaje citlivé, namiesto toho urobte čerstvú inštaláciu.

## Bezheslové sudo

Niekedy chcete, aby `sudo` prestalo pýtať heslo, najčastejšie keď AI agent pre vás robí dlhý úsek systémovej práce. _Setup > Security > Passwordless Sudo_ sa spýta, ako dlho povoliť prístup: **15 minút**, **1 hodina**, **1 deň** alebo **Natrvalo**. Kým je prístup aktívny, vedľa ostatných indikátorov na paneli menu sa zobrazí červená výstražná ikona. Kliknite na ňu alebo znova spustite príkaz, aby ste prístup vypli. Môžete tiež zadať vlastný počet minút (od 1 do 1440) pomocou `omarchy-sudo-passwordless 30` alebo použiť `omarchy-sudo-passwordless permanent`.

Časovaný prístup vyprší automaticky, vrátane okamžite po obnovení z režimu spánku, ktorý prekročil termín. Reštartovanie počítača ho ukončí predčasne. Trvalý prístup prežije reštarty a zostane zapnutý, kým ho nevypnete.

Aktualizácia alebo odstránenie balíka nastavení Omarchy ukončí každé dočasné povolenie predtým, než sa zmení jeho podpora vypršania. Ak príkaz ohlási chybu autorizácie alebo čistenia, vyriešte ju predtým, než sa pokúsite povoliť ďalšie povolenie; chyba neznamená, že bezheslový prístup nie je aktívny.

Buďte v tomto triezvi: kým je to zapnuté, čokoľvek spustené pod vaším používateľom môže urobiť čokoľvek ako root bez opýtania. To je celý zmysel a zároveň celé riziko.

## Bezheslové prihlásenie

Niektoré počítače musia naštartovať bez toho, aby tam niekto zadával heslo disku: vzdialený počítač, domáci server alebo počítač, ktorý ste odovzdali agentovi. _Setup > Security > Passwordless Login_ vloží kľúč, ktorý odomyká disk, do zavádzacieho obrazu, takže počítač naštartuje priamo na vašu pracovnú plochu, pre **Nasledujúci štart**, **Nasledujúce 3 štarty** alebo **Vždy**. Prebudenie zo spánku tiež prestane pýtať vaše heslo. Spustite to znova, aby ste to vypli, čo odstráni kľúč z disku.

Kým je to zapnuté, šifrovanie už nechráni počítač pred niekým, kto ho vezme: kľúč cestuje s ním. Zapnite to len na tak dlho, ako to potrebujete.

## Podpisové kľúče

Verejný kľúč pre všetky podpisy ISO a balík repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overiť na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balík `omarchy/omarchy-keyring` ho tiež obsahuje a použije sa na bezproblémové zavedenie prípadných aktualizácií.

Podpis pre každé vydanie ISO nájdete pridaním `.sig` k jeho URL, napríklad `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
