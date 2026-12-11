# Mga Function ng Shell

May kasamang isang set ng mga shell function ang Omarchy: maiikling command na itinatype mo sa terminal na nagpapasimple sa mga karaniwang gawain at nagbabalot sa mga magulong tawag na may parameter.

## Pag-compress

- `compress [file/dir]`: Gumawa ng isang tar.gz archive mula sa file/dir.
- `decompress [file.tar.gz]`: Palawakin ang isang tar.gz file.

## Mga Drive

- `iso2sd [image.iso]`: Gumawa ng bootable na drive sa isang SD card gamit ang tinukoy na iso file at pagpili sa drive nang interactive.
- `format-drive [device] [name]`: I-format ang isang buong disk na may iisang exFAT partition (na gumagana rin sa Windows at macOS). Patakbuhin ito nang walang mga argument para makita ang mga available na drive. Mag-ingat!

## Mga layout para sa dev

Mga instant na multi-pane development layout para sa Tmux. Tingnan ang [Mga function ng layout ng Tmux](25-terminal.md#tmux-layout-functions) para makita kung ano ang hitsura ng bawat isa.

- `tdl [ai]`: Gumawa ng isang Tmux Dev Layout kasama ang editor mo, isang AI agent, at isang terminal. Gamitin ang mga alias ng agent, tulad ng `tdl c` para sa opencode o `tdl cx` para sa Claude Code, o magpasa ng pangalawang agent para patakbuhin ang dalawa, tulad ng `tdl c cx`. Magtakda ng terminal editor tulad ng Neovim sa ilalim ng _Setup > Defaults > Editor_ para makuha ito sa kaliwang pane; bubukas ang Plain sa sarili nitong window.
- `tds`: Gumawa ng isang Tmux Dev Square kasama ang Neovim, panonood ng diff (sa pamamagitan ng `hunk diff --watch`), terminal, at opencode. I-install muna ang Hunk mula sa _Install > CLI_ at ang OpenCode mula sa _Install > AI > CLI_.
- `tdlm [ai]`: Gumawa ng isang `tdl` window para sa bawat subdirectory sa kasalukuyang directory.
- `tsl [count] [command]`: Gumawa ng isang kawan ng mga pane na naka-tile sa isang grid, lahat nagpapatakbo ng parehong command (mahusay para sa mga AI agent).

Available ang parehong mga layout para sa [Herdr](29-tuis.md#herdr) bilang `hdl`, `hds`, `hdlm`, at `hsl`.

## Mga worktree ng Git

Ang worktree ay isang pangalawang checkout ng parehong repository sa sarili nitong directory, kaya maaari kang magtrabaho sa dalawang branch nang sabay.

- `ga [branch]`: Gumawa ng bagong worktree at branch sa tabi ng kasalukuyang repository at tumalon papasok dito.
- `gd`: Alisin ang kasalukuyang worktree at ang branch nito (hihingi muna ng kumpirmasyon).

## Mga watcher ng Rsync

- `rsw [source] [destination]`: Magsimula ng isang background watcher na nag-a-rsync ng source papunta sa destination tuwing may nagbabago. Maaaring remote host ang destination, tulad ng `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Ilista ang lahat ng aktibong watcher.
- `dsw`: Ihinto ang lahat ng aktibong watcher.

## Pag-forward ng port sa SSH

Tamang-tama para sa paggawa ng web development na may mga pribilehiyo ng localhost secure-context laban sa isang remote box.

- `fip`: I-forward ang isa o higit pang port mula sa isang remote host papunta sa localhost sa pamamagitan ng SSH.
- `dip`: Idiskonekta ang isa o higit pang na-forward na port.
- `lip`: Ilista ang lahat ng aktibong SSH port forward.

Halimbawa, magsimula ka ng isang dev server sa port `3000` sa isang machine na maa-access bilang `nyc-dev`, pagkatapos ay maaari mong patakbuhin ang `fip nyc-dev 3000` para i-forward ang port na iyon, kaya talagang naaabot ng `localhost:3000` ang `nyc-dev:3000`, pero hindi kailangan ng mga SSL certificate para maitatag ang secure context na kailangan para sa pagsubok ng mga web socket o katulad nito.

## Muling pagkonekta sa SSH

Ang `ssh` mismo ay nakabalot sa isang function na naglilinis ng terminal kung mamatay ang isang koneksyon habang inaangkin ito ng isang remote Tmux, Herdr, o editor, at pagkatapos ay awtomatikong muling kumokonekta kapag bumagsak ang isang interactive session (pinipigilan ng `Ctrl + C` ang retry loop).
