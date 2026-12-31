# Pagkuha ng Teksto at Diktasyon

Dalawang paraan para makakuha ng teksto nang hindi ito tina-type: kunin ito mula sa anumang nasa screen, o sabihin ito.

### Pagkuha ng Teksto

Pindutin ang `Super + Ctrl + Print Screen` para pumili ng rehiyon sa screen para sa pagkuha ng teksto. Pagkatapos ay mabilis na iko-convert ng Tesseract, isang open source na OCR (text recognition) engine, ang piniling iyon sa teksto at ilalagay ito sa clipboard. Pagkatapos ay pindutin lang ang `Super + V` para i-paste ito. Nasa ilalim din ito ng _Trigger > Capture_ sa menu ng Omarchy, kasama ng iba pang [mga tool sa pagkuha](14-screenshots-recording.md).

Napakakapaki-pakinabang nito para sa pagkuha ng mga address mula sa mga footer ng larawan o ng mga numero ng telepono na nakabaon sa mga headline ng website.

![Isang abiso na nagkukumpirmang nakopya sa clipboard ang teksto mula sa pinili](images/text-extraction.webp)

### Diktasyon

Pindutin nang matagal ang `Right Alt` at magsalita, at lalabas ang idiniktang teksto sa nakapokus na input area. O pindutin ang `Alt + Space` para magsimulang magdikta at muli para huminto.

Tatlong backend ng diktasyon (ang mga programang gumagawa ng transkripsyon) ang sinusuportahan, at gumagana ang parehong mga hotkey sa bawat isa sa mga ito. Pumili ng isa sa pamamagitan ng _Setup > Dictation > Engine_ sa menu ng Omarchy. Ang pagpili ng backend ay mag-i-install nito kung kailangan at gagawin itong default para sa diktasyon.

| Backend | Paano ito gumagana | Mga Setting |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Ang default sa mga bagong install sa bawat ibang wika, kung saan ang pagpindot sa `Alt + Space` sa unang pagkakataon ay mag-i-install nito (isang 65MB na download). Gumagamit ng cloud processing nang walang mga offline model download | Sarili nitong settings window, kung saan pipili ka ng cloud o lokal na processing. Pinapanatili itong napapanahon ng `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Ang default sa mga bagong install sa Arabic, Chinese, Dutch, English, French, German, Greek, Italian, Japanese, Korean, Polish, Portuguese, Spanish at Vietnamese, at naririnig nito nang kusa kung alin sa mga ito ang sinasalita mo. Ganap itong tumatakbo sa iyong machine, nang walang account o background service. Isang 430MB na download, kasama pa ang humigit-kumulang 440MB sa Intel Panther Lake, kung saan tumatakbo ito sa NPU. Tinatanggal din nito ang mga "um" at mga false start | Walang kailangang i-set up. Ita-type nito ang lahat nang sabay-sabay kapag huminto ka, o habang nagsasalita ka gamit ang _Setup > Dictation > Live_. Tamang lumalabas ang mga pangalan sa window na pinagdidiktahan mo, dahil binabasa nito ang window habang nagsasalita ka, nang walang iniimbak o ipinapadalang anuman. Ilista ang iba pang mga pangalan at terminong mali nitong nakukuha sa ilalim ng _Setup > Dictation > Words_, isa sa bawat linya. Habang nakikinig ito, tumitigil ang musika at mga video, lumalabas ang isang icon ng mikropono sa top bar at isang glow ang sumusunod sa iyong boses sa ilalim ng window |
| [Hex](https://anoma.ly/hex/) | Tumatakbo sa iyong machine. Dina-download nito ang speech model nito sa panahon ng setup at tumatakbo bilang `hex.service` user service | Buksan ang window nito mula sa tray icon sa top bar o sa pamamagitan ng pagpapatakbo ng `hex` para baguhin ang model at iba pang mga setting |

Patakbuhin ang `omarchy default dictation` para makita kung alin ang napili.

Ilang bagay na dapat malaman tungkol sa mga key:

- Nagsisimula rin ng diktasyon ang `Right Alt` kapag ginamit kasama ng isa pang modifier, kaya gamitin ang `Left Alt` para sa mga hotkey na nangangailangan ng Alt.
- Sa mga keyboard layout kung saan ang `Right Alt` ay AltGr, kabilang na kapag ang naturang layout ay isa sa mga pinagpapalitan mo, pindutin ito nang mag-isa sandali para magdikta. Ang AltGr na pinindot kasama ng isa pang key ay magta-type pa rin ng character nito.
- Ang pagpili sa Superwhisper ay nagdi-disable ng sarili nitong hold hotkey at nagse-set ng sarili nitong toggle sa `Ctrl + Alt + Space`, para manatili itong hiwalay sa mga recording key ng Omarchy. Nangangailangan ang Superwhisper ng kahit isang sarili nitong recording hotkey, at nananatiling available ang cancellation hotkey nito. Walang kailangang Superwhisper configuration sa `~/.config/hypr/`.
- Kung nag-set up ka ng diktasyon bago naging default ang `Alt + Space`, maaari ka pa ring mayroong `F9` para sa push-to-talk o `Super + Ctrl + X` para i-toggle ang diktasyon. Ginagamit din ng agents panel ang `Super + Ctrl + X`. Para mapalaya ang mga key na iyon para sa mga app at sa panel, alisin ang anumang legacy na dictation binding sa ilalim ng _Setup > Keyboard > Keybindings_.

Para sa sarili mong mga hotkey at script, gamitin ang `omarchy dictation start`, `omarchy dictation stop`, at `omarchy dictation toggle`. Ang napiling backend ang hahawak sa recording at transcription.

### Pagdaragdag ng isa pang backend

Maaaring mag-integrate ang mga karagdagang backend nang hindi binabago ang Omarchy:

- Magbigay ng executable na pinangalanang `omarchy-dictation-<backend>` sa `PATH` na tumatanggap ng `start`, `stop`, at `toggle` at agad na nagre-return, na may nonzero na status kapag nabigo. Dapat magtagumpay ang `stop` kapag idle o hindi available ang provider.
- Magbigay ng `omarchy-install-dictation-<backend>` para sa setup; inilulunsad ito ng `omarchy default dictation <backend>`. Iko-configure nito ang provider at tatawagin ang `omarchy-dictation-use <backend>` pagkatapos ng matagumpay na setup, na pipigil sa nakaraang backend at ise-save ang pinili.
- Gumagamit ang mga pangalan ng backend ng maliliit na titik, mga digit, at mga hyphen.
- Magdagdag ng menu entry sa ilalim ng `setup.dictation.engine` sa pamamagitan ng isang Omarchy menu extension para tawagin ang selector na iyon.
- Maaaring manirahan ang opsyonal na desktop integration sa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
