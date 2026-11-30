# Fonts

Omarchy uses JetBrainsMono Nerd Font as both the terminal and system font by default.

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

You can change this through the _Appearance > Font_ menu in the Omarchy menu (`Super + Space`). That sets the monospace font everywhere: the terminal, the bar, and anything else that asks for it.

You can install other popular programming fonts via _Install > Style > Font_ in the Omarchy menu: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, and Iosevka are all one click away, in their Nerd Font versions so the glyphs in the bar and terminal keep working. Installing one also switches the whole system to it, and you can switch back any time under _Appearance > Font_.

## Chinese, Japanese, and Korean

Chinese, Japanese, and Korean share many characters but draw some of them differently, so the same character looks right to one reader and foreign to another. Picking one of these languages under _Setup > Region > Language_, or its input method, sets the matching forms. To choose them yourself, run `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan), or `hk` (Hong Kong) in a terminal; `omarchy font cjk default` goes back to the system's choice, which is Japanese forms. Text a web page or document marks with its own language, and the whole desktop while it is in one of these languages, keeps that language's forms.

Simplified Chinese also switches the terminal and monospace font to Maple Mono NF CN, unless you have already picked a font. It draws Han characters itself, each exactly two cells wide, in the same style as its Latin letters and Nerd Font icons, where JetBrainsMono borrows them from a fallback font. It comes with every Omarchy install, so you can pick it under _Appearance > Font_ in any language. Because it draws Han itself, the forms setting above reaches only the fallback fonts, not the characters Maple Mono draws, which follow mainland China's forms. That's why Traditional Chinese and Japanese don't switch to it, and Korean doesn't either, since it has no Hangul. Like the input method a language brings, the font stays if you later switch to another language; pick another under _Appearance > Font_.
