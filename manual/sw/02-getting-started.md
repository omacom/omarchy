# Kusakinisha Omarchy

Kwenye Apple Silicon Mac, unasakinisha kutoka macOS badala yake, bila ISO au kijiti cha USB. Tazama [Omarchy kwa Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Kwenye mashine nyingine zinazotumika, Omarchy husakinika kutoka kwenye kijiti cha USB kwa chini ya dakika moja kwenye mashine za kisasa zenye kasi zaidi na si zaidi ya dakika 5 hata kwenye kompyuta ya zamani. Usakinishaji huwa umesimbwa kwa njia fiche kikamilifu kila wakati, na usakinishaji wa diski nzima hufuta kiendeshi kilichochaguliwa, kwa hiyo hakikisha umeweka nakala rudufu kabla ya kutumia kilichopo!

1. [Pakua ISO ya Omarchy](https://omarchy.org/) kwa ajili ya mashine yako (tazama [ISO gani](#which-iso) hapa chini).
2. Iweke kwenye kijiti cha USB. Tumia [Rufus](https://rufus.ie/) kwenye Windows, [balenaEtcher](https://etcher.balena.io/) kwenye Mac, au [caligula](https://github.com/ifd3f/caligula) kwenye Linux.
3. Zima **Secure Boot** katika mipangilio yako ya UEFI (skrini ya firmware ambayo PC za zamani huiita BIOS), lakini acha **TPM 2.0** ikiwa imewashwa. Omarchy inatumia Secure Boot, lakini kijiti cha USB chenyewe hakiwezi kuanza kikiwa kimewashwa bado, kwa hiyo [uiweke](49-security.md#secure-boot) mara tu Omarchy inaposakinishwa.
4. Washa kutoka kwenye kijiti.
5. Jibu maswali ya usanidi, na uyathibitishe kama hivi:

![Jedwali la kisakinishi la kukagua majibu yako, likiwa na Ndiyo na "Hapana, ibadilishe" hapa chini](images/install-config.webp)

6. Chagua kiendeshi kwa ajili ya usakinishaji wako, na ukae nyuma utazame onyesho la usakinishaji likiendelea.

![Kisakinishi kikiripoti kwamba Omarchy ilisakinishwa kwa sekunde 2.51, kikiwa na kitufe cha Washa Upya Sasa](images/install-done.webp)

Sasa uko tayari ku-Omarchy!

Bado huja kuwa tayari kusakinisha? Bonyeza `Space` kwenye skrini ya ukaribisho ya kisakinishi ili ujaribu eneo-kazi kamili la Omarchy bila kugusa diski zako. Maunzi na viendeshi vya mashine yako huandaliwa kwa ajili ya kikao, kwa hiyo unaweza kujaribu Wi-Fi, sauti, mandhari, na programu kwa kweli.

### ISO Gani

Kuna ISO tatu, kwa hiyo chagua ile ya mashine yako:

- **x86** kwa PC zenye kichakataji cha Intel au AMD.
- **ARM** kwa NVIDIA DGX Spark, kompyuta ndogo za RTX Spark kutoka ASUS na Dell, na Raspberry Pi 4.
- **Snapdragon** kwa kompyuta ndogo zenye kichakataji cha Qualcomm Snapdragon.

Katika China bara, pakua ISO za toleo la China kutoka [omarchy.cn](https://omarchy.cn/) badala yake.

### Diski nzima au uwashaji pacha

Kisakinishi hutoa aina mbili za usakinishaji:

- Usakinishaji wa **diski nzima** huchukua kiendeshi chote na kukifuta.
- Usakinishaji wa **nafasi tupu** huweka Omarchy katika nafasi ambayo haijakabidhiwa kwenye kiendeshi. Hivyo ndivyo unavyowasha mifumo miwili pamoja na Windows au OS nyingine. Utahitaji kuzima BitLocker katika Windows kwanza. Tazama [usakinishaji wa uwashaji pacha](04-dual-boot-install.md).

### Tumia kibodi yenye waya au ya 2.4ghz!

Usimbaji fiche wa diski nzima hautakuruhusu kuingiza nenosiri kutoka kwenye kibodi ya Bluetooth wakati wa kuwasha, kama vile huwezi kutumia kibodi ya Bluetooth kuingia BIOS kwenye PC. Utahitaji kibodi ambayo ama hutumia dongle ya 2.4ghz au kebo (ambayo ni bora zaidi kwa latency hata hivyo!). Mimi binafsi ninaipenda sana [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Kusakinisha kwa ajili ya mmiliki mwingine

Ikiwa unaandaa mashine kwa ajili ya mtu mwingine (mwanafamilia, mfanyakazi mpya, mnunuzi), hupaswi kujibu maswali ya kibinafsi kwa niaba yao. Bonyeza `Ctrl + C` kwenye skrini ya kwanza kabisa ya kisakinishi (uchaguzi wa kibodi), na Omarchy itakupa nafasi ya kuandaa mashine kwa ajili ya mmiliki mwingine badala yake.

Mfumo husakinika mara moja, lakini usanidi wote wa kibinafsi (mpangilio wa kibodi, jina la mtumiaji, nenosiri) huahirishwa hadi mashine itakapowasha kwa mara ya kwanza. Kiendeshi bado kimesimbwa kwa njia fiche, na nenosiri ambalo mmiliki mpya huchagua kwenye uwashaji huo wa kwanza huwa pia nenosiri la usimbaji fiche.

Mashine ambayo tayari umekuwa ukiitumia inaweza kukabidhiwa bila kusakinisha upya pia. Tazama [kuweka upya kompyuta](49-security.md).

### Usakinishaji usio na msimamizi

ISO pia inaweza kusakinika kabisa yenyewe, bila kibodi na bila mchawi wa usanidi, inapopewa usanidi wake kwenye kiendeshi cha pili. Hiyo ndiyo njia ya kuichukulia Omarchy kama taswira ya msingi kwa VM na mashine za kundi. Tazama [usakinishaji usio na msimamizi](06-unattended-installs.md).

### Usimbaji fiche

Hakuna chaguo la kusakinisha bila usimbaji fiche. Ni chaguo salama, lenye kuwajibika kwa kompyuta yoyote ambayo inaweza kupotea au kuibiwa. Hutaki mtu yeyote mwenye ufikiaji wa maunzi yako aweze kupata data yako!

Kwa mashine ambayo inapaswa kuwasha bila mtu yeyote pale wa kuandika nenosiri la diski, kama mashine ya mbali au ile uliyomkabidhi wakala, washa [Kuingia bila nenosiri](49-security.md#passwordless-login) badala yake.

### Lugha

Omarchy huzungumza lugha 50, seti ile ile kama omarchy.org, na Kiingereza ndicho chaguo-msingi. Ili kubadilisha, fungua menyu ya Omarchy na uende _Setup > Region > Language_, au endesha `omarchy language <code>` katika terminali (`omarchy language list` huonyesha misimbo). Menyu, eneo-kazi, na arifa za Omarchy zenyewe hubadilisha lugha mara moja, na kila programu unayofungua baada ya hapo hufuata pia. Programu ambazo tayari zilikuwa wazi hubadilika mara tu unapoziwasha upya.

![Menyu ya Omarchy ikibadilisha kati ya Kiingereza, Kikatalani, Kigiriki, Kipolandi, na Kisinjala](images/language-menu.webp)

Ili kuweka lugha lakini uandike tarehe, nyakati, namba, pesa, vipimo na ukubwa wa karatasi jinsi eneo lingine linavyofanya (Kiingereza chenye tarehe za Ulaya na saa ya saa 24, kwa mfano), chagua eneo chini ya _Setup > Region > Formats_, ambapo kila chaguo huonyesha sampuli, au endesha `omarchy region formats <code>` (`omarchy region formats list` huonyesha misimbo). _Same as language_ hurudi kwenye miundo ya lugha yenyewe. Kama ubadilishaji wa lugha, hufikia programu unazofungua baada ya hapo.

Omarchy huja katika matoleo mawili. Toleo la China lina vioo vya China vya Omarchy (seva ambazo masasisho hupakua kutoka kwazo), na programu zinazofanya kazi katika China bara badala ya zile zilizozuiwa, zikiwa na mikato yake ya kibodi. Toleo la kimataifa ni kila kitu kingine. Kisakinishi huchagua toleo la China kutokana na eneo la saa la China bara.

Ili kubadilisha, chagua _China_ au _Global_ chini ya _Setup > Region > Edition_, au endesha `omarchy region set cn` au `omarchy region set global`. Inaongeza programu na mikato ya kibodi ya toleo na kusasisha mfumo kutoka kwenye vioo vyake mara moja; zana za wasanidi programu kama vile npm, pip na Go hufuata baada ya kuwasha upya kwako kunakofuata.

### Msaada ikiwa umekwama

Ikiwa umekwama, kwa kawaida unaweza kumpata mtu aliye tayari kusaidia katika chaneli ya _#omarchy-help_ kwenye [Discord ya jamii](https://omarchy.org/discord).
