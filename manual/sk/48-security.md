# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžeš používať na _skutočnú prácu_ v _skutočnom svete_. Kde strata notebooku nemôže viesť k bezpečnostnej núdzovej situácii. Takže tu je, čo robíme:

1. *Šifrovanie celého disku je vždy zapnuté*: Toto je najdôležitejší krok k zabezpečeniu fyzickej ochrany tvojich údajov. Ak sa tvoj počítač stratí alebo ti ho ukradnú, údaje sú plne šifrované pomocou štandardného LUKS (Linux Unified Key Setup).
2. *Firewall je predvolene zapnutý*: Všetka prichádzajúca prevádzka je predvolene blokovaná, s niekoľkými výnimkami: port 53317 pre [LocalSend](https://localsend.org/); DNS dotazy na vlastný resolver počítača na adrese Docker bridge (172.17.0.1), prijímané z rozsahov súkromných adries, ktoré Docker prideľuje svojim kontajnerom; a multicast DNS (port 5353), ktorý umožňuje tlačiarňam a iným zariadeniam v tvojej sieti nájsť sa navzájom a zároveň tam oznamuje názov tvojho počítača. Okrem toho firewall zachováva štandardné povolenia UFW pre ping, získanie adresy z tvojho routera (DHCP) a zisťovanie UPnP. Dokonca aj ssh je vypnuté, kým ho nezapneš cez _Nastavenie > Bezpečnosť > SSHD_, čo autorizuje tvoj SSH kľúč, vypne prihlasovanie heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti brute force). Prístup k Dockeru dokonca uzamykáme pomocou nastavenia [ufw-docker](https://github.com/chaifeng/ufw-docker), aby sme zabránili tomu, aby boli tvoje kontajnery náhodou vystavené svetu.
3. *Arch má vždy najnovšie aktualizácie*: Arch, základná distribúcia, na ktorej je Omarchy postavené, je distribúcia s priebežnými aktualizáciami. To znamená, že akákoľvek bezpečnostná zraniteľnosť, ktorá je objavená a opravená v akomkoľvek balíku, je rýchlo dostupná na inštaláciu pomocou `omarchy-update`. Týmto spôsobom vždy používaš najnovšie, najbezpečnejšie verzie všetkého.
4. *Omarchy spravuje vlastné balíky a zrkadlo*: Omarchy sa predvolene spolieha iba na balíky z vlastných repozitárov Archu core/extra/multilib (na ARM počítačoch z Arch Linux ARM) a zo svojho vlastného Omarchy Package Repository. Softvér môžeš inštalovať priamo z AUR, ale základná inštalácia to nerobí — z AUR čerpá len niekoľko voliteľných inštalácií, ako sú prehliadače tretích strán.
5. *Cloudflare nás chráni pred DDoS*: Distribučná infraštruktúra Omarchy — ISO súbory, balíky Omarchy, Arch zrkadlo — je chránená za mohutným DDoS štítom Cloudflare a hostovaná na ich CDN. To poskytuje vynikajúcu dostupnosť.

## Zmena tvojich hesiel

Na šifrovanej inštalácii máš dve heslá: jedno, ktoré odomyká disk pri štarte, a druhé, ktorým sa prihlasuješ a používaš `sudo`. Nastavenie ich nastaví ako rovnaké. _Aktualizácia > Heslo_ v menu Omarchy zmení obe naraz, takže zostanú rovnaké: požiada o aktuálne heslo disku, potom o nové, zmení heslo disku a potom nastaví tvoje prihlasovacie heslo tak, aby sa zhodovalo. Bez šifrovania disku zmení len tvoje prihlasovacie heslo. Ak sa zmena preruší, spusti znova _Aktualizácia > Heslo_: požiada o heslo, ktoré teraz odomyká disk, dokončí zmenu a nastaví naň tvoje prihlasovacie heslo. Ak chceš zmeniť heslo iného šifrovaného disku, spusti v termináli `omarchy-drive-password`.

## Odovzdanie počítača, ktorý si už používal

Ak odovzdávaš svoj počítač niekomu inému, nemusíš ho preinštalovať. Spusti _Odstrániť > Obnovenie do výrobných nastavení_ v menu Omarchy, napíš `reset` na potvrdenie, zadaj heslo šifrovania disku, ak budeš vyzvaný, a reštartuj. To vymaže každý používateľský účet a všetko v `/home`, zahodí všetky balíky a systémové zmeny, ktoré si urobil od inštalácie, a vymaže identitu počítača — sieťové pripojenia, host kľúče, všetko. Čo sa vráti, je sprievodca nastavením z prvého spustenia, pripravený pre nového majiteľa, aby zadal vlastné meno a heslo, ktoré zároveň odomkne disk, ak je šifrovaný.

Funguje to obnovením základnej snímky, ktorú inštalátor vytvorí, takže je dostupné len na počítačoch nainštalovaných z Omarchy ISO. A na disku nainštalovanom bez šifrovania, ako to umožňovali staršie inštalátory, je reset vymazaním, nie bezpečným prepísaním, takže ak boli údaje citlivé, urob namiesto toho čerstvú inštaláciu.

## Sudo bez hesla

Niekedy chceš, aby `sudo` prestalo pýtať heslo, najčastejšie keď AI agent pre teba robí dlhý úsek systémovej práce. _Nastavenie > Bezpečnosť > Sudo bez hesla_ sa opýta, ako dlho povoliť prístup: **15 minút**, **1 hodina**, **1 deň** alebo **Natrvalo**. Kým je prístup aktívny, vedľa ostatných indikátorov na paneli menu sa zobrazí červená varovná ikona. Klikni na ňu alebo znova spusti príkaz, aby si prístup vypol. Môžeš tiež zadať vlastný počet minút (od 1 do 1440) pomocou `omarchy-sudo-passwordless 30` alebo použiť `omarchy-sudo-passwordless permanent`.

Časovaný prístup vyprší automaticky, vrátane okamžite po obnovení z režimu spánku, ktorý prekročil termín. Reštartovanie počítača ho ukončí skôr. Trvalý prístup prežije reštarty a zostane zapnutý, kým ho nevypneš.

Aktualizácia alebo odstránenie balíka nastavení Omarchy ukončí akékoľvek dočasné povolenie skôr, ako sa zmení jeho podpora vypršania. Ak príkaz nahlási chybu autorizácie alebo čistenia, vyrieš ju pred pokusom o povolenie ďalšieho povolenia; chyba neznamená, že prístup bez hesla nie je aktívny.

Maj v tomto jasno: kým je to zapnuté, čokoľvek bežiace pod tvojím používateľom môže ako root urobiť čokoľvek bez opýtania. To je celý zmysel a zároveň celé riziko.

## Prihlásenie bez hesla

Niektoré počítače musia štartovať bez toho, aby tam niekto zadával heslo disku: vzdialený počítač, domáci server alebo počítač, ktorý si odovzdal agentovi. _Nastavenie > Bezpečnosť > Prihlásenie bez hesla_ umiestni kľúč, ktorý odomyká disk, do zavádzacieho obrazu, takže počítač nabootuje priamo na tvoju pracovnú plochu, pre **Najbližšie spustenie**, **Najbližšie 3 spustenia** alebo **Vždy**. Prebudenie zo spánku tiež prestane pýtať tvoje heslo. Spusti to znova, aby si to vypol, čo odstráni kľúč z disku.

Kým je to zapnuté, šifrovanie už počítač nechráni pred niekým, kto ho vezme: kľúč cestuje s ním. Zapni to len na tak dlho, ako to potrebuješ.

## Podpisové kľúče

Verejný kľúč pre všetky podpisy ISO a balíky repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overiť na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balík `omarchy/omarchy-keyring` ho tiež obsahuje a bude použitý na bezproblémové zavedenie prípadných aktualizácií.

Podpis pre akékoľvek vydanie ISO nájdeš pridaním `.sig` k jeho URL, ako `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
