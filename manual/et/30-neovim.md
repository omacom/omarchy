# Neovim

[Neovim](https://neovim.io/) on klaviatuuriga juhitav tekstiredaktor, mis töötab terminalis. See ei ole uutes installides vaikeredaktor (selleks on [Plain](20-guis.md#plain)), kuid see on installitud koos täieliku seadistusega, paketiga `omarchy-nvim`, mis on armastusega häälestatud näitama parimat, mis on karbist võttes võimalik. Ilma et peaksid kirjutama ainsatki konfiguratsioonirida! See on ehitatud [LazyVimile](https://www.lazyvim.org/), Neovimi pluginate ja konfiguratsioonide distributsioonile. See on äge.

Neovim on [vi redaktori](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) moodne teostus, mille Bill Joy lõi juba 1976. aastal. See on modaalne redaktor, kus sisestusrežiim ja käsurežiim on eraldatud, ja see on omamoodi supervõime, kui õpid ära kas või osa uskumatult sügavast klahvikäskude komplektist. Kuid sellel on ka omajagu õppimiskurv!

## Neovimi käivitamine

Tavaliselt on kõige lihtsam Neovimi terminalist juhtida, liikudes kataloogi, kus soovid töötada, ja tippides `n`. `n` on käsu `nvim` alias, mis avab vaikimisi praeguse kataloogi. Üksiku faili saad avada käsuga `n myfile.txt`.

`Super + Shift + N` käivitab sinu vaikeredaktori, milleks on uutes installides Plain. Vali jaotuses _Setup > Defaults > Editor_ Neovim, et see käivitaks selle asemel Neovimi.

## Vimi õppimine

Kui oled vim-stiilis redigeerimisega täiesti uus, soovitan sul vaadata YouTube'is [ThePrimeageni sarja Vim As Your Editor](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R). See õpetab sulle põhitõed. Tea lihtsalt, et erinevalt tuttavamatest peavoolu redaktoritest kulub sul vimiga elementaarse vilumuse saavutamiseks kauem aega. Kuid kui selle saavutad, on kasu ka suurem.

Kui soovid omandada vimi põhikeele, olen kirjutanud [kolmeosalisest süntaksist](https://world.hey.com/dhh/wonderful-vi-a1d034d3) ja sellest, kuidas need ägedad komboliigutused teha!

Neovim on põhimõtteliselt lõputult konfigureeritav. Kui tahad tõesti hulluks minna, saad luua oma Neovimi konfiguratsiooni nullist. [Typecraftil on suurepärane kursus Neovimi nullist seadistamise kohta](https://www.youtube.com/watch?v=zHTeCSVAFNY). Ja [ThePrimeagenil on samuti üks](https://www.youtube.com/watch?v=w7i4amO_zaE).

## LazyVimi põhitõed

Ma ei hakka sulle selles lühikeses sissejuhatuses vimi õpetama, kuid saan näidata sulle mõningaid LazyVimi põhitõdesid ja seda, kuidas ringi liikuda.

Esiteks on Neovimil leader-klahvi idee. See on põhimõtteliselt värav kõigi käskude juurde. LazyVim on selleks seadnud `Space`. Nii et vajuta lihtsalt seda, oota sekund, ja näed hunnikut valikuid otse kohapeal selgitatuna.

Siin on mõned põhikäsud, mida ma kogu aeg kasutan:

- `Space Space` - Leia häguotsinguga suvaline fail praeguses kataloogis.
- `Space S G` - Otsi kõigist failidest grepiga koos eelvaatega.
- `Space E` - Lülita failipuu sisse/välja.
- `Ctrl + W W` - Hüppa failipuust redaktorisse ja tagasi.
- `Shift + H` - Liigu avatud vahekaartide vahel vasakule (vim nimetab neid puhvriteks).
- `Shift + L` - Liigu avatud vahekaartide vahel paremale.
- `Space B D` - Sulge vahekaart.
- `Space B O` - Sulge kõik muud vahekaardid peale praeguse.
- `Space G G` - Käivita LazyGit hõljuvas paanis praegusest kataloogist.
- `Space U W` - Lülita pehme mähkimine sisse/välja.

Kui oled failipuus (`Space E` selle näitamiseks, `Ctrl + W W` sinna hüppamiseks), saad lisada uue faili klahviga `a` või uue kataloogi klahviga `A`. Vajuta puus olles `?`, et näha kõiki käske.

Kõiki võimalikke käske näed [LazyVimi klahvimäärangute lehel](https://www.lazyvim.org/keymaps) ja ülaltoodud käsud on ka [kiirklahvide](10-hotkeys.md#neovim-w-lazyvim) viites.

## Neovimi kasutamine sudo-redigeerimiste jaoks

Kui pead redigeerima faile, mida saad muuta ainult administraatorina (root), käivita `sudoedit /etc/sudoers.d/00-sudo-only-file`. See avab sinu vaikeredaktori, nii et seadista jaotuses _Setup > Defaults > Editor_ Neovim, kui soovid seda seal kõigi oma pluginatega kasutada.
