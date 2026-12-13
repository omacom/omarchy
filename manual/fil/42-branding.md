# Pagba-brand

Ang screensaver at ang About screen ay parehong nagpapakita ng logo ng Omarchy, na iginuhit gamit ang mga karakter ng teksto. Maaari mo itong palitan ng logo ng iyong kumpanya, ng sarili mong likha, o ng ilang salita. Pareho itong mababago sa ilalim ng _Appearance > Branding_ sa menu ng Omarchy (`Super + Space`).

### Screensaver

Baguhin ang logo ng screensaver sa ilalim ng _Appearance > Branding > Screensaver_. Isa itong ASCII logo, kaya maaari mong direktang i-edit ang teksto, ngunit maaari ka ring magbigay ng png o svg na larawan, at iko-convert iyon ng Omarchy sa ASCII. Medyo astig ang itsura nito.

![Ang screensaver na nag-a-animate ng logo ng Omarchy gamit ang mga karakter ng teksto](images/branding-screensaver.webp)

May tatlong entry sa menu na iyon:

- **Edit Text** binubuksan ang `~/.config/omarchy/branding/screensaver.txt` sa iyong editor. I-type o i-paste ang kahit anong gusto mo: ASCII art, pangalan mo, isang bastos na salita. I-save at lumabas, at agad na magsisimula ang screensaver para makita mo ito.
- **Set From Image** binubuksan ang isang file picker para sa png o svg, ikino-convert ito sa ASCII, at ipinapakita sa iyo ang resulta. Mas epektibo ang mga logo na may malinaw na silhouette kaysa sa mga litrato.
- **Restore Default** ibinabalik ang logo ng Omarchy.

### Screen na About

Ang parehong tatlong opsyon ay nasa ilalim ng _Appearance > Branding > About_ para sa _About_ screen na makukuha mo mula sa menu ng Omarchy, at gumagana ang mga ito nang magkapareho. Ang file ay `~/.config/omarchy/branding/about.txt`, at lumalabas ang About window pagkatapos ng bawat pagbabago. Iko-convert ang sining ng About sa mas maliit na sukat kaysa sa screensaver, dahil kailangan itong magkasya sa isang window sa halip na punuin ang iyong display.

Habang bukas ang window, isang banda ng maliwanag na puting liwanag ang dumadaan sa sining bawat ilang segundo. Makukuha rin ito ng sarili mong sining, basta bawat karakter dito ay isang column ang lapad, na siyang ginagawa ng anumang nalilikha ng _Set From Image_. Ang sining na gawa sa emoji o sa mga karakter na double-width ay nananatiling hindi gumagalaw, at ganoon din ang screen kung magpapanatili ka ng sarili mong fastfetch config. Sadya iyon, hindi iyon bug.

![Ang About screen na may logo ng Omarchy sa tabi ng mga detalye ng hardware at software](images/branding-about.webp)

### Pag-convert ng mga larawan nang ikaw mismo

Parehong tumatawag lang ang dalawang opsyon na _Set From Image_ sa `omarchy transcode ascii`, na maaari mong direktang patakbuhin kung gusto mo ng kontrol sa conversion:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Tumatanggap ito ng `--width` at `--height` sa mga column at row ng terminal, ng `--mode` na alinman sa `braille` (ang default, at mas pino) o `block`, ng `--threshold` na porsyento para sa pagpapasya kung aling mga pixel ang bahagi ng logo, at ng `--invert` para kapag maputi ang iyong logo sa madilim na background. Kung maging isang mantsa ang kinalabasan ng isang conversion, ang threshold ang karaniwang dapat mong pakialaman.

### Mga salita sa halip na logo

Ang `omarchy ascii` ay gumuguhit ng teksto sa Delta Corps Priest 1, ang FIGlet font na ginamit din sa pagguhit ng mismong wordmark ng Omarchy, kaya maaaring may sabihin ang isang screensaver sa halip na magpakita ng larawan:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Tumatanggap ito ng teksto bilang mga argument, o binabasa ito mula sa isang pipe kapag walang ibinigay. Mga letra at espasyo lang ang mayroon ang font, walang mga digit o bantas, kaya anumang iba pa ay hindi isasama, at sasabihin sa iyo ng command kung aling mga karakter ang tinanggal nito.
