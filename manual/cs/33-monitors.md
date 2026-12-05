# Monitory

Omarchy je v nejlepší formě na displeji třídy retina, který zvládne 2x škálování. Právě to potřebujete pro ty pěkné, ostré programátorské fonty. Právě na to je optimalizována většina nových prémiových notebooků s obrazovkami s vysokým rozlišením. Právě takový byste chtěli provozovat na 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) nebo 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).

Omarchy nechává Hyprland, aby vybral škálování pro každý monitor, takže displej s nižší hustotou není nucen do 2x. Pokud vám výběr nevyhovuje, třeba u 27" nebo 32" 4K, zvolte zlomkové škálování z panelu displeje v horní liště (`Super + Ctrl + D`), nebo nastavte výchozí hodnotu pro každý monitor tak, že otevřete `~/.config/hypr/monitors.lua` a přepnete na doporučení pro danou kombinaci:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

Aplikace GTK a X11 jsou výjimkou: zpočátku se nakreslí pro 2x displej, dokud v panelu displeje nezvolíte škálování. Pokud používáte displej s rozlišením 1080p nebo 1440p a vycházejí příliš velké, vyberte v panelu 1x, nebo si to nastavte sami:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

Změny `GDK_SCALE` se vztahují na aplikace spuštěné po změně (a GTK respektuje pouze celá čísla, takže ji udržujte na nejbližším celém čísle škálování vašeho monitoru). Takže po změně nezapomeňte ukončit okna, která máte příliš velká (nebo zavřete všechna okna pomocí `Ctrl + Alt + Del`!).

Hlavní poměry škálování monitoru (1x, 1.25x, 1.6x, 2x, 3x, 4x) můžete také rychle procházet pomocí `Super + /` pro vyšší a `Super + Alt + /` pro nižší, nebo si jeden vybrat z panelu displeje v horní liště. Tyto změny se týkají pouze monitoru, na který jste zaměřeni, takže obrazovka notebooku a externí displej mohou mít každý své vlastní škálování. Panel také nastavuje jas, rozlišení, obnovovací frekvenci a otočení každého monitoru a má posuvník velikosti textu popsaný níže. Vaše volby se pro daný fyzický monitor ukládají do `~/.local/state/omarchy/monitors/settings`, takže přetrvají restart a následují monitor do kteréhokoli portu nebo doku, do kterého jej příště zapojíte. Mají přednost před jakýmkoli pravidlem pro stejný monitor v `~/.config/hypr/monitors.lua`, které Omarchy nikdy neupravuje. Pokud byste své monitory raději nastavovali výhradně v tomto souboru, přidejte do něj `omarchy_monitor_panel_settings = false` a změny z panelu vydrží pouze do opětovného načtení Hyprlandu. Protože `GDK_SCALE` je jedna hodnota pro všechny obrazovky, zvolené škálování ji nastavuje podle monitoru s nejnižším škálováním, takže aplikace X11 vyjdou na hustší obrazovce trochu malé, místo aby byly na té druhé příliš velké.

### Zvětšování nebo zmenšování textu

Škálování monitoru mění velikost všeho. Pokud chcete jen větší nebo menší _text_, existuje na to jediný ovládací prvek:

```
omarchy display text size 14
```

Ten přijímá velikost v pixelech mezi 9 a 20 a pohybuje shellem Omarchy, aplikacemi GTK a vaším terminálem společně, takže celý desktop zůstává v proporcích. Spusťte jej bez argumentu, abyste zjistili, kde se právě nacházíte, a `omarchy display text size reset` pro návrat k výchozí hodnotě. Foot je jediný opozdilec: nemá žádný způsob, jak znovu načíst svou konfiguraci, takže běžící terminály si zachovají starou velikost, dokud neotevřete nový.

### Rozšíření a zrcadlení displejů notebooku

Když k notebooku připojíte externí obrazovku, displej se automaticky rozšíří. To ale můžete místo toho změnit na zrcadlení pomocí _Extend_ | _Mirror_ v panelu displeje v horní liště, _Trigger > Hardware_ v nabídce Omarchy nebo `Super + Ctrl + Alt + Delete`. To je obzvlášť užitečné, pokud je tou externí obrazovkou projektor a chcete něco ukazovat, zatímco pracujete.

Když používáte rozšíření, zavření víka notebooku automaticky vypne interní obrazovku. Otevření víka ji znovu zapne. Můžete to také ovládat ručně pomocí _Trigger > Hardware_ v nabídce Omarchy nebo `Super + Ctrl + Delete`.

Zatímco je notebook zapojený do napájení, zavření víka jej nikdy neuspí, takže notebook v doku zůstane vzhůru, i když se externí obrazovka nakrátko odpojí. Bez připojené externí obrazovky zavření víka na napájení jen zamkne. Na baterii zavření víka uspí jako obvykle.

### Uspořádání více obrazovek

Hyprland skvěle funguje s více obrazovkami. Panel displeje v horní liště je vykresluje tam, kde se nacházejí: přetáhněte jednu ke straně další, abyste ji tam přesunuli, a uspořádání se uloží spolu s ostatními nastaveními každého monitoru. Pro cokoli, co panel nepokrývá, si přečtěte více o tom, jak je rozložit, v [dokumentaci k monitorům Hyprlandu](https://wiki.hypr.land/Configuring/Basics/Monitors/). V Omarchy patří do `~/.config/hypr/monitors.lua` jako záznamy `hl.monitor` — soubor se dodává s okomentovanými příklady pro vypnutí monitoru, režimy, které panel nenabízí, 10bitové barvy a variabilní obnovovací frekvenci.

Každý monitor má svých vlastních 1 až 10 pracovních ploch, takže `Super + 1` vždy znamená první pracovní plochu monitoru, na kterém se nacházíte. V pozadí Hyprland stále čísluje pracovní plochy napříč všemi monitory: vaše obrazovka notebooku (nebo první monitor) dostane 1–10, další monitor 11–20 a tak dále a každý monitor si svůj blok zachová pokaždé, když jej zapojíte. Tato čísla používejte, pokud píšete [pravidla pracovních ploch](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) nebo pravidla oken pro konkrétní monitor, takže pracovní plocha 12 je druhou pracovní plochou vašeho druhého monitoru. `~/.local/state/omarchy/monitors/workspaces` uvádí, který blok má který monitor.

Klávesy se šipkami fungují napříč monitory, které ve vašem rozložení sdílejí hranu. Obrazovky, které se dotýkají pouze v rohu nebo mezi nimiž je mezera, nejsou sousedy, takže pro přechod mezi nimi použijte `Ctrl + Alt + Tab`.

| Klávesová zkratka | Napříč monitory |
| --- | --- |
| `Super + Arrow` | Přesune zaměření na monitor na té straně, jakmile v tom směru již nezbývá žádné okno |
| `Super + Shift + Arrow` | Prohodí s oknem na monitoru na té straně |
| `Super + Alt + Arrow` | Přesune okno do skupiny na monitoru na té straně |
| `Super + Shift + Ctrl + Arrow` | Přesune okno na monitor na té straně, na pracovní plochu, kterou zobrazuje |
| `Super + Shift + Alt + Arrow` | Přesune pracovní plochu na monitor na té straně a zachová její číslo, pokud je volné |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Přesune zaměření na další nebo předchozí monitor bez ohledu na rozložení |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Zůstávají na monitoru, na kterém se nacházíte |

Můžete se také podívat na [Hyprmon](https://github.com/erans/hyprmon/), pokud byste chtěli TUI, které vám pomůže s umístěním více obrazovek.

### Ovládání jasu

Jas monitoru se ovládá vyhrazenými funkčními klávesami pro zvýšení/snížení jasu. Pokud při stisknutí těchto kláves podržíte shift, přejdete na maximální nebo minimální jas. Klávesy ovládají displej, na který jste zaměřeni, takže externí monitory, které komunikují přes DDC/CI, se upravují stejným způsobem jako obrazovka notebooku.

### Displeje Apple

Pokud používáte displej Apple, běžné klávesy jasu na klávesnici budou také automaticky fungovat, pokud jste zaměřeni na displej Apple. Provádí se to příkazem `asdcontrol`.

Upozorňujeme, že pokud používáte displej Apple 6K XDR, můžete ve výpisu `hyprctl monitors` vidět přízračnou obrazovku. Tu můžete vypnout něčím jako `hl.monitor({ output = "DP-2", disabled = true })` v `~/.config/hypr/monitors.lua`.

Na počítačích Intel byste se měli k displejům Apple připojovat běžným kabelem Thunderbolt. Na jiných počítačích bez Thunderboltu budete obvykle muset použít [kabel DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N), aby to fungovalo.
