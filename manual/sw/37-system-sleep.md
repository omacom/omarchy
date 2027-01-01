# Nishati, Usingizi na Hibernation

Sura hii inaeleza jinsi mashine yako inavyohifadhi nishati: wasifu wa nishati unaotumia, kusimamisha (usingizi, huku kipindi chako kikibaki kwenye kumbukumbu), na hibernation (kipindi chako kuhifadhiwa kwenye diski na mashine kuzimwa). Kusimamisha kumewezeshwa kwa chaguo-msingi. Hibernation inahitaji amri moja tu kuisanidi. Kama mojawapo kati ya hizo haifanyi kazi vizuri kwenye vifaa vyako, unaweza kuizima.

### Wasifu wa nishati

Wasifu wa nishati unafanya mabadilishano kati ya utendaji na muda wa matumizi ya betri. Kwenye laptop, Omarchy hukumbuka wasifu wako tofauti unapokuwa umechomekwa kwenye umeme na unapotumia betri, na hubadilisha kati ya hizo mbili unapochomeka na unapochomoa. Kama ilivyo kuanzia mwanzo, hiyo inamaanisha utendaji ukiwa kwenye AC na uwiano ukiwa kwenye betri.

Njia ya haraka zaidi ya kuubadilisha ni paneli ya nishati iliyo kwenye upau wa juu (`Super + Ctrl + P`), ambayo huorodhesha wasifu ambao mashine yako inatoa. Kama laptop yako ina kitufe cha utendaji, hupitia wasifu huo mmoja baada ya mwingine. Kwenye laptop zinazotumika pia huweka kikomo cha kuchaji, pamoja na kujaza hadi 100% kwa nyakati unaposafiri.

![Paneli ya nishati ikionyesha chaji ya betri, afya, historia ya siku moja ya betri, na wasifu tatu za nishati](images/power-panel.webp)

Kutoka kwenye terminal:

| Amri | Inachofanya |
| --- | --- |
| `omarchy powerprofiles list` | Huonyesha wasifu ambao mashine yako inatoa |
| `omarchy powerprofiles set autodetect power-saver` | Huweka wasifu kwa hali uliyo nayo kwa sasa |
| `omarchy powerprofiles set battery power-saver` | Huweka wasifu kwa hali kwa jina, bila kuchomoa chochote |

Chochote utakachochagua ndicho utakachopata tena utakapokuwa katika hali hiyo tena.

Kwenye mashine yenye kumbukumbu ndogo sana, au ambayo inapaswa kutoa kila ilicho nacho kwa kazi moja tu, unaweza kuendesha Omarchy bila upau wa juu, paneli, na uhuishaji kabisa. Tazama [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Kuwasha na kuzima kusimamisha

Kusimamisha kunapatikana kwenye menyu ya mfumo, chini ya _System_ kwenye menyu ya Omarchy au kwa `Super + Esc`. Kufunga mfuniko wa laptop ukiwa kwenye betri pia husimamisha (tazama [monitors](34-monitors.md#extending-and-mirroring-laptop-displays) kwa kile mfuniko hufanya unapokuwa umechomekwa).

Kama kusimamisha hakufanyi kazi kwa uthabiti kwenye mashine yako, endesha `omarchy toggle suspend` kwenye terminal ili kuficha chaguo hilo kwenye menyu ya mfumo. Amri hiyo hiyo hulirudisha.

### Kuwasha na kuzima hibernation

Hibernation haijasanidiwa hadi uombe:

1. Hakikisha una nafasi ya kutosha kwenye diski. Hibernation huunda ujazo wa `/swap` kwenye kiendeshi chako cha kuwasha wenye ukubwa wa RAM yako, kwa hiyo kwenye mashine ya 32GB, utahitaji daima nafasi ya bure ya 32GB+ kwa ajili yake.
2. Endesha `omarchy hibernation setup` kwenye terminal.
3. Tafuta chaguo la hibernate kwenye menyu ya mfumo (_System_ au `Super + Esc`), na uone kama linafanya kazi kwa uthabiti kwenye mfumo wako.

Kama halifanyi kazi, liondoe tena kwa `omarchy hibernation remove`.

Hibernation hufanya kazi na bootloader yoyote kati ya hizo mbili (systemd-boot au Limine), lakini si wakati [Secure Boot](49-security.md#secure-boot) imewashwa, na haipatikani kwenye Mac za Apple Silicon.

### NVIDIA DGX Spark na mashine nyingine za GB10

Kwenye mashine za NVIDIA GB10, kama vile DGX Spark na ASUS Ascent GX10, kusimamisha na hibernation vimezimwa, kama ilivyo kwenye DGX OS ya NVIDIA, kwa sababu usingizi bado haujaonyeshwa kufanya kazi kwenye vifaa hivyo. Kigeuzi cha kusimamisha na usanidi wa hibernation havitumiki huko.

Ili kuwasha usingizi tena hata hivyo, ondoa `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` kwa `sudo rm`. Kusimamisha kisha hurudi kwenye menyu, na hibernation inaweza kusanidiwa kama kwenye mashine nyingine. Kuendesha `sudo omarchy apply hardware --install-user "$USER"` hurudisha faili hilo.
