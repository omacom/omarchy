# Monitory

Téměř vše o vašich obrazovkách se nastavuje na jednom místě: v panelu displeje v horní liště, který otevřete kliknutím na ikonu displeje nebo stisknutím `Super + Ctrl + D`. Nastavuje měřítko, jas, rozlišení, obnovovací frekvenci, otočení a polohu každého monitoru plus velikost textu pro celou plochu. Tato kapitola se věnuje panelu, souvisejícím klávesovým zkratkám a konfiguračnímu souboru pro pár věcí, na které panel nestačí.

![Panel displeje s posuvníkem velikosti textu, tlačítky měřítka od 1x do 4x a rozložením dvou monitorů](images/monitors-display-panel.webp)

### Měřítko

Měřítko určuje, jak velké se vše vykresluje. Omarchy nechává Hyprland vybrat měřítko pro každý monitor, takže displej s nižší hustotou není nucen do 2x. Pokud vám výběr nevyhovuje, třeba na 27" nebo 32" 4K, změňte ho:

- Vyberte měřítko v panelu displeje (`Super + Ctrl + D`), nebo
- Procházejte hlavní hodnoty (1x, 1.25x, 1.5x, 2x, 3x, 4x) pomocí `Super + /` pro vyšší a `Super + Alt + /` pro nižší.

Ať tak či onak, změna platí jen pro monitor, na který jste právě zaměření, takže obrazovka notebooku i externí displej mohou mít každý své vlastní měřítko.

Vaše volby v panelu se ukládají pro každý fyzický monitor do `~/.local/state/omarchy/monitors/settings`, takže vydrží i po restartu a následují monitor na další port nebo dok, do kterého ho zapojíte.

#### Když některé aplikace vyjdou příliš velké

Aplikace GTK a X11 jsou výjimkou z měřítka pro jednotlivé monitory. Sdílejí jedno měřítko pro všechny obrazovky, nastavené proměnnou prostředí `GDK_SCALE`, a zpočátku se vykreslují pro 2x displej, dokud v panelu displeje nezvolíte měřítko. Na displeji 1080p nebo 1440p proto mohou vyjít příliš velké.

Řešením je vybrat pro daný monitor v panelu 1x a pak příliš velké aplikace ukončit a znovu otevřít, protože změna se dostane jen k aplikacím spuštěným po ní. (Všechna okna můžete zavřít najednou pomocí `Ctrl + Alt + Del`!)

Jakmile si měřítko zvolíte, `GDK_SCALE` se řídí monitorem s nejnižším měřítkem, takže se dvěma různými obrazovkami vyjdou tyto aplikace na té hustší o něco menší, než aby byly na té druhé příliš velké.

### Zvětšení nebo zmenšení textu

Měřítko monitoru mění velikost všeho. Pokud chcete jen větší nebo menší _text_, použijte posuvník velikosti textu v panelu displeje nebo příkaz, který za ním stojí:

```
omarchy display text size 14
```

Ten bere velikost v pixelech mezi 9 a 20 a pohybuje shellem Omarchy, aplikacemi GTK a vaším terminálem společně, takže celá plocha zůstává v poměru. Spusťte ho bez argumentu, abyste viděli, kde právě jste, a `omarchy display text size reset` pro návrat k výchozí hodnotě. Foot je jediný opozdilec: nemá jak znovu načíst svou konfiguraci, takže běžící terminály si zachovají starou velikost, dokud neotevřete nový.

### Ovládání jasu

Jas monitoru se ovládá vyhrazenými funkčními klávesami pro zvýšení/snížení jasu. Podržte při jejich stisknutí `Shift`, abyste přešli na maximální nebo minimální jas. Klávesy ovládají displej, na který jste právě zaměření, takže externí monitory se nastavují stejně jako obrazovka notebooku, buď přes kernel backlight, který monitor zpřístupňuje, nebo přes DDC/CI (standard pro ovládání monitoru přes jeho kabel).

### Rozšíření a zrcadlení displejů notebooku

Když k notebooku připojíte externí obrazovku, displej se automaticky rozšíří. Místo toho to můžete změnit na zrcadlení pomocí _Extend_ | _Mirror_ v panelu displeje, _Trigger > Hardware_ v nabídce Omarchy nebo `Super + Ctrl + Alt + Delete`. To se hodí zejména tehdy, když je tou externí obrazovkou projektor a vy chcete něco ukazovat a přitom pracovat.

Když rozšiřujete, zavření víka notebooku automaticky vypne interní obrazovku a otevření víka ji zase zapne. Můžete to ovládat i ručně pomocí _Trigger > Hardware_ v nabídce Omarchy nebo `Super + Ctrl + Delete`.

Co zavření víka udělá, závisí na napájení a obrazovkách:

| Situace | Zavření víka |
| --- | --- |
| Připojeno k napájení, externí obrazovka připojena | Notebook zůstává vzhůru, i když se externí obrazovka krátce odpojí |
| Připojeno k napájení, žádná externí obrazovka | Notebook se zamkne, ale neuspí |
| Na baterii | Notebook se uspí jako obvykle |

### Uspořádání více obrazovek

Panel displeje kreslí vaše obrazovky tam, kde sedí: přetáhněte jednu ke straně jiné, abyste ji tam přesunuli, a uspořádání se uloží spolu s ostatními nastaveními každého monitoru.

Pro cokoli, na co panel nestačí, přidejte záznamy `hl.monitor` do `~/.config/hypr/monitors.lua`. Soubor se dodává se zakomentovanými příklady pro ponechání monitoru vypnutého, režimy, které panel nenabízí, 10bitovou barvu a variabilní obnovovací frekvenci a [dokumentace Hyprland k monitorům](https://wiki.hypr.land/Configuring/Basics/Monitors/) má zbytek. Můžete se také podívat na [Hyprmon](https://github.com/erans/hyprmon/), pokud byste chtěli TUI, které vám pomůže s umístěním více obrazovek.

Omarchy nikdy needituje `monitors.lua` a volby provedené v panelu mají přednost před jakýmkoli pravidlem pro stejný monitor v něm. Pokud byste raději nastavovali své monitory výhradně v tomto souboru, přidejte do něj `omarchy_monitor_panel_settings = false` a změny z panelu vydrží jen do opětovného načtení Hyprland.

### Přecházení mezi obrazovkami

Šipky fungují přes monitory, které ve vašem rozložení sdílejí hranu. Obrazovky, které se dotýkají jen v rohu nebo mezi kterými je mezera, nejsou sousedé, takže pro přechod mezi nimi použijte `Ctrl + Alt + Tab`.

| Klávesová zkratka | Přes monitory |
| --- | --- |
| `Super + Arrow` | Přesune zaměření na monitor na dané straně, jakmile tím směrem už nezbývá žádné okno |
| `Super + Shift + Arrow` | Prohodí s oknem na monitoru na dané straně |
| `Super + Alt + Arrow` | Přesune okno do skupiny na monitoru na dané straně |
| `Super + Shift + Ctrl + Arrow` | Přesune okno na monitor na dané straně, na pracovní plochu, kterou právě zobrazuje |
| `Super + Shift + Alt + Arrow` | Přesune pracovní plochu na monitor na dané straně a zachová její číslo, pokud je volné |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Přesune zaměření na další nebo předchozí monitor, bez ohledu na rozložení |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Zůstanou na monitoru, na kterém jste |

### Pracovní plochy na každém monitoru

Každý monitor má svých vlastních pracovních ploch 1 až 10, takže `Super + 1` vždy znamená první pracovní plochu monitoru, na kterém jste.

Zbytek potřebujete jen tehdy, pokud píšete [pravidla pro pracovní plochy](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland nebo pravidla pro okna pro konkrétní monitor. V pozadí Hyprland stále čísluje pracovní plochy přes všechny monitory: vaše obrazovka notebooku (nebo první monitor) dostane 1–10, další monitor 11–20 a tak dále a každý monitor si svůj blok zachová pokaždé, když ho zapojíte. Používejte tato čísla ve svých pravidlech, takže pracovní plocha 12 je druhá pracovní plocha vašeho druhého monitoru. `~/.local/state/omarchy/monitors/workspaces` uvádí, který blok každý monitor má.

### Displeje Apple

Pokud používáte displej Apple, běžné klávesy pro jas na klávesnici také fungují automaticky, když jste na něj zaměření. Děje se to přes kernel backlight, když ho displej zpřístupňuje, a jinak přes příkaz `asdcontrol`.

Na strojích Intel se k displejům Apple připojujte běžným kabelem Thunderbolt. Na ostatních strojích bez Thunderboltu budete obvykle muset použít [kabel DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N), aby to fungovalo. Tento kabel je také tím, díky čemu spolehlivě fungují reproduktory a webkamera displeje Studio Display.

Pokud používáte displej Apple 6K XDR, můžete ve výpisu `hyprctl monitors` vidět fantomovou obrazovku. Můžete ji vypnout něčím jako `hl.monitor({ output = "DP-2", disabled = true })` v `~/.config/hypr/monitors.lua`.

### Jaký monitor koupit

Omarchy je nejlepší na displeji třídy retina s podporou 2x. To potřebujete, abyste získali ty pěkné, ostré programátorské fonty, a právě na to je optimalizována téměř všechna nová prémiová notebooková obrazovka s vysokým rozlišením. Na desktopu to znamená 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) nebo 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
