# Fonts

Omarchy uses one monospace font for everything: the terminal, the top bar, and anything else that asks for one. Out of the box that's JetBrainsMono Nerd Font, except on an install in Simplified Chinese, which starts with Maple Mono CN (see below).

![Neovim showing Ruby code in JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Change it under _Appearance > Font_ in the Omarchy menu (`Super + Space`).

Install other popular programming fonts via _Appearance > Font > Install_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka, and Maple Mono CN are all one click away. They come in their Nerd Font versions, which add the icon glyphs the top bar and terminal rely on. Installing one also switches the whole system to it, and you can switch back any time under _Appearance > Font_.

## Persian

Persian text uses [Vazirmatn](https://github.com/rastikerdar/vazirmatn), a free and open source Persian typeface. Omarchy uses its Non-Latin version, so English letters and Western digits stay in your own fonts. It also covers Arabic-script text when an app doesn't say which language it is. Text marked as Arabic or Urdu keeps its existing fonts.

Many apps can't tell Persian from Arabic on an English desktop, because the two share a script. Folio, the top bar and other apps then show Persian in the Arabic font. Picking Persian under _Setup > Region > Language_, or adding the Persian keyboard layout, makes Vazirmatn your font for all Arabic-script text, Persian and Arabic alike. Run `omarchy font persian on` to set it yourself, or `omarchy font persian default` to go back. Urdu keeps its own font either way.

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
