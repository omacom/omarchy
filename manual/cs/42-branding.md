# Branding

Spořič obrazovky i obrazovka About zobrazují logo Omarchy vykreslené pomocí textových znaků. Můžete ho nahradit logem své firmy, vlastní tvorbou nebo pár slovy. Obojí změníte v nabídce Omarchy pod _Vzhled > Branding_ (`Super + Space`).

### Spořič obrazovky

Logo spořiče obrazovky změníte pod _Vzhled > Branding > Screensaver_. Je to ASCII logo, takže můžete text upravovat přímo, ale můžete mu také předat obrázek png nebo svg a Omarchy ho převede do ASCII. Vypadá to docela dobře.

![Spořič obrazovky animující logo Omarchy v textových znacích](images/branding-screensaver.webp)

V této nabídce jsou tři položky:

- **Upravit text** otevře `~/.config/omarchy/branding/screensaver.txt` ve vašem editoru. Napište nebo vložte, cokoli chcete: ASCII art, své jméno, sprosté slovo. Uložte a ukončete a spořič obrazovky se okamžitě spustí, abyste si to mohli prohlédnout.
- **Nastavit z obrázku** otevře výběr souboru pro png nebo svg, převede ho do ASCII a ukáže vám výsledek. Loga s jasnou siluetou fungují mnohem lépe než fotografie.
- **Obnovit výchozí** vrátí zpět logo Omarchy.

### Obrazovka About

Stejné tři možnosti najdete pod _Vzhled > Branding > About_ pro obrazovku _About_, kterou otevřete z nabídky Omarchy, a fungují úplně stejně. Soubor je `~/.config/omarchy/branding/about.txt` a okno About se po každé změně objeví. Tvorba pro About se převádí na menší velikost než ta pro spořič obrazovky, protože se musí vejít do okna, místo aby vyplnila celý displej.

Dokud je okno otevřené, každých pár sekund přes tvorbu přejede pás jasného bílého světla. Vaše vlastní tvorba ho dostane také, pokud je každý znak v ní široký jeden sloupec, což platí pro vše, co vytvoří _Nastavit z obrázku_. Tvorba složená z emoji nebo znaků o dvojité šířce zůstává nehybná, a stejně je tomu i v případě, že si ponecháte vlastní konfiguraci fastfetch. Je to záměr, ne chyba.

![Obrazovka About s logem Omarchy vedle podrobností o hardwaru a softwaru](images/branding-about.webp)

### Převod obrázků vlastními silami

Obě možnosti _Nastavit z obrázku_ pouze volají `omarchy transcode ascii`, což můžete spustit i přímo, pokud chcete mít nad převodem kontrolu:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Přijímá `--width` a `--height` ve sloupcích a řádcích terminálu, `--mode` buď `braille` (výchozí a mnohem jemnější), nebo `block`, procento `--threshold` pro určení, které pixely se počítají jako součást loga, a `--invert` pro případ, že je vaše logo světlé na tmavém pozadí. Pokud převod dopadne jako skvrna, je threshold obvykle tím knoflíkem, kterým je třeba otočit.

### Slova místo loga

`omarchy ascii` kreslí text písmem Delta Corps Priest 1, písmem FIGlet, kterým je vykreslen i samotný slovní znak Omarchy, takže spořič obrazovky může něco říkat, místo aby ukazoval obrázek:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Text přijímá jako argumenty, nebo ho čte z roury, pokud žádné nedostane. Písmo obsahuje pouze písmena a mezery, žádné číslice ani interpunkci, takže cokoli jiného se vynechá a příkaz vám řekne, které znaky zahodil.
