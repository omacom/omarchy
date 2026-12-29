# Pagkuha ng Teksto at Pagdidikta

Dalawang paraan para makakuha ng teksto nang hindi ito tina-type: kunin ito mula sa kahit ano sa screen, o sabihin ito.

### Pagkuha ng Teksto

Pindutin ang `Super + Ctrl + Print Screen` upang pumili ng rehiyon sa screen para sa pagkuha ng teksto. Mabilis na gagawing teksto ng Tesseract, isang open source OCR (text recognition) engine, ang napiling iyon at ilalagay ito sa clipboard. Pagkatapos ay pindutin lang ang `Super + V` para i-paste. Nasa ilalim din ito ng _Trigger > Capture_ sa menu ng Omarchy, kasama ang iba pang [mga tool sa pagkuha](14-screenshots-recording.md).

Napakakatulong nito para kumuha ng mga address mula sa mga footer ng larawan o mga numero ng telepono na naka-embed sa mga headline ng website.

![Isang notification na nagkukumpirmang nakopya sa clipboard ang teksto mula sa napili](images/text-extraction.webp)

### Pagdidikta

Hawakan ang `Right Alt` at magsalita, at lalabas ang idiniktang teksto sa naka-focus na input area. O pindutin ang `Alt + Space` para magsimulang magdikta at pindutin ulit para tumigil.

Apat na backend ng pagdidikta (ang mga programang gumagawa ng transkripsyon) ang sinusuportahan, at parehong mga hotkey ang gumagana sa bawat isa. Pumili ng isa sa pamamagitan ng _Setup > Defaults > Dictation_ sa menu ng Omarchy. Ang pagpili ng backend ay mag-i-install nito kung kailangan at gagawin itong default para sa pagdidikta.

| Backend | Paano ito gumagana | Mga Setting |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Ang default sa mga bagong install sa lahat ng iba pang wika, gumagamit ng cloud processing nang walang mga offline model download | Sarili nitong window ng mga setting, kung saan pipili ka ng cloud o local processing. Pinapanatili itong updated ng `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Ang default sa mga bagong install sa Arabe, Tsino, Olandes, Ingles, Pranses, Aleman, Griyego, Italyano, Hapones, Koreano, Polako, Portuges, Espanyol at Biyetnames, at naririnig nito nang kusa kung alin sa mga ito ang sinasalita mo. Ganap itong tumatakbo sa iyong machine, nang walang account o background service. Isang 430MB na download, dagdag pa ang humigit-kumulang 440MB sa Intel Panther Lake, kung saan tumatakbo ito sa NPU. Tinatanggal din nito ang mga "um" at mga maling simula | Walang kailangang i-set up. Nagta-type ito sa bawat paghinto habang nagsasalita ka. Habang nakikinig ito, humihinto ang musika at mga video, lumalabas ang isang icon ng mikropono sa top bar at may glow na sumusunod sa iyong boses sa ilalim ng window |
| [Voxtype](https://voxtype.io/) | Tumatakbo ito sa iyong machine. Naglo-load ito ng base na modelong Ingles na sumasakop ng 150MB | Palitan ang modelo gamit ang `voxtype setup model`, at ang iba pang mga setting sa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Tumatakbo ito sa iyong machine. Dina-download nito ang speech model nito habang nagse-setup at tumatakbo ito bilang `hex.service` user service | Buksan ang window nito mula sa tray icon sa top bar o sa pamamagitan ng pagpapatakbo ng `hex` upang palitan ang modelo at iba pang mga setting |

Patakbuhin ang `omarchy default dictation` upang makita kung alin ang napili.

Ilang bagay na dapat malaman tungkol sa mga key:

- Nagsisimula rin ang pagdidikta sa `Right Alt` kapag ginamit ito kasama ng isa pang modifier, kaya gamitin ang `Left Alt` para sa mga hotkey na nangangailangan ng Alt.
- Sa mga keyboard layout kung saan AltGr ang `Right Alt`, kabilang na kapag ang naturang layout ay isa sa mga pinagpapalit-palit mo, hawakan ito nang mag-isa sandali upang magdikta. Ang AltGr na pinindot kasama ng isa pang key ay nagta-type pa rin ng character nito.
- Ang pagpili sa Superwhisper ay nagdi-disable ng sarili nitong hold hotkey at nagse-set ng sarili nitong toggle sa `Ctrl + Alt + Space`, kaya nananatili itong hiwalay mula sa mga recording key ng Omarchy. Nangangailangan ang Superwhisper ng kahit isang sariling recording hotkey, at mananatiling available ang cancellation hotkey nito. Walang kailangang configuration ng Superwhisper sa `~/.config/hypr/`.
- Kung na-set up mo ang pagdidikta bago naging default ang `Alt + Space`, maaaring mayroon ka pa ring `F9` para sa push-to-talk o `Super + Ctrl + X` upang i-toggle ang pagdidikta. Ginagamit din ng agents panel ang `Super + Ctrl + X`. Upang palayain ang mga key na iyon para sa mga app at sa panel, alisin ang anumang legacy na dictation binding sa ilalim ng _Setup > Keyboard > Keybindings_.

Para sa sarili mong mga hotkey at script, gamitin ang `omarchy dictation start`, `omarchy dictation stop`, at `omarchy dictation toggle`. Ang napiling backend ang bahala sa recording at transcription.

### Pagdaragdag ng isa pang backend

Maaaring mag-integrate ang mga karagdagang backend nang hindi binabago ang Omarchy:

- Magbigay ng executable na pinangalanang `omarchy-dictation-<backend>` sa `PATH` na tumatanggap ng `start`, `stop`, at `toggle` at agad na bumabalik, na may nonzero na status kapag nabigo. Dapat magtagumpay ang `stop` kapag idle o hindi available ang provider.
- Magbigay ng `omarchy-install-dictation-<backend>` para sa setup; inilulunsad ito ng `omarchy default dictation <backend>`. Kino-configure nito ang provider at tinatawag ang `omarchy-dictation-use <backend>` pagkatapos ng matagumpay na setup, na humihinto sa nakaraang backend at nagse-save ng napili.
- Gumagamit ang mga pangalan ng backend ng maliliit na titik, mga digit, at mga hyphen.
- Magdagdag ng entry sa menu ng Defaults sa pamamagitan ng isang Omarchy menu extension upang tawagin ang selector na iyon.
- Maaaring manirahan ang opsyonal na desktop integration sa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
