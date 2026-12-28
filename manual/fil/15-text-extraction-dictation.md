# Pagkuha ng Teksto at Pagdidikta

Dalawang paraan para makakuha ng teksto nang hindi ito tina-type: kunin ito mula sa kahit ano sa screen, o sabihin ito nang pasalita.

### Pagkuha ng Teksto

Pindutin ang `Super + Ctrl + Print Screen` para pumili ng bahagi sa screen para sa pagkuha ng teksto. Mabilis na iko-convert ng Tesseract, isang open source na OCR (text recognition) engine, ang pinili mo sa teksto at ilalagay ito sa clipboard. Pagkatapos, pindutin mo lang ang `Super + V` para i-paste. Nasa ilalim din ito ng _Trigger > Capture_ sa menu ng Omarchy, kasama ng iba pang [mga tool sa pagkuha](14-screenshots-recording.md).

Napakakatulong nito para sa pagkuha ng mga address mula sa mga footer ng larawan o mga numero ng telepono na nakabaon sa mga headline ng website.

![Isang abiso na nagkukumpirmang nakopya sa clipboard ang teksto mula sa pinili](images/text-extraction.webp)

### Pagdidikta

Hawakan ang `Right Alt` at magsalita, at lalabas ang idinikta mong teksto sa naka-focus na input area kapag binitawan mo ito. O pindutin ang `Alt + Space` para simulan ang pagdidikta at pindutin itong muli para ihinto ito.

Apat na backend ng pagdidikta (ang mga programang gumagawa ng transkripsyon) ang sinusuportahan, at gumagana ang parehong mga hotkey sa bawat isa sa kanila. Pumili ng isa sa pamamagitan ng _Setup > Mga Default > Pagdidikta_ sa menu ng Omarchy. Ang pagpili ng backend ay mag-i-install nito kung kailangan at gagawin itong default para sa pagdidikta.

| Backend | Paano ito gumagana | Mga Setting |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Ang default sa mga bagong install, na gumagamit ng cloud processing nang walang offline na pag-download ng modelo | Sarili nitong window ng mga setting, kung saan pipili ka ng cloud o lokal na pagproseso. Pinapanatili itong napapanahon ng `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Ganap na tumatakbo sa iyong makina, nang walang account o serbisyo sa background. Isang 420MB na download. Tinatanggal din nito ang mga "um" at maling simula, sa Ingles lamang | Walang kailangang i-setup. May lumalabas na icon ng mikropono sa tuktok na bar habang nakikinig ito |
| [Voxtype](https://voxtype.io/) | Tumatakbo sa iyong makina. Naglo-load ng base na modelong Ingles na kumukuha ng 150MB | Baguhin ang modelo gamit ang `voxtype setup model`, at ang iba pang mga setting sa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Tumatakbo sa iyong makina. Dina-download nito ang modelo ng pagsasalita nito habang nagse-setup at tumatakbo bilang user service na `hex.service` | Buksan ang window nito mula sa tray icon sa tuktok na bar o sa pamamagitan ng pagpapatakbo ng `hex` para baguhin ang modelo at iba pang mga setting |

Patakbuhin ang `omarchy default dictation` para makita kung alin ang napili.

Ilang bagay na dapat malaman tungkol sa mga key:

- Sinisimulan din ng `Right Alt` ang pagdidikta kapag ginamit kasama ng ibang modifier, kaya gamitin ang `Left Alt` para sa mga hotkey na nangangailangan ng Alt.
- Sa mga layout ng keyboard kung saan ang `Right Alt` ay AltGr, kasama na kapag ang naturang layout ay isa sa mga pinagpapalit-palit mo, hawakan ito nang mag-isa sandali para magdikta. Ang AltGr na pinindot kasama ng ibang key ay nagta-type pa rin ng karakter nito.
- Ang pagpili sa Superwhisper ay nagdi-disable sa sarili nitong hold hotkey at nagse-set sa sarili nitong toggle sa `Ctrl + Alt + Space`, na pinapanatili itong hiwalay sa mga recording key ng Omarchy. Nangangailangan ang Superwhisper ng kahit isang recording hotkey na sarili nito, at nananatiling available ang hotkey nito sa pagkansela. Walang kinakailangang configuration ng Superwhisper sa `~/.config/hypr/`.
- Kung nag-setup ka ng pagdidikta bago naging default ang `Alt + Space`, maaari ka pa ring magkaroon ng `F9` para sa push-to-talk o `Super + Ctrl + X` para i-toggle ang pagdidikta. Ginagamit din ng panel ng mga agent ang `Super + Ctrl + X`. Para mapalaya ang mga key na iyon para sa mga app at sa panel, alisin ang anumang legacy na binding ng pagdidikta sa ilalim ng _Setup > Keyboard > Mga Keybinding_.

Para sa sarili mong mga hotkey at script, gamitin ang `omarchy dictation start`, `omarchy dictation stop`, at `omarchy dictation toggle`. Ang napiling backend ang bahala sa pag-record at transkripsyon.

### Pagdaragdag ng isa pang backend

Maaaring mag-integrate ang mga karagdagang backend nang hindi binabago ang Omarchy:

- Magbigay ng executable na pinangalanang `omarchy-dictation-<backend>` sa `PATH` na tumatanggap ng `start`, `stop`, at `toggle` at agad na bumabalik, na may nonzero na status kapag nabigo. Dapat magtagumpay ang `stop` kapag idle o hindi available ang provider.
- Magbigay ng `omarchy-install-dictation-<backend>` para sa setup; inilulunsad ito ng `omarchy default dictation <backend>`. Ikinokonfigura nito ang provider at tinatawag ang `omarchy-dictation-use <backend>` pagkatapos ng matagumpay na setup, na humihinto sa nakaraang backend at nagse-save sa pinili.
- Gumagamit ang mga pangalan ng backend ng maliliit na titik, mga digit, at mga gitling.
- Magdagdag ng entry sa menu ng Mga Default sa pamamagitan ng extension ng menu ng Omarchy para tawagin ang selector na iyon.
- Maaaring manirahan ang opsyonal na integrasyon sa desktop sa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
