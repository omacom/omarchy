# Pagkuha ng Teksto at Diktasyon

Dalawang paraan para makakuha ng teksto nang hindi ito tina-type: kunin ito mula sa anumang nasa screen, o sabihin ito.

### Pagkuha ng Teksto

Pindutin ang `Super + Ctrl + Print Screen` para pumili ng rehiyon sa screen para sa pagkuha ng teksto. Mabilis na iko-convert ng Tesseract, isang open source na OCR (engine sa pagkilala ng teksto), ang piniling iyon sa teksto at ilalagay ito sa clipboard. Pagkatapos ay pindutin mo lang ang `Super + V` para i-paste. Nasa ilalim din ito ng _Trigger > Capture_ sa menu ng Omarchy, kasama ng iba pang [mga tool sa pagkuha](14-screenshots-recording.md).

Napakakatulong nito para sa pagkuha ng mga address mula sa mga footer ng larawan o mga numero ng telepono na naka-embed sa mga headline ng website.

![Isang notification na nagkukumpirmang nakopya sa clipboard ang teksto mula sa pinili](images/text-extraction.webp)

### Diktasyon

Hawakan ang `Right Alt` at magsalita, at lalabas ang idiniktaang teksto sa nakapokus na input area kapag binitawan mo ito. O pindutin ang `Alt + Space` para simulan ang pagdidikta at ulit para ihinto ito.

Tatlong backend ng diktasyon (ang mga programang gumagawa ng transkripsyon) ang sinusuportahan, at gumagana ang parehong mga hotkey sa bawat isa. Pumili ng isa sa pamamagitan ng _Setup > Defaults > Dictation_ sa menu ng Omarchy. Ang pagpili ng backend ay mag-i-install nito kung kinakailangan at gagawin itong default para sa diktasyon.

| Backend | Paano ito gumagana | Mga Setting |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Ang default sa mga bagong install, gumagamit ng cloud processing nang walang offline na pag-download ng model | Sarili nitong window ng settings, kung saan pipili ka ng cloud o local na processing. Pinananatili itong up to date ng `omarchy update` |
| [Voxtype](https://voxtype.io/) | Gumagana sa iyong makina. Naglo-load ng base na English na model na kumukuha ng 150MB | Palitan ang model gamit ang `voxtype setup model`, at ang iba pang mga setting sa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Gumagana sa iyong makina. Dina-download ang speech model nito habang sine-setup at gumagana bilang `hex.service` na user service | Buksan ang window nito mula sa tray icon sa top bar o sa pagpapatakbo ng `hex` para palitan ang model at iba pang mga setting |

Patakbuhin ang `omarchy default dictation` para makita kung alin ang napili.

Ilang bagay na dapat malaman tungkol sa mga key:

- Nagsisimula rin ng diktasyon ang `Right Alt` kapag ginamit kasama ng isa pang modifier, kaya gamitin ang `Left Alt` para sa mga hotkey na nangangailangan ng Alt.
- Sa mga layout ng keyboard kung saan ang `Right Alt` ay AltGr, kasama na kapag ang ganyang layout ay isa sa mga pinagpapalit-palit mo, hawakan ito nang mag-isa sandali para magdikta. Kapag pinindot ang AltGr kasama ng isa pang key, ita-type pa rin nito ang karakter nito.
- Kapag pinili ang Superwhisper, idi-disable nito ang sarili nitong hold hotkey at ise-set ang sarili nitong toggle sa `Ctrl + Alt + Space`, na pinapanatili itong hiwalay sa mga recording key ng Omarchy. Nangangailangan ang Superwhisper ng kahit isang recording hotkey na sarili nito, at mananatiling available ang cancellation hotkey nito. Walang kailangang configuration ng Superwhisper sa `~/.config/hypr/`.
- Kung sine-setup mo ang diktasyon bago naging default ang `Alt + Space`, maaaring mayroon ka pa ring `F9` para sa push-to-talk o `Super + Ctrl + X` para i-toggle ang diktasyon. Ginagamit din ng agents panel ang `Super + Ctrl + X`. Para mapalaya ang mga key na iyon para sa mga app at sa panel, alisin ang anumang legacy na dictation binding sa ilalim ng _Setup > Keyboard > Keybindings_.

Para sa sarili mong mga hotkey at script, gamitin ang `omarchy dictation start`, `omarchy dictation stop`, at `omarchy dictation toggle`. Ang napiling backend ang bahala sa pag-record at transkripsyon.

### Pagdaragdag ng isa pang backend

Maaaring mag-integrate ang mga karagdagang backend nang hindi binabago ang Omarchy:

- Magbigay ng executable na pinangalanang `omarchy-dictation-<backend>` sa `PATH` na tumatanggap ng `start`, `stop`, at `toggle` at agad na nagre-return, na may nonzero na status kapag nabigo. Dapat magtagumpay ang `stop` kapag idle o hindi available ang provider.
- Magbigay ng `omarchy-install-dictation-<backend>` para sa setup; ilulunsad ito ng `omarchy default dictation <backend>`. Kino-configure nito ang provider at tinatawag ang `omarchy-dictation-use <backend>` pagkatapos ng matagumpay na setup, na humihinto sa nakaraang backend at sine-save ang pinili.
- Gumagamit ang mga pangalan ng backend ng lowercase na mga titik, mga digit, at mga gitling.
- Magdagdag ng entry sa menu ng Defaults sa pamamagitan ng extension ng menu ng Omarchy para tawagin ang selector na iyon.
- Maaaring manirahan ang opsyonal na integrasyon sa desktop sa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
