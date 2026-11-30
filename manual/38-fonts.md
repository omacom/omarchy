# Fonts

Omarchy uses JetBrainsMono Nerd Font as both the terminal and system font by default, except on an install in Simplified Chinese, which starts with Maple Mono CN, or in Japanese, which starts with UDEV Gothic (see below).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

You can change this through the _Appearance > Font_ menu in the Omarchy menu (`Super + Space`). That sets the monospace font everywhere: the terminal, the bar, and anything else that asks for it.

You can install other popular programming fonts via _Install > Style > Font_ in the Omarchy menu: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka, Maple Mono CN, and UDEV Gothic are all one click away, in their Nerd Font versions so the glyphs in the bar and terminal keep working. Installing one also switches the whole system to it, and you can switch back any time under _Appearance > Font_.

## Chinese, Japanese, and Korean

Chinese, Japanese, and Korean share many characters but draw some of them differently, so the same character looks right to one reader and foreign to another. Picking one of these languages under _Setup > Region > Language_, or its input method, sets the matching forms. To choose them yourself, run `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan), or `hk` (Hong Kong) in a terminal; `omarchy font cjk default` goes back to the system's choice, which is Japanese forms. Text a web page or document marks with its own language, and the whole desktop while it is in one of these languages, keeps that language's forms.

For a terminal that shows Chinese, Maple Mono CN draws Han characters itself, each exactly two cells wide, in the same style as its Latin letters and icons. Omarchy installed in Simplified Chinese starts with it; switching language later doesn't change the font. Because it draws Han itself, in mainland China's forms, the forms setting above, and the language a page or document tags its text with, reach only the fallback fonts: wherever Maple Mono is the monospace font, Han in monospace text is drawn its way.

For Japanese, UDEV Gothic pairs JetBrains Mono's letter design, narrowed to half a kanji's width, with BIZ UD Gothic's Japanese, so kana and kanji are exactly two cells wide. Omarchy installed in Japanese starts with it. Like Maple Mono, it draws kanji itself, always in Japanese forms, whatever the forms setting says.
