# Kuanza

Omarchy husakinishwa kwa kutumia ISO. Unaweza kuchagua kati ya usakinishaji wa diski nzima, ambao huchukua diski yote, au usakinishaji wa nafasi tupu, ambao huweka Omarchy katika nafasi ambayo haijatengwa kwenye diski — hivyo ndivyo unavyowasha-mbili pamoja na Windows au OS nyingine (tazama [usakinishaji wa kuwasha-mbili](50-dual-boot-install.md) — kumbuka kwamba utahitaji kuzima BitLocker katika Windows kwanza). Kwa vyovyote vile, usakinishaji huwa na usimbaji fiche kamili kwa chaguo-msingi, na chaguo la diski nzima litafuta diski iliyochaguliwa, kwa hivyo hakikisha umehifadhi nakala kabla ya kutumia diski iliyopo!

Kwenye Mac yenye Apple Silicon, unasakinisha kutoka macOS badala yake, bila ISO wala kijiti cha USB. Tazama [Omarchy kwa Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Pakua ISO ya Omarchy](https://omarchy.org/) kwanza, iweke kwenye kijiti cha USB (tumia [Rufus](https://rufus.ie/) kwenye Windows, [balenaEtcher](https://etcher.balena.io/) kwenye Mac, au [caligula](https://github.com/ifd3f/caligula) kwenye Linux), na uwashe kutoka kwenye kijiti hicho.

_Lazima uzime Secure Boot na/au TPM katika BIOS. Lazima uzime hivi ili uweze kusakinisha Omarchy. Hizo ni mbinu za usalama za Microsoft zilizokusudiwa Windows na usambazaji wa Linux unaoshirikiana na Microsoft._

Kisha jibu maswali ya usanidi, na uyathibitishe kama hivi:

 ![install-config](images/install-config.webp)

Kisha chagua diski kwa ajili ya usakinishaji wako, na ukae utazame onyesho la usakinishaji. Inaweza kukamilika kwa chini ya dakika moja kwenye mashine za kisasa zenye kasi zaidi, lakini haipaswi kuchukua zaidi ya dakika 5 hata kwenye kompyuta ya zamani.

 ![install-done](images/install-done.webp)

Sasa uko tayari kutumia Omarchy!

### Tumia kibodi yenye waya au ya 2.4ghz!

Usimbaji fiche wa diski nzima hautakuruhusu kuingiza nenosiri kutoka kwenye kibodi ya Bluetooth wakati wa kuwasha. Kama vile huwezi kutumia kibodi ya Bluetooth kuingia BIOS kwenye PC. Utahitaji kibodi inayotumia dongle ya 2.4ghz au kebo (ambayo ni bora zaidi kwa ucheleweshaji wa majibu vyovyote vile!). Mimi binafsi napenda [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Kusakinisha kwa mmiliki mwingine

Ikiwa unaandaa mashine kwa ajili ya mtu mwingine — mwanafamilia, mfanyakazi mpya, mnunuzi — hupaswi kujibu maswali ya binafsi kwa niaba yao. Bonyeza `Ctrl + C` kwenye skrini ya kwanza kabisa ya kisakinishi (uchaguzi wa kibodi), na Omarchy itakupa nafasi ya kuandaa mashine kwa mmiliki mwingine badala yake. Mfumo husakinishwa mara moja, lakini usanidi wote wa binafsi — mpangilio wa kibodi, jina la mtumiaji, nenosiri — huahirishwa hadi mashine itakapowashwa kwa mara ya kwanza. Diski bado imesimbwa kwa chaguo-msingi, na nenosiri ambalo mmiliki mpya atachagua kwenye kuwasha huko kwa kwanza huwa pia nenosiri la usimbaji fiche. (Mashine ambayo tayari umekuwa ukiitumia inaweza kukabidhiwa bila kusakinisha upya pia — tazama [kuweka upya kompyuta](48-security.md).)

### Usakinishaji usiosimamiwa

ISO inaweza pia kusakinisha kabisa yenyewe — bila kibodi, bila msaidizi wa usanidi — inapopewa usanidi wake kwenye diski ya pili. Hiyo ndiyo njia ya kuichukulia Omarchy kama taswira ya msingi kwa VM na mashine za kundi. Tazama [usakinishaji usiosimamiwa](51-unattended-installs.md).

### Usimbaji fiche

Omarchy husakinishwa kila mara ikiwa na usimbaji fiche. Ni chaguo salama na la kuwajibika kwa kompyuta yoyote inayoweza kupotea au kuibiwa. Hutaki mtu yeyote mwenye ufikiaji wa maunzi yako aweze kupata data yako!

Kwa mashine ambayo lazima iwashe bila mtu yeyote aliyepo kuandika nenosiri la diski, kama mashine ya mbali au ile uliyomkabidhi wakala, washa [kuingia bila nenosiri](48-security.md#passwordless-login) badala yake.

### Lugha

Omarchy inazungumza lugha 50 — seti ile ile kama omarchy.org — na Kiingereza ndicho chaguo-msingi. Kubadilisha, fungua menyu ya Omarchy na uende _Usanidi > Eneo > Lugha_, au endesha `omarchy language <code>` katika terminali (`omarchy language list` huonyesha misimbo). Menyu, eneo-kazi, na arifa za Omarchy yenyewe hubadilisha lugha mara moja, na kila programu unayofungua baada ya hapo hufuata pia. Programu ambazo tayari zilikuwa wazi hubadilika mara tu unapoziwasha upya.

Ili kuweka lugha lakini uandike tarehe, nyakati, nambari, pesa, vipimo na ukubwa wa karatasi jinsi eneo lingine linavyofanya (Kiingereza chenye tarehe za Ulaya na saa ya saa 24, kwa mfano), chagua eneo chini ya _Usanidi > Eneo > Miundo_, ambapo kila chaguo huonyesha sampuli, au endesha `omarchy region formats <code>` (`omarchy region formats list` huonyesha misimbo). _Sawa na lugha_ hurudi kwenye miundo ya lugha yenyewe. Kama kubadilisha lugha, hufikia programu unazofungua baada ya hapo.

Omarchy huja katika matoleo mawili. Toleo la China lina mirrors za China za Omarchy, na programu zinazofanya kazi katika China bara badala ya zile zilizozuiwa, pamoja na mikato ya vitufe vyake; toleo la kimataifa ni kila kitu kingine. Kisakinishi huchagua toleo la China kutokana na saa za eneo la China bara. Kubadilisha, chagua _China_ au _Global_ chini ya _Usanidi > Eneo > Toleo_, au endesha `omarchy region set cn` au `omarchy region set global`. Huongeza programu na mikato ya vitufe ya toleo hilo na kusasisha mfumo kutoka kwenye mirrors zake mara moja; zana za wasanidi programu kama vile npm, pip na Go hufuata baada ya kuwasha upya kwako kunakofuata. Kwenye Apple Silicon, vifurushi vya Asahi bado hutoka GitHub, kwa hivyo kusasisha huko kunahitaji GitHub iweze kufikiwa.

### Msaada ukikwama

Ukikwama, kwa kawaida unaweza kupata mtu aliye tayari kusaidia katika kituo cha _#omarchy-help_ kwenye [Discord ya jamii](https://omarchy.org/discord).
