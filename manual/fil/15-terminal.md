# Terminal

[Foot](https://codeberg.org/dnkl/foot) ang default na terminal para sa Omarchy. Mabilis ito, magaan, at tugma kahit sa mga lumang computer. Ngunit hindi nito sinusuportahan ang native na mga tab o split.

Kung gumagamit ka ng Tmux, baka hindi mo ito alintana, pero kung hindi, ganap din naming sinusuportahan ang _Alacritty_, _Ghostty_, at _Kitty_ bilang mga opsyon. Piliin ang gusto mo sa ilalim ng _Install > Terminal_ sa menu ng Omarchy.

Magbubukas ka ng bagong terminal gamit ang `Super + Return`. (Awtomatikong tuturo ang binding na ito sa anumang Terminal na na-install mo via _Install > Terminal_, at maaari kang lumipat sa pagitan ng mga naka-install na terminal sa ilalim ng _Setup > Defaults > Terminal_.)

## Tmux

Nagbibigay ang Tmux ng pare-pareho at programmable na interface para sa mga pane, window (aka mga tab), at mga session na maaaring ipagpatuloy anuman ang terminal mo. Gumagana pa ito sa mga remote host, kaya kapag nag-SSH ka papunta sa isang server, magagamit mo ang parehong paraan.

Binubuksan ng `Super + Alt + Return` ang Tmux sa isang bagong terminal. Sa unang pagkakataon, magsisimula ito ng session na tinatawag na Work; dahil persistent process ang Tmux, hindi ito natatapos kapag isinara mo ang terminal na iyon, at ibabalik ka ng parehong hotkey diretso roon. Pindutin ang `Ctrl + Space` (tinatawag na prefix key) pagkatapos ay `s` para makita ang lahat ng aktibo mong session.

May kasamang ergonomically-optimized na configuration ng Tmux ang Omarchy, na maraming keybinding na kailangang matutunan, kaya itabi mo [ang cheatsheet](07-hotkeys.md#tmux).

## Mga function ng layout ng Tmux

Dahil programmable ang Tmux, maaari tayong gumamit ng mga function para gumawa ng mga layout. May kasamang apat na magkakaibang function ang Omarchy para sa mga karaniwang layout ng developer.

Sinisimulan ng `tdl [agent]` ang three-way split na IDE-like na interface na may editor mo sa kaliwa, ang napili mong AI agent sa kanan (tulad ng `c` para sa opencode o `cx` para sa Claude o `codex` para sa OpenAI), at pagkatapos ay isang terminal sa ibaba. Ang editor ay kung ano man ang tinuturo ng `$EDITOR`, kaya piliin muna ang Neovim (o ibang terminal editor) sa ilalim ng _Setup > Defaults > Editor_; ang Plain, ang default sa mga bagong install, ay bumubukas sa sarili nitong window sa halip na sa pane.

Kaya sinisimulan ng `tdl c` ito (o `ic` lang):

 ![tmux-tdl](images/tmux-tdl.webp)

Maaari ka ring magsimula ng pangalawang agent gamit ang `tdl c cx` (opencode + claude) (o `icx` lang):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Nariyan din ang `tds`, na nagsisimula ng four-way square na may Neovim sa kaliwang itaas, isang live diff watcher sa kanang itaas, isang terminal sa kaliwang ibaba, at opencode sa kanang ibaba. Kailangan nito ng Hunk mula sa _Install > CLI_ at OpenCode mula sa _Install > AI > CLI_.

Maaari mo ring simulan ang configuration ng layout na ito para sa bawat subdirectory sa kasalukuyang directory gamit ang `tdlm [agent]`, pagkatapos ay mag-navigate gamit ang `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Panghuli, maaari kang magsimula ng swarm ng mga agent gamit ang `tsl [panes] [command]`. Kaya bibigyan ka ng `tsl 4 c` ng four-way grid ng mga opencode agent:

 ![tmux-tsl](images/tmux-tsl.webp)
