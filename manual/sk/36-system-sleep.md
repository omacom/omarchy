# Spánok systému

Omarchy má pozastavenie predvolene zapnuté a hibernáciu hneď, ako je nastavená, ale ak máte na svojom počítači s niektorou z nich problémy, môžete ich vypnúť.

Na počítačoch s NVIDIA GB10, ako sú DGX Spark a ASUS Ascent GX10, sú pozastavenie a hibernácia vypnuté, rovnako ako v systéme NVIDIA DGX OS, pretože sa zatiaľ nepreukázalo, že spánok na tomto hardvéri funguje. Prepínač pozastavenia ani nastavenie hibernácie sa tam neuplatňujú. Ak chcete spánok znova zapnúť, odstráňte `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` pomocou `sudo rm`; položka Pozastaviť sa potom vráti do ponuky a hibernáciu bude možné nastaviť rovnako ako na iných počítačoch. Spustením `sudo omarchy apply hardware --install-user "$USER"` súbor vrátite späť.

### Profily napájania

Na notebooku si Omarchy pamätá váš profil napájania osobitne pre stav, keď je pripojený k napájaniu, a pre prevádzku na batériu a prepína medzi nimi podľa toho, či napájanie pripojíte alebo odpojíte. Predvolene to znamená výkon pri napájaní z AC a vyvážený režim na batériu.

Najrýchlejšie ho zmeníte cez panel napájania v hornom paneli (`Super + Ctrl + P`), ktorý zobrazí profily, ktoré váš počítač ponúka. Na podporovaných notebookoch nastavuje aj limit nabíjania, s dobitím na 100 %, keď cestujete.

To, čo váš počítač ponúka, zobrazíte pomocou `omarchy powerprofiles list` a profil, ktorý chcete pre stav, v ktorom sa práve nachádzate, nastavíte pomocou `omarchy powerprofiles set autodetect power-saver`. Ak chcete nastaviť druhý stav bez toho, aby ste čokoľvek odpájali, pomenujte ho priamo: `omarchy powerprofiles set battery power-saver`. Čokoľvek si vyberiete, dostanete znova, keď sa nabudúce ocitnete v danom stave.

### Prepnutie pozastavenia

Pozastavenie prepnete spustením `omarchy toggle suspend` z terminálu. Tým len zobrazíte/skryjete možnosť v ponuke _Systém_ (alebo `Super + Esc`) a potom môžete zistiť, či na vašom systéme funguje spoľahlivo. Ak nie, rovnakým príkazom ju môžete znova skryť.

### Prepnutie hibernácie

Hibernáciu nastavíte spustením `omarchy hibernation setup` z terminálu (nie je k dispozícii na Macoch s Apple Silicon). Hibernácia vytvorí na vašom zavádzacom disku podzväzok /swap s veľkosťou vašej fyzickej pamäte RAM, takže sa uistite, že máte dostatok voľného miesta. Na počítači s 32GB budete na tento zväzok vždy potrebovať viac ako 32GB voľného miesta. Hibernácia funguje so systemd-boot aj s Limine, ale nie vtedy, keď je zapnuté [Secure Boot](48-security.md#secure-boot).

Po nastavení uvidíte možnosť hibernácie v ponuke _Systém_ (alebo `Super + Esc`) a potom môžete zistiť, či na vašom systéme funguje spoľahlivo. Ak nie, môžete ju znova odstrániť spustením `omarchy hibernation remove`.
