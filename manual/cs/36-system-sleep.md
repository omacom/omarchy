# Uspání systému

Omarchy ve výchozím nastavení povoluje uspání a po nastavení i hibernaci, ale pokud máte na svém počítači s některým z nich problémy, můžete je vypnout.

Na počítačích s NVIDIA GB10, jako jsou DGX Spark a ASUS Ascent GX10, jsou uspání a hibernace vypnuté, stejně jako v DGX OS od NVIDIA, protože se zatím neprokázalo, že uspání na tomto hardwaru funguje. Přepínač uspání ani nastavení hibernace se tam neuplatní. Chcete-li uspání znovu zapnout, odstraňte `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` pomocí `sudo rm`; Suspend se pak vrátí do nabídky a hibernaci lze nastavit stejně jako na ostatních počítačích. Spuštěním `sudo omarchy apply hardware --install-user "$USER"` soubor vrátíte zpět.

### Profily napájení

Na notebooku si Omarchy pamatuje profil napájení zvlášť pro napájení ze sítě a pro běh na baterii a při připojení a odpojení mezi nimi přepíná. Ve výchozím nastavení to znamená výkon při napájení ze sítě a vyvážený režim na baterii.

Nejrychleji to změníte v panelu napájení v horní liště (`Super + Ctrl + P`), který uvádí profily, jež váš počítač nabízí. Na podporovaných noteboocích také nastavuje limit nabíjení, s dobitím na 100% pro případy, kdy cestujete.

Co váš počítač nabízí, zjistíte pomocí `omarchy powerprofiles list`, a profil, který chcete pro stav, ve kterém se právě nacházíte, nastavíte pomocí `omarchy powerprofiles set autodetect power-saver`. Chcete-li nastavit druhý stav, aniž byste cokoli odpojovali, pojmenujte ho přímo: `omarchy powerprofiles set battery power-saver`. Ať vyberete cokoli, přesně to dostanete zpět, až budete příště v tomto stavu.

### Přepnutí uspání

Uspání přepnete spuštěním `omarchy toggle suspend` z terminálu. Tím se jen zobrazí/skryje možnost v nabídce _System_ (nebo `Super + Esc`) a pak můžete zjistit, zda na vašem systému funguje spolehlivě. Pokud ne, můžete ji stejným příkazem znovu skrýt.

### Přepnutí hibernace

Hibernaci nastavíte spuštěním `omarchy hibernation setup` z terminálu (není k dispozici na počítačích Mac s Apple Silicon). Hibernace vytvoří na spouštěcím disku podsvazek /swap o velikosti vaší fyzické paměti RAM, takže se ujistěte, že máte dostatek volného místa. Na počítači s 32GB pamětí budete pro tento svazek vždy potřebovat 32GB+ volného místa. Hibernace funguje se systemd-boot i Limine, ale ne, když je zapnutý [Secure Boot](48-security.md#secure-boot).

Po nastavení uvidíte možnost hibernace v nabídce _System_ (nebo `Super + Esc`) a pak můžete zjistit, zda na vašem systému funguje spolehlivě. Pokud ne, můžete ji znovu odstranit spuštěním `omarchy hibernation remove`.
