# Pagkuha ng Teksto at Pagdidikta

Dalawang paraan para makakuha ng teksto nang hindi ito tina-type: kunin ito mula sa kahit ano sa screen, o sabihin ito.

### Pagkuha ng Teksto

Pindutin ang `Super + Ctrl + Print Screen` para pumili ng bahagi sa screen para sa pagkuha ng teksto. Mabilis na iko-convert ng Tesseract, isang open source na OCR (text recognition) engine, ang pinili mo sa teksto at ilalagay ito sa clipboard. Pagkatapos, pindutin mo lang ang `Super + V` para i-paste. Nasa ilalim din ito ng _Trigger > Capture_ sa menu ng Omarchy, kasama ng iba pang mga [tool sa pagkuha](14-screenshots-recording.md).

Malaking tulong ito para kumuha ng mga address mula sa mga footer ng larawan o mga numero ng telepono na nakabaon sa mga headline ng website.

![Isang abiso na nagkukumpirmang nakopya sa clipboard ang teksto mula sa pinili](images/text-extraction.webp)

### Pagdidikta

Hawakan ang `Right Alt` at magsalita, at lalabas ang idinikta mong teksto sa nakapokus na input area pagbitaw mo. O pindutin ang `Alt + Space` para simulan ang pagdidikta at ulit para ihinto ito.

Apat na dictation backend (ang mga programang gumagawa ng transkripsyon) ang sinusuportahan, at gumagana ang parehong mga hotkey sa bawat isa. Pumili ng isa sa pamamagitan ng _Setup > Defaults > Dictation_ sa menu ng Omarchy. Ang pagpili ng backend ay mag-i-install nito kung kailangan at gagawin itong default para sa pagdidikta.

| Backend | Paano ito gumagana | Mga Setting |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Ang default sa mga bagong install, gumagamit ng cloud processing nang walang offline na pag-download ng modelo | Sarili nitong window ng mga setting, kung saan pipili ka ng cloud o lokal na processing. Pinapanatili itong napapanahon ng `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Ganap na tumatakbo sa makina mo, nang walang account o background service. Isang 420MB na download. Tinatanggal din nito ang mga "um" at mga maling simula, sa Ingles lang | Walang kailangang i-setup. Habang nakikinig ito, may lalabas na icon ng mikropono sa top bar at may glow na sumusunod sa boses mo sa ilalim ng window |
| [Voxtype](https://voxtype.io/) | Tumatakbo sa makina mo. Naglo-load ng base na modelong Ingles na kumukuha ng 150MB | Palitan ang modelo gamit ang `voxtype setup model`, at ang iba pang mga setting sa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Tumatakbo sa makina mo. Dina-download ang speech model nito sa setup at tumatakbo bilang `hex.service` user service | Buksan ang window nito mula sa tray icon sa top bar o sa pagpapatakbo ng `hex` para palitan ang modelo at iba pang mga setting |

Patakbuhin ang `omarchy default dictation` para makita kung alin ang napili.

Ilang bagay na dapat malaman tungkol sa mga key:

- Nagsisimula rin ang `Right Alt` ng pagdidikta kapag ginamit kasama ng isa pang modifier, kaya gamitin ang `Left Alt` para sa mga hotkey na nangangailangan ng Alt.
- Sa mga layout ng keyboard kung saan ang `Right Alt` ay AltGr, kasama na kapag isa sa mga layout na pinapalitan mo ang ganoong layout, hawakan ito nang mag-isa sandali para magdikta. Ang AltGr na pinindot kasama ng isa pang key ay magta-type pa rin ng karakter nito.
- Ang pagpili sa Superwhisper ay nagdi-disable sa sariling hold hotkey nito at nagse-set sa sariling toggle nito sa `Ctrl + Alt + Space`, para manatili itong hiwalay sa mga recording key ng Omarchy. Nangangailangan ang Superwhisper ng kahit isang sariling recording hotkey, at mananatiling available ang cancellation hotkey nito. Walang kailangang configuration ng Superwhisper sa `~/.config/hypr/`.
- Kung nag-setup ka ng pagdidikta bago naging default ang `Alt + Space`, maaaring mayroon ka pa ring `F9` para sa push-to-talk o `Super + Ctrl + X` para i-toggle ang pagdidikta. Ginagamit din ng agents panel ang `Super + Ctrl + X`. Para mapalaya ang mga key na iyon para sa mga app at sa panel, alisin ang anumang lumang dictation binding sa ilalim ng _Setup > Keyboard > Keybindings_.

Para sa sarili mong mga hotkey at script, gamitin ang `omarchy dictation start`, `omarchy dictation stop`, at `omarchy dictation toggle`. Ang napiling backend ang bahala sa pag-record at transkripsyon.

### Pagdaragdag ng isa pang backend

Ang mga karagdagang backend ay maaaring mag-integrate nang hindi binabago ang Omarchy:

- Magbigay ng executable na pinangalanang `omarchy-dictation-<backend>` sa `PATH` na tumatanggap ng `start`, `stop`, at `toggle` at agad na bumabalik, na may nonzero na status kapag nabigo. Dapat magtagumpay ang `stop` kapag idle o hindi available ang provider.
- Magbigay ng `omarchy-install-dictation-<backend>` para sa setup; ilulunsad ito ng `omarchy default dictation <backend>`. Kino-configure nito ang provider at tinatawag ang `omarchy-dictation-use <backend>` pagkatapos ng matagumpay na setup, na humihinto sa nakaraang backend at nagse-save sa pinili.
- Gumagamit ang mga pangalan ng backend ng lowercase na mga titik, mga digit, at mga hyphen.
- Magdagdag ng entry sa menu ng Defaults sa pamamagitan ng extension ng menu ng Omarchy para tawagin ang selector na iyon.
- Ang opsyonal na desktop integration ay maaaring nasa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
