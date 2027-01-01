# Napájení, uspávání a hibernace

Tato kapitola popisuje, jak váš počítač šetří energii: profil napájení, ve kterém běží, uspávání (spánek, kdy vaše relace zůstává v paměti) a hibernaci (vaše relace se uloží na disk a počítač se vypne). Uspávání je ve výchozím nastavení zapnuté. Hibernaci nastavíte jedním příkazem. Pokud se některá z těchto funkcí na vašem hardwaru chová špatně, můžete ji vypnout.

### Profily napájení

Profil napájení vyvažuje výkon oproti výdrži baterie. Na notebooku si Omarchy pamatuje váš profil zvlášť pro napájení ze sítě a pro běh na baterii a přepíná mezi nimi podle toho, jak ho připojujete a odpojujete. Hned po instalaci to znamená performance při napájení ze sítě a balanced na baterii.

Nejrychleji ho změníte v panelu napájení v horní liště (`Super + Ctrl + P`), který uvádí profily, jež váš počítač nabízí. Pokud má váš notebook klávesu pro výkon, cyklicky mezi nimi přepíná. Na podporovaných noteboocích také nastavuje limit nabíjení, s dobitím na 100 % pro případy, kdy cestujete.

![Panel napájení zobrazující nabití baterie, její stav, den historie baterie a tři profily napájení](images/power-panel.webp)

Z terminálu:

| Příkaz | Co dělá |
| --- | --- |
| `omarchy powerprofiles list` | Zobrazí profily, které váš počítač nabízí |
| `omarchy powerprofiles set autodetect power-saver` | Nastaví profil pro stav, ve kterém se právě nacházíte |
| `omarchy powerprofiles set battery power-saver` | Nastaví profil pro stav podle názvu, aniž byste museli cokoliv odpojovat |

Cokoliv si vyberete, to dostanete zpět, až budete příště v daném stavu.

Na počítači s velmi malým množstvím paměti, nebo na takovém, který má dát vše, co má, jedinému úkolu, můžete Omarchy provozovat úplně bez horní lišty, panelů a animací. Viz [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Přepnutí uspávání

Uspávání najdete v systémové nabídce, v části _System_ v nabídce Omarchy nebo pomocí `Super + Esc`. Zavření víka notebooku při běhu na baterii ho také uspí (co víko dělá při napájení ze sítě, najdete v části [monitory](34-monitors.md#extending-and-mirroring-laptop-displays)).

Pokud uspávání na vašem počítači nefunguje spolehlivě, spusťte v terminálu `omarchy toggle suspend`, čímž tuto možnost skryjete ze systémové nabídky. Stejný příkaz ji zase vrátí zpět.

### Přepnutí hibernace

Hibernace není nastavená, dokud si o ni neřeknete:

1. Ujistěte se, že máte dost místa na disku. Hibernace vytvoří na vašem spouštěcím disku svazek `/swap` o velikosti vaší RAM, takže na počítači s 32GB budete pro ni vždy potřebovat 32GB+ volného místa.
2. Spusťte v terminálu `omarchy hibernation setup`.
3. Najděte možnost hibernace v systémové nabídce (_System_ nebo `Super + Esc`) a ověřte, zda na vašem systému funguje spolehlivě.

Pokud ne, znovu ji odstraňte pomocí `omarchy hibernation remove`.

Hibernace funguje s oběma zavaděči (systemd-boot i Limine), ale ne, když je zapnutý [Secure Boot](49-security.md#secure-boot), a není dostupná na počítačích Mac s Apple Silicon.

### NVIDIA DGX Spark a další počítače s GB10

Na počítačích s NVIDIA GB10, jako je DGX Spark a ASUS Ascent GX10, jsou uspávání a hibernace vypnuté, stejně jako v NVIDIA DGX OS, protože se zatím neprokázalo, že by spánek na tomto hardwaru fungoval. Přepínač uspávání ani nastavení hibernace se tam neuplatní.

Pokud chcete spánek přesto znovu zapnout, odstraňte `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` pomocí `sudo rm`. Uspávání se pak vrátí do nabídky a hibernaci půjde nastavit stejně jako na ostatních počítačích. Spuštěním `sudo omarchy apply hardware --install-user "$USER"` soubor vrátíte zpět.
