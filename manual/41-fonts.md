# Fonts

Omarchy uses one monospace font for everything: the terminal, the top bar, and anything else that asks for one. Out of the box that's JetBrainsMono Nerd Font, except on an install in Simplified Chinese, which starts with Maple Mono CN (see below).

![Neovim showing Ruby code in JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Change it under _Appearance > Font_ in the Omarchy menu (`Super + Space`).

Install other popular programming fonts via _Install > Style > Font_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka, and Maple Mono CN are all one click away. They come in their Nerd Font versions, which add the icon glyphs the top bar and terminal rely on. Installing one also switches the whole system to it, and you can switch back any time under _Appearance > Font_.

## Hinting

Hinting nudges the shapes of letters onto whole pixels. Stronger hinting gives crisper text on a regular 1x display, especially at small sizes, at the cost of bending the letters and their spacing away from how the font was drawn. On a 2x retina-class display there are enough pixels that it makes little difference.

Omarchy leaves this at the standard _Slight_ setting. If text looks soft on your display, pick _Full_ under _Appearance > Font Hinting_, or run `omarchy font hinting full`. The other choices are _None_ and _Medium_, and `omarchy font hinting reset` returns to the default. Apps that are already open pick up the change when you restart them.

## Chinese, Japanese, and Korean

Chinese, Japanese, and Korean share many characters but draw some of them differently, so the same character looks right to one reader and foreign to another. Picking one of these languages under _Setup > Region > Language_, or its input method, sets the matching forms for you.

To choose them yourself, run `omarchy font cjk` in a terminal with one of these:

| Argument | Forms |
| --- | --- |
| `jp` | Japanese |
| `kr` | Korean |
| `sc` | Simplified Chinese |
| `tc` | Traditional Chinese (Taiwan) |
| `hk` | Traditional Chinese (Hong Kong) |
| `default` | The system's choice, which is Japanese forms |

Two things keep their own forms whatever you set: text that a web page or document marks with its own language, and the whole desktop while its language is one of these three.

For a terminal that shows Chinese, use Maple Mono CN. It draws Han characters itself, each exactly two cells wide, in the same style as its Latin letters and icons. Omarchy installed in Simplified Chinese starts with it, and switching language later doesn't change the font.

Maple Mono CN always draws Han characters in mainland China's forms. So wherever it's your monospace font, monospace Han text looks its way, and neither the forms setting above nor a page's own language tag changes that. Those only reach the other fonts.
