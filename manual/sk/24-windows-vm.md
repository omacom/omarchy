# Windows VM

Keď existuje program pre Windows, ktorý bezpodmienečne musíte mať, ako napríklad Microsoft Office, môžete Windows 11 spustiť vo virtuálnom počítači (VM) priamo na svojej pracovnej ploche Omarchy. Je určený na bežné aplikácie: nepodporuje GPU passthrough, takže nie je vhodný na hranie hier ani na strih videa. Je dostupný iba na počítačoch s architektúrou x86_64.

## Inštalácia

Skôr než začnete, skontrolujte dve veci:

- **Virtualizácia.** Váš počítač potrebuje KVM, virtualizáciu zabudovanú v Linuxe, ktorú podporuje väčšina počítačov. Niekedy je vypnutá v BIOSe a inštalátor vám povie, ak je to tak.
- **Miesto na disku.** Potrebujete toľko, koľko pridelíte Windowsu, plus približne 10GB na samotný obraz.

Potom:

1. Vyberte _Install > Windows_ z ponuky Omarchy (`Super + Space`).
2. Odpovedzte, koľko RAM, koľko jadier CPU a koľko miesta na disku mu chcete prideliť (64GB alebo viac je rozumné minimum).
3. Vyberte si používateľské meno a heslo pre Windows. Ak ich necháte prázdne, dostanete `docker` / `admin`.
4. Počkajte na stiahnutie. 10-15 minút je normálne a priebeh môžete sledovať v prehliadači na `http://127.0.0.1:8006`. Prehliadač si pred otvorením konzoly vypýta rovnaké používateľské meno a heslo.

![Pracovná plocha Windowsu s otvoreným Outlookom, spustená v okne na Omarchy](images/windows-vm.webp)

## Používanie

Po nainštalovaní spustite _Windows_ z ponuky Omarchy (`Super + Space`). Tým sa VM spustí, ak ešte nebeží, a pripojí vás k nemu na celú obrazovku cez RDP, vlastný protokol vzdialenej pracovnej plochy Windowsu. Pri studenom štarte mu dajte 15-30 sekúnd.

Relácia prenáša zvuk, váš mikrofón a zdieľanú schránku, takže kopírovanie textu medzi Linuxom a Windowsom jednoducho funguje. Rozlíšenie sa prispôsobuje vášmu oknu a Omarchy prenáša aj škálovanie vášho displeja, takže na HiDPI obrazovke to nie je rozmazaná katastrofa.

Keď okno zatvoríte, VM sa automaticky vypne. Ak ho radšej chcete nechať bežať, povedzme že tam máte niečo, čo má ďalej pracovať, spustite ho namiesto toho príkazom `omarchy windows vm launch --keep-alive`.

Zvyšné ovládacie prvky sú na tom istom príkaze:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Zdieľanie súborov

Adresár `~/Windows` vo vašom domovskom adresári sa automaticky zdieľa s VM. Ak chcete, aby boli súbory prístupné pre Windows, umiestnite ich tam. Vlastný virtuálny disk VM sa nachádza v `~/.windows`.

Windows sa nedostane k ničomu inému vo vašom súborovom systéme, takže ste v bezpečí pred všetkým škodlivým na strane Windowsu. Ani nič vo vašej sieti sa nedostane k Windowsu: jeho porty odpovedajú iba na localhost a webová konzola na porte 8006 si pýta používateľské meno a heslo pre Windows, takže iný lokálny účet nemôže VM ovládať.

Oba priečinky môžu byť symlinky na adresáre, ktoré vlastníte, čo sa hodí, keď chcete mať virtuálny disk na väčšom disku. Inštalátor meria voľné miesto na súborovom systéme, na ktorom sa `~/.windows` skutočne nachádza. Ponechajte ich ako dva samostatné adresáre a nevkladajte jeden do druhého: odstránenie vyprázdni adresár disku a ponechá zdieľaný adresár, a Omarchy odmietne čokoľvek odstrániť, ak ich nedokáže od seba rozoznať.

## Licencovanie

Nainštalovaná verzia je Windows 11 Pro, neaktivovaná. Na používanie funkcií, ktoré vyžadujú licenciu, budete potrebovať vlastný licenčný kľúč.

Ak sa tento počítač dodával s Windowsom, OEM kľúč je stále vo firmvéri aj po nainštalovaní Omarchy. Vypíšete ho príkazom `omarchy windows key`. Tento kľúč je viazaný na tento počítač. Aktivuje Windows preinštalovaný na tomto hardvéri, ale VM zvyčajne neaktivuje.

## Zmena alebo odstránenie

Ak chcete neskôr zmeniť pridelenie prostriedkov, spustite v termináli `omarchy windows vm install`, čím sa konfigurácia VM prepíše podľa vašich odpovedí.

Súbor Docker Compose pre VM sa nachádza na `/var/lib/omarchy/windows/docker-compose.yml` a vlastní ho root, takže proces bežiaci pod vaším účtom ho nemôže prepísať. Ak ho potrebujete upraviť ručne (napríklad na pripojenie USB zariadenia), upravte ho pomocou `sudo` a všetky možnosti si pozrite v [projekte Dockur Windows](https://github.com/dockur/windows).

Ak sa chcete zbaviť celej veci, použite _Remove > Windows_ z ponuky Omarchy. Tým sa odstráni disk VM v `~/.windows` a všetko nainštalované vo vnútri Windowsu, takže si najprv z VM skopírujte všetko, čo potrebujete. Váš zdieľaný priečinok `~/Windows` zostane nedotknutý.
