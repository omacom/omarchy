# Teme

O temă stabilește dintr-o dată culorile și fundalul întregului sistem. Omarchy vine cu douăzeci și trei de teme frumoase. Poți alege între ele prin _Aspect > Temă_ din meniul Omarchy (`Super + Space`) sau poți sări direct la selectorul de teme folosind `Super + Ctrl + T`.

Fiecare temă stilizează desktopul, terminalul, Neovim, Activity Monitor (btop), browserul tău (Chrome, Chromium, Edge sau Brave) și întregul shell Omarchy: bara de sus, meniul, notificările, ferestrele pop-up pentru volum și luminozitate și ecranul de blocare. Pentru Obsidian, trebuie să selectezi manual tema Omarchy prin _Aspect > Teme_ în interiorul aplicației.

Temele au un set de imagini de fundal între care poți alege folosind `Super + Ctrl + W`. Vezi [fundaluri](40-backgrounds.md) pentru a le adăuga pe ale tale.

Poți găsi și mai multe teme pe [pagina cu teme suplimentare](https://omarchy.org/themes/) sau chiar să-ți [creezi propria temă](43-making-your-own-theme.md).

### Pictogramele aplicațiilor

Pictogramele din lansatorul de aplicații și din dock sunt desenate în culorile temei tale, așa că se schimbă odată cu ea. Ele provin dintr-un set de pictograme, pe care îl alegi separat de temă din _Aspect > Pictograme_, din previzualizările fiecărui set, la fel cum alegi o temă:

- _Papercraft_ este setul implicit: tot ce vine instalat, desenat într-un singur stil. Aplicațiile cunoscute după logo, precum Chrome, HEY sau YouTube, își păstrează forma și preiau culorile temei.
- _Arcade_ desenează aceleași aplicații ca pixel art pe 8 biți, așa cum ar face o consolă de jocuri veche.
- _Original_ arată fiecare aplicație cu pictograma pe care i-a dat-o creatorul ei.

#### Instalarea și crearea seturilor de pictograme

Poți instala un set de pictograme creat de altcineva cu _Instalare > Stil > Pictograme_ (sau `omarchy icons install <git url>`), iar apoi îl poți elimina din nou din _Eliminare > Pictograme_. _Actualizare > Pictograme suplimentare_ aduce cea mai recentă versiune a seturilor pe care le ai instalate.

Pentru a-ți crea propriul set, pune pictogramele în `~/.config/omarchy/icons/<name>/`, câte un fișier pentru fiecare aplicație, numit după linia `Icon=` din fișierul `.desktop` al aplicației (intrarea ei din lansator):

- Un fișier care se termină în `.svg` este afișat ca atare.
- Un fișier care se termină în `.svg.tpl` este desenat în culorile temei: scrie `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` sau `{{ icon_orange }}` acolo unde vine o culoare.
- Adaugă un `preview.png` pentru a-ți arăta setul în selector. Fără unul, Omarchy desenează o previzualizare din pictogramele tale.

Setul implicit din `/usr/share/omarchy/icons/papercraft/` este un punct bun de pornire. Pentru a schimba o singură pictogramă din setul implicit, pune versiunea ta în `~/.config/omarchy/icons/papercraft/`.

### Pornire și autentificare

Ecranul care îți cere parola discului la pornirea computerului și ecranul de autentificare urmează și ele tema. De fiecare dată când schimbi tema, ele preiau fundalul, textul, accentul și culorile roșii ale acesteia, așa că nu există un design separat pentru deblocare pe care să-l alegi. Pe Mac-urile Apple Silicon, ecranul pentru parola discului păstrează aspectul implicit Omarchy, indiferent de temă.

![Ecranul pentru parola discului în trei teme, fiecare cu logo-ul Omarchy și câmpul pentru parolă în culorile temei respective](images/themes-login.webp)

### Temele

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
