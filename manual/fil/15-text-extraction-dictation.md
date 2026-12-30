# Pagkuha ng Teksto at Pagdidikta

Dalawang paraan para makakuha ng teksto nang hindi nagta-type: kunin ito mula sa kahit ano sa screen, o sabihin ito nang pasalita.

### Pagkuha ng Teksto

Pindutin ang `Super + Ctrl + Print Screen` para pumili ng bahagi sa screen para sa pagkuha ng teksto. Mabilis na iko-convert ng Tesseract, isang open source na OCR (text recognition) engine, ang pinili mo sa teksto at ilalagay ito sa clipboard. Pagkatapos, pindutin mo lang ang `Super + V` para i-paste. Nasa ilalim din ito ng _Trigger > Capture_ sa menu ng Omarchy, kasama ng iba pang [mga tool sa pag-capture](14-screenshots-recording.md).

Napakakatulong nito para kumuha ng mga address mula sa mga footer ng larawan o mga numero ng telepono na naka-embed sa mga headline ng website.

![Isang notification na nagkukumpirmang nakopya na sa clipboard ang teksto mula sa pinili](images/text-extraction.webp)

### Pagdidikta

Hawakan ang `Right Alt` at magsalita, at lalabas ang idinikta mong teksto sa naka-focus na lugar para sa pag-input. O pindutin ang `Alt + Space` para magsimulang magdikta at pindutin ulit para huminto.

Apat na backend para sa pagdidikta (ang mga programang gumagawa ng transcription) ang sinusuportahan, at gumagana ang parehong mga hotkey sa bawat isa. Pumili ng isa sa pamamagitan ng _Setup > Dictation > Engine_ sa menu ng Omarchy. Kapag pumili ka ng backend, i-i-install ito kung kinakailangan at gagawin itong default para sa pagdidikta.

| Backend | Paano ito gumagana | Mga setting |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Ang default sa mga bagong install sa bawat iba pang wika, na gumagamit ng cloud processing nang walang mga offline na pag-download ng model | Sarili nitong window para sa mga setting, kung saan pipiliin mo ang cloud o lokal na processing. Pinapanatili itong updated ng `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Ang default sa mga bagong install sa Arabic, Chinese, Dutch, English, French, German, Greek, Italian, Japanese, Korean, Polish, Portuguese, Spanish at Vietnamese, at naririnig nito nang kusa kung alin sa mga ito ang sinasalita mo. Ganap itong tumatakbo sa makina mo, nang walang account o background service. Isang 430MB na pag-download, kasama ang humigit-kumulang 440MB sa Intel Panther Lake, kung saan tumatakbo ito sa NPU. Tinatanggal din nito ang mga "um" at mga maling simula | Wala kang kailangang i-setup. Nagta-type ito nang sabay-sabay kapag huminto ka, o habang nagsasalita ka gamit ang _Setup > Dictation > Live_. Tama ang lumalabas na mga pangalan sa window na pinagdidiktahan mo, dahil binabasa nito ang window habang nagsasalita ka, nang walang iniimbak o ipinapadala. Ilista ang iba pang mga pangalan at terminong mali nitong nakukuha sa ilalim ng _Setup > Dictation > Words_, isa bawat linya. Habang nakikinig ito, humihinto ang musika at mga video, may lumalabas na icon ng mikropono sa top bar at may glow na sumusunod sa boses mo sa ilalim ng window |
| [Voxtype](https://voxtype.io/) | Tumatakbo sa makina mo. Naglo-load ng base na model sa English na umaabot sa 150MB | Palitan ang model gamit ang `voxtype setup model`, at ang iba pang mga setting sa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Tumatakbo sa makina mo. Dina-download nito ang speech model nito habang nagse-setup at tumatakbo bilang user service na `hex.service` | Buksan ang window nito mula sa tray icon sa top bar o sa pagpapatakbo ng `hex` para palitan ang model at iba pang mga setting |

Patakbuhin ang `omarchy default dictation` para makita kung alin ang napili.

Ilang bagay na dapat mong malaman tungkol sa mga key:

- Sinisimulan din ng `Right Alt` ang pagdidikta kapag ginamit kasama ng ibang modifier, kaya gamitin ang `Left Alt` para sa mga hotkey na nangangailangan ng Alt.
- Sa mga layout ng keyboard kung saan ang `Right Alt` ay AltGr, kasama na kapag ang ganoong layout ay isa sa mga pinagpapalit-palit mo, hawakan ito nang mag-isa sandali para magdikta. Kapag pinindot ang AltGr kasama ng ibang key, ita-type pa rin nito ang karakter nito.
- Kapag pinili mo ang Superwhisper, idi-disable nito ang sarili nitong hold hotkey at ise-set ang sarili nitong toggle sa `Ctrl + Alt + Space`, para maihiwalay ito sa mga recording key ng Omarchy. Nangangailangan ang Superwhisper ng kahit isang recording hotkey nito, at mananatiling available ang cancellation hotkey nito. Walang kailangang configuration ng Superwhisper sa `~/.config/hypr/`.
- Kung nag-setup ka ng pagdidikta bago naging default ang `Alt + Space`, maaari ka pa ring mayroong `F9` para sa push-to-talk o `Super + Ctrl + X` para i-toggle ang pagdidikta. Ginagamit din ng panel ng agents ang `Super + Ctrl + X`. Para mapalaya ang mga key na iyon para sa mga app at sa panel, alisin ang anumang legacy na binding para sa pagdidikta sa ilalim ng _Setup > Keyboard > Keybindings_.

Para sa sarili mong mga hotkey at script, gamitin ang `omarchy dictation start`, `omarchy dictation stop`, at `omarchy dictation toggle`. Ang napiling backend ang bahala sa pag-record at transcription.

### Pagdaragdag ng isa pang backend

Maaaring mag-integrate ang mga karagdagang backend nang hindi binabago ang Omarchy:

- Magbigay ng executable na pinangalanang `omarchy-dictation-<backend>` sa `PATH` na tumatanggap ng `start`, `stop`, at `toggle` at agad na bumabalik, na may nonzero na status kapag nabigo. Dapat magtagumpay ang `stop` kapag idle o hindi available ang provider.
- Magbigay ng `omarchy-install-dictation-<backend>` para sa setup; inilulunsad ito ng `omarchy default dictation <backend>`. Kino-configure nito ang provider at tinatawag ang `omarchy-dictation-use <backend>` pagkatapos ng matagumpay na setup, na humihinto sa nakaraang backend at nagse-save ng pinili.
- Gumagamit ang mga pangalan ng backend ng maliliit na letra, mga digit, at mga hyphen.
- Magdagdag ng entry sa menu sa ilalim ng `setup.dictation.engine` sa pamamagitan ng extension ng menu ng Omarchy para tawagin ang selector na iyon.
- Maaaring manirahan ang opsyonal na integration sa desktop sa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
