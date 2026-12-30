# Pagkuha ng Teksto at Diktasyon

Dalawang paraan para makakuha ng teksto nang hindi ito tina-type: kunin ito mula sa kahit ano sa screen, o magsalita ka.

### Pagkuha ng Teksto

Pindutin ang `Super + Ctrl + Print Screen` para pumili ng bahagi sa screen para sa pagkuha ng teksto. Ang Tesseract, isang open source na OCR (text recognition) engine, ang mabilis na gagawing teksto sa napili mo at ilalagay ito sa clipboard. Pagkatapos, pindutin mo lang ang `Super + V` para i-paste. Nasa ilalim din ito ng _Trigger > Capture_ sa menu ng Omarchy, kasama ang iba pang [mga tool sa pagkuha](14-screenshots-recording.md).

Napakakatulong nito para kumuha ng mga address mula sa mga footer ng larawan o ng mga numero ng telepono na nakabaon sa mga headline ng website.

![Isang abiso na nagkukumpirmang nakopya sa clipboard ang teksto mula sa napili](images/text-extraction.webp)

### Diktasyon

Pindutin nang matagal ang `Right Alt` at magsalita, at lalabas ang diniktang teksto sa nakatuong input area. O pindutin ang `Alt + Space` para simulan ang pagdidikta at ulitin para ihinto ito.

Apat na backend ng diktasyon (ang mga programang gumagawa ng transkripsyon) ang sinusuportahan, at parehong mga hotkey ang gumagana sa bawat isa. Pumili ng isa sa pamamagitan ng _Setup > Defaults > Dictation_ sa menu ng Omarchy. Kapag pumili ka ng backend, ii-install ito kung kinakailangan at gagawin itong default para sa diktasyon.

| Backend | Paano ito gumagana | Mga Setting |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Ang default sa mga bagong install sa lahat ng ibang wika, na gumagamit ng cloud processing nang walang offline na pag-download ng modelo | Sarili nitong window ng mga setting, kung saan pipili ka ng cloud o lokal na pagproseso. Pinananatili itong updated ng `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Ang default sa mga bagong install sa Arabe, Tsino, Olandes, Ingles, Pranses, Aleman, Griyego, Italyano, Hapones, Koreano, Polako, Portuges, Espanyol at Biyetnames, at naririnig nito nang kusa kung alin sa mga ito ang sinasalita mo. Ganap itong tumatakbo sa makina mo, nang walang account o serbisyo sa background. Isang 430MB na download, kasama ang humigit-kumulang 440MB sa Intel Panther Lake, kung saan tumatakbo ito sa NPU. Tinatanggal din nito ang mga "um" at mga maling simula | Walang kailangang i-setup. Tina-type nito ang lahat nang sabay-sabay kapag huminto ka, o habang nagsasalita ka gamit ang `omarchy dictation live on`. Habang nakikinig ito, humihinto ang musika at mga video, lumalabas ang icon ng mikropono sa top bar at may liwanag na sumusunod sa boses mo sa ilalim ng window |
| [Voxtype](https://voxtype.io/) | Tumatakbo ito sa makina mo. Naglo-load ito ng base na modelong Ingles na sumasakop ng 150MB | Palitan ang modelo gamit ang `voxtype setup model`, at ang iba pang mga setting sa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Tumatakbo ito sa makina mo. Dina-download nito ang modelo ng pananalita nito habang nagse-setup at tumatakbo ito bilang user service na `hex.service` | Buksan ang window nito mula sa tray icon sa top bar o sa pamamagitan ng pagpapatakbo ng `hex` para palitan ang modelo at iba pang mga setting |

Patakbuhin ang `omarchy default dictation` para makita kung alin ang napili.

Ilang bagay na dapat malaman tungkol sa mga key:

- Sinisimulan din ng `Right Alt` ang diktasyon kapag ginamit kasama ng isa pang modifier, kaya gamitin ang `Left Alt` para sa mga hotkey na nangangailangan ng Alt.
- Sa mga layout ng keyboard kung saan ang `Right Alt` ay AltGr, kasama na kapag ang gayong layout ay isa sa mga pinagpapalit-palit mo, pindutin ito nang mag-isa nang saglit para magdikta. Kapag pinindot ang AltGr kasama ng isa pang key, tina-type pa rin nito ang character nito.
- Kapag pinili mo ang Superwhisper, idi-disable nito ang sarili nitong hold hotkey at ise-set ang sarili nitong toggle sa `Ctrl + Alt + Space`, para manatili itong hiwalay sa mga recording key ng Omarchy. Nangangailangan ang Superwhisper ng kahit isang recording hotkey na sarili nito, at mananatiling available ang cancellation hotkey nito. Walang kailangang configuration ng Superwhisper sa `~/.config/hypr/`.
- Kung na-setup mo ang diktasyon bago naging default ang `Alt + Space`, maaaring mayroon ka pa ring `F9` para sa push-to-talk o `Super + Ctrl + X` para i-toggle ang diktasyon. Ginagamit din ng agents panel ang `Super + Ctrl + X`. Para mapalaya ang mga key na iyon para sa mga app at sa panel, alisin ang anumang legacy na binding ng diktasyon sa ilalim ng _Setup > Keyboard > Keybindings_.

Para sa sarili mong mga hotkey at script, gamitin ang `omarchy dictation start`, `omarchy dictation stop`, at `omarchy dictation toggle`. Ang napiling backend ang bahala sa pagre-record at transkripsyon.

### Pagdaragdag ng isa pang backend

Maaaring isama ang mga karagdagang backend nang hindi binabago ang Omarchy:

- Magbigay ng executable na pinangalanang `omarchy-dictation-<backend>` sa `PATH` na tumatanggap ng `start`, `stop`, at `toggle` at agad na bumabalik, na may nonzero na status kapag nabigo. Dapat magtagumpay ang `stop` kapag idle o hindi available ang provider.
- Magbigay ng `omarchy-install-dictation-<backend>` para sa setup; inilulunsad ito ng `omarchy default dictation <backend>`. Kino-configure nito ang provider at tinatawag ang `omarchy-dictation-use <backend>` pagkatapos ng matagumpay na setup, na humihinto sa nakaraang backend at nagse-save ng napili.
- Gumagamit ang mga pangalan ng backend ng maliliit na titik, mga digit, at mga gitling.
- Magdagdag ng entry sa menu ng Defaults sa pamamagitan ng extension ng menu ng Omarchy para tawagin ang selector na iyon.
- Maaaring manatili ang opsyonal na integrasyon sa desktop sa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
