# Kuanza

Omarchy husakinishwa kwa kutumia ISO. Unaweza kuchagua kati ya usakinishaji wa diski nzima, ambao hutwaa hifadhi yote, au usakinishaji wa nafasi tupu, ambao huweka Omarchy katika nafasi ambayo haijatengwa kwenye hifadhi — hivyo ndivyo unavyoanzisha pamoja na Windows au Mfumo mwingine wa Uendeshaji (angalia [usakinishaji wa uanzishaji-mbili](50-dual-boot-install.md) — kumbuka kwamba utahitaji kuzima BitLocker kwenye Windows kwanza). Kwa vyovyote vile, usakinishaji huwa na usimbaji fiche kamili kwa chaguomsingi, na chaguo la diski nzima litafuta hifadhi iliyochaguliwa, kwa hiyo hakikisha umehifadhi nakala kabla ya kutumia iliyopo!

Kwenye Mac yenye Apple Silicon, unasakinisha kutoka macOS badala yake, bila ISO wala kijiti cha USB. Angalia [Omarchy kwa Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Pakua Omarchy ISO](https://omarchy.org/) kwanza, iweke kwenye kijiti cha USB (tumia [Rufus](https://rufus.ie/) kwenye Windows, [balenaEtcher](https://etcher.balena.io/) kwenye Mac, au [caligula](https://github.com/ifd3f/caligula) kwenye Linux), kisha uanzishe kupitia kijiti hicho.

Zima **Secure Boot** katika mipangilio yako ya UEFI kabla ya kuanzisha kijiti cha USB, lakini acha **TPM 2.0** ikiwa imewashwa. Unaweza [kuweka Secure Boot](48-security.md#secure-boot) mara tu Omarchy itakaposakinishwa.

Kisha jibu maswali ya usanidi, na uyathibitishe kama hivi:

 ![install-config](images/install-config.webp)

Kisha chagua hifadhi kwa ajili ya usakinishaji wako, ukae nyuma na uangalie tamasha la usakinishaji likiendelea. Inaweza kukamilika kwa chini ya dakika moja kwenye mashine za kisasa zenye kasi zaidi, lakini haipaswi kuchukua zaidi ya dakika 5 hata kwenye kompyuta ya zamani.

 ![install-done](images/install-done.webp)

Sasa uko tayari kwa Omarchy!

### Tumia kibodi yenye waya au ya 2.4ghz!

Usimbaji fiche wa diski nzima hautakuruhusu kuingiza nenosiri kutoka kwenye kibodi ya Bluetooth wakati wa kuanzisha. Kama vile huwezi kutumia kibodi ya Bluetooth kuingiza BIOS kwenye PC. Utahitaji kibodi inayotumia dongle ya 2.4ghz au kebo (ambayo ni nzuri zaidi kwa muda wa kusubiri hata hivyo!). Mimi binafsi ninaipenda sana [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Kusakinisha kwa ajili ya mmiliki mwingine

Ikiwa unaandaa mashine kwa ajili ya mtu mwingine — mwanafamilia, mfanyakazi mpya, mnunuzi — hupaswi kujibu maswali ya kibinafsi kwa niaba yao. Bonyeza `Ctrl + C` kwenye skrini ya kwanza kabisa ya kisakinishi (uchaguzi wa kibodi), na Omarchy itajitolea kuandaa mashine kwa ajili ya mmiliki mwingine badala yake. Mfumo husakinishwa mara moja, lakini usanidi wote wa kibinafsi — mpangilio wa kibodi, jina la mtumiaji, nenosiri — huahirishwa hadi mashine itakapoanzishwa kwa mara ya kwanza. Hifadhi bado imesimbwa kwa fiche, na nenosiri ambalo mmiliki mpya atalichagua kwenye uanzishaji huo wa kwanza huwa pia nenosiri la usimbaji fiche. (Mashine ambayo tayari umekuwa ukiitumia inaweza pia kukabidhiwa bila kusakinisha upya — angalia [kuweka upya kompyuta](48-security.md).)

### Usakinishaji usiohitaji mtumiaji

ISO inaweza pia kusakinisha yenyewe kabisa — bila kibodi, bila mchawi — inapopewa usanidi wake kwenye hifadhi ya pili. Hiyo ndiyo njia ya kuchukulia Omarchy kama picha ya msingi kwa ajili ya VM na mashine za kundi kubwa. Angalia [usakinishaji usiohitaji mtumiaji](51-unattended-installs.md).

### Usimbaji fiche

Omarchy husakinishwa kila mara ikiwa na usimbaji fiche. Ni chaguo salama na la kuwajibika kwa kompyuta yoyote inayoweza kupotea au kuibiwa. Hutaki mtu yeyote mwenye ufikiaji wa maunzi yako aweze kupata data yako!

Kwa mashine ambayo lazima ianzishwe bila mtu yeyote wa kuandika nenosiri la diski, kama mashine ya mbali au ile uliyomkabidhi wakala, washa [Kuingia bila nenosiri](48-security.md#passwordless-login) badala yake.

### Lugha

Omarchy huzungumza lugha 50 — seti ile ile kama ya omarchy.org — na Kiingereza ndicho chaguomsingi. Ili kubadilisha, fungua menyu ya Omarchy na uende _Mipangilio > Eneo > Lugha_, au endesha `omarchy language <code>` katika terminali (`omarchy language list` huonyesha misimbo). Menyu, eneo-kazi, na arifa za Omarchy yenyewe hubadilisha lugha mara moja, na kila programu utakayofungua baada ya hapo hufuata pia. Programu ambazo tayari zilikuwa zimefunguliwa hubadilika mara tu unapoziwasha upya.

Ili kuweka lugha lakini kuandika tarehe, nyakati, nambari, pesa, vipimo na ukubwa wa karatasi kama eneo jingine linavyofanya (Kiingereza chenye tarehe za Ulaya na saa ya saa 24, kwa mfano), chagua eneo chini ya _Mipangilio > Eneo > Miundo_, ambapo kila chaguo huonyesha sampuli, au endesha `omarchy region formats <code>` (`omarchy region formats list` huonyesha misimbo). _Sawa na lugha_ hurudi kwenye miundo ya lugha yenyewe. Kama ubadilishaji wa lugha, hufikia programu utakazofungua baada ya hapo.

Omarchy huja katika matoleo mawili. Toleo la China lina vioo vya Omarchy vya China, na programu zinazofanya kazi China Bara badala ya zile zilizozuiwa, pamoja na vitufe vyao vya mkato; toleo la kimataifa ni kila kitu kingine. Kisakinishi huchagua toleo la China kutoka kwenye eneo la saa la China Bara. Ili kubadilisha, chagua _China_ au _Kimataifa_ chini ya _Mipangilio > Eneo > Toleo_, au endesha `omarchy region set cn` au `omarchy region set global`. Huongeza programu na vitufe vya mkato vya toleo hilo na kusasisha mfumo kutoka kwenye vioo vyake mara moja; zana za wasanidi programu kama vile npm, pip na Go hufuata baada ya kuwasha upya kwako kunakofuata.

### Msaada ukikwama

Ukikwama, kwa kawaida unaweza kupata mtu aliye tayari kusaidia katika chaneli ya _#omarchy-help_ kwenye [Discord ya jumuiya](https://omarchy.org/discord).
