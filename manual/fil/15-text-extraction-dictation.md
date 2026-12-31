# Pagkuha ng Teksto at Pagdidikta

Dalawang paraan para makakuha ng teksto nang hindi ito tina-type: kunin ito mula sa kahit ano sa screen, o sabihin ito nang pasalita.

### Pagkuha ng Teksto

Pindutin ang `Super + Ctrl + Print Screen` para pumili ng bahagi sa screen para sa pagkuha ng teksto. Mabilis na gagawing teksto ng Tesseract, isang open source na OCR (text recognition) engine, ang napili mo at ilalagay ito sa clipboard. Pagkatapos, pindutin lang ang `Super + V` para i-paste. Nasa ilalim din ito ng _Trigger > Capture_ sa menu ng Omarchy, kasama ng iba pang [mga tool sa pag-capture](14-screenshots-recording.md).

Malaking tulong ito para kumuha ng mga address mula sa mga footer ng larawan o mga numero ng telepono na naka-embed sa mga headline ng website.

![Isang notification na nagkukumpirmang nakopya sa clipboard ang teksto mula sa napili](images/text-extraction.webp)

### Pagdidikta

Pindutin nang matagal ang `Right Alt` at magsalita, at lalabas ang idinikta mong teksto sa naka-focus na input area. O pindutin ang `Alt + Space` para simulan ang pagdidikta at pindutin ulit para ihinto.

Apat na dictation backend (ang mga programang gumagawa ng transcription) ang sinusuportahan, at gumagana ang parehong mga hotkey sa bawat isa. Pumili ng isa sa pamamagitan ng _Setup > Dictation > Engine_ sa menu ng Omarchy. Ang pagpili ng backend ang mag-i-install nito kung kailangan at gagawin itong default para sa pagdidikta.

| Backend | Paano ito gumagana | Mga Setting |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Ang default sa mga bagong install sa lahat ng iba pang wika, kung saan ang pagpindot sa `Alt + Space` sa unang pagkakataon ang mag-i-install nito (isang 65MB na download). Gumagamit ng cloud processing nang walang mga offline na download ng model | Ang sarili nitong settings window, kung saan pipili ka ng cloud o local na processing. Pinapanatili itong updated ng `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Ang default sa mga bagong install sa Arabiko, Tsino, Olandes, Ingles, Pranses, Aleman, Griyego, Italyano, Hapones, Koreano, Polako, Portuges, Espanyol at Biyetnames, at kusang naririnig nito kung alin sa mga ito ang sinasalita mo. Ganap na tumatakbo sa makina mo, nang walang account o background service. Isang 430MB na download, at dagdag na humigit-kumulang 440MB sa Intel Panther Lake, kung saan tumatakbo ito sa NPU. Tinatanggal din nito ang mga "um" at mga maling simula | Walang kailangang i-setup. Tina-type nito ang lahat nang sabay-sabay kapag huminto ka, o habang nagsasalita ka gamit ang _Setup > Dictation > Live_. Tama ang lumalabas na mga pangalan sa window na pinagdidiktahan mo, dahil binabasa nito ang window habang nagsasalita ka, nang walang iniimbak o ipinapadala. Ilista ang iba pang pangalan at terminong nagkakamali ito sa ilalim ng _Setup > Dictation > Words_, isa bawat linya. Habang nakikinig ito, humihinto ang musika at mga video, lumalabas ang isang microphone icon sa top bar at sinusundan ng isang glow ang boses mo sa ilalim ng window |
| [Voxtype](https://voxtype.io/) | Tumatakbo sa makina mo. Naglo-load ng isang base na English na model na kumukuha ng 150MB | Baguhin ang model gamit ang `voxtype setup model`, at ang iba pang mga setting sa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Tumatakbo sa makina mo. Dina-download nito ang speech model nito habang nagse-setup at tumatakbo bilang `hex.service` user service | Buksan ang window nito mula sa tray icon sa top bar o sa pamamagitan ng pagpapatakbo ng `hex` para baguhin ang model at iba pang mga setting |

Patakbuhin ang `omarchy default dictation` para makita kung alin ang napili.

Ilang bagay na dapat malaman tungkol sa mga key:

- Nagsisimula rin ng pagdidikta ang `Right Alt` kapag ginamit kasama ng isa pang modifier, kaya gamitin ang `Left Alt` para sa mga hotkey na nangangailangan ng Alt.
- Sa mga keyboard layout kung saan AltGr ang `Right Alt`, kabilang kapag ganoong layout ang isa sa mga pinagpapalitan mo, pindutin ito nang mag-isa sandali para magdikta. Ang AltGr na pinindot kasama ng isa pang key ay magta-type pa rin ng character nito.
- Ang pagpili sa Superwhisper ay nagdi-disable ng sarili nitong hold hotkey at nagse-set ng sarili nitong toggle sa `Ctrl + Alt + Space`, para manatili itong hiwalay sa mga recording key ng Omarchy. Nangangailangan ang Superwhisper ng kahit isang recording hotkey ng sarili nito, at mananatiling available ang cancellation hotkey nito. Walang kailangang configuration ng Superwhisper sa `~/.config/hypr/`.
- Kung nag-setup ka ng pagdidikta bago naging default ang `Alt + Space`, maaaring mayroon ka pa ring `F9` para sa push-to-talk o `Super + Ctrl + X` para i-toggle ang pagdidikta. Ginagamit din ng agents panel ang `Super + Ctrl + X`. Para mapalaya ang mga key na iyon para sa mga app at sa panel, alisin ang anumang legacy na dictation bindings sa ilalim ng _Setup > Keyboard > Keybindings_.

Para sa sarili mong mga hotkey at script, gamitin ang `omarchy dictation start`, `omarchy dictation stop`, at `omarchy dictation toggle`. Ang napiling backend ang humahawak sa recording at transcription.

### Pagdaragdag ng isa pang backend

Maaaring mag-integrate ang mga karagdagang backend nang hindi binabago ang Omarchy:

- Magbigay ng executable na pinangalanang `omarchy-dictation-<backend>` sa `PATH` na tumatanggap ng `start`, `stop`, at `toggle` at agad na bumabalik, na may nonzero na status kapag nabigo. Dapat magtagumpay ang `stop` kapag idle o hindi available ang provider.
- Magbigay ng `omarchy-install-dictation-<backend>` para sa setup; inilulunsad ito ng `omarchy default dictation <backend>`. Kino-configure nito ang provider at tinatawag ang `omarchy-dictation-use <backend>` pagkatapos ng matagumpay na setup, na humihinto sa nakaraang backend at nagse-save ng napili.
- Gumagamit ang mga pangalan ng backend ng maliliit na letra, mga digit, at mga gitling.
- Magdagdag ng menu entry sa ilalim ng `setup.dictation.engine` sa pamamagitan ng isang Omarchy menu extension para tawagin ang selector na iyon.
- Maaaring manirahan ang opsyonal na desktop integration sa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
