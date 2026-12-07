# Forrit í skjáhermi

TUI (terminal user interface) er forrit á heilum skjá sem keyrir inni í skjáherminum og er stýrt af lyklaborðinu. Omarchy reiðir sig á slík forrit vegna þess að þau eru fljót, fylgja þemanu þínu og virka eins yfir SSH. Hér eru þau sem fylgja uppsett.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) er yndislegur valkostur við eitthvað á borð við GitHub Desktop forritið, og það keyrir inni í skjáherminum.

Þú getur keyrt það beint með því að fara í hvaða möppu sem er undir stjórn Git og keyra `lazygit`. Eða þú getur keyrt það inni í [Neovim](30-neovim.md) þar sem hægt er að ræsa það með `Space G G`.

Þú hoppar á milli hinna ýmsu hluta með `Tab`. Í Files-hlutanum velur þú skrár fyrir staging með `Space` og getur síðan búið til nýtt commit með `c`. Þú getur séð allar tiltækar skipanir með `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) er fallegur auðlindastjóri sem sýnir notkun á minni, CPU, diski og neti. Hann listar líka öll virk ferli og gerir þér kleift að stjórna þeim.

Omarchy kallar hann Activity Monitor (Task Manager, ef þú kemur frá Windows) og þú ræsir hann úr forritavalinu eða með því að ýta á `Super + Shift + T`. Hann opnast sem fljótandi gluggi sem þú getur raðað sem flís með `Super + T`.

## Herdr

[Herdr](https://herdr.dev) er vinnusvæðastjóri fyrir skjáhermi, gerður til að keyra [agenta](32-ai.md) fyrir kóðun. Hann gefur þér vinnusvæði, flipa og hluta og heldur þeim öllum gangandi í viðvarandi setu sem þú getur aftengt þig frá og komið aftur í síðar, svipað og [Tmux](25-terminal.md#tmux).

Þú ræsir hann (eða tengist aftur við setuna sem þú átt fyrir) úr forritavalinu eða með `Super + Ctrl + Return`. Omarchy fylgir Herdr-stilling sem speglar Tmux-stillinguna þess, svo forskeytislykillinn er `Ctrl + Space` hér líka. Þú getur skoðað alla flýtilykla með `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) sýnir upplýsingar um kerfið, eins og útgáfu kjarna, keyrslutíma, þema, CPU, minni og fleira. Hann er arftaki hins vinsæla neofetch tóls.

Omarchy hefur pakkað þessu sem _System > About_ í Omarchy-valmyndinni (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) er retró tónlistarspilari fyrir skjáhermi, innblásinn af Winamp 2.x, með innbyggðum útvarpsstöðvum fyrir lo-fi takta. Ræstu hann með `Super + Shift + Alt + M` eða úr Omarchy-valmyndinni undir _Apps_. Ýttu á `?` til að fá allan listann yfir lykla.

## Hvað með Wi-Fi og Bluetooth?

Þú finnur engin TUI-forrit fyrir Wi-Fi og Bluetooth. Þau verk tilheyra spjöldunum í [efri stikunni](09-the-top-bar.md#the-panels). Smelltu á Wi-Fi táknið í efri stikunni (eða ýttu á `Super + Ctrl + N`) til að sjá net og tengjast, og smelltu á Bluetooth táknið (eða ýttu á `Super + Ctrl + B`) til að para og tengja tæki. Sjá [netkerfi](36-networking.md) fyrir meira.

## Að bæta við þínum eigin

Öll forrit í skjáhermi geta fengið fulla meðhöndlun sem forrit. Farðu í _Install > TUI_ í Omarchy-valmyndinni (`Super + Space`), gefðu því nafn, ræsingarskipun, gluggastíl og tákn, og það birtist í forritavalinu eins og hvert annað forrit. Þú getur fjarlægt það aftur undir _Remove > TUI_.
