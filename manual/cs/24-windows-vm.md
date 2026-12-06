# Windows VM

Když existuje windowsový program, bez kterého se absolutně neobejdete, jako Microsoft Office, můžete Windows 11 spustit ve virtuálním stroji (VM) přímo na své ploše Omarchy. Je to určené pro běžné aplikace: není tu GPU passthrough, takže to není vhodné pro hraní her ani střih videa. Je to dostupné pouze na počítačích x86_64.

## Instalace

Než začnete, zkontrolujte dvě věci:

- **Virtualizace.** Váš počítač potřebuje KVM, virtualizaci vestavěnou do Linuxu, kterou podporuje většina počítačů. Někdy je v BIOSu vypnutá a instalační program vám to řekne, pokud tomu tak je.
- **Místo na disku.** Potřebujete tolik, kolik dáte Windows, plus asi 10GB pro samotný obraz.

Potom:

1. Vyberte _Install > Windows_ z menu Omarchy (`Super + Space`).
2. Odpovězte, kolik RAM, kolik jader CPU a kolik místa na disku chcete předat (64GB nebo více je rozumné minimum).
3. Vyberte uživatelské jméno a heslo pro Windows. Necháte-li je prázdná, dostanete `docker` / `admin`.
4. Počkejte na stažení. 10-15 minut je normální a průběh můžete sledovat v prohlížeči na `http://127.0.0.1:8006`. Prohlížeč si před otevřením konzole vyžádá stejné uživatelské jméno a heslo.

![Plocha Windows s otevřeným Outlookem, běžící v okně na Omarchy](images/windows-vm.webp)

## Používání

Jakmile je nainstalováno, spusťte _Windows_ z menu Omarchy (`Super + Space`). Tím se VM spustí, pokud ještě neběží, a připojí vás k ní přes celou obrazovku přes RDP, vlastní protokol vzdálené plochy Windows. Při studeném startu jí dejte 15-30 sekund.

Relace přenáší zvuk, váš mikrofon a sdílenou schránku, takže kopírování textu mezi Linuxem a Windows prostě funguje. Rozlišení se přizpůsobuje vašemu oknu a Omarchy propouští škálování vašeho displeje, takže to na HiDPI obrazovce není rozmazaná břečka.

Když okno zavřete, VM se automaticky vypne. Pokud ji raději chcete nechat běžet, řekněme že v ní něco pracuje, spusťte ji místo toho pomocí `omarchy windows vm launch --keep-alive`.

Zbývající ovládání je na stejném příkazu:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Sdílení souborů

Adresář `~/Windows` ve vašem domovském adresáři se s VM automaticky sdílí. Pokud chcete, aby byly soubory přístupné pro Windows, ukládejte je tam. Vlastní virtuální disk VM žije v `~/.windows`.

Windows nedosáhne na nic jiného ve vašem souborovém systému, takže jste v bezpečí před čímkoli ošklivým na straně Windows. Ani nic ve vaší síti nedosáhne na Windows: její porty odpovídají pouze na localhost a webová konzole na portu 8006 se ptá na uživatelské jméno a heslo Windows, takže jiný místní účet nemůže VM ovládat.

Obě složky mohou být symlinky na adresáře, které vlastníte, což se hodí, když chcete virtuální disk na větším disku. Instalační program měří volné místo na souborovém systému, který skutečně obsahuje `~/.windows`. Ponechte je jako samostatné adresáře a nedávejte jeden do druhého: odstranění vyprázdní adresář disku a ponechá ten sdílený a Omarchy odmítne cokoli odstranit, pokud nedokáže oba od sebe odlišit.

## Licencování

Verze, která se instaluje, je Windows 11 Pro, neaktivovaná. Pro používání funkcí podmíněných licencí budete potřebovat vlastní licenční klíč.

Pokud byl tento počítač dodán s Windows, OEM klíč je ve firmwaru stále, i po instalaci Omarchy. Vytisknete ho pomocí `omarchy windows key`. Tento klíč je vázán na tento počítač. Aktivuje Windows přeinstalované na tomto hardwaru, ale VM obvykle neaktivuje.

## Změna nebo odstranění

Chcete-li později změnit přidělení zdrojů, spusťte v terminálu `omarchy windows vm install`, což přepíše konfiguraci VM podle vašich odpovědí.

Soubor Docker Compose VM žije v `/var/lib/omarchy/windows/docker-compose.yml` a vlastní ho root, takže ho proces běžící pod vaším účtem nemůže přepsat. Pokud ho potřebujete upravit ručně (například připojit USB zařízení), upravte ho pomocí `sudo` a všechny možnosti si prohlédněte v [projektu Dockur Windows](https://github.com/dockur/windows).

Chcete-li se toho celého zbavit, použijte _Remove > Windows_ z menu Omarchy. Tím se smaže disk VM v `~/.windows` a vše nainstalované uvnitř Windows, takže si z VM nejprve zkopírujte vše, co potřebujete. Vaše sdílená složka `~/Windows` zůstane nedotčená.
