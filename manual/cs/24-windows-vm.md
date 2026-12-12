# Windows VM

Když je tu program pro Windows, bez kterého se absolutně neobejdete, jako Microsoft Office, můžete Windows 11 spustit ve virtuálním počítači (VM) přímo na ploše Omarchy. Je určený pro běžné aplikace: nemá průchod GPU, takže není vhodný pro hraní her ani střih videa. Je dostupný na počítačích x86_64 a aarch64 (instalace Windows 11 on Arm na aarch64, včetně počítačů Apple Silicon Mac, na kterých běží Omarchy).

## Instalace

Než začnete, zkontrolujte dvě věci:

- **Virtualizace.** Váš počítač potřebuje KVM, virtualizaci zabudovanou v Linuxu, kterou většina počítačů podporuje. Na x86_64 bývá někdy vypnutá v BIOSu; na aarch64 musí Linux nabootovat s přístupem do režimu hypervizoru (EL2). Instalační program vám řekne, pokud KVM není k dispozici.
- **Místo na disku.** Potřebujete tolik, kolik přidělíte Windows, plus asi 10GB na samotný obraz.

Potom:

1. Vyberte _Install > Windows_ z menu Omarchy (`Super + Space`).
2. Odpovězte, kolik RAM, kolik jader CPU a kolik místa na disku chcete předat (64GB nebo víc je rozumné minimum).
3. Vyberte si uživatelské jméno a heslo pro Windows. Nechte je prázdné a dostanete `docker` / `admin`.
4. Počkejte na stažení. 10-15 minut je normální a průběh můžete sledovat v prohlížeči na `http://127.0.0.1:8006`. Prohlížeč před otevřením konzole požádá o stejné uživatelské jméno a heslo.

![Plocha Windows s otevřeným Outlookem, běžící v okně na Omarchy](images/windows-vm.webp)

## Používání

Jakmile je nainstalovaný, spusťte _Windows_ z menu Omarchy (`Super + Space`). Tím se VM spustí, pokud ještě neběží, a připojí vás k němu přes celou obrazovku přes RDP, vlastní protokol vzdálené plochy Windows. Při studeném startu mu dejte 15-30 sekund.

Relace přenáší zvuk, váš mikrofon a sdílenou schránku, takže kopírování textu mezi Linuxem a Windows prostě funguje. Rozlišení se přizpůsobí vašemu oknu a Omarchy propouští škálování vašeho displeje, takže na HiDPI obrazovce to není rozmazaná břečka.

Když okno zavřete, VM se automaticky vypne. Pokud ho raději chcete nechat běžet, řekněme že vám tam něco pracuje, spusťte ho místo toho pomocí `omarchy windows vm launch --keep-alive`.

Zbytek ovládacích prvků je u stejného příkazu:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Sdílení souborů

Adresář `~/Windows` ve vašem domovském adresáři je automaticky sdílený s VM. Pokud chcete, aby byly soubory přístupné pro Windows, dejte je tam. Vlastní virtuální disk VM žije v `~/.windows`.

Windows se nedostane k ničemu dalšímu ve vašem systému souborů, takže jste v bezpečí před čímkoli ošklivým na straně Windows. Ani nic ve vaší síti se nedostane k Windows: jeho porty odpovídají jen na localhost a webová konzole na portu 8006 se ptá na uživatelské jméno a heslo pro Windows, takže jiný místní účet nemůže VM ovládat.

Obě složky mohou být symlinky na adresáře, které vlastníte, což se hodí, když chcete mít virtuální disk na větším disku. Instalační program měří volné místo na systému souborů, který ve skutečnosti obsahuje `~/.windows`. Nechte je jako dva samostatné adresáře a nedávejte jeden do druhého: odstranění vyprázdní adresář s diskem a sdílený ponechá a Omarchy odmítne cokoli odstranit, pokud je nedokáže od sebe odlišit.

## Licencování

Nainstalovaná verze je Windows 11 Pro, neaktivovaná. K používání funkcí vyžadujících licenci budete potřebovat vlastní licenční klíč.

Pokud byl tento počítač dodán s Windows, klíč OEM je pořád ve firmwaru i po instalaci Omarchy. Vypíšete ho pomocí `omarchy windows key`. Tento klíč je vázaný na tento počítač. Aktivuje Windows přeinstalované na tomto hardwaru, ale obvykle neaktivuje VM.

## Změna nebo odstranění

Pokud chcete později změnit přidělení prostředků, spusťte v terminálu `omarchy windows vm install`, což přepíše konfiguraci VM podle vašich odpovědí.

Soubor Docker Compose pro VM žije v `/var/lib/omarchy/windows/docker-compose.yml` a vlastní ho root, takže proces běžící pod vámi ho nemůže přepsat. Pokud ho potřebujete upravit ručně (například za účelem připojení zařízení USB), upravte ho pomocí `sudo` a všechny možnosti si prohlédněte na [projektu Dockur Windows](https://github.com/dockur/windows).

Pokud se chcete zbavit celé věci, použijte _Remove > Windows_ z menu Omarchy. Tím se smaže disk VM v `~/.windows` a vše nainstalované uvnitř Windows, takže si nejdřív z VM zkopírujte vše, co potřebujete. Vaše sdílená složka `~/Windows` zůstane nedotčená.
