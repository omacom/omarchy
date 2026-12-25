# Napájanie, spánok a hibernácia

Táto kapitola popisuje, ako váš počítač šetrí energiu: profil napájania, v ktorom beží, uspávanie (spánok, pri ktorom vaša relácia zostáva v pamäti) a hibernáciu (vaša relácia sa uloží na disk a počítač sa vypne). Uspávanie je predvolene zapnuté. Hibernáciu nastavíte jedným príkazom. Ak sa niečo z toho na vašom hardvéri správa zle, môžete to vypnúť.

### Profily napájania

Profil napájania vyvažuje výkon voči výdrži batérie. Na notebooku si Omarchy pamätá váš profil osobitne pre napájanie zo siete a pre prevádzku na batériu a prepína medzi nimi, keď ho pripojíte a odpojíte. Hneď po inštalácii to znamená výkon pri napájaní zo siete a vyvážený režim na batériu.

Najrýchlejšie ho zmeníte cez panel napájania v hornom paneli (`Super + Ctrl + P`), ktorý zobrazí profily, ktoré váš počítač ponúka. Na podporovaných notebookoch nastavuje aj limit nabíjania, s dobitím na 100% na cesty.

![Panel napájania zobrazujúci nabitie batérie, jej stav, históriu batérie za jeden deň a tri profily napájania](images/power-panel.webp)

Z terminálu:

| Command | What it does |
| --- | --- |
| `omarchy powerprofiles list` | Shows the profiles your machine offers |
| `omarchy powerprofiles set autodetect power-saver` | Sets the profile for the state you're currently in |
| `omarchy powerprofiles set battery power-saver` | Sets the profile for a state by name, without unplugging anything |

Čokoľvek si vyberiete, dostanete znova, keď budete nabudúce v danom stave.

Na počítači s veľmi malou pamäťou alebo na takom, ktorý má všetok svoj výkon venovať jednej úlohe, môžete Omarchy prevádzkovať úplne bez horného panela, panelov a animácií. Pozrite si [Minimálny režim](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Prepnutie uspávania

Uspávanie je v systémovej ponuke, v časti _Systém_ v ponuke Omarchy alebo cez `Super + Esc`. Zatvorenie veka notebooku pri prevádzke na batériu ho tiež uspí (pozrite si [monitory](34-monitors.md#extending-and-mirroring-laptop-displays), čo veko robí, keď ste pripojení k napájaniu).

Ak uspávanie na vašom počítači nefunguje spoľahlivo, spustite v termináli `omarchy toggle suspend`, čím túto možnosť skryjete zo systémovej ponuky. Tým istým príkazom ju vrátite späť.

### Prepnutie hibernácie

Hibernácia nie je nastavená, kým o ňu nepožiadate:

1. Uistite sa, že máte dostatok miesta na disku. Hibernácia vytvorí na vašom zavádzacom disku zväzok `/swap` s veľkosťou vašej RAM, takže na 32GB počítači budete na ňu vždy potrebovať viac ako 32GB voľného miesta.
2. Spustite v termináli `omarchy hibernation setup`.
3. Vyhľadajte možnosť hibernácie v systémovej ponuke (_Systém_ alebo `Super + Esc`) a overte, či na vašom systéme funguje spoľahlivo.

Ak nefunguje, znova ju odstráňte príkazom `omarchy hibernation remove`.

Hibernácia funguje s oboma zavádzačmi (systemd-boot aj Limine), ale nie, keď je zapnutý [Secure Boot](49-security.md#secure-boot), a nie je dostupná na Macoch s Apple Silicon.

### NVIDIA DGX Spark a ďalšie počítače GB10

Na počítačoch NVIDIA GB10, ako sú DGX Spark a ASUS Ascent GX10, sú uspávanie a hibernácia vypnuté, rovnako ako v DGX OS od spoločnosti NVIDIA, pretože sa zatiaľ nepreukázalo, že spánok na tomto hardvéri funguje. Prepínač uspávania ani nastavenie hibernácie sa tam neuplatňujú.

Ak chcete spánok napriek tomu znova zapnúť, odstráňte `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` príkazom `sudo rm`. Uspávanie sa potom vráti do ponuky a hibernáciu bude možné nastaviť ako na ostatných počítačoch. Spustením `sudo omarchy apply hardware --install-user "$USER"` súbor vrátite späť.
