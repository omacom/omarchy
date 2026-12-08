# Neovim

Ang [Neovim](https://neovim.io/) ay isang text editor na pinapatakbo gamit ang keyboard at tumatakbo sa terminal. Hindi ito ang default na editor sa mga bagong install (ang [Plain](20-guis.md#plain) iyon), pero naka-install na ito kasama ang isang kumpletong setup, ang `omarchy-nvim` package, na maingat na inayos upang ipakita ang pinakamahusay sa kung ano ang posible agad-agad. Nang wala kang kailangang isulat ni isang linya ng configuration! Itinayo ito sa [LazyVim](https://www.lazyvim.org/), isang distribution ng mga Neovim plugin at configuration. Napakagaling nito.

Ang Neovim ay isang modernong implementasyon ng [vi editor](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) na nilikha ni Bill Joy noon pang 1976. Isa itong modal editor kung saan magkahiwalay ang insert mode at command mode, at isa itong uri ng superpower kapag natutunan mo kahit subset lang ng napakalalim na set ng mga key command. Pero medyo matarik din itong matutunan!

## Pagsisimula ng Neovim

Karaniwang pinakamadali patakbuhin ang Neovim mula sa terminal sa pamamagitan ng pagpunta sa directory na gusto mong pagtrabahuhan at pag-type ng `n`. Ang `n` ay ang alias para sa `nvim`, na magbubukas sa kasalukuyang directory bilang default. Maaari kang magbukas ng isang file gamit ang `n myfile.txt`.

Inilulunsad ng `Super + Shift + N` ang iyong default editor, na Plain sa mga bagong install. Piliin ang Neovim sa ilalim ng _Setup > Defaults > Editor_ para Neovim ang ilunsad nito sa halip.

## Pag-aaral ng vim

Kung ganap kang bago sa vim-style editing, inirerekomenda kong tingnan mo ang [Vim As Your Editor series ni ThePrimeagen](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) sa YouTube. Tuturuan ka niyon ng mga pangunahing kaalaman. Alamin mo lang na hindi tulad ng mas pamilyar na mainstream editors, mas matagal bago ka magkaroon ng pangunahing kahusayan sa vim. Pero kapag nagawa mo na, mas malaki rin ang kapalit.

Kung gusto mong matutunan ang pangunahing wika ng vim, nagsulat ako tungkol sa [three-part syntax](https://world.hey.com/dhh/wonderful-vi-a1d034d3) at kung paano isagawa ang mga astig na combo move na iyon!

Talagang walang hanggan ang maaaring i-configure sa Neovim. Kung gusto mo talagang magpakalabis, maaari kang gumawa ng sarili mong Neovim configuration mula sa simula. May mahusay na course mula kay [Typecraft tungkol sa pag-setup ng Neovim mula sa simula](https://www.youtube.com/watch?v=zHTeCSVAFNY). At [mayroon din ang ThePrimeagen](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Mga Pangunahing Kaalaman sa LazyVim

Hindi kita tuturuan ng vim sa maikling panimulang ito, pero maipapakita ko sa iyo ang ilang pangunahing kaalaman sa LazyVim, at kung paano maglibot dito.

Una, may konsepto ang Neovim ng leader key. Iyon talaga ang pintuan papunta sa lahat ng command. Itinakda iyon ng LazyVim sa `Space`. Kaya pindutin mo lang iyon, maghintay ng isang segundo, at makikita mo ang maraming opsyon na ipinaliwanag nang inline.

Narito ang ilang pangunahing command na ginagamit ko sa lahat ng oras:

- `Space Space` - Mag-fuzzy-find ng anumang file sa kasalukuyang directory.
- `Space S G` - Maghanap sa lahat ng file gamit ang grep na may preview.
- `Space E` - I-toggle ang file tree on/off.
- `Ctrl + W W` - Tumalon mula sa file tree papunta sa editor at pabalik.
- `Shift + H` - Lumipat pakaliwa sa pagitan ng mga bukas na tab (tinatawag silang buffers ng vim).
- `Shift + L` - Lumipat pakanan sa pagitan ng mga bukas na tab.
- `Space B D` - Isara ang isang tab.
- `Space B O` - Isara ang lahat ng iba pang tab maliban sa kasalukuyan.
- `Space G G` - Ilunsad ang LazyGit sa isang floating pane mula sa kasalukuyang directory.
- `Space U W` - I-toggle ang soft wrap.

Habang nasa file tree ka (`Space E` para ipakita, `Ctrl + W W` para tumalon doon), maaari kang magdagdag ng bagong file gamit ang `a` o bagong directory gamit ang `A`. Pindutin ang `?` habang nasa tree para makita ang lahat ng command.

Makikita mo ang lahat ng posibleng command sa [pahina ng LazyVim Keymaps](https://www.lazyvim.org/keymaps), at nasa [hotkeys](10-hotkeys.md#neovim-w-lazyvim) reference din ang mga nasa itaas.

## Paggamit ng Neovim para sa mga sudo edit

Kung kailangan mong mag-edit ng mga file na mababago mo lang bilang administrator (root), patakbuhin ang `sudoedit /etc/sudoers.d/00-sudo-only-file`. Binubuksan nito ang iyong default editor, kaya itakda ang Neovim sa ilalim ng _Setup > Defaults > Editor_ kung gusto mong naroon iyon kasama ang lahat ng iyong plugin.
