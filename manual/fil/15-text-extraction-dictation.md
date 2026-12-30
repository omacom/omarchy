# Pagkuha ng Teksto at Pagdidikta

Dalawang paraan para makakuha ng teksto nang hindi nagta-type: kunin ito mula sa anumang nasa screen, o bigkasin ito.

### Pagkuha ng Teksto

Pindutin ang `Super + Ctrl + Print Screen` para pumili ng rehiyon sa screen para sa pagkuha ng teksto. Ang Tesseract, isang open source na OCR (engine para sa pagkilala ng teksto), ay mabilis na gagawing teksto ang piniling iyon at ilalagay ito sa clipboard. Pagkatapos ay pindutin mo lang ang `Super + V` para i-paste. Nasa ilalim din ito ng _Trigger > Capture_ sa menu ng Omarchy, kasama ng iba pang mga [tool sa pagkuha](14-screenshots-recording.md).

Lubhang nakakatulong ito para kumuha ng mga address mula sa mga footer ng larawan o mga numero ng telepono na naka-embed sa mga headline ng website.

![Isang notification na nagkukumpirmang nakopya sa clipboard ang teksto mula sa pinili](images/text-extraction.webp)

### Pagdidikta

Panatilihing nakapindot ang `Right Alt` at magsalita, at lalabas ang idiniktang teksto sa nakapokus na lugar ng input. O pindutin ang `Alt + Space` para simulan ang pagdidikta at pindutin ulit para huminto.

Apat na backend ng pagdidikta (ang mga programang gumagawa ng transkripsyon) ang sinusuportahan, at gumagana ang parehong mga hotkey sa bawat isa. Pumili ng isa sa pamamagitan ng _Setup > Dictation > Engine_ sa menu ng Omarchy. Ang pagpili ng backend ay mag-i-install nito kung kailangan at gagawin itong default para sa pagdidikta.

| Backend | Paano ito gumagana | Mga Setting |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Ang default sa mga bagong install sa lahat ng iba pang wika, na gumagamit ng cloud processing nang walang mga offline na download ng modelo | Sarili nitong window ng mga setting, kung saan pipili ka ng cloud o lokal na pagproseso. Pinapanatili itong napapanahon ng `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Ang default sa mga bagong install sa Arabic, Chinese, Dutch, English, French, German, Greek, Italian, Japanese, Korean, Polish, Portuguese, Spanish at Vietnamese, at naririnig nito nang kusa kung alin sa mga ito ang sinasalita mo. Ganap itong tumatakbo sa iyong makina, nang walang account o background service. Isang 430MB na download, kasama ang humigit-kumulang 440MB sa Intel Panther Lake, kung saan tumatakbo ito sa NPU. Tinatanggal din nito ang mga "um" at mga maling simula | Walang kailangang i-set up. Sabay-sabay itong nagta-type kapag huminto ka, o habang nagsasalita ka gamit ang _Setup > Dictation > Live_. Ilista ang mga pangalan at terminong mali nitong nakukuha sa ilalim ng _Setup > Dictation > Words_, isa bawat linya. Habang nakikinig ito, humihinto ang musika at mga video, lumalabas ang icon ng mikropono sa top bar at sinusundan ng isang glow ang iyong boses sa ilalim ng window |
| [Voxtype](https://voxtype.io/) | Tumatakbo ito sa iyong makina. Naglo-load ito ng base na modelong English na sumasakop ng 150MB | Baguhin ang modelo gamit ang `voxtype setup model`, at ang iba pang mga setting sa `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Tumatakbo ito sa iyong makina. Dina-download nito ang modelo ng pananalita nito habang nagse-set up at tumatakbo ito bilang user service na `hex.service` | Buksan ang window nito mula sa tray icon sa top bar o sa pamamagitan ng pagpapatakbo ng `hex` para baguhin ang modelo at iba pang mga setting |

Patakbuhin ang `omarchy default dictation` para makita kung alin ang napili.

Ilang bagay na dapat malaman tungkol sa mga key:

- Sinisimulan din ng `Right Alt` ang pagdidikta kapag ginamit kasama ng isa pang modifier, kaya gamitin ang `Left Alt` para sa mga hotkey na nangangailangan ng Alt.
- Sa mga layout ng keyboard kung saan ang `Right Alt` ay AltGr, kasama na kapag ang naturang layout ay isa sa mga pinagpapalitan mo, panatilihin itong nakapindot nang mag-isa sandali para magdikta. Ang AltGr na pinindot kasama ng isa pang key ay nagta-type pa rin ng character nito.
- Ang pagpili sa Superwhisper ay nagdi-disable ng sarili nitong hold hotkey at nagse-set ng sarili nitong toggle sa `Ctrl + Alt + Space`, para manatili itong hiwalay sa mga recording key ng Omarchy. Nangangailangan ang Superwhisper ng kahit isang sariling recording hotkey, at mananatiling available ang cancellation hotkey nito. Walang kailangang configuration ng Superwhisper sa `~/.config/hypr/`.
- Kung nag-set up ka ng pagdidikta bago naging default ang `Alt + Space`, maaaring mayroon ka pa ring `F9` para sa push-to-talk o `Super + Ctrl + X` para i-toggle ang pagdidikta. Ginagamit din ng panel ng mga agent ang `Super + Ctrl + X`. Para mapalaya ang mga key na iyon para sa mga app at sa panel, alisin ang anumang legacy na binding ng pagdidikta sa ilalim ng _Setup > Keyboard > Keybindings_.

Para sa sarili mong mga hotkey at script, gamitin ang `omarchy dictation start`, `omarchy dictation stop`, at `omarchy dictation toggle`. Ang napiling backend ang humahawak sa recording at transkripsyon.

### Pagdaragdag ng isa pang backend

Maaaring mag-integrate ang mga karagdagang backend nang hindi binabago ang Omarchy:

- Magbigay ng executable na pinangalanang `omarchy-dictation-<backend>` sa `PATH` na tumatanggap ng `start`, `stop`, at `toggle` at agad na nagre-return, na may nonzero na status kapag nabigo. Dapat magtagumpay ang `stop` kapag idle o hindi available ang provider.
- Magbigay ng `omarchy-install-dictation-<backend>` para sa setup; inilulunsad ito ng `omarchy default dictation <backend>`. Kino-configure nito ang provider at tinatawag ang `omarchy-dictation-use <backend>` pagkatapos ng matagumpay na setup, na humihinto sa nakaraang backend at nagse-save ng pinili.
- Gumagamit ang mga pangalan ng backend ng maliliit na titik, mga digit, at mga gitling.
- Magdagdag ng entry sa menu sa ilalim ng `setup.dictation.engine` sa pamamagitan ng extension ng menu ng Omarchy para tawagin ang selector na iyon.
- Maaaring manatili ang opsyonal na integrasyon sa desktop sa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
