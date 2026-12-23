# Monitory

Téměř všechno, co se týká vašich obrazovek, se nastavuje na jednom místě: v panelu zobrazení v horní liště, který otevřete kliknutím na ikonu zobrazení nebo stisknutím `Super + Ctrl + D`. Nastavuje měřítko, jas, rozlišení, obnovovací frekvenci, otočení a pozici každého monitoru a k tomu velikost textu pro celou plochu. Tato kapitola popisuje panel, klávesové zkratky, které k němu patří, a konfigurační soubor pro pár věcí, na které panel nestačí.

![Panel zobrazení s posuvníkem velikosti textu, tlačítky měřítka od 1x do 4x a rozložením dvou monitorů](images/monitors-display-panel.webp)

### Měřítko

Měřítko určuje, jak velké se všechno kreslí. Omarchy nechává Hyprland vybrat měřítko pro každý monitor, takže displej s nižší hustotou není nucený do 2x. Pokud vám výběr nevyhovuje, třeba na 27" nebo 32" 4K, změňte ho:

- Vyberte měřítko v panelu zobrazení (`Super + Ctrl + D`), nebo
- Procházejte ta hlavní (1x, 1.25x, 1.6x, 2x, 3x, 4x) pomocí `Super + /` směrem nahoru a `Super + Alt + /` směrem dolů.

Ať tak či onak, změna platí jen pro monitor, na kterém máte fokus, takže obrazovka notebooku a externí displej můžou mít každý svoje vlastní měřítko.

Vaše volby v panelu se ukládají pro každý fyzický monitor do `~/.local/state/omarchy/monitors/settings`, takže přežijí restart a následují monitor do kteréhokoli portu nebo doku, do kterého ho příště zapojíte.

#### Když některé aplikace vyjdou příliš velké

Aplikace GTK a X11 jsou výjimkou z měřítka pro jednotlivé monitory. Sdílejí jedno měřítko pro všechny obrazovky, nastavené proměnnou prostředí s názvem `GDK_SCALE`, a dokud si v panelu zobrazení nevyberete měřítko, kreslí se od začátku pro 2x displej. Na displeji 1080p nebo 1440p tak můžou vyjít příliš velké.

Oprava je vybrat pro ten monitor v panelu 1x a pak příliš velké aplikace ukončit a znovu otevřít, protože změna se dostane jen k aplikacím spuštěným po ní. (Všechna okna můžete zavřít najednou pomocí `Ctrl + Alt + Del`!)

Jakmile si měřítko vyberete, `GDK_SCALE` se řídí monitorem s nejnižším měřítkem, takže se dvěma různými obrazovkami vyjdou tyto aplikace na té hustší trochu malé, místo aby byly příliš velké na té druhé.

### Zvětšení nebo zmenšení textu

Měřítko monitoru mění velikost všeho. Pokud chcete jen větší nebo menší _text_, použijte posuvník velikosti textu v panelu zobrazení, nebo příkaz, který za ním stojí:

```
omarchy display text size 14
```

Ten bere velikost v pixelech mezi 9 a 20 a posouvá shell Omarchy, aplikace GTK a váš terminál společně, takže celá plocha zůstává v poměru. Spusťte ho bez argumentu, abyste viděli, jak na tom jste, a `omarchy display text size reset` pro návrat k výchozí hodnotě. Foot je jediný opozdilec: nemá jak znovu načíst svou konfiguraci, takže spuštěné terminály si nechají starou velikost, dokud neotevřete nový.

### Ovládání jasu

Jas monitoru se ovládá vyhrazenými funkčními klávesami pro zvýšení a snížení jasu. Když při jejich stisknutí podržíte `Shift`, přejdete na maximální nebo minimální jas. Klávesy ovládají displej, na kterém máte fokus, takže externí monitory se nastavují stejně jako obrazovka notebooku, a to buď přes podsvícení v jádře, které monitor zpřístupňuje, nebo přes DDC/CI (standard pro ovládání monitoru přes jeho kabel).

### Rozšíření a zrcadlení displejů notebooku

Když k notebooku připojíte externí obrazovku, displej se automaticky rozšíří. Místo toho to můžete změnit na zrcadlení pomocí _Extend_ | _Mirror_ v panelu zobrazení, _Trigger > Hardware_ v nabídce Omarchy nebo `Super + Ctrl + Alt + Delete`. To se hodí zvlášť tehdy, když je tou externí obrazovkou projektor a vy chcete něco ukazovat a přitom pracovat.

Když máte plochu rozšířenou, zavření víka notebooku automaticky vypne interní obrazovku a otevření víka ji zase zapne. Můžete to ovládat i ručně pomocí _Trigger > Hardware_ v nabídce Omarchy nebo `Super + Ctrl + Delete`.

Co zavření víka udělá, závisí na napájení a obrazovkách:

| Situace | Zavření víka |
| --- | --- |
| Připojený k napájení, připojená externí obrazovka | Notebook zůstane vzhůru, i když se externí obrazovka krátce odpojí |
| Připojený k napájení, žádná externí obrazovka | Notebook se zamkne, ale neuspí se |
| Na baterii | Notebook se uspí jako obvykle |

### Uspořádání více obrazovek

Panel zobrazení kreslí vaše obrazovky tam, kde sedí: přetáhněte jednu ke straně druhé, abyste ji tam přesunuli, a uspořádání se uloží spolu s ostatními nastaveními každého monitoru.

Pro cokoli, co panel nepokrývá, přidejte záznamy `hl.monitor` do `~/.config/hypr/monitors.lua`. Soubor se dodává s okomentovanými příklady pro ponechání monitoru vypnutého, režimy, které panel nenabízí, 10bitovou barvu a variabilní obnovovací frekvenci a [dokumentace Hyprland k monitorům](https://wiki.hypr.land/Configuring/Basics/Monitors/) má zbytek. Můžete se také podívat na [Hyprmon](https://github.com/erans/hyprmon/), pokud byste chtěli TUI, které vám pomůže s umístěním více obrazovek.

Omarchy nikdy neupravuje `monitors.lua` a volby provedené v panelu mají přednost před jakýmkoli pravidlem pro stejný monitor v něm. Pokud si raději nastavíte monitory celé v tom souboru, přidejte do něj `omarchy_monitor_panel_settings = false` a změny z panelu vydrží jen do chvíle, než se Hyprland znovu načte.

### Přecházení mezi obrazovkami

Šipky fungují přes monitory, které ve vašem rozložení sdílejí hranu. Obrazovky, které se dotýkají jen v rohu nebo mezi sebou mají mezeru, nejsou sousedé, takže pro přechod mezi nimi použijte `Ctrl + Alt + Tab`.

| Klávesová zkratka | Mezi monitory |
| --- | --- |
| `Super + Arrow` | Přesune fokus na monitor na dané straně, jakmile tím směrem už nezbývá žádné okno |
| `Super + Shift + Arrow` | Vymění se s oknem na monitoru na dané straně |
| `Super + Alt + Arrow` | Přesune okno do skupiny na monitoru na dané straně |
| `Super + Shift + Ctrl + Arrow` | Přesune okno na monitor na dané straně, na pracovní plochu, kterou zobrazuje |
| `Super + Shift + Alt + Arrow` | Přesune pracovní plochu na monitor na dané straně a zachová její číslo, pokud je volné |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Přesune fokus na další nebo předchozí monitor, ať je rozložení jakékoli |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Zůstanou na monitoru, na kterém jste |

### Pracovní plochy na každém monitoru

Každý monitor má svých vlastních pracovních ploch 1 až 10, takže `Super + 1` vždy znamená první pracovní plochu monitoru, na kterém jste.

Zbytek potřebujete jen tehdy, když píšete pro konkrétní monitor [pravidla pracovních ploch](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprlandu nebo pravidla oken. V pozadí Hyprland pořád čísluje pracovní plochy přes všechny monitory: vaše obrazovka notebooku (nebo první monitor) dostane 1–10, další monitor 11–20 a tak dále a každý monitor si svůj blok zachová pokaždé, když ho připojíte. Používejte tato čísla ve svých pravidlech, takže pracovní plocha 12 je druhá pracovní plocha vašeho druhého monitoru. `~/.local/state/omarchy/monitors/workspaces` uvádí, který blok který monitor má.

### Displeje Apple

Pokud používáte displej Apple, běžné klávesy pro jas na klávesnici fungují automaticky i tehdy, když na něm máte fokus. Děje se to přes podsvícení v jádře, když ho displej zpřístupňuje, a jinak přes příkaz `asdcontrol`.

Na strojích Intel se k displejům Apple připojujte běžným kabelem Thunderbolt. Na ostatních strojích bez Thunderboltu budete obvykle muset použít [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N), aby to fungovalo. Ten kabel je také tím, díky čemu spolehlivě fungují reproduktory a webkamera Studio Display.

Pokud používáte displej Apple 6K XDR, můžete ve výpisu `hyprctl monitors` vidět přízračnou obrazovku. Můžete ji vypnout něčím jako `hl.monitor({ output = "DP-2", disabled = true })` v `~/.config/hypr/monitors.lua`.

### Který monitor koupit

Omarchy je nejlepší na displeji třídy retina, který zvládne 2x. Právě ten potřebujete, abyste získali ta pěkná, ostrá programátorská písma, a právě na něj je optimalizovaná téměř většina nových prémiových notebooků s obrazovkami s vysokým rozlišením. Na desktopu to znamená 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) nebo 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
