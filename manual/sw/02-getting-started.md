# Kuanza

Omarchy husakinishwa kwa kutumia ISO. Unaweza kuchagua kati ya usakinishaji wa diski nzima, unaotwaa kiendeshi kizima, au usakinishaji wa nafasi tupu, unaoweka Omarchy kwenye nafasi ambayo haijatengewa kwenye kiendeshi — hivyo ndivyo unavyoanzisha pamoja na Windows au OS nyingine (tazama [usakinishaji wa kuanzisha pamoja](50-dual-boot-install.md) — kumbuka kwamba utahitaji kuzima BitLocker kwenye Windows kwanza). Vyovyote vile, usakinishaji huwa umesimbwa kwa njia fiche kikamilifu kila wakati, na chaguo la diski nzima litafuta kiendeshi kilichochaguliwa, kwa hivyo hakikisha umehifadhi nakala rudufu kabla ya kutumia kilichopo!

Kwenye Apple Silicon Mac, husakinisha kutoka macOS badala yake, bila ISO wala kijiti cha USB. Tazama [Omarchy kwa Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Pakua ISO ya Omarchy](https://omarchy.org/) kwanza, iweke kwenye kijiti cha USB (tumia [Rufus](https://rufus.ie/) kwenye Windows, [balenaEtcher](https://etcher.balena.io/) kwenye Mac, au [caligula](https://github.com/ifd3f/caligula) kwenye Linux), na uanzishe kutoka kwenye kijiti hicho.

Kuna ISO tatu, kwa hivyo chagua ile ya mashine yako:

- **x86** kwa PC zenye kichakataji cha Intel au AMD.
- **ARM** kwa NVIDIA DGX Spark, laptopu za RTX Spark kutoka ASUS na Dell, na Raspberry Pi 4.
- **Snapdragon** kwa laptopu zenye kichakataji cha Qualcomm Snapdragon.

Katika China bara, pakua ISO za toleo la China kutoka [omarchy.cn](https://omarchy.cn/) badala yake.

Omarchy inakubali Secure Boot, na [unaisanidi](48-security.md#secure-boot) mara Omarchy inaposakinishwa. Kijiti chenyewe cha USB hakiwezi kuanza kikiwa kimewashwa bado, kwa hivyo zima **Secure Boot** katika mipangilio yako ya UEFI kabla ya kuanzisha kijiti, lakini acha **TPM 2.0** ikiwa imewashwa.

Hauko tayari kusakinisha? Bonyeza `Space` kwenye skrini ya ukaribisho ya kisakinishi ili ujaribu eneo-kazi kamili la Omarchy bila kugusa diski zako. Vifaa vya mashine yako na viendeshi vimesanidiwa kwa kipindi hicho, kwa hivyo unaweza kujaribu Wi-Fi, sauti, mandhari, na programu kihalisi.

Kisha jibu maswali ya usanidi, na uyathibitishe kama hivi:

 ![install-config](images/install-config.webp)

Kisha chagua kiendeshi kwa usakinishaji wako, na uketi uangalie onyesho la usakinishaji likiendelea. Inaweza kukamilika kwa chini ya dakika moja kwenye mashine za kisasa zenye kasi zaidi, lakini haipaswi kuchukua zaidi ya dakika 5 hata kwenye kompyuta ya zamani.

 ![install-done](images/install-done.webp)

Sasa uko tayari kutumia Omarchy!

### Tumia kibodi ya waya au ya 2.4ghz!

Usimbaji fiche wa diski nzima hautakuruhusu kuingiza nenosiri kutoka kwenye kibodi ya Bluetooth wakati wa kuwasha. Kama vile huwezi kutumia kibodi ya Bluetooth kuingia BIOS kwenye PC. Utahitaji kibodi inayotumia ama dongle ya 2.4ghz au kebo (ambayo ni nzuri zaidi kwa ucheleweshaji wa mwitikio hata hivyo!). Mimi binafsi ninaipenda sana [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Kusakinisha kwa mmiliki mwingine

Ikiwa unatayarisha mashine kwa ajili ya mtu mwingine — mwanafamilia, mfanyakazi mpya, mnunuzi — hupaswi kujibu maswali ya kibinafsi kwa niaba yao. Bonyeza `Ctrl + C` kwenye skrini ya kwanza kabisa ya kisakinishi (uchaguzi wa kibodi), na Omarchy itajitolea kutayarisha mashine kwa mmiliki mwingine badala yake. Mfumo husakinishwa mara moja, lakini usanidi wote wa kibinafsi — mpangilio wa kibodi, jina la mtumiaji, nenosiri — huahirishwa hadi mashine itakapowashwa kwa mara ya kwanza. Kiendeshi bado kimesimbwa kwa njia fiche, na nenosiri ambalo mmiliki mpya atalichagua kwenye uanzishaji huo wa kwanza huwa nenosiri la usimbaji fiche pia. (Mashine ambayo tayari umekuwa ukiitumia inaweza kukabidhiwa bila kusakinisha upya pia — tazama [kuweka upya kompyuta](48-security.md).)

### Usakinishaji usiohitaji msimamizi

ISO inaweza pia kusakinisha yenyewe kabisa — bila kibodi, bila mwongozo wa hatua kwa hatua — inapopewa usanidi wake kwenye kiendeshi cha pili. Hiyo ndiyo njia ya kuchukulia Omarchy kama taswira ya msingi kwa VM na mashine za kundi. Tazama [usakinishaji usiohitaji msimamizi](51-unattended-installs.md).

### Usimbaji fiche

Omarchy husakinishwa kila wakati ikiwa na usimbaji fiche. Ni chaguo salama, lenye uwajibikaji kwa kompyuta yoyote inayoweza kupotea au kuibiwa. Hutaki mtu yeyote mwenye ufikiaji wa vifaa vyako aweze kupata data yako!

Kwa mashine inayopaswa kuwashwa bila mtu yeyote wa kuchapa nenosiri la diski, kama mashine ya mbali au ile uliyomkabidhi wakala, washa [Kuingia bila nenosiri](48-security.md#passwordless-login) badala yake.

### Lugha

Omarchy huzungumza lugha 50 — seti ile ile kama ya omarchy.org — na Kiingereza ndicho chaguo-msingi. Kubadilisha, fungua menyu ya Omarchy na uende _Usanidi > Eneo > Lugha_, au endesha `omarchy language <code>` kwenye terminali (`omarchy language list` huonyesha misimbo). Menyu, eneo-kazi, na arifa za Omarchy zenyewe hubadilisha lugha mara moja, na kila programu unayofungua baada ya hapo hufuata pia. Programu ambazo tayari zilikuwa zimefunguliwa hubadilika utakapozianzisha upya.

Ili kubakisha lugha lakini kuandika tarehe, nyakati, nambari, pesa, vipimo na ukubwa wa karatasi kama eneo jingine linavyofanya (Kiingereza chenye tarehe za Ulaya na saa ya mfumo wa saa 24, kwa mfano), chagua eneo chini ya _Usanidi > Eneo > Miundo_, ambapo kila chaguo huonyesha sampuli, au endesha `omarchy region formats <code>` (`omarchy region formats list` huonyesha misimbo). _Sawa na lugha_ hurudi kwenye miundo ya lugha yenyewe. Kama kubadilisha lugha, huwafikia programu unazofungua baada ya hapo.

Omarchy huja katika matoleo mawili. Toleo la China lina mirrors za China za Omarchy, na programu zinazofanya kazi katika China bara badala ya zilizozuiwa, pamoja na mikato yao ya kibodi; toleo la kimataifa ni kila kitu kingine. Kisakinishi huchagua toleo la China kutoka eneo la saa la China bara. Kubadilisha, chagua _China_ au _Global_ chini ya _Usanidi > Eneo > Toleo_, au endesha `omarchy region set cn` au `omarchy region set global`. Huongeza programu na mikato ya kibodi ya toleo hilo na kusasisha mfumo kutoka mirrors zake mara moja; zana za wasanidi programu kama vile npm, pip na Go hufuata baada ya kuanzisha upya kwako kunakofuata.

### Msaada ukikwama

Ukikwama, kwa kawaida unaweza kupata mtu aliye tayari kusaidia katika chaneli ya _#omarchy-help_ kwenye [Discord ya jumuiya](https://omarchy.org/discord).
