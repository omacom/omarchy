# Napájanie, spánok a hibernácia

Táto kapitola popisuje, ako vaše zariadenie šetrí energiu: profil napájania, v ktorom beží, režim spánku (spánok, pri ktorom vaša relácia zostáva v pamäti) a hibernáciu (vaša relácia sa uloží na disk a zariadenie sa vypne). Režim spánku je predvolene zapnutý. Hibernácia sa nastavuje jediným príkazom. Ak sa niektorý z nich na vašom hardvéri nespráva správne, môžete ho vypnúť.

### Profily napájania

Profil napájania vyvažuje výkon voči výdrži batérie. Na laptope si Omarchy pamätá váš profil osobitne pre napájanie zo siete a pre prevádzku na batériu a prepína medzi nimi, keď napájanie pripojíte a odpojíte. Predvolene to znamená výkon pri napájaní zo siete a vyvážený režim na batériu.

Najrýchlejší spôsob, ako ho zmeniť, je panel napájania v hornej lište (`Super + Ctrl + P`), ktorý zobrazuje profily, ktoré vaše zariadenie ponúka. Ak má váš laptop kláves výkonu, cyklicky medzi nimi prepína. Na podporovaných laptopoch nastavuje aj limit nabíjania, s dobitím na 100 % pre prípad, keď cestujete.

![Panel napájania zobrazujúci nabíjanie batérie, jej stav, históriu batérie za jeden deň a tri profily napájania](images/power-panel.webp)

Z terminálu:

| Príkaz | Čo robí |
| --- | --- |
| `omarchy powerprofiles list` | Zobrazí profily, ktoré vaše zariadenie ponúka |
| `omarchy powerprofiles set autodetect power-saver` | Nastaví profil pre stav, v ktorom sa práve nachádzate |
| `omarchy powerprofiles set battery power-saver` | Nastaví profil pre stav podľa názvu bez toho, aby ste čokoľvek odpájali |

Čokoľvek si vyberiete, to dostanete aj nabudúce, keď budete v tomto stave.

Na zariadení s veľmi malým množstvom pamäte alebo na zariadení, ktoré má dať všetko, čo má, jednej úlohe, môžete Omarchy prevádzkovať úplne bez hornej lišty, panelov a animácií. Pozri [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Prepnutie režimu spánku

Režim spánku nájdete v systémovej ponuke, v časti _System_ v ponuke Omarchy alebo pomocou `Super + Esc`. Zatvorenie veka laptopu pri prevádzke na batériu ho tiež uspí (čo veko robí pri pripojenom napájaní, pozri v časti [monitory](34-monitors.md#extending-and-mirroring-laptop-displays)).

Ak režim spánku na vašom zariadení nefunguje spoľahlivo, spustite v termináli `omarchy toggle suspend`, čím túto možnosť skryjete zo systémovej ponuky. Rovnaký príkaz ju vráti späť.

### Prepnutie hibernácie

Hibernácia nie je nastavená, kým o ňu nepožiadate:

1. Uistite sa, že máte dostatok miesta na disku. Hibernácia vytvorí na vašom zavádzacom disku zväzok `/swap` vo veľkosti vašej RAM, takže na zariadení s 32GB na to budete vždy potrebovať viac než 32GB voľného miesta.
2. Spustite v termináli `omarchy hibernation setup`.
3. Vyhľadajte možnosť hibernácie v systémovej ponuke (_System_ alebo `Super + Esc`) a vyskúšajte, či na vašom systéme funguje spoľahlivo.

Ak nefunguje, znova ju odstráňte pomocou `omarchy hibernation remove`.

Hibernácia funguje s oboma zavádzačmi (systemd-boot alebo Limine), ale nie vtedy, keď je zapnutý [Secure Boot](49-security.md#secure-boot), a nie je dostupná na Macoch s Apple Silicon.

### NVIDIA DGX Spark a ďalšie zariadenia GB10

Na zariadeniach NVIDIA GB10, ako sú DGX Spark a ASUS Ascent GX10, sú režim spánku a hibernácia vypnuté, rovnako ako v NVIDIA DGX OS, pretože sa zatiaľ nepreukázalo, že spánok na tomto hardvéri funguje. Prepnutie režimu spánku ani nastavenie hibernácie sa tam neuplatňujú.

Ak chcete spánok napriek tomu znova zapnúť, odstráňte `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` pomocou `sudo rm`. Režim spánku sa potom vráti do ponuky a hibernáciu môžete nastaviť ako na iných zariadeniach. Spustenie `sudo omarchy apply hardware --install-user "$USER"` súbor vráti späť.
