# Pagkuha ng Teksto at Diktasyon

Dalawang paraan para makakuha ng teksto nang hindi ito tina-type: kunin ito mula sa kahit ano sa screen, o sabihin ito.

### Pagkuha ng Teksto

Pindutin ang `Super + Ctrl + Print Screen` para pumili ng bahagi sa screen para sa pagkuha ng teksto. Mabilis na iko-convert ng Tesseract, isang open source na OCR (text recognition) engine, ang pinili mo sa teksto at ilalagay ito sa clipboard. Pagkatapos ay pindutin mo lang ang `Super + V` para i-paste. Nasa ilalim din ito ng _Trigger > Capture_ sa Omarchy menu, kasama ng iba pang [mga tool sa pag-capture](14-screenshots-recording.md).

Malaking tulong ito para sa pagkuha ng mga address mula sa mga footer ng image o mga numero ng telepono na nakalagay sa mga headline ng website.

![Isang notification na nagkukumpirmang nakopya sa clipboard ang teksto mula sa pinili](images/text-extraction.webp)

### Diktasyon

Pindutin nang matagal ang `Right Alt` at magsalita, at lalabas ang idinikta mong teksto sa nakatuong input area kapag binitawan mo ito. O pindutin ang `Alt + Space` para simulan ang pagdidikta at pindutin ulit para tumigil.

Apat na dictation backend (ang mga programang gumagawa ng pag-transcribe) ang sinusuportahan, at gumagana ang parehong mga hotkey sa bawat isa sa mga ito. Pumili ng isa sa pamamagitan ng _Setup > Defaults > Dictation_ sa Omarchy menu. Ang pagpili ng backend ang mag-i-install nito kung kailangan at gagawin itong default para sa diktasyon.

| Backend | Paano ito gumagana | Mga Setting |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Ang default sa mga bagong install, na gumagamit ng cloud processing nang walang offline na pag-download ng model | Sa sarili nitong settings window, kung saan pipili ka ng cloud o local processing. Pinananatili itong up to date ng `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Ganap na tumatakbo sa iyong machine, nang walang account o background service. Isang 430MB na download, kasama ang humigit-kumulang 440MB sa Intel Panther Lake, kung saan tumatakbo ito sa NPU. Tinatanggal din nito ang mga "um" at mga maling simula | Walang kailangang i-setup. Habang nakikinig ito, makikita ang isang icon ng mikropono sa top bar at sinusundan ng isang glow ang iyong boses sa ilalim ng window |
| [Voxtype](https://voxtype.io/) | Tumatakbo sa iyong machine. Naglo-load ng base English model na gumagamit ng 150MB | Baguhin ang model gamit ang `voxtype setup model`, at ang iba pang mga setting sa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Tumatakbo sa iyong machine. Dina-download ang speech model nito habang nagse-setup at tumatakbo bilang `hex.service` user service | Buksan ang window nito mula sa tray icon sa top bar o sa pagpapatakbo ng `hex` para baguhin ang model at iba pang mga setting |

Patakbuhin ang `omarchy default dictation` para makita kung alin ang napili.

Ilang bagay na dapat malaman tungkol sa mga key:

- Nagsisimula rin ang `Right Alt` ng diktasyon kapag ginamit kasama ng isa pang modifier, kaya gamitin ang `Left Alt` para sa mga hotkey na nangangailangan ng Alt.
- Sa mga keyboard layout kung saan AltGr ang `Right Alt`, kasama na kapag isa sa mga layout na pinagpalitan mo ang ganoong layout, pindutin ito nang mag-isa nang ilang sandali para magdikta. Ang AltGr na pinindot kasama ng isa pang key ay magta-type pa rin ng character nito.
- Ang pagpili sa Superwhisper ay magdi-disable sa sarili nitong hold hotkey at magse-set sa sarili nitong toggle sa `Ctrl + Alt + Space`, para maihiwalay ito sa mga recording key ng Omarchy. Nangangailangan ang Superwhisper ng kahit isang sarili nitong recording hotkey, at mananatiling available ang cancellation hotkey nito. Walang kailangang Superwhisper configuration sa `~/.config/hypr/`.
- Kung na-setup mo ang diktasyon bago naging default ang `Alt + Space`, maaaring mayroon ka pa ring `F9` para sa push-to-talk o `Super + Ctrl + X` para i-toggle ang diktasyon. Ginagamit din ng agents panel ang `Super + Ctrl + X`. Para mapalaya ang mga key na iyon para sa mga app at sa panel, alisin ang anumang legacy na dictation binding sa ilalim ng _Setup > Keyboard > Keybindings_.

Para sa sarili mong mga hotkey at script, gamitin ang `omarchy dictation start`, `omarchy dictation stop`, at `omarchy dictation toggle`. Ang napiling backend ang bahala sa pag-record at pag-transcribe.

### Pagdaragdag ng isa pang backend

Maaaring isama ang mga karagdagang backend nang hindi binabago ang Omarchy:

- Magbigay ng executable na pinangalanang `omarchy-dictation-<backend>` sa `PATH` na tumatanggap ng `start`, `stop`, at `toggle` at agad na bumabalik, na may nonzero na status kapag nabigo. Dapat magtagumpay ang `stop` kapag idle o hindi available ang provider.
- Magbigay ng `omarchy-install-dictation-<backend>` para sa setup; inilulunsad ito ng `omarchy default dictation <backend>`. Iko-configure nito ang provider at tatawagin ang `omarchy-dictation-use <backend>` pagkatapos ng matagumpay na setup, na pipigil sa nakaraang backend at ise-save ang pinili.
- Gumagamit ang mga pangalan ng backend ng lowercase na mga titik, digit, at hyphen.
- Magdagdag ng entry sa Defaults menu sa pamamagitan ng isang Omarchy menu extension para tawagin ang selector na iyon.
- Maaaring nasa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` ang opsyonal na desktop integration.
