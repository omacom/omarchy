# Napájení, spánek a hibernace

Tato kapitola popisuje, jak váš počítač šetří energii: profil napájení, ve kterém běží, uspání (spánek, při kterém vaše relace zůstává v paměti) a hibernaci (vaše relace se uloží na disk a počítač se vypne). Uspání je ve výchozím nastavení zapnuté. Hibernaci nastavíte jedním příkazem. Pokud se některé z toho na vašem hardwaru chová špatně, můžete to vypnout.

### Profily napájení

Profil napájení představuje kompromis mezi výkonem a výdrží baterie. Na notebooku si Omarchy pamatuje váš profil zvlášť pro provoz ze sítě a pro provoz na baterii a při připojení a odpojení napájení mezi nimi přepíná. Ve výchozím nastavení to znamená výkon při napájení ze sítě a vyvážený režim na baterii.

Nejrychleji to změníte v panelu napájení v horní liště (`Super + Ctrl + P`), kde jsou uvedeny profily, které váš počítač nabízí. Na podporovaných noteboocích tam také nastavíte limit nabíjení, s dobitím na 100 % pro případ, že cestujete.

![Panel napájení zobrazující nabití baterie, její stav, den historie baterie a tři profily napájení](images/power-panel.webp)

Z terminálu:

| Command | What it does |
| --- | --- |
| `omarchy powerprofiles list` | Zobrazí profily, které váš počítač nabízí |
| `omarchy powerprofiles set autodetect power-saver` | Nastaví profil pro stav, ve kterém se právě nacházíte |
| `omarchy powerprofiles set battery power-saver` | Nastaví profil pro stav podle názvu, aniž byste museli cokoli odpojovat |

Ať vyberete cokoli, při příštím návratu do daného stavu se vám vrátí právě to.

Na počítači s velmi malým množstvím paměti, nebo na takovém, který má veškerý svůj výkon věnovat jedinému úkolu, můžete Omarchy provozovat zcela bez horní lišty, panelů a animací. Viz [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Přepnutí uspání

Uspání najdete v systémové nabídce, v části _System_ v nabídce Omarchy nebo pod `Super + Esc`. Zavření víka notebooku při provozu na baterii také vede k uspání (viz [monitory](34-monitors.md#extending-and-mirroring-laptop-displays), kde zjistíte, co víko dělá, když jste připojeni k napájení).

Pokud uspání na vašem počítači nefunguje spolehlivě, spusťte v terminálu `omarchy toggle suspend` a možnost se ze systémové nabídky skryje. Stejným příkazem ji vrátíte zpět.

### Přepnutí hibernace

Hibernace není nastavená, dokud si o ni neřeknete:

1. Ujistěte se, že máte dost místa na disku. Hibernace vytvoří na vašem spouštěcím disku svazek `/swap` o velikosti vaší RAM, takže na počítači s 32GB pro ni budete vždy potřebovat 32GB+ volného místa.
2. Spusťte v terminálu `omarchy hibernation setup`.
3. Vyhledejte možnost hibernace v systémové nabídce (_System_ nebo `Super + Esc`) a ověřte, zda na vašem systému funguje spolehlivě.

Pokud ne, odeberte ji znovu pomocí `omarchy hibernation remove`.

Hibernace funguje s oběma zavaděči (systemd-boot i Limine), ale ne, když je zapnutý [Secure Boot](49-security.md#secure-boot), a není dostupná na počítačích Mac s Apple Silicon.

### NVIDIA DGX Spark a další počítače s GB10

Na počítačích s NVIDIA GB10, jako jsou DGX Spark a ASUS Ascent GX10, jsou uspání a hibernace vypnuté, stejně jako v DGX OS od NVIDIA, protože u tohoto hardwaru zatím nebylo prokázáno, že spánek funguje. Přepínač uspání ani nastavení hibernace tam neplatí.

Chcete-li spánek přesto znovu zapnout, odstraňte `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` pomocí `sudo rm`. Uspání se pak vrátí do nabídky a hibernaci můžete nastavit stejně jako na jiných počítačích. Spuštěním `sudo omarchy apply hardware --install-user "$USER"` soubor vrátíte zpět.
