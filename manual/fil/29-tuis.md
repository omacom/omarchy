# Mga App sa Terminal

Ang TUI (terminal user interface) ay isang full-screen na app na tumatakbo sa loob ng terminal at pinapatakbo mula sa keyboard. Umaasa ang Omarchy sa mga ito dahil mabilis ang mga ito, sumusunod ang mga ito sa tema mo, at pareho ang paggana ng mga ito sa SSH. Ito ang mga kasama nang naka-install.

## Lazygit

Ang [Lazygit](https://github.com/jesseduffield/lazygit) ay isang nakakatuwang alternatibo sa tulad ng GitHub Desktop application, at tumatakbo ito sa loob ng terminal.

Direkta mo itong mapapatakbo sa pamamagitan ng pagpunta sa anumang direktoryong pinamamahalaan ng Git at pagpapatakbo ng `lazygit`. O mapapatakbo mo ito sa loob ng [Neovim](30-neovim.md) kung saan masisimulan ito gamit ang `Space G G`.

Lilipat-lipat ka sa iba't ibang pane gamit ang `Tab`. Sa Files pane, pipili ka ng mga file para sa staging gamit ang `Space`, at pagkatapos ay makakagawa ka ng bagong commit gamit ang `c`. Makikita mo ang lahat ng available na command gamit ang `?`.

## Btop

Ang [Btop](https://github.com/aristocratos/btop) ay isang magandang resource manager na nagpapakita ng paggamit ng memory, CPU, disk, at network. Inililista rin nito ang lahat ng aktibong proseso, at hinahayaan ka nitong pamahalaan ang mga ito.

Tinatawag ito ng Omarchy na Activity Monitor (ang Task Manager, kung galing ka sa Windows), at sinisimulan mo ito mula sa app launcher o sa pagpindot ng `Super + Shift + T`. Nagbubukas ito bilang isang floating window, na maaari mong i-tile gamit ang `Super + T`.

## Herdr

Ang [Herdr](https://herdr.dev) ay isang terminal workspace manager na ginawa para sa pagpapatakbo ng mga coding [agent](32-ai.md). Binibigyan ka nito ng mga workspace, tab, at pane, at pinapanatili nitong tumatakbo ang lahat ng mga ito sa isang persistent na session na maaari mong iwanan at balikan mamaya, tulad ng [Tmux](25-terminal.md#tmux).

Sinisimulan mo ito (o muling kumokonekta sa kasalukuyan mong session) mula sa app launcher o gamit ang `Super + Ctrl + Return`. May kasamang Herdr configuration ang Omarchy na sumasalamin sa Tmux config nito, kaya `Ctrl + Space` din dito ang prefix key. Maaari mong tingnan ang lahat ng hotkey gamit ang `Super + Ctrl + K`.

## Fastfetch

Ipinapakita ng [Fastfetch](https://github.com/fastfetch-cli/fastfetch) ang impormasyon ng sistema, tulad ng bersyon ng kernel, uptime, tema, CPU, memory, at iba pa. Ito ang kahalili ng sikat na neofetch tool.

Inilagay ito ng Omarchy bilang _System > About_ sa Omarchy menu (`Super + Space`).

## Cliamp

Ang [Cliamp](https://www.cliamp.stream/) ay isang retro na terminal music player na hango sa Winamp 2.x, kumpleto sa mga built-in na istasyon ng radyo para sa lo-fi beats. Simulan ito gamit ang `Super + Shift + Alt + M`, o mula sa Omarchy menu sa ilalim ng _Apps_. Pindutin ang `?` para sa buong listahan ng mga key.

## Paano naman ang Wi-Fi at Bluetooth?

Hindi ka makakahanap ng mga TUI para sa Wi-Fi at Bluetooth. Ang mga trabahong iyon ay para sa mga panel sa [top bar](09-the-top-bar.md#the-panels). I-click ang Wi-Fi icon sa top bar (o pindutin ang `Super + Ctrl + N`) para makita ang mga network at kumonekta, at i-click ang Bluetooth icon (o pindutin ang `Super + Ctrl + B`) para mag-pair at kumonekta ng mga device. Tingnan ang [networking](36-networking.md) para sa karagdagang impormasyon.

## Pagdaragdag ng sarili mo

Maaaring makuha ng anumang terminal program ang buong pagtrato bilang app. Pumunta sa _Install > TUI_ sa Omarchy menu (`Super + Space`), bigyan ito ng pangalan, launch command, estilo ng window, at icon, at lalabas ito sa app launcher tulad ng anumang ibang application. Maaari mo itong alisin ulit sa ilalim ng _Remove > TUI_.
