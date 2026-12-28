# Pagkuha ng Teksto at Pagdidikta

Dalawang paraan para makakuha ng teksto nang hindi ito tina-type: kunin ito mula sa kahit ano sa screen, o sabihin ito.

### Pagkuha ng Teksto

Pindutin ang `Super + Ctrl + Print Screen` para pumili ng rehiyon sa screen para sa pagkuha ng teksto. Mabilis na iko-convert ng Tesseract, isang open source na OCR (pagkilala ng teksto) engine, ang napili mo tungo sa teksto at ilalagay ito sa clipboard. Pagkatapos, pindutin mo lang ang `Super + V` para i-paste. Nasa ilalim din ito ng _Trigger > Pagkuha_ sa menu ng Omarchy, kasama ng iba pang [mga tool sa pagkuha](14-screenshots-recording.md).

Napakakatulong nito para sa pagkuha ng mga address mula sa mga footer ng larawan o mga numero ng telepono na naka-embed sa mga headline ng website.

![Isang notification na nagkukumpirmang nakopya sa clipboard ang teksto mula sa napili](images/text-extraction.webp)

### Pagdidikta

Pindutin nang matagal ang `Right Alt` at magsalita, at lalabas ang idinikta mong teksto sa nakatuong input area kapag binitawan mo ito. O pindutin ang `Alt + Space` para simulan ang pagdidikta at pindutin ulit para huminto.

Sinusuportahan ang apat na backend ng pagdidikta (ang mga programang gumagawa ng transkripsyon), at gumagana ang parehong mga hotkey sa bawat isa. Pumili ng isa sa pamamagitan ng _Pag-setup > Mga Default > Pagdidikta_ sa menu ng Omarchy. Ang pagpili ng backend ay nag-i-install nito kung kailangan at ginagawa itong default para sa pagdidikta.

| Backend | Paano ito gumagana | Mga Setting |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Ang default sa mga bagong install sa lahat ng iba pang wika, na gumagamit ng cloud na pagproseso nang walang mga offline na pag-download ng modelo | Sarili nitong window ng mga setting, kung saan pipili ka ng cloud o lokal na pagproseso. Pinananatili itong updated ng `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Ang default sa mga bagong install sa Arabe, Tsino, Olandes, Ingles, Pranses, Aleman, Griyego, Italyano, Hapones, Koreano, Polako, Portuges, Espanyol at Biyetnames, at naririnig nito nang mag-isa kung alin sa mga ito ang sinasalita mo. Tumatakbo ito nang buo sa iyong makina, nang walang account o background na serbisyo. Isang 430MB na pag-download, plus mga 440MB pa sa Intel Panther Lake, kung saan tumatakbo ito sa NPU. Tinatanggal din nito ang mga "um" at mga maling simula | Walang kailangang i-setup. Habang nakikinig ito, humihinto ang musika at mga video, lumalabas ang icon ng mikropono sa bar sa itaas at may liwanag na sumusunod sa iyong boses sa ibaba ng window |
| [Voxtype](https://voxtype.io/) | Tumatakbo sa iyong makina. Naglo-load ito ng baseng modelong Ingles na gumagamit ng 150MB | Baguhin ang modelo gamit ang `voxtype setup model`, at ang iba pang mga setting sa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Tumatakbo sa iyong makina. Dina-download nito ang modelo nito sa pagsasalita habang nagse-setup at tumatakbo ito bilang user service na `hex.service` | Buksan ang window nito mula sa icon sa tray sa bar sa itaas o sa pamamagitan ng pagpapatakbo ng `hex` para baguhin ang modelo at iba pang mga setting |

Patakbuhin ang `omarchy default dictation` para makita kung alin ang napili.

Ilang bagay na dapat malaman tungkol sa mga key:

- Nagsisimula rin ang `Right Alt` ng pagdidikta kapag ginamit kasama ng isa pang modifier, kaya gamitin ang `Left Alt` para sa mga hotkey na nangangailangan ng Alt.
- Sa mga layout ng keyboard kung saan ang `Right Alt` ay AltGr, kasama na kapag ang ganoong layout ay isa sa mga pinagpapalitan mo, pindutin ito nang mag-isa sandali para magdikta. Ang AltGr na pinindot kasama ng isa pang key ay magta-type pa rin ng karakter nito.
- Ang pagpili sa Superwhisper ay nagdi-disable sa sarili nitong hold na hotkey at nagse-set sa sarili nitong toggle sa `Ctrl + Alt + Space`, kaya nananatili itong hiwalay sa mga recording key ng Omarchy. Nangangailangan ang Superwhisper ng kahit isang sarili nitong recording hotkey, at nananatiling available ang cancellation hotkey nito. Walang kailangang configuration ng Superwhisper sa `~/.config/hypr/`.
- Kung nag-setup ka ng pagdidikta bago naging default ang `Alt + Space`, maaaring mayroon ka pa ring `F9` para sa push-to-talk o `Super + Ctrl + X` para i-toggle ang pagdidikta. Ginagamit din ng panel ng mga agent ang `Super + Ctrl + X`. Para mapalaya ang mga key na iyon para sa mga app at sa panel, alisin ang anumang lumang binding ng pagdidikta sa ilalim ng _Pag-setup > Keyboard > Mga Keybinding_.

Para sa sarili mong mga hotkey at script, gamitin ang `omarchy dictation start`, `omarchy dictation stop`, at `omarchy dictation toggle`. Ang napiling backend ang bahala sa pagre-record at transkripsyon.

### Pagdaragdag ng isa pang backend

Maaaring mag-integrate ang mga karagdagang backend nang hindi binabago ang Omarchy:

- Magbigay ng executable na pinangalanang `omarchy-dictation-<backend>` sa `PATH` na tumatanggap ng `start`, `stop`, at `toggle` at agad na bumabalik, na may status na hindi zero kapag nabigo. Dapat magtagumpay ang `stop` kapag idle o hindi available ang provider.
- Magbigay ng `omarchy-install-dictation-<backend>` para sa setup; inilulunsad ito ng `omarchy default dictation <backend>`. Kino-configure nito ang provider at tinatawag ang `omarchy-dictation-use <backend>` pagkatapos ng matagumpay na setup, na humihinto sa nakaraang backend at nagse-save sa napili.
- Gumagamit ang mga pangalan ng backend ng maliliit na titik, mga digit, at mga gitling.
- Magdagdag ng entry sa menu ng Mga Default sa pamamagitan ng extension ng menu ng Omarchy para tawagin ang selector na iyon.
- Maaaring manatili ang opsyonal na integration sa desktop sa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
