# Teme

O temă stabilește dintr-o dată culorile și fundalul întregului sistem. Omarchy vine cu treizeci de teme frumoase. Le poți selecta prin _Appearance > Theme > Choose_ în meniul Omarchy (`Super + Space`) sau poți sări direct la selectorul de teme folosind `Super + Ctrl + T`.

Fiecare temă stilizează desktopul, terminalul, Neovim, Activity Monitor (btop), browserul tău (Chrome, Chromium, Edge sau Brave) și întregul shell Omarchy: bara de sus, meniul, notificările, ferestrele pop-up pentru volum și luminozitate și ecranul de blocare. Pentru Obsidian, trebuie să selectezi manual tema Omarchy prin _Appearance > Themes_ în interiorul aplicației.

Temele au un set de imagini de fundal între care poți alege folosind `Super + Ctrl + W`. Vezi [fundaluri](40-backgrounds.md) pentru a le adăuga pe ale tale.

_Vintage Machines_ este un card separat, aproape de final. Apasă `Enter` pentru a-l deschide și alege dintre _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ și _Omac OS X_, care transformă întregul desktop într-un alt computer, cu pictogramele, indicatoarele, barele de titlu, bara, screensaverul și ecranul de blocare proprii. `Escape` te duce înapoi.

Ultimul card, _More themes_, deschide temele realizate de comunitate pe [themes.omarchy.org](https://themes.omarchy.org). Tastează pentru a căuta și apasă `Enter` pentru a o instala pe cea aleasă și a trece la ea. _Appearance > Theme > Update_ preia cele mai noi versiuni ale lor. Poți, de asemenea, [să-ți faci propria temă](43-making-your-own-theme.md).

### Cursoare de mouse

Deschide _Appearance > Cursors > Choose_ pentru a previzualiza seturile în culorile tale actuale. **Kite**, cel implicit, are un indicator pliat și un inel care se învârte. **Arcade** îmbină marginile în trepte și o clepsidră pixelată cu pictogramele Arcade. **Monolith** este cel sobru: o pană fără coadă, margini drepte și colțuri ascuțite peste tot și un inel din blocuri pentru așteptare. Toate trei îți urmează culorile când schimbi temele. Alege **Adwaita** pentru a reveni la cursorul standard.

Temele de cursor pe care le instalezi singur, dintr-un pachet sau în `~/.local/share/icons`, apar în același selector, cu previzualizarea lor. Își păstrează culorile proprii.

Poți rula și `omarchy cursors list`, `omarchy cursors current` și `omarchy cursors set Kite`. Instalează un set dintr-un repository Git în _Appearance > Cursors > Install_ sau cu `omarchy cursors install <git-url>`. Pentru a elimina unul, folosește _Appearance > Cursors > Remove_ sau `omarchy cursors remove <name>`. Eliminarea setului activ readuce Kite.

Indicatorul de pe desktop se schimbă imediat. Dacă o fereastră arată încă indicatorul anterior, închide aplicația și redeschide-o din lansator. Aplicațiile Qt, Electron, XWayland și Flatpak pot păstra cursorul pe care l-au încărcat la pornire. Un terminal pe care îl aveai deja deschis poate transmite alegerea anterioară proceselor lansate din el.

### Pictogramele aplicațiilor

Pictogramele din lansatorul de aplicații și din dock sunt desenate în culorile temei tale, așa că se schimbă odată cu ea. Ele provin dintr-un set de pictograme, pe care îl alegi separat de temă în _Appearance > Icons > Choose_, din previzualizările fiecărui set, în același fel în care alegi o temă:

- _Papercraft_ este cel implicit: tot ce vine instalat, desenat într-un singur stil. Aplicațiile cunoscute după logo, precum Chrome, HEY sau YouTube, își păstrează forma și preiau culorile temei.
- _Arcade_ desenează aceleași aplicații ca pixel art pe 8 biți, cum ar face o consolă de jocuri veche.
- _Cutout_ le desenează ca imprimeuri îndrăznețe decupate manual, cu o margine de hârtie. Este setul cu care vine _Bound_.
- _Original_ arată fiecare aplicație cu pictograma pe care i-a dat-o creatorul ei.

#### Instalarea și crearea seturilor de pictograme

Poți instala un set de pictograme realizat de altcineva cu _Appearance > Icons > Install_ (sau `omarchy icons install <git url>`) și îl poți elimina din nou în _Appearance > Icons > Remove_. _Appearance > Icons > Update_ preia cea mai recentă versiune a seturilor pe care le ai instalate.

Pentru a-ți face propriul set, pune-ți pictogramele în `~/.config/omarchy/icons/<name>/`, câte un fișier per aplicație, numit după linia `Icon=` din fișierul `.desktop` al aplicației (intrarea ei din lansator):

- Un fișier care se termină în `.svg` este arătat ca atare.
- Un fișier care se termină în `.svg.tpl` este desenat în culorile temei: scrie `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` sau `{{ icon_orange }}` acolo unde merge o culoare.
- Adaugă un `preview.png` pentru a-ți arăta setul în selector. Fără unul, Omarchy desenează o previzualizare din pictogramele tale.

Setul implicit din `/usr/share/omarchy/icons/papercraft/` este un punct bun de pornire. Pentru a schimba o singură pictogramă din setul implicit, pune versiunea ta în `~/.config/omarchy/icons/papercraft/`.

### Pornire și autentificare

Ecranul care îți cere parola discului când pornește computerul și ecranul de autentificare urmează și ele tema. De fiecare dată când schimbi temele, ele preiau fundalul, textul, culoarea de accent și culorile roșii ale acesteia și propria ei imagine în locul logo-ului Omarchy, dacă are una, așa că nu există un design separat pentru deblocare pe care să-l alegi. O temă poate avea și o imagine pentru ecranul de oprire. Pe Mac-urile cu Apple Silicon, ecranul pentru parola discului păstrează aspectul implicit Omarchy, indiferent de temă.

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
