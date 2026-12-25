# Teme

O temă stabilește dintr-odată culorile și fundalul întregului sistem. Omarchy vine cu douăzeci și trei de teme frumoase. Le poți selecta prin _Aspect > Temă > Alege_ din meniul Omarchy (`Super + Space`) sau poți sări direct la selectorul de teme cu `Super + Ctrl + T`.

Fiecare temă stilizează desktopul, terminalul, Neovim, Activity Monitor (btop), browserul tău (Chrome, Chromium, Edge sau Brave) și întregul shell Omarchy: bara de sus, meniul, notificările, ferestrele pop-up pentru volum și luminozitate și ecranul de blocare. Pentru Obsidian, trebuie să selectezi manual tema Omarchy prin _Aspect > Teme_ din interiorul aplicației.

Temele au un set de imagini de fundal între care poți alege cu `Super + Ctrl + W`. Vezi [fundaluri](40-backgrounds.md) pentru a le adăuga pe ale tale.

Poți găsi și mai multe teme pe [pagina cu teme suplimentare](https://omarchy.org/themes/) sau chiar să [îți faci propria temă](43-making-your-own-theme.md).

### Cursoare de mouse

Deschide _Aspect > Cursoare > Alege_ pentru a previzualiza seturile în culorile tale actuale. **Kite**, cel implicit, are un indicator pliat și un inel care se învârte. **Arcade** combină marginile în trepte și o clepsidră pixelată cu pictogramele Arcade. Ambele urmează culorile tale atunci când schimbi temele. Alege **Adwaita** pentru a reveni la cursorul standard.

Temele de cursor pe care le instalezi singur, dintr-un pachet sau în `~/.local/share/icons`, apar în același selector, cu previzualizarea lor. Își păstrează propriile culori.

Poți rula și `omarchy cursors list`, `omarchy cursors current` și `omarchy cursors set Kite`. Instalează un set dintr-un depozit Git prin _Aspect > Cursoare > Instalează_ sau cu `omarchy cursors install <git-url>`. Ca să elimini unul, folosește _Aspect > Cursoare > Elimină_ sau `omarchy cursors remove <name>`. Eliminarea setului activ readuce Kite.

Indicatorul de pe desktop se schimbă imediat. Dacă o fereastră arată în continuare indicatorul anterior, închide și redeschide aplicația din lansator. Aplicațiile Qt, Electron, XWayland și Flatpak pot păstra cursorul încărcat la pornire. Un terminal pe care îl aveai deja deschis poate transmite alegerea anterioară proceselor sale copil.

### Pictogramele aplicațiilor

Pictogramele din lansatorul de aplicații și din dock sunt desenate în culorile temei tale, așa că se schimbă odată cu ea. Ele provin dintr-un set de pictograme, pe care îl alegi separat de temă prin _Aspect > Pictograme > Alege_, din previzualizările fiecărui set, în același fel în care alegi o temă:

- _Papercraft_ este cel implicit: tot ce vine instalat, desenat într-un singur stil. Aplicațiile cunoscute după logo, precum Chrome, HEY sau YouTube, își păstrează forma și preiau culorile temei.
- _Arcade_ desenează aceleași aplicații ca artă pixelată pe 8 biți, cum ar face-o o consolă de jocuri veche.
- _Original_ arată fiecare aplicație cu pictograma pe care i-a dat-o creatorul ei.

#### Instalarea și crearea seturilor de pictograme

Poți instala un set de pictograme făcut de altcineva prin _Aspect > Pictograme > Instalează_ (sau `omarchy icons install <git url>`) și îl poți elimina din nou prin _Aspect > Pictograme > Elimină_. _Aspect > Pictograme > Actualizează_ preia cea mai recentă versiune a seturilor pe care le-ai instalat.

Ca să îți faci propriul set, pune pictogramele în `~/.config/omarchy/icons/<name>/`, câte un fișier pentru fiecare aplicație, numit după linia `Icon=` din fișierul `.desktop` al aplicației (intrarea ei din lansator):

- Un fișier care se termină în `.svg` este afișat ca atare.
- Un fișier care se termină în `.svg.tpl` este desenat în culorile temei: scrie `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` sau `{{ icon_orange }}` acolo unde merge o culoare.
- Adaugă un `preview.png` pentru a-ți afișa setul în selector. Fără unul, Omarchy desenează o previzualizare din pictogramele tale.

Setul implicit din `/usr/share/omarchy/icons/papercraft/` este un bun punct de pornire. Ca să schimbi o singură pictogramă din setul implicit, pune versiunea ta în `~/.config/omarchy/icons/papercraft/`.

### Pornire și autentificare

Ecranul care îți cere parola unității atunci când pornește computerul și ecranul de autentificare urmează și ele tema. De fiecare dată când schimbi temele, ele preiau fundalul, textul, culoarea de accent și roșul acesteia, așa că nu există un design separat de deblocare pe care să îl alegi. Pe Mac-urile Apple Silicon, ecranul pentru parola unității păstrează aspectul implicit Omarchy, indiferent de temă.

![Ecranul pentru parola unității în trei teme, fiecare cu logo-ul Omarchy și câmpul pentru parolă în culorile temei respective](images/themes-login.webp)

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
