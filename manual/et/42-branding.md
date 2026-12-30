# Bränding

Nii ekraanisäästja kui ka Teave kuva näitavad Omarchy logo, mis on joonistatud tekstimärkidega. Saad selle asendada oma ettevõtte logo, omaenda kunsti või mõne sõnaga. Mõlemat muudetakse Omarchy menüüs jaotises _Appearance > Branding_ (`Super + Space`).

### Ekraanisäästja

Ekraanisäästja logo saad muuta jaotises _Appearance > Branding > Screensaver_. See on ASCII logo, nii et saad teksti otse muuta, aga võid anda sellele ka png- või svg-pildi ja Omarchy teisendab selle ASCII-ks. See näeb päris lahe välja.

![Ekraanisäästja, mis animeerib Omarchy logo tekstimärkides](images/branding-screensaver.webp)

Selles menüüs on kolm valikut:

- **Edit Text** avab sinu redaktoris faili `~/.config/omarchy/branding/screensaver.txt`. Kirjuta või kleebi sinna mida iganes soovid: ASCII kunst, oma nimi, mõni ropp sõna. Salvesta ja välju ning ekraanisäästja käivitub kohe, et saaksid tulemust näha.
- **Set From Image** avab failivalija png- või svg-faili jaoks, teisendab selle ASCII-ks ja näitab sulle tulemust. Selge siluetiga logod toimivad palju paremini kui fotod.
- **Restore Default** paneb Omarchy logo tagasi.

### Teave kuva

Samad kolm valikut asuvad jaotise _Appearance > Branding > About_ all Teave kuva jaoks, mille saad Omarchy menüüst, ja need toimivad identselt. Fail on `~/.config/omarchy/branding/about.txt` ja Teave aken ilmub pärast iga muudatust. Teave kuva kunst teisendatakse väiksemaks kui ekraanisäästja oma, sest see peab mahtuma aknasse, mitte täitma kogu sinu ekraani.

Kuni aken on avatud, pühib iga paari sekundi tagant üle kunsti ereda valge valguse riba. Ka sinu oma kunst saab selle, kui iga märk selles on ühe veeru laiune, mida kõik _Set From Image_ abil loodud teosed on. Emoji'dest või kahe laiuse märkidest koostatud kunst jääb paigale, ja samuti jääb kuva paigale, kui sul on oma fastfetch konfiguratsioon. See on taotluslik, mitte viga.

![Teave kuva koos Omarchy logoga riistvara ja tarkvara üksikasjade kõrval](images/branding-about.webp)

### Piltide ise teisendamine

Mõlemad _Set From Image_ valikud kutsuvad lihtsalt välja käsu `omarchy transcode ascii`, mida saad teisenduse üle kontrolli saamiseks ka otse käivitada:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

See võtab `--width` ja `--height` terminali veergude ja ridadena, `--mode`, mis on kas `braille` (vaikevalik ja palju peenem) või `block`, `--threshold` protsendi, et otsustada, millised pikslid loetakse logo osaks, ja `--invert` juhuks, kui sinu logo on hele tumedal taustal. Kui teisendus tuleb välja nagu üks suur laik, on lävi tavaliselt see nupp, mida keerata.

### Sõnad logo asemel

`omarchy ascii` joonistab teksti fondis Delta Corps Priest 1, FIGlet fondis, milles on joonistatud ka Omarchy sõnamärk ise, nii et ekraanisäästja saab midagi öelda, selle asemel et pilti näidata:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

See võtab teksti argumentidena või loeb selle torust, kui ühtegi argumenti ei anta. Fondis on ainult tähed ja tühikud, ei numbreid ega kirjavahemärke, nii et kõik muu jäetakse välja ja käsk ütleb sulle, millised märgid see ära jättis.
