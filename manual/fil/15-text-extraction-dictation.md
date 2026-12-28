# Pagkuha ng Teksto at Diktasyon

Dalawang paraan para makakuha ng teksto nang hindi nagta-type: kunin ito mula sa kahit ano sa screen, o sabihin ito.

### Pagkuha ng Teksto

Pindutin ang `Super + Ctrl + Print Screen` para pumili ng rehiyon sa screen para sa pagkuha ng teksto. Ang Tesseract, isang open source na OCR (text recognition) engine, ay mabilis na gagawing teksto ang pinili mo at ilalagay ito sa clipboard. Pagkatapos ay pindutin mo lang ang `Super + V` para i-paste. Nasa ilalim din ito ng _Trigger > Capture_ sa menu ng Omarchy, kasama ng iba pang [mga tool sa pag-capture](14-screenshots-recording.md).

Napakakatulong nito para kumuha ng mga address mula sa mga footer ng larawan o mga numero ng telepono na naka-embed sa mga headline ng website.

![Isang notification na nagkukumpirmang nakopya na sa clipboard ang teksto mula sa pinili](images/text-extraction.webp)

### Diktasyon

Hawakan ang `Right Alt` at magsalita, at lalabas ang idinikta mong teksto sa naka-focus na input area kapag binitawan mo ito. O pindutin ang `Alt + Space` para magsimulang magdikta at muli para huminto.

Apat na backend ng diktasyon (ang mga programang gumagawa ng transcription) ang sinusuportahan, at gumagana ang parehong mga hotkey sa bawat isa. Pumili ng isa sa pamamagitan ng _Setup > Defaults > Dictation_ sa menu ng Omarchy. Ang pagpili ng backend ay mag-i-install nito kung kailangan at gagawin itong default para sa diktasyon.

| Backend | Paano ito gumagana | Mga Setting |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Ang default sa mga bagong install, gumagamit ng cloud processing nang walang offline na pag-download ng modelo | Sarili nitong window ng mga setting, kung saan pipili ka ng cloud o local na processing. Pinapanatili itong updated ng `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Ganap na tumatakbo sa iyong makina, nang walang account o background service. Isang 430MB na download, kasama ang humigit-kumulang 440MB pa sa Intel Panther Lake, kung saan tumatakbo ito sa NPU. Tinatanggal din nito ang mga "um" at mga maling simula | Walang kailangang i-setup. Habang nakikinig ito, humihinto ang musika at mga video, lumalabas ang icon ng mikropono sa top bar at may glow na sumusunod sa iyong boses sa ilalim ng window |
| [Voxtype](https://voxtype.io/) | Tumatakbo sa iyong makina. Naglo-load ng base na modelong English na kumukuha ng 150MB | Baguhin ang modelo gamit ang `voxtype setup model`, at ang iba pang mga setting sa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Tumatakbo sa iyong makina. Dina-download nito ang speech model nito habang nagse-setup at tumatakbo bilang user service na `hex.service` | Buksan ang window nito mula sa tray icon sa top bar o sa pagpapatakbo ng `hex` para baguhin ang modelo at iba pang mga setting |

Patakbuhin ang `omarchy default dictation` para makita kung alin ang napili.

Ilang bagay na dapat malaman tungkol sa mga key:

- Nagsisimula rin ng diktasyon ang `Right Alt` kapag ginamit kasama ng isa pang modifier, kaya gamitin ang `Left Alt` para sa mga hotkey na nangangailangan ng Alt.
- Sa mga keyboard layout kung saan ang `Right Alt` ay AltGr, kasama na kapag isa ang ganoong layout sa mga pinagpapalitan mo, hawakan ito nang mag-isa sandali para magdikta. Nagta-type pa rin ng character nito ang AltGr kapag pinindot kasama ng isa pang key.
- Ang pagpili sa Superwhisper ay nagdi-disable sa sarili nitong hold hotkey at nagse-set sa sarili nitong toggle sa `Ctrl + Alt + Space`, para manatili itong hiwalay sa mga recording key ng Omarchy. Nangangailangan ang Superwhisper ng kahit isang sarili nitong recording hotkey, at mananatiling available ang cancellation hotkey nito. Walang kailangang configuration ng Superwhisper sa `~/.config/hypr/`.
- Kung nag-setup ka ng diktasyon bago naging default ang `Alt + Space`, maaaring mayroon ka pa ring `F9` para sa push-to-talk o `Super + Ctrl + X` para i-toggle ang diktasyon. Ginagamit din ng agents panel ang `Super + Ctrl + X`. Para mapalaya ang mga key na iyon para sa mga app at sa panel, alisin ang anumang legacy na binding ng diktasyon sa ilalim ng _Setup > Keyboard > Keybindings_.

Para sa sarili mong mga hotkey at script, gamitin ang `omarchy dictation start`, `omarchy dictation stop`, at `omarchy dictation toggle`. Ang napiling backend ang humahawak sa recording at transcription.

### Pagdaragdag ng isa pang backend

Maaaring mag-integrate ang mga karagdagang backend nang hindi binabago ang Omarchy:

- Magbigay ng executable na pinangalanang `omarchy-dictation-<backend>` sa `PATH` na tumatanggap ng `start`, `stop`, at `toggle` at agad na bumabalik, na may nonzero na status kapag nabigo. Dapat magtagumpay ang `stop` kapag idle o hindi available ang provider.
- Magbigay ng `omarchy-install-dictation-<backend>` para sa setup; inilulunsad ito ng `omarchy default dictation <backend>`. Kino-configure nito ang provider at tinatawag ang `omarchy-dictation-use <backend>` pagkatapos ng matagumpay na setup, na humihinto sa nakaraang backend at nagse-save sa pinili.
- Gumagamit ang mga pangalan ng backend ng maliliit na titik, mga digit, at mga hyphen.
- Magdagdag ng entry sa menu ng Defaults sa pamamagitan ng isang extension ng menu ng Omarchy para tawagin ang selector na iyon.
- Maaaring manatili ang opsyonal na integrasyon sa desktop sa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
