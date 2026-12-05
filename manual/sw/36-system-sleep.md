# Usingizi wa mfumo

Omarchy huwezesha kusitisha kwa muda kwa chaguo-msingi, na hibernation mara tu inapowekwa, lakini kama una matatizo na mojawapo kwenye mashine yako, unaweza kuizima.

Kwenye mashine za NVIDIA GB10, kama vile DGX Spark na ASUS Ascent GX10, kusitisha kwa muda na hibernation vimezimwa, kama ilivyo katika DGX OS ya NVIDIA, kwa sababu usingizi haujaonyeshwa bado kufanya kazi kwenye vifaa hivyo. Kigeuzi cha kusitisha kwa muda na usanidi wa hibernation havihusiki hapo. Ili kuwasha usingizi tena, ondoa `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` kwa `sudo rm`; Kusitisha kwa muda kisha kunarudi kwenye menyu, na hibernation inaweza kuwekwa kama kwenye mashine nyingine. Kuendesha `sudo omarchy apply hardware --install-user "$USER"` kunarudisha faili.

### Wasifu wa nishati

Kwenye laptop, Omarchy hukumbuka wasifu wako wa nishati kando kwa ikiwa imechomekwa na ikiwa inatumia betri, na hubadilisha kati ya hizo mbili unapochomeka na kuchomoa. Kuanzia mwanzo, hiyo inamaanisha performance kwenye AC na balanced kwenye betri.

Njia ya haraka zaidi ya kuibadilisha ni paneli ya nishati kwenye upau wa juu (`Super + Ctrl + P`), ambayo huorodhesha wasifu ambao mashine yako inatoa. Kwenye laptop zinazotumika, pia huweka kikomo cha kuchaji, pamoja na kujaza hadi 100% kwa unaposafiri.

Unaweza kuona kile ambacho mashine yako inatoa kwa `omarchy powerprofiles list`, na kuweka unayoitaka kwa hali uliyonayo sasa kwa `omarchy powerprofiles set autodetect power-saver`. Ili kuweka hali nyingine bila kuchomoa chochote, itaje moja kwa moja: `omarchy powerprofiles set battery power-saver`. Chochote utakachochagua ndicho utakachopata tena utakapokuwa katika hali hiyo wakati ujao.

### Washa/zima kusitisha kwa muda

Unawasha/kuzima kusitisha kwa muda kwa kuendesha `omarchy toggle suspend` kutoka kwenye terminal. Hiyo huonyesha/huficha tu chaguo chini ya _System_ (au `Super + Esc`), na kisha unaweza kuona kama inafanya kazi kwa uthabiti kwenye mfumo wako. Kama haifanyi, unaweza kuificha tena kwa amri hiyo hiyo.

### Washa/zima hibernation

Unaweka hibernation kwa kuendesha `omarchy hibernation setup` kutoka kwenye terminal (haipatikani kwenye Mac za Apple Silicon). Hibernation huunda subvolume ya /swap kwenye diski yako ya kuwasha yenye ukubwa wa mgao wako wa RAM halisi, kwa hivyo hakikisha una nafasi nyingi iliyobaki. Kwenye mashine ya 32GB, utahitaji daima 32GB+ huru kwa volume hii. Hibernation hufanya kazi na systemd-boot na Limine, lakini si wakati [Secure Boot](48-security.md#secure-boot) imewashwa.

Inapokuwa imewekwa, utaona chaguo la hibernate chini ya _System_ (au `Super + Esc`), na kisha unaweza kuona kama inafanya kazi kwa uthabiti kwenye mfumo wako. Kama haifanyi, unaweza kuiondoa tena kwa kuendesha `omarchy hibernation remove`.
