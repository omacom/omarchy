# Fonts

Omarchy uses JetBrainsMono Nerd Font as both the terminal and system font by default, except on an install in Simplified Chinese, which starts with Maple Mono CN (see below).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

You can change this through the _Appearance > Font_ menu in the Omarchy menu (`Super + Space`). That sets the monospace font everywhere: the terminal, the bar, and anything else that asks for it.

You can install other popular programming fonts via _Install > Style > Font_ in the Omarchy menu: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka, and Maple Mono CN are all one click away, in their Nerd Font versions so the glyphs in the bar and terminal keep working. Installing one also switches the whole system to it, and you can switch back any time under _Appearance > Font_.

## Terminal font size

The terminal font is 9pt by default. To make only the terminal bigger or smaller, run `omarchy terminal font size 12` (any whole size from 6 to 24), `omarchy terminal font size` to see the current one, and `omarchy terminal font size reset` to go back to 9pt. It changes Alacritty, Ghostty, Kitty, and Foot together and leaves the bar, menus, and apps alone. Running terminals pick it up right away, except Foot, which needs a new window.

To scale text across the whole desktop instead, use `omarchy display text size` (see [Monitors](33-monitors.md)). That sets the terminal too, in proportion with everything else, so run `omarchy terminal font size` after it if you want the terminal to differ.

## Chinese, Japanese, and Korean

Chinese, Japanese, and Korean share many characters but draw some of them differently, so the same character looks right to one reader and foreign to another. Picking one of these languages under _Setup > Region > Language_, or its input method, sets the matching forms. To choose them yourself, run `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan), or `hk` (Hong Kong) in a terminal; `omarchy font cjk default` goes back to the system's choice, which is Japanese forms. Text a web page or document marks with its own language, and the whole desktop while it is in one of these languages, keeps that language's forms.

For a terminal that shows Chinese, Maple Mono CN draws Han characters itself, each exactly two cells wide, in the same style as its Latin letters and icons. Omarchy installed in Simplified Chinese starts with it; switching language later doesn't change the font. Because it draws Han itself, in mainland China's forms, the forms setting above, and the language a page or document tags its text with, reach only the fallback fonts: wherever Maple Mono is the monospace font, Han in monospace text is drawn its way.
