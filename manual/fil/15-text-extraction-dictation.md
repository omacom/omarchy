# Pagkuha ng Teksto at Diktasyon

Dalawang paraan para makakuha ng teksto nang hindi ito tina-type: kunin ito mula sa kahit ano sa screen, o magsalita.

### Pagkuha ng Teksto

Pindutin ang `Super + Ctrl + Print Screen` para pumili ng rehiyon sa screen para sa pagkuha ng teksto. Mabilis na iko-convert ng Tesseract, isang open source OCR (text recognition) engine, ang pinili mo sa teksto at ilalagay ito sa clipboard. Pagkatapos, pindutin lang ang `Super + V` para i-paste. Nasa ilalim din ito ng _Trigger > Capture_ sa menu ng Omarchy, kasama ang iba pang [mga tool sa pag-capture](14-screenshots-recording.md).

Talagang nakakatulong ito para kumuha ng mga address mula sa mga footer ng larawan o mga numero ng telepono na naka-embed sa mga headline ng website.

![Isang notification na nagkukumpirmang nakopya sa clipboard ang teksto mula sa pinili](images/text-extraction.webp)

### Diktasyon

Pindutin nang matagal ang `Right Alt` at magsalita, at lalabas ang idinikta mong teksto sa naka-focus na input area. O pindutin ang `Alt + Space` para simulan ang pagdidikta at pindutin ulit para tumigil.

Apat na backend ng diktasyon (ang mga programang gumagawa ng transcription) ang sinusuportahan, at parehong mga hotkey ang gumagana sa bawat isa. Pumili ng isa sa _Setup > Defaults > Dictation_ sa menu ng Omarchy. Ang pagpili ng backend ay mag-i-install nito kung kailangan at gagawin itong default para sa diktasyon.

| Backend | Paano ito gumagana | Mga Setting |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Ang default sa mga bagong install sa bawat iba pang wika, gamit ang cloud processing nang walang mga offline na pag-download ng modelo | Sarili nitong window ng mga setting, kung saan pipili ka ng cloud o lokal na pagproseso. Pinananatili itong updated ng `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Ang default sa mga bagong install sa Arabic, Chinese, Dutch, English, French, German, Greek, Italian, Japanese, Korean, Polish, Portuguese, Spanish at Vietnamese, at kusa nitong naririnig kung alin sa mga ito ang sinasalita mo. Ganap itong tumatakbo sa makina mo, nang walang account o background service. Isang 430MB na download, at mga 440MB pa sa Intel Panther Lake, kung saan tumatakbo ito sa NPU. Tinatanggal din nito ang mga "um" at maling simula | Walang kailangang i-set up. Nagta-type ito habang nagsasalita ka, o sabay-sabay kapag huminto ka gamit ang `omarchy dictation live off`. Habang nakikinig ito, nagpo-pause ang musika at mga video, may lumalabas na icon ng mikropono sa top bar at may glow na sumusunod sa boses mo sa ibaba ng window |
| [Voxtype](https://voxtype.io/) | Tumatakbo sa makina mo. Naglo-load ng base English model na umaabot ng 150MB | Baguhin ang modelo gamit ang `voxtype setup model`, at ang iba pang mga setting sa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Tumatakbo sa makina mo. Ida-download nito ang speech model nito sa setup at tumatakbo ito bilang user service na `hex.service` | Buksan ang window nito mula sa tray icon sa top bar o sa pagpapatakbo ng `hex` para baguhin ang modelo at iba pang mga setting |

Patakbuhin ang `omarchy default dictation` para makita kung alin ang pinili.

Ilang bagay na dapat malaman tungkol sa mga key:

- Nagsisimula rin ang diktasyon sa `Right Alt` kapag ginamit ito kasama ang isa pang modifier, kaya gamitin ang `Left Alt` para sa mga hotkey na nangangailangan ng Alt.
- Sa mga keyboard layout kung saan AltGr ang `Right Alt`, kasama na kapag isa sa mga layout na pinagpapalitan mo ang ganoong layout, pindutin ito nang mag-isa sandali para magdikta. Ang AltGr na pinindot kasama ang isa pang key ay nagta-type pa rin ng character nito.
- Ang pagpili sa Superwhisper ay nagdi-disable ng sarili nitong hold hotkey at nagse-set ng sarili nitong toggle sa `Ctrl + Alt + Space`, para maihiwalay ito sa mga recording key ng Omarchy. Nangangailangan ang Superwhisper ng kahit isang sarili nitong recording hotkey, at nananatiling available ang cancellation hotkey nito. Walang kailangang configuration ng Superwhisper sa `~/.config/hypr/`.
- Kung na-set up mo ang diktasyon bago naging default ang `Alt + Space`, baka may `F9` ka pa para sa push-to-talk o `Super + Ctrl + X` para i-toggle ang diktasyon. Ginagamit din ng agents panel ang `Super + Ctrl + X`. Para mapalaya ang mga key na iyon para sa mga app at sa panel, alisin ang anumang legacy na binding ng diktasyon sa ilalim ng _Setup > Keyboard > Keybindings_.

Para sa sarili mong mga hotkey at script, gamitin ang `omarchy dictation start`, `omarchy dictation stop`, at `omarchy dictation toggle`. Ang piniling backend ang bahala sa pag-record at transcription.

### Pagdaragdag ng isa pang backend

Maaaring mag-integrate ang mga karagdagang backend nang hindi binabago ang Omarchy:

- Magbigay ng executable na pinangalanang `omarchy-dictation-<backend>` sa `PATH` na tumatanggap ng `start`, `stop`, at `toggle` at agad na bumabalik, na may nonzero status kapag nabigo. Dapat magtagumpay ang `stop` kapag idle o hindi available ang provider.
- Magbigay ng `omarchy-install-dictation-<backend>` para sa setup; inilulunsad ito ng `omarchy default dictation <backend>`. Kino-configure nito ang provider at tinatawag ang `omarchy-dictation-use <backend>` pagkatapos ng matagumpay na setup, na humihinto sa nakaraang backend at nagse-save ng pinili.
- Gumagamit ang mga pangalan ng backend ng maliliit na titik, mga digit, at mga hyphen.
- Magdagdag ng entry sa menu ng Defaults sa pamamagitan ng extension ng menu ng Omarchy para tawagin ang selector na iyon.
- Maaaring manirahan ang opsyonal na desktop integration sa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
