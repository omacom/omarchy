# Terminal

Ang terminal ay kung saan ka nagta-type ng mga command, at sa Omarchy ay madalas mo itong gagamitin. Magbubukas ka ng bago gamit ang `Super + Return`.

Ang [Foot](https://codeberg.org/dnkl/foot) ang default na terminal para sa Omarchy. Mabilis ito, magaan, at compatible kahit sa mga lumang computer. Gayunpaman, hindi nito sinusuportahan ang native na mga tab o split.

Kung gumagamit ka ng [Tmux](#tmux), baka hindi mo ito pansinin, pero kung hindi, ganap ding sinusuportahan ng Omarchy ang _Alacritty_, _Ghostty_, at _Kitty_ bilang mga opsyon. Piliin ang gusto mo sa ilalim ng _Install > Terminal_ sa menu ng Omarchy. Awtomatikong ituturo ng `Super + Return` ang anumang terminal na na-install mo sa paraang iyon, at maaari kang magpalipat-lipat sa mga naka-install na terminal sa ilalim ng _Setup > Defaults > Terminal_.

## Tmux

Hinahati ng Tmux ang isang terminal sa mga pane at window (aka mga tab), at pinapanatili itong tumatakbo sa isang session kahit isara mo ang terminal. Pareho itong gumagana anuman ang terminal mo, at kahit sa mga remote na host, kaya kapag nag-SSH ka papunta sa isang server, magagamit mo ang parehong paraan.

Binubuksan ng `Super + Alt + Return` ang Tmux sa isang bagong terminal. Sa unang beses, magsisimula ito ng isang session na tinatawag na Work. Hindi tinatapos ng pagsasara sa terminal na iyon ang session, at ibabalik ka ng parehong hotkey diretso roon.

Karamihan sa mga hotkey ng Tmux ay nagsisimula sa prefix key: pindutin ang `Ctrl + Space`, bitawan, pagkatapos ay pindutin ang susunod na key. Kaya ipinapakita ng `Ctrl + Space` pagkatapos ay `s` ang lahat ng iyong aktibong session.

May kasamang ergonomically-optimized na configuration ng Tmux ang Omarchy, na maraming hotkey na kailangang matutunan, kaya panatilihing madaling ma-access [ang cheatsheet](10-hotkeys.md#tmux) (ipinapakita ito ng `Super + Alt + K` sa screen).

## Mga function ng layout ng Tmux

Dahil programmable ang Tmux, makakabuo ang isang command ng buong layout. May kasamang apat na function ang Omarchy para sa mga karaniwang layout ng developer. Patakbuhin ang mga ito sa loob ng isang Tmux session. Nasa [mga shell function](28-shell-functions.md#dev-layouts) ang maikling listahan.

Sinisimulan ng `tdl [agent]` ang isang three-way split na mala-IDE na interface na nasa kaliwa ang iyong editor, nasa kanan ang napili mong [AI agent](32-ai.md) (tulad ng `c` para sa opencode o `cx` para sa Claude o `codex` para sa OpenAI), at pagkatapos ay isang terminal sa ibaba.

Ang editor ay kung ano man ang tinuturo ng `$EDITOR`, kaya piliin muna ang Neovim (o ibang terminal editor) sa ilalim ng _Setup > Defaults > Editor_. Ang Plain, ang default sa mga bagong install, ay bubukas sa sarili nitong window sa halip na sa pane.

Kaya sisimulan ng `tdl c` ito (o `ic` lang):

![Ang tdl layout: editor sa kaliwa, isang agent sa kanan, at isang terminal sa buong ibaba](images/tmux-tdl.webp)

Maaari ka ring magsimula ng pangalawang agent gamit ang `tdl c cx` (opencode + claude) (o `icx` lang):

![Ang tdl layout na may dalawang agent na nakasalansan sa kanan](images/tmux-tdl2.webp)

Mayroon ding `tds`, na nagsisimula ng isang four-way square na may Neovim sa kaliwang itaas, isang live diff watcher sa kanang itaas, isang terminal sa kaliwang ibaba, at opencode sa kanang ibaba. Kailangan nito ang Hunk mula sa _Install > CLI_ at OpenCode mula sa _Install > AI > CLI_.

Maaari mo ring simulan ang configuration ng layout na ito para sa bawat subdirectory sa kasalukuyang directory gamit ang `tdlm [agent]`, pagkatapos ay mag-navigate gamit ang `Alt + 1/2/3/4/5/...`:

![Ang tdlm layout na may isang tmux window para sa bawat folder ng proyekto](images/tmux-tdlm.webp)

Panghuli, maaari kang magsimula ng isang swarm ng mga agent gamit ang `tsl [panes] [command]`. Kaya bibigyan ka ng `tsl 4 c` ng isang four-way grid ng mga opencode agent:

![Ang tsl layout na may apat na agent sa isang grid](images/tmux-tsl.webp)
