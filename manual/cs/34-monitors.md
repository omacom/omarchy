# Monitory

Téměř všechno ohledně vašich obrazovek se nastavuje na jednom místě: v panelu displeje v horní liště, který otevřete kliknutím na ikonu displeje nebo stisknutím `Super + Ctrl + D`. Nastavuje měřítko, jas, rozlišení, obnovovací frekvenci, otočení a polohu každého monitoru a navíc velikost textu pro celou plochu. Tato kapitola se věnuje panelu, klávesovým zkratkám, které k němu patří, a konfiguračnímu souboru pro těch pár věcí, na které panel nedosáhne.

![Panel displeje s posuvníkem velikosti textu, tlačítky měřítka od 1x do 4x a rozložením dvou monitorů](images/monitors-display-panel.webp)

### Měřítko

Měřítko určuje, jak velké se všechno vykresluje. Omarchy nechává Hyprland, aby pro každý monitor vybral měřítko, takže displej s nižší hustotou není nucený do 2x. Pokud vám výběr nevyhovuje, řekněme na 27" nebo 32" 4K, změňte ho:

- Vyberte měřítko v panelu displeje (`Super + Ctrl + D`), nebo
- procházejte ta hlavní (1x, 1.25x, 1.6x, 2x, 3x, 4x) pomocí `Super + /` směrem nahoru a `Super + Alt + /` směrem dolů.

Ať tak či onak, změna platí jen pro monitor, na který jste právě zaměřeni, takže obrazovka notebooku a externí displej mohou mít každý své vlastní měřítko.

Vaše volby v panelu se ukládají pro každý fyzický monitor do `~/.local/state/omarchy/monitors/settings`, takže vydrží i po restartu a následují monitor do kteréhokoli portu nebo doku, do kterého ho příště zapojíte.

#### Když některé aplikace vyjdou příliš velké

Aplikace GTK a X11 jsou výjimkou ze škálování pro jednotlivé monitory. Sdílejí jedno měřítko pro všechny obrazovky, nastavené proměnnou prostředí nazvanou `GDK_SCALE`, a dokud si v panelu displeje nezvolíte měřítko, začínají vykreslené pro 2x displej. Na displeji 1080p nebo 1440p tak mohou vyjít příliš velké.

Opravíte to tak, že pro daný monitor vyberete v panelu 1x a pak příliš velké aplikace ukončíte a znovu otevřete, protože změna se dostane jen k aplikacím spuštěným po ní. (Všechna okna můžete zavřít najednou pomocí `Ctrl + Alt + Del`!)

Jakmile si měřítko zvolíte, `GDK_SCALE` následuje monitor s nejnižším měřítkem, takže při dvou různých obrazovkách vyjdou tyto aplikace na té hustší trochu malé, místo aby byly příliš velké na té druhé.

### Zvětšení nebo zmenšení textu

Škálování monitoru mění velikost všeho. Pokud chcete jen větší nebo menší _text_, použijte posuvník velikosti textu v panelu displeje nebo příkaz, který za ním stojí:

```
omarchy display text size 14
```

Ten přijímá velikost v pixelech mezi 9 a 20 a posouvá shell Omarchy, aplikace GTK i váš terminál společně, takže celá plocha zůstává v poměru. Spusťte ho bez argumentu, abyste viděli, kde právě jste, a `omarchy display text size reset` pro návrat k výchozí hodnotě. Foot je jediný opozdilec: nemá jak znovu načíst svou konfiguraci, takže spuštěné terminály si zachovají svou starou velikost, dokud neotevřete nový.

### Ovládání jasu

Jas monitoru se ovládá vyhrazenými funkčními klávesami pro zvýšení/snížení jasu. Podržením `Shift` při jejich stisknutí přejdete na maximální nebo minimální jas. Klávesy ovládají displej, na který jste zaměřeni, takže externí monitory, které mluví DDC/CI (standard pro ovládání monitoru přes jeho kabel), se nastavují stejně jako obrazovka notebooku.

### Rozšíření a zrcadlení displejů notebooku

Když k notebooku připojíte externí obrazovku, displej se automaticky rozšíří. Místo toho to můžete změnit na zrcadlení pomocí _Extend_ | _Mirror_ v panelu displeje, _Trigger > Hardware_ v nabídce Omarchy nebo `Super + Ctrl + Alt + Delete`. To je obzvlášť užitečné, pokud je tou externí obrazovkou projektor a chcete něco ukazovat, zatímco pracujete.

Když rozšiřujete, zavření víka notebooku automaticky vypne interní obrazovku a otevření víka ji znovu zapne. Můžete to ovládat i ručně pomocí _Trigger > Hardware_ v nabídce Omarchy nebo `Super + Ctrl + Delete`.

Co zavření víka udělá, závisí na napájení a obrazovkách:

| Situace | Zavření víka |
| --- | --- |
| Zapojeno do sítě, externí obrazovka připojena | Notebook zůstává vzhůru, i když se externí obrazovka krátce odpojí |
| Zapojeno do sítě, žádná externí obrazovka | Notebook se zamkne, ale neuspí |
| Na baterii | Notebook se uspí jako obvykle |

### Uspořádání více obrazovek

Panel displeje kreslí vaše obrazovky tam, kde sedí: přetáhněte jednu ke straně jiné, abyste ji tam přesunuli, a uspořádání se uloží spolu s ostatními nastaveními každého monitoru.

Pro cokoli, co panel nepokrývá, přidejte položky `hl.monitor` do `~/.config/hypr/monitors.lua`. Soubor se dodává s komentovanými příklady pro ponechání monitoru vypnutého, režimy, které panel nenabízí, 10bitové barvy a variabilní obnovovací frekvenci a [dokumentace Hyprland k monitorům](https://wiki.hypr.land/Configuring/Basics/Monitors/) obsahuje zbytek. Můžete se také podívat na [Hyprmon](https://github.com/erans/hyprmon/), pokud byste chtěli TUI, které vám pomůže s umístěním více obrazovek.

Omarchy nikdy neupravuje `monitors.lua` a volby provedené v panelu mají přednost před jakýmkoli pravidlem pro stejný monitor v něm. Pokud byste raději nastavovali své monitory výhradně v tomto souboru, přidejte do něj `omarchy_monitor_panel_settings = false` a změny z panelu vydrží jen do opětovného načtení Hyprland.

### Přecházení mezi obrazovkami

Šipky fungují napříč monitory, které ve vašem rozložení sdílejí hranu. Obrazovky, které se dotýkají jen v rohu nebo mezi sebou mají mezeru, nejsou sousedi, takže k přechodu mezi nimi použijte `Ctrl + Alt + Tab`.

| Klávesová zkratka | Napříč monitory |
| --- | --- |
| `Super + Arrow` | Přesune zaměření na monitor na dané straně, jakmile tím směrem už nezbývá žádné okno |
| `Super + Shift + Arrow` | Vymění se s oknem na monitoru na dané straně |
| `Super + Alt + Arrow` | Přesune okno do skupiny na monitoru na dané straně |
| `Super + Shift + Ctrl + Arrow` | Přesune okno na monitor na dané straně, na pracovní plochu, kterou zobrazuje |
| `Super + Shift + Alt + Arrow` | Přesune pracovní plochu na monitor na dané straně a zachová její číslo, pokud je volné |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Přesune zaměření na další nebo předchozí monitor, ať je rozložení jakékoli |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Zůstanou na monitoru, na kterém jste |

### Pracovní plochy na každém monitoru

Každý monitor má své vlastní pracovní plochy 1 až 10, takže `Super + 1` vždy znamená první pracovní plochu monitoru, na kterém jste.

Zbytek budete potřebovat jen tehdy, pokud pro konkrétní monitor píšete [pravidla pracovních ploch](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland nebo pravidla oken. V zákulisí Hyprland stále čísluje pracovní plochy napříč všemi monitory: vaše obrazovka notebooku (nebo první monitor) dostane 1–10, další monitor 11–20 a tak dále a každý monitor si svůj blok zachová pokaždé, když ho zapojíte. Tato čísla používejte ve svých pravidlech, takže pracovní plocha 12 je druhá pracovní plocha vašeho druhého monitoru. `~/.local/state/omarchy/monitors/workspaces` uvádí, který blok každý monitor má.

### Displeje Apple

Pokud používáte displej Apple, běžné klávesy pro jas na klávesnici fungují automaticky také tehdy, když jste na něj zaměřeni. Děje se tak prostřednictvím příkazu `asdcontrol`.

Na počítačích Intel se k displejům Apple připojujte běžným kabelem Thunderbolt. Na ostatních počítačích bez Thunderbolt budete typicky muset použít [kabel DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N), aby to fungovalo. Tento kabel je také tím, co spolehlivě rozchodí reproduktory a webkameru Studio Display.

Pokud používáte displej Apple 6K XDR, můžete ve výpisu `hyprctl monitors` vidět fantomovou obrazovku. Můžete ji vypnout něčím jako `hl.monitor({ output = "DP-2", disabled = true })` v `~/.config/hypr/monitors.lua`.

### Jaký monitor koupit

Omarchy je nejlepší na displeji třídy retina s podporou 2x. Právě ten potřebujete, abyste získali ta hezká, ostrá programátorská písma, a právě na něj je optimalizována téměř všechna nová prémiová notebooková výbava s obrazovkami s vysokým rozlišením. Na desktopu to znamená 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) nebo 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
