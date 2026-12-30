# Monitory

Téměř všechno o vašich obrazovkách nastavíte na jednom místě: v panelu displeje v horní liště, který otevřete kliknutím na ikonu displeje nebo stisknutím `Super + Ctrl + D`. Nastavuje měřítko, jas, rozlišení, obnovovací frekvenci, rotaci a pozici každého monitoru a navíc velikost textu pro celou plochu. Tato kapitola popisuje panel, klávesové zkratky, které s ním souvisejí, a konfigurační soubor pro těch několik věcí, které panel neobsáhne.

![Panel displeje s posuvníkem velikosti textu, tlačítky měřítka od 1x do 4x a rozložením dvou monitorů](images/monitors-display-panel.webp)

### Škálování

Měřítko určuje, jak velké se všechno kreslí. Omarchy nechá Hyprland, aby pro každý monitor vybral měřítko, takže displej s nižší hustotou není nucen na 2x. Pokud vám tato volba nevyhovuje, řekněme na 27" nebo 32" 4K, změňte ji:

- Vyberte měřítko v panelu displeje (`Super + Ctrl + D`), nebo
- Procházejte hlavní hodnoty (1x, 1.25x, 1.5x, 2x, 3x, 4x) pomocí `Super + /` pro vyšší a `Super + Alt + /` pro nižší.

Tak či tak se změna projeví jen na monitoru, na který jste zaměřeni, takže obrazovka notebooku a externí displej mohou mít každý své vlastní měřítko.

Vaše volby v panelu se ukládají pro každý fyzický monitor do `~/.local/state/omarchy/monitors/settings`, takže přetrvají restart a monitor doprovodí do kteréhokoli portu nebo doku, do kterého ho příště zapojíte.

#### Když některé aplikace vycházejí příliš velké

Aplikace GTK a X11 sdílejí jedno měřítko pro všechny obrazovky. Omarchy nastavuje `GDK_SCALE` z nejnižšího měřítka připojeného monitoru, zaokrouhleného na celé číslo, ještě než otevřete panel displeje. Na dvou různých obrazovkách mohou tyto aplikace na té hustší vypadat trochu malé.

Pokud je automatické měřítko pro váš displej špatné, vyberte měřítko v panelu a restartujte aplikace, které vypadají špatně. Pokud aplikace otevřené ze spouštěče stále používají dřívější měřítko, odhlaste se a znovu přihlaste. `GDK_SCALE` můžete také nastavit řádkem jako `hl.env("GDK_SCALE", "1")` v `~/.config/hypr/monitors.lua`. Přednost má měřítko uložené v panelu pro připojený monitor.

### Zvětšení nebo zmenšení textu

Škálování monitoru mění velikost úplně všeho. Pokud chcete jen větší nebo menší _text_, použijte posuvník velikosti textu v panelu displeje nebo příkaz, který za ním stojí:

```
omarchy display text size 14
```

Ten bere velikost v pixelech mezi 9 a 20 a posouvá společně prostředí Omarchy, aplikace GTK a váš terminál, takže celá plocha zůstává v poměru. Spusťte ho bez argumentu, abyste zjistili, jak na tom jste, a `omarchy display text size reset`, abyste se vrátili k výchozí hodnotě. Foot je jediný opozdilec: nemá jak znovu načíst svou konfiguraci, takže spuštěné terminály si zachovají starou velikost, dokud neotevřete nový.

### Ovládání jasu

Jas monitoru se ovládá vyhrazenými funkčními klávesami pro zvýšení a snížení jasu. Když při jejich stisknutí podržíte `Shift`, přejdete na maximální nebo minimální jas. Klávesy ovládají displej, na který jste zaměřeni, takže externí monitory se nastavují stejně jako obrazovka notebooku, buď přes podsvícení jádra, které monitor zpřístupňuje, nebo přes DDC/CI (standard pro ovládání monitoru přes jeho kabel).

### Rozšíření a zrcadlení displejů notebooku

Když k notebooku připojíte externí obrazovku, displej se automaticky rozšíří. Místo toho to můžete změnit na zrcadlení pomocí _Extend_ | _Mirror_ v panelu displeje, _Trigger > Hardware_ v nabídce Omarchy nebo `Super + Ctrl + Alt + Delete`. To se hodí zejména tehdy, když je tou externí obrazovkou projektor a chcete něco ukázat, zatímco pracujete.

Když máte plochu rozšířenou, zavření víka notebooku automaticky vypne interní obrazovku a otevření víka ji zase zapne. Můžete to také ovládat ručně pomocí _Trigger > Hardware_ v nabídce Omarchy nebo `Super + Ctrl + Delete`.

Co zavření víka udělá, závisí na napájení a obrazovkách:

| Situace | Zavření víka |
| --- | --- |
| Připojeno k napájení, připojená externí obrazovka | Notebook zůstane vzhůru, i když se externí obrazovka na chvíli odpojí |
| Připojeno k napájení, žádná externí obrazovka | Notebook se zamkne, ale neuspí |
| Na baterii | Notebook se uspí jako obvykle |

### Uspořádání více obrazovek

Panel displeje kreslí vaše obrazovky tam, kde se nacházejí: přetáhněte jednu ke straně jiné, abyste ji tam přesunuli, a uspořádání se uloží spolu s ostatními nastaveními každého monitoru.

Pro cokoli, co panel nepokrývá, přidejte do `~/.config/hypr/monitors.lua` položky `hl.monitor`. Soubor se dodává se zakomentovanými příklady, jak nechat monitor vypnutý, jak nastavit režimy, které panel nenabízí, 10bitové barvy a variabilní obnovovací frekvenci, a zbytek najdete v [dokumentaci Hyprland k monitorům](https://wiki.hypr.land/Configuring/Basics/Monitors/). Podívat se můžete také na [Hyprmon](https://github.com/erans/hyprmon/), pokud chcete TUI, které vám pomůže s umístěním více obrazovek.

Omarchy soubor `monitors.lua` nikdy neupravuje a volby provedené v panelu mají přednost před jakýmkoli pravidlem pro stejný monitor v tomto souboru. Pokud raději nastavujete monitory výhradně v tomto souboru, přidejte do něj `omarchy_monitor_panel_settings = false` a změny z panelu vydrží jen do opětovného načtení Hyprland.

### Přecházení mezi obrazovkami

Klávesy se šipkami fungují přes monitory, které ve vašem rozložení sdílejí hranu. Obrazovky, které se dotýkají jen v rohu nebo mezi nimiž je mezera, nejsou sousedé, takže k přechodu mezi nimi použijte `Ctrl + Alt + Tab`.

| Klávesová zkratka | Mezi monitory |
| --- | --- |
| `Super + Arrow` | Přesune zaměření na monitor na dané straně, jakmile v daném směru už nezbývá žádné okno |
| `Super + Shift + Arrow` | Prohodí s oknem na monitoru na dané straně |
| `Super + Alt + Arrow` | Přesune okno do skupiny na monitoru na dané straně |
| `Super + Shift + Ctrl + Arrow` | Přesune okno na monitor na dané straně, na pracovní plochu, kterou zobrazuje |
| `Super + Shift + Alt + Arrow` | Přesune pracovní plochu na monitor na dané straně a zachová její číslo, pokud je volné |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Přesune zaměření na další nebo předchozí monitor, bez ohledu na rozložení |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Zůstanou na monitoru, na kterém jste |

### Pracovní plochy na každém monitoru

Každý monitor má svých vlastních 1 až 10 pracovních ploch, takže `Super + 1` vždy znamená první pracovní plochu monitoru, na kterém jste.

Zbytek potřebujete jen tehdy, pokud píšete pro konkrétní monitor [pravidla pracovních ploch](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland nebo pravidla oken. V pozadí Hyprland stále čísluje pracovní plochy napříč všemi monitory: vaše obrazovka notebooku (nebo první monitor) dostane 1–10, další monitor 11–20 a tak dále a každý monitor si svůj blok zachová pokaždé, když ho připojíte. Tato čísla používejte ve svých pravidlech, takže pracovní plocha 12 je druhá pracovní plocha vašeho druhého monitoru. Soubor `~/.local/state/omarchy/monitors/workspaces` uvádí, který blok každý monitor má.

### Displeje Apple

Pokud používáte displej Apple, běžné klávesy pro jas na klávesnici také automaticky fungují, když jste na něj zaměřeni. Děje se to přes podsvícení jádra, když ho displej zpřístupňuje, a jinak přes příkaz `asdcontrol`.

Na počítačích Intel se k displejům Apple připojujte běžným kabelem Thunderbolt. Na ostatních počítačích bez Thunderbolt budete obvykle muset použít [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N), aby to fungovalo. Tento kabel je také tím, díky čemu reproduktory a webkamera Studio Display fungují spolehlivě.

Pokud používáte displej Apple 6K XDR, můžete ve výpisu `hyprctl monitors` vidět fantomovou obrazovku. Můžete ji vypnout něčím jako `hl.monitor({ output = "DP-2", disabled = true })` v `~/.config/hypr/monitors.lua`.

### Jaký monitor koupit

Omarchy je nejlepší na displeji třídy retina s podporou 2x. To potřebujete k těm pěkným, ostrým programátorským fontům a právě na to je optimalizována téměř všechna nová prémiová notebooková zařízení s obrazovkami s vysokým rozlišením. Na desktopu to znamená 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) nebo 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
