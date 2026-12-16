# Nishati, Kusinzia na Usingizi wa Kina

Sura hii inahusu jinsi mashine yako inavyookoa nishati: wasifu wa nishati inayotumia, kusinzia (usingizi, huku kipindi chako kikibaki kwenye kumbukumbu), na usingizi wa kina (kipindi chako huhifadhiwa kwenye diski na mashine huzimika). Kusinzia kimewashwa kwa chaguo-msingi. Usingizi wa kina huhitaji amri moja tu kuusanidi. Kama chochote kati ya hivyo hakifanyi kazi vizuri kwenye vifaa vyako, unaweza kukizima.

### Wasifu wa nishati

Wasifu wa nishati husawazisha utendaji dhidi ya muda wa matumizi ya betri. Kwenye laptopu, Omarchy hukumbuka wasifu wako tofauti kwa wakati umechomekwa na wakati unatumia betri, na hubadilisha kati ya hizo mbili unapochomeka na kuchomoa. Kwa chaguo-msingi, hiyo inamaanisha utendaji ukiwa kwenye AC na uwiano ukiwa kwenye betri.

Njia ya haraka zaidi ya kuubadilisha ni paneli ya nishati kwenye upau wa juu (`Super + Ctrl + P`), ambayo huorodhesha wasifu ambao mashine yako inatoa. Kwenye laptopu zinazotumika, pia huweka kikomo cha kuchaji, pamoja na kujaza hadi 100% kwa wakati unaposafiri.

![Paneli ya nishati inayoonyesha chaji ya betri, afya, historia ya siku moja ya betri, na wasifu tatu wa nishati](images/power-panel.webp)

Kutoka kwenye terminali:

| Amri | Inachofanya |
| --- | --- |
| `omarchy powerprofiles list` | Huonyesha wasifu ambao mashine yako inatoa |
| `omarchy powerprofiles set autodetect power-saver` | Huweka wasifu kwa hali uliyomo sasa hivi |
| `omarchy powerprofiles set battery power-saver` | Huweka wasifu kwa hali kwa jina, bila kuchomoa chochote |

Chochote utakachochagua ndicho utakachopata tena wakati mwingine ukiwa katika hali hiyo.

Kwenye mashine yenye kumbukumbu ndogo sana, au ambayo inapaswa kutoa kila ilicho nacho kwa kazi moja tu, unaweza kuendesha Omarchy bila upau wa juu, paneli, na uhuishaji kabisa. Tazama [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Washa/zima kusinzia

Kusinzia kunapatikana kwenye menyu ya mfumo, chini ya _System_ kwenye menyu ya Omarchy au kwa `Super + Esc`. Kufunga mfuniko wa laptopu ukiwa kwenye betri pia husinzia (tazama [monitori](34-monitors.md#extending-and-mirroring-laptop-displays) kuhusu mfuniko hufanya nini ukiwa umechomekwa).

Kama kusinzia hakufanyi kazi kwa uthabiti kwenye mashine yako, endesha `omarchy toggle suspend` kwenye terminali ili kuficha chaguo hilo kwenye menyu ya mfumo. Amri hiyo hiyo hukirudisha.

### Washa/zima usingizi wa kina

Usingizi wa kina haujaandaliwa hadi uombe:

1. Hakikisha una nafasi ya diski. Usingizi wa kina huunda kiasi cha `/swap` kwenye kiendeshi chako cha kuwasha chenye ukubwa wa RAM yako, kwa hiyo kwenye mashine ya 32GB, utahitaji daima nafasi ya bure ya 32GB+ kwa ajili yake.
2. Endesha `omarchy hibernation setup` kwenye terminali.
3. Tafuta chaguo la usingizi wa kina kwenye menyu ya mfumo (_System_ au `Super + Esc`), na uone kama linafanya kazi kwa uthabiti kwenye mfumo wako.

Kama halifanyi hivyo, liondoe tena kwa `omarchy hibernation remove`.

Usingizi wa kina hufanya kazi na bootloader yoyote (systemd-boot au Limine), lakini si wakati [Secure Boot](49-security.md#secure-boot) imewashwa, na haupatikani kwenye Mac za Apple Silicon.

### NVIDIA DGX Spark na mashine nyingine za GB10

Kwenye mashine za NVIDIA GB10, kama vile DGX Spark na ASUS Ascent GX10, kusinzia na usingizi wa kina vimezimwa, kama ilivyo kwenye DGX OS ya NVIDIA, kwa sababu usingizi bado haujaonyeshwa kufanya kazi kwenye vifaa hivyo. Kigeuzi cha kusinzia na usanidi wa usingizi wa kina havitumiki huko.

Kuuwasha usingizi tena hata hivyo, ondoa `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` kwa `sudo rm`. Kusinzia kisha kunarudi kwenye menyu, na usingizi wa kina unaweza kuandaliwa kama kwenye mashine nyingine. Kuendesha `sudo omarchy apply hardware --install-user "$USER"` kunarudisha faili hilo.
