# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžete používať na _Skutočnú prácu_ v _Skutočnom svete_. Kde strata notebooku nemôže viesť k bezpečnostnej núdzi. Takže tu je, čo robíme:

1. *Šifrovanie celého disku je predvolene zapnuté*: Toto je najdôležitejší krok k zabezpečeniu fyzickej ochrany vašich údajov. Ak sa váš počítač stratí alebo ho ukradnú, údaje sú úplne šifrované pomocou štandardného LUKS (Linux Unified Key Setup). Inštalátor vám umožňuje vzdať sa toho pri strojoch na vyhodenie (pozri [Začíname](02-getting-started.md)); inštalácia bez šifrovania nemá nič z tejto ochrany a ktokoľvek, kto drží disk, si ho môže prečítať.
2. *Firewall je predvolene povolený*: Všetka prichádzajúca prevádzka je predvolene blokovaná, s niekoľkými výnimkami: port 53317 pre [LocalSend](https://localsend.org/); DNS dopyty na vlastný resolver počítača na adrese Docker bridge (172.17.0.1), prijímané z rozsahov súkromných adries, ktoré Docker dáva svojim kontajnerom; a multicast DNS (port 5353), ktorý umožňuje tlačiarňam a iným zariadeniam vo vašej sieti nájsť sa navzájom a zároveň tam ohlasuje názov vášho počítača. Okrem nich si firewall zachováva štandardné povolenia UFW pre ping, získanie adresy z vášho routera (DHCP) a vyhľadávanie UPnP. Dokonca aj ssh je vypnuté, kým ho nezapnete cez _Nastavenie > Bezpečnosť > SSHD_, čo autorizuje váš SSH kľúč, vypne prihlásenia heslom a až potom otvorí port 22 (obmedzený rýchlosťou proti brute force). Dokonca uzamykáme prístup k Dockeru pomocou nastavenia [ufw-docker](https://github.com/chaifeng/ufw-docker), aby sme zabránili tomu, aby boli vaše kontajnery náhodou vystavené svetu.
3. *Arch má vždy najnovšie aktualizácie*: Arch, základná distribúcia, na ktorej je Omarchy postavené, je rolling distribúcia. To znamená, že akákoľvek bezpečnostná zraniteľnosť, ktorá sa objaví a opraví v akomkoľvek balíku, je rýchlo dostupná na inštaláciu pomocou `omarchy-update`. Takto máte vždy spustené najnovšie, najbezpečnejšie verzie všetkého.
4. *Omarchy udržiava svoje vlastné balíky a mirror*: Omarchy sa predvolene spolieha len na balíky z vlastných repozitárov Arch core/extra/multilib (Arch Linux ARM na ARM strojoch, plus Asahi ALARM na Apple Silicon) a na svoj vlastný Omarchy Package Repository. Softvér môžete inštalovať priamo z AUR, ale základná inštalácia to nerobí — len niekoľko voliteľných inštalácií, ako sú prehliadače tretích strán, čerpá z AUR.
5. *Cloudflare nás chráni pred DDoS*: Infraštruktúra distribúcie Omarchy — ISO, balíky Omarchy, Arch mirror — je chránená za impozantným DDoS štítom Cloudflare a hostovaná na ich CDN. To poskytuje vynikajúcu dostupnosť.

## Zmena vašich hesiel

Na šifrovanej inštalácii máte dve heslá: jedno, ktoré odomyká disk pri štarte, a jedno, ktorým sa prihlasujete a používate `sudo`. Nastavenie ich robí rovnakými. _Aktualizácia > Heslo_ v menu Omarchy mení obe naraz, takže zostanú rovnaké: požiada o aktuálne heslo disku, potom o nové, zmení heslo disku a potom nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo. Bez šifrovania disku zmení len vaše prihlasovacie heslo. Ak sa zmena preruší, spustite _Aktualizácia > Heslo_ znova: požiada o heslo, ktoré teraz odomyká disk, dokončí zmenu a nastaví k nemu vaše prihlasovacie heslo. Na zmenu hesla iného šifrovaného disku spustite v termináli `omarchy-drive-password`.

## Odovzdanie počítača, ktorý ste už používali

Ak odovzdávate svoj počítač niekomu inému, nemusíte ho preinštalovať. Spustite _Odstrániť > Obnovenie do továrenských nastavení_ v menu Omarchy, napíšte `reset` na potvrdenie, zadajte svoje heslo šifrovania disku, ak vás o to požiada, a reštartujte. To vymaže každý používateľský účet a všetko v `/home`, zahodí všetky balíky a systémové zmeny, ktoré ste urobili od inštalácie, a vymaže identitu počítača — sieťové pripojenia, host kľúče a všetko. Čo sa vráti, je sprievodca nastavením z prvého spustenia, pripravený pre nového vlastníka, aby zadal svoje vlastné meno, heslo a heslo šifrovania.

Funguje to obnovením základného snímku, ktorý inštalátor vytvorí, takže je dostupné len na počítačoch nainštalovaných z Omarchy ISO. A na disku bez šifrovania je resetovanie vymazanie, nie bezpečné vymazanie, takže ak boli údaje citlivé, namiesto toho urobte čistú inštaláciu.

## sudo bez hesla

Niekedy chcete, aby `sudo` prestalo pýtať, najčastejšie keď za vás AI agent robí dlhý úsek systémovej práce. _Nastavenie > Bezpečnosť > sudo bez hesla_ sa opýta, ako dlho povoliť prístup: **15 minút**, **1 hodina**, **1 deň** alebo **Natrvalo**. Červená výstražná ikona sa objaví vedľa ostatných indikátorov v paneli menu, kým je prístup aktívny. Kliknite na ňu alebo spustite príkaz znova, aby ste prístup vypli. Môžete tiež zadať vlastný počet minút (od 1 do 1440) pomocou `omarchy-sudo-passwordless 30` alebo použiť `omarchy-sudo-passwordless permanent`.

Časovaný prístup automaticky vyprší, vrátane okamžite po obnovení z režimu spánku, ktorý prekročil termín. Reštartovanie počítača ho ukončí predčasne. Trvalý prístup prežije reštarty a zostane povolený, kým ho nezakážete.

Aktualizácia alebo odstránenie balíka nastavení Omarchy ukončí každé dočasné udelenie pred zmenou jeho podpory vypršania. Ak príkaz hlási chybu autorizácie alebo čistenia, vyriešte ju pred pokusom o povolenie ďalšieho udelenia; chyba neznamená, že prístup bez hesla je neaktívny.

Majte v tomto jasno: kým je to zapnuté, čokoľvek spustené ako váš používateľ môže robiť čokoľvek ako root bez opýtania. To je celý zmysel, a je to aj celé riziko.

## Podpisové kľúče

Verejný kľúč pre všetky podpisy ISO a balíky repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overiť na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balík `omarchy/omarchy-keyring` ho tiež obsahuje a bude použitý na bezproblémové zavedenie akýchkoľvek potenciálnych aktualizácií.

Podpis pre akékoľvek vydanie ISO nájdete pridaním `.sig` k jeho URL, ako napríklad `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
