# Branding

Šetrič obrazovky aj obrazovka O programe zobrazujú logo Omarchy nakreslené textovými znakmi. Môžete ho nahradiť logom svojej firmy, vlastnou grafikou alebo niekoľkými slovami. Oboje zmeníte v ponuke Omarchy v časti _Vzhľad > Branding_ (`Super + Space`).

### Šetrič obrazovky

Logo šetriča obrazovky zmeníte v časti _Vzhľad > Branding > Šetrič obrazovky_. Je to ASCII logo, takže text môžete upraviť priamo, ale môžete mu dať aj obrázok png alebo svg a Omarchy ho prevedie do ASCII. Vyzerá to dosť dobre.

![Šetrič obrazovky animujúci logo Omarchy v textových znakoch](images/branding-screensaver.webp)

V tejto ponuke sú tri položky:

- **Upraviť text** otvorí súbor `~/.config/omarchy/branding/screensaver.txt` vo vašom editore. Napíšte alebo prilepte, čo len chcete: ASCII grafiku, svoje meno, neslušné slovo. Uložte a zatvorte a šetrič obrazovky sa okamžite spustí, aby ste to videli.
- **Nastaviť z obrázka** otvorí výber súboru pre png alebo svg, prevedie ho do ASCII a ukáže vám výsledok. Logá s jasnou siluetou fungujú oveľa lepšie ako fotografie.
- **Obnoviť predvolené** vráti späť logo Omarchy.

### Obrazovka O programe

Rovnaké tri možnosti nájdete v časti _Vzhľad > Branding > O programe_ pre obrazovku _O programe_, ktorú otvoríte z ponuky Omarchy, a fungujú úplne rovnako. Súbor je `~/.config/omarchy/branding/about.txt` a okno O programe sa po každej zmene zobrazí. Grafika pre O programe sa prevádza do menšej veľkosti ako grafika šetriča obrazovky, pretože sa musí zmestiť do okna, a nie vyplniť celý displej.

Kým je okno otvorené, každých pár sekúnd prejde cez grafiku pás jasného bieleho svetla. Dostane ho aj vaša vlastná grafika, pokiaľ je každý znak v nej široký jeden stĺpec, čo všetko, čo vznikne cez _Nastaviť z obrázka_, spĺňa. Grafika vytvorená z emoji alebo znakov s dvojnásobnou šírkou zostáva nehybná, a rovnako aj obrazovka, ak si ponecháte vlastnú konfiguráciu fastfetch. Je to zámer, nie chyba.

![Obrazovka O programe s logom Omarchy vedľa podrobností o hardvéri a softvéri](images/branding-about.webp)

### Prevod obrázkov vo vlastnej réžii

Obe možnosti _Nastaviť z obrázka_ len volajú `omarchy transcode ascii`, ktorý môžete spustiť aj priamo, ak chcete mať prevod pod kontrolou:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Berie `--width` a `--height` v stĺpcoch a riadkoch terminálu, `--mode` buď `braille` (predvolené a oveľa jemnejšie), alebo `block`, percento `--threshold` na určenie, ktoré pixely sa považujú za súčasť loga, a `--invert` pre prípad, keď je vaše logo svetlé na tmavom pozadí. Ak z prevodu vyjde machuľa, zvyčajne treba pohnúť práve thresholdom.

### Slová namiesto loga

`omarchy ascii` kreslí text fontom Delta Corps Priest 1, FIGlet fontom, ktorým je nakreslené aj samotné slovo Omarchy, takže šetrič obrazovky môže niečo hovoriť namiesto toho, aby ukazoval obrázok:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Text berie ako argumenty, alebo ho číta z rúry, keď nedostane žiadny. Font obsahuje len písmená a medzery, žiadne číslice ani interpunkciu, takže všetko ostatné vynechá a príkaz vám povie, ktoré znaky zahodil.
