# Pagkuha ng Teksto at Pagdidikta

Dalawang paraan para makakuha ng teksto nang hindi ito tina-type: kunin ito mula sa anumang nasa screen, o sabihin ito nang pasalita.

### Pagkuha ng Teksto

Pindutin ang `Super + Ctrl + Print Screen` para pumili ng rehiyon sa screen para sa pagkuha ng teksto. Mabilis na iko-convert ng Tesseract, isang open source na OCR (text recognition) engine, ang pinili mo sa teksto at ilalagay ito sa clipboard. Pagkatapos, pindutin mo lang ang `Super + V` para i-paste. Nasa ilalim din ito ng _Trigger > Capture_ sa menu ng Omarchy, kasama ng iba pang [mga tool sa pag-capture](14-screenshots-recording.md).

Napakakatulong nito para kumuha ng mga address mula sa mga footer ng larawan o ng mga numero ng telepono na nakapaloob sa mga headline ng website.

![Isang notification na nagkukumpirmang nakopya sa clipboard ang teksto mula sa pinili](images/text-extraction.webp)

### Pagdidikta

Hawakan ang `Right Alt` at magsalita, at lalabas ang idinikta mong teksto sa nakatuong input area. O pindutin ang `Alt + Space` para simulan ang pagdidikta at pindutin ulit para tumigil.

Dalawang backend ng pagdidikta (ang mga programang gumagawa ng transkripsyon) ang sinusuportahan, at gumagana ang parehong mga hotkey sa dalawa. Pumili ng isa sa pamamagitan ng _Setup > Dictation > Engine_ sa menu ng Omarchy. Kapag pumili ka ng backend, ii-install ito kung kailangan at gagawin itong default para sa pagdidikta.

| Backend | Paano ito gumagana | Mga Setting |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Ang default sa mga bagong install sa bawat ibang wika, kung saan ii-install ito kapag pinindot mo ang `Alt + Space` sa unang pagkakataon (isang 65MB na download). Gumagamit ng cloud processing nang walang mga offline na download ng modelo | Sarili nitong window ng mga setting, kung saan pipili ka ng cloud o lokal na processing. Pinananatili itong napapanahon ng `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Ang default sa mga bagong install sa Arabo, Tsino, Olandes, Ingles, Pranses, Aleman, Griyego, Italyano, Hapones, Koreano, Polako, Portuges, Espanyol at Biyetnames, at naririnig nito nang kusa kung alin sa mga ito ang sinasalita mo. Tumatakbo nang buo sa iyong makina, nang walang account o serbisyo sa background. Isang 430MB na download, kasama ang humigit-kumulang 440MB sa Intel Panther Lake, kung saan tumatakbo ito sa NPU. Tinatanggal din nito ang mga "um" at mga maling simula | Walang kailangang i-setup. Tina-type nito ang lahat nang sabay-sabay kapag tumigil ka, o habang nagsasalita ka gamit ang _Setup > Dictation > Live_. Tama ang lumalabas na mga pangalan sa window na pinagdidiktahan mo, dahil binabasa nito ang window habang nagsasalita ka, nang hindi nag-iimbak o nagpapadala ng anuman. Ilista ang iba pang mga pangalan at terminong nagkakamali ito sa ilalim ng _Setup > Dictation > Words_, isa bawat linya. Habang nakikinig ito, humihinto ang musika at mga video, lumalabas ang isang icon ng mikropono sa itaas na bar at may liwanag na sumusunod sa iyong boses sa ilalim ng window |

Patakbuhin ang `omarchy default dictation` para makita kung alin ang napili.

Ilang bagay na dapat malaman tungkol sa mga key:

- Nagsisimula rin ang pagdidikta sa `Right Alt` kapag ginamit kasama ng ibang modifier, kaya gamitin ang `Left Alt` para sa mga hotkey na nangangailangan ng Alt.
- Sa mga layout ng keyboard kung saan ang `Right Alt` ay AltGr, kasama na kapag ang ganyang layout ay isa sa mga pinagpapalitan mo, hawakan ito nang mag-isa sandali para magdikta. Ang AltGr na pinindot kasama ng ibang key ay tina-type pa rin ang karakter nito.
- Kapag pinili mo ang Superwhisper, idi-disable nito ang sarili nitong hold hotkey at ise-set ang sarili nitong toggle sa `Ctrl + Alt + Space`, para manatili itong hiwalay sa mga recording key ng Omarchy. Nangangailangan ang Superwhisper ng kahit isang recording hotkey na sarili nito, at mananatiling available ang cancellation hotkey nito. Walang kailangang configuration ng Superwhisper sa `~/.config/hypr/`.
- Kung na-setup mo ang pagdidikta bago naging default ang `Alt + Space`, maaaring mayroon ka pa ring `F9` para sa push-to-talk o `Super + Ctrl + X` para i-toggle ang pagdidikta. Ginagamit din ng panel ng mga agent ang `Super + Ctrl + X`. Para mapalaya ang mga key na iyon para sa mga app at sa panel, alisin ang anumang lumang binding ng pagdidikta sa ilalim ng _Setup > Keyboard > Keybindings_.

Para sa sarili mong mga hotkey at script, gamitin ang `omarchy dictation start`, `omarchy dictation stop`, at `omarchy dictation toggle`. Ang napiling backend ang bahala sa recording at transkripsyon.

### Pagdaragdag ng isa pang backend

Maaaring mag-integrate ang mga karagdagang backend nang hindi binabago ang Omarchy:

- Magbigay ng executable na pinangalanang `omarchy-dictation-<backend>` sa `PATH` na tumatanggap ng `start`, `stop`, at `toggle` at agad na bumabalik, na may nonzero na status kapag nabigo. Dapat magtagumpay ang `stop` kapag idle o hindi available ang provider.
- Magbigay ng `omarchy-install-dictation-<backend>` para sa setup; inilulunsad ito ng `omarchy default dictation <backend>`. Kino-configure nito ang provider at tinatawag ang `omarchy-dictation-use <backend>` pagkatapos ng matagumpay na setup, na humihinto sa nakaraang backend at sine-save ang pinili.
- Gumagamit ang mga pangalan ng backend ng maliliit na titik, mga digit, at mga gitling.
- Magdagdag ng entry sa menu sa ilalim ng `setup.dictation.engine` sa pamamagitan ng extension ng menu ng Omarchy para tawagin ang selector na iyon.
- Maaaring manatili ang opsyonal na integrasyon sa desktop sa `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
