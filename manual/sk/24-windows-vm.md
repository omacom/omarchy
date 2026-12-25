# Windows VM

Keď existuje program pre Windows, ktorý absolútne musíte mať, napríklad Microsoft Office, môžete Windows 11 spustiť vo virtuálnom počítači (VM) priamo na vašej pracovnej ploche Omarchy. Je určený na bežné aplikácie: neexistuje žiadny GPU passthrough, takže nie je vhodný na hranie hier ani strih videa. Je k dispozícii na počítačoch x86_64 a aarch64 (inštaluje Windows 11 on Arm na aarch64, vrátane počítačov Apple Silicon Mac s Omarchy).

## Inštalácia

Skôr než začnete, skontrolujte dve veci:

- **Virtualizácia.** Váš počítač potrebuje KVM, virtualizáciu zabudovanú v Linuxe, ktorú podporuje väčšina počítačov. Na x86_64 je niekedy vypnutá v BIOS; na aarch64 sa Linux musí spúšťať s prístupom k režimu hypervízora (EL2). Inštalátor vám povie, ak KVM nie je k dispozícii.
- **Miesto na disku.** Potrebujete toľko, koľko pridelíte Windows, plus približne 10GB na samotný obraz.

Potom:

1. V ponuke Omarchy (`Super + Space`) vyberte _Install > Windows_.
2. Odpovedzte, koľko RAM, koľko jadier CPU a koľko miesta na disku chcete odovzdať (64GB alebo viac je rozumné minimum).
3. Vyberte používateľské meno a heslo pre Windows. Nechajte ich prázdne a dostanete `docker` / `admin`.
4. Počkajte na stiahnutie. 10-15 minút je normálne a priebeh môžete sledovať v prehliadači na `http://127.0.0.1:8006`. Prehliadač si pred otvorením konzoly vyžiada rovnaké používateľské meno a heslo.

![Pracovná plocha Windows s otvoreným Outlookom, spustená v okne na Omarchy](images/windows-vm.webp)

## Používanie

Po nainštalovaní spustite _Windows_ z ponuky Omarchy (`Super + Space`). Tým sa VM spustí, ak ešte nebeží, a pripojí vás k nemu na celú obrazovku cez RDP, vlastný protokol vzdialenej pracovnej plochy Windows. Pri studenom štarte mu dajte 15-30 sekúnd.

Relácia prenáša zvuk, váš mikrofón a zdieľanú schránku, takže kopírovanie textu medzi Linuxom a Windows jednoducho funguje. Rozlíšenie sa prispôsobuje vášmu oknu a Omarchy odovzdáva škálovanie vášho displeja, takže to na HiDPI obrazovke nie je rozmazaný neporiadok.

Keď okno zatvoríte, VM sa automaticky vypne. Ak ho radšej chcete nechať bežať, povedzme, že tam máte niečo, čo si ďalej pracuje, spustite ho namiesto toho pomocou `omarchy windows vm launch --keep-alive`.

Zvyšné ovládacie prvky sú na rovnakom príkaze:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Zdieľanie súborov

Adresár `~/Windows` vo vašom domovskom adresári sa automaticky zdieľa s VM. Ak chcete, aby boli súbory prístupné pre Windows, umiestnite ich tam. Vlastný virtuálny disk VM sa nachádza v `~/.windows`.

Windows sa nedostane k ničomu inému vo vašom súborovom systéme, takže ste v bezpečí pred všetkým škodlivým na strane Windows. Ani nič vo vašej sieti sa nedostane k Windows: jeho porty odpovedajú len na localhost a webová konzola na porte 8006 žiada používateľské meno a heslo Windows, takže iný lokálny účet nemôže VM ovládať.

Oba priečinky môžu byť symlinky na adresáre, ktoré vlastníte, čo sa hodí, keď chcete mať virtuálny disk na väčšej jednotke. Inštalátor meria voľné miesto na súborovom systéme, ktorý skutočne obsahuje `~/.windows`. Uchovávajte ich ako dva samostatné adresáre a nevkladajte jeden do druhého: odstránenie vyprázdni adresár disku a ponechá zdieľaný adresár a Omarchy odmietne čokoľvek odstrániť, ak ich nedokáže rozlíšiť.

## Licencovanie

Nainštalovaná verzia je Windows 11 Pro, neaktivovaná. Na používanie uzamknutých funkcií budete potrebovať vlastný licenčný kľúč.

Ak bol tento počítač dodaný s Windows, OEM kľúč je stále vo firmvéri aj po nainštalovaní Omarchy. Vypíšete ho pomocou `omarchy windows key`. Tento kľúč je viazaný na tento počítač. Aktivuje Windows preinštalovaný na tomto hardvéri, ale VM zvyčajne neaktivuje.

## Zmena alebo odstránenie

Ak chcete neskôr zmeniť pridelenie prostriedkov, spustite v termináli `omarchy windows vm install`, čím sa konfigurácia VM prepíše podľa vašich odpovedí.

Súbor Docker Compose VM sa nachádza v `/var/lib/omarchy/windows/docker-compose.yml` a vlastní ho root, takže proces bežiaci pod vaším účtom ho nemôže prepísať. Ak ho potrebujete upraviť ručne (napríklad na pripojenie USB zariadenia), upravte ho pomocou `sudo` a všetky možnosti si pozrite v [projekte Dockur Windows](https://github.com/dockur/windows).

Ak sa chcete zbaviť celej veci, použite _Remove > Windows_ v ponuke Omarchy. Tým sa odstráni disk VM v `~/.windows` a všetko nainštalované vnútri Windows, takže si najprv skopírujte z VM všetko, čo potrebujete. Váš zdieľaný priečinok `~/Windows` zostane nedotknutý.
