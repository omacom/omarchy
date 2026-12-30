# Neovim

[Neovim](https://neovim.io/) je urejevalnik besedila, ki ga upravljate s tipkovnico in ki teče v terminalu. Pri novih namestitvah ni privzeti urejevalnik (to je [Plain](20-guis.md#plain)), je pa nameščen s celovito nastavitvijo, paketom `omarchy-nvim`, ki je bil z ljubeznijo uglašen, da pokaže najboljše, kar je mogoče takoj po namestitvi. Ne da bi vam bilo treba napisati eno samo vrstico konfiguracije! Zgrajen je na [LazyVim](https://www.lazyvim.org/), distribuciji vtičnikov in konfiguracij za Neovim. Odličen je.

Neovim je sodobna izvedba [urejevalnika vi](<https://en.wikipedia.org/wiki/Vi_(text_editor)>), ki ga je Bill Joy ustvaril že davnega leta 1976. Je modalni urejevalnik, pri katerem sta način vstavljanja in ukazni način ločena, in je nekakšna supermoč, ko se naučite vsaj del neverjetno obsežnega nabora ukazov na tipke. A je tudi precej strma učna krivulja!

## Zagon Neovima

Neovim je običajno najlažje upravljati iz terminala, tako da se pomaknete v imenik, v katerem želite delati, in vtipkate `n`. `n` je vzdevek za `nvim`, ki bo privzeto odprl trenutni imenik. Posamezno datoteko lahko odprete z `n myfile.txt`.

`Super + Shift + N` zažene vaš privzeti urejevalnik, kar je pri novih namestitvah Plain. Pod _Setup > Defaults > Editor_ izberite Neovim, da se namesto njega zažene Neovim.

## Učenje vima

Če ste povsem novi v urejanju v slogu vima, vam priporočam, da si ogledate [serijo ThePrimeagen's Vim As Your Editor](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) na YouTubu. Ta vas bo naučila osnov. Le vedite, da boste za razliko od bolj znanih običajnih urejevalnikov za osnovno usposobljenost z vimom potrebovali dlje. Ko pa vam uspe, bo tudi nagrada večja.

Če se želite naučiti osnovnega jezika vima, sem pisal o [tridelni sintaksi](https://world.hey.com/dhh/wonderful-vi-a1d034d3) in o tem, kako izvesti tiste hude kombinacijske poteze!

Neovim je v bistvu neskončno nastavljiv. Če se res želite zdivjati, lahko ustvarite lastno konfiguracijo za Neovim iz nič. Tu je odličen tečaj [Typecraft o nastavitvi Neovima iz nič](https://www.youtube.com/watch?v=zHTeCSVAFNY). In [ThePrimeagen ima tudi enega](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Osnove LazyVima

V tem kratkem uvodu vas ne bom učil vima, lahko pa vam pokažem nekaj osnov LazyVima in kako se znajti v njem.

Najprej, Neovim pozna pojem vodilne tipke. Ta je v bistvu prehod do vseh ukazov. LazyVim jo je nastavil na `Space`. Torej jo samo pritisnite, počakajte sekundo in videli boste kup možnosti, razloženih kar v vrstici.

Tu je nekaj osnovnih ukazov, ki jih ves čas uporabljam:

- `Space Space` - Z mehkim iskanjem poiščite katero koli datoteko v trenutnem imeniku.
- `Space S G` - Iščite po vseh datotekah z grepom in s predogledom.
- `Space E` - Vklop/izklop drevesa datotek.
- `Ctrl + W W` - Skok z drevesa datotek v urejevalnik in nazaj.
- `Shift + H` - Premik v levo med odprtimi zavihki (vim jih imenuje buffers).
- `Shift + L` - Premik v desno med odprtimi zavihki.
- `Space B D` - Zaprite zavihek.
- `Space B O` - Zaprite vse druge zavihke razen trenutnega.
- `Space G G` - Zaženite LazyGit v lebdečem podoknu iz trenutnega imenika.
- `Space U W` - Vklop/izklop mehkega preloma vrstic.

Ko ste v drevesu datotek (`Space E` za prikaz, `Ctrl + W W` za skok tja), lahko z `a` dodate novo datoteko ali z `A` nov imenik. V drevesu pritisnite `?`, da vidite vse ukaze.

Vse možne ukaze si lahko ogledate na [strani LazyVim Keymaps](https://www.lazyvim.org/keymaps), zgornji pa so tudi v priročniku [bližnjice](10-hotkeys.md#neovim-w-lazyvim).

## Uporaba Neovima za urejanje s sudo

Če morate urejati datoteke, ki jih lahko spreminjate le kot skrbnik (root), zaženite `sudoedit /etc/sudoers.d/00-sudo-only-file`. Odpre vaš privzeti urejevalnik, zato pod _Setup > Defaults > Editor_ nastavite Neovim, če ga želite tam z vsemi svojimi vtičniki.
