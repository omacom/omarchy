# Kuanza

Omarchy husakinishwa kwa kutumia ISO. Unaweza kuchagua kati ya usakinishaji wa diski nzima, unaotwaa diski yote, au usakinishaji wa nafasi tupu, unaoweka Omarchy katika nafasi ambayo haijatengwa kwenye diski — hivyo ndivyo unavyowasha pamoja na Windows au OS nyingine (angalia [usakinishaji wa kuwasha pacha](50-dual-boot-install.md) — kumbuka kwamba itabidi uzime BitLocker kwenye Windows kwanza). Kwa vyovyote vile, usakinishaji huweka usimbaji fiche kamili kwa chaguo-msingi, na chaguo la diski nzima litafuta diski iliyochaguliwa, kwa hiyo hakikisha unahifadhi nakala rudufu kabla ya kutumia iliyopo!

Kwenye Mac ya Apple Silicon, unasakinisha kutoka macOS badala yake, bila ISO wala kijiti cha USB. Angalia [Omarchy kwa Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Pakua ISO ya Omarchy](https://omarchy.org/) kwanza, iweke kwenye kijiti cha USB (tumia [Rufus](https://rufus.ie/) kwenye Windows, [balenaEtcher](https://etcher.balena.io/) kwenye Mac, au [caligula](https://github.com/ifd3f/caligula) kwenye Linux), kisha uwashe kupitia kijiti hicho.

_Lazima uzime Secure Boot na/au TPM kwenye BIOS. Lazima uzime hivi ili uweze kusakinisha Omarchy. Hizo ni mipango ya usalama ya Microsoft iliyokusudiwa Windows na usambazaji wa Linux unaohusiana na Microsoft._

Kisha jibu maswali ya usanidi, na uyathibitishe kama hivi:

 ![install-config](images/install-config.webp)

Kisha chagua diski kwa ajili ya usakinishaji wako, kaa utulie na uangalie onyesho la usakinishaji likiendelea. Inaweza kukamilika kwa chini ya dakika moja kwenye mashine za kisasa zenye kasi zaidi, lakini haipaswi kuchukua zaidi ya dakika 5 hata kwenye kompyuta ya zamani.

 ![install-done](images/install-done.webp)

Sasa uko tayari kutumia Omarchy!

### Tumia kibodi yenye waya au ya 2.4ghz!

Usimbaji fiche wa diski nzima hautakuruhusu kuingiza nenosiri kutoka kwenye kibodi ya Bluetooth wakati wa kuwasha. Kama vile huwezi kutumia kibodi ya Bluetooth kuingia kwenye BIOS kwenye PC. Utahitaji kibodi inayotumia dongle ya 2.4ghz au kebo (ambayo ni bora zaidi kwa ucheleweshaji wa majibu hata hivyo!). Mimi binafsi ninaipenda sana [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Kusakinisha kwa ajili ya mmiliki mwingine

Ukiwa unaandaa mashine kwa ajili ya mtu mwingine — mwanafamilia, mfanyakazi mpya, mnunuzi — hupaswi kujibu maswali ya kibinafsi kwa niaba yake. Bonyeza `Ctrl + C` kwenye skrini ya kwanza kabisa ya kisakinishi (uchaguzi wa kibodi), na Omarchy itapendekeza kuandaa mashine kwa ajili ya mmiliki mwingine badala yake. Mfumo husakinishwa mara moja, lakini usanidi wote wa kibinafsi — mpangilio wa kibodi, jina la mtumiaji, nenosiri — huahirishwa hadi mashine itakapowashwa kwa mara ya kwanza. Diski bado imesimbwa kwa fiche, na nenosiri ambalo mmiliki mpya atachagua kwenye uwasaji huo wa kwanza huwa nenosiri la usimbaji fiche pia. (Mashine ambayo tayari umekuwa ukiitumia inaweza kukabidhiwa bila kusakinisha upya pia — angalia [kuweka upya kompyuta](48-security.md).)

### Usakinishaji usiohitaji usimamizi

ISO inaweza pia kusakinisha yenyewe kabisa — bila kibodi, bila mchawi — inapopewa usanidi wake kwenye diski ya pili. Hiyo ndiyo njia ya kuichukulia Omarchy kama taswira ya msingi kwa VMs na mashine za kundi. Angalia [usakinishaji usiohitaji usimamizi](51-unattended-installs.md).

### Usimbaji fiche

Omarchy husakinishwa kila mara na usimbaji fiche. Ni chaguo salama na la kuwajibika kwa kompyuta yoyote inayoweza kupotea au kuibiwa. Hutaki mtu yeyote mwenye ufikiaji wa maunzi yako aweze kupata data yako!

Kwa mashine inayopaswa kuwashwa bila mtu yeyote pale wa kuandika nenosiri la diski, kama mashine ya mbali au ile uliyokabidhi kwa wakala, washa [Kuingia bila nenosiri](48-security.md#passwordless-login) badala yake.

### Lugha

Omarchy inazungumza lugha 50 — seti ile ile kama omarchy.org — na Kiingereza ndicho chaguo-msingi. Kubadilisha, fungua menyu ya Omarchy na uende _Usanidi > Eneo > Lugha_, au endesha `omarchy language <code>` kwenye terminali (`omarchy language list` inaonyesha misimbo). Menyu, eneo-kazi, na arifa za Omarchy zenyewe hubadilisha lugha mara moja, na kila programu unayofungua baada ya hapo hufuata pia. Programu ambazo tayari zilikuwa wazi hubadilika mara tu unapoziwasha upya.

Ili kudumisha lugha lakini kuandika tarehe, saa, namba, pesa, vipimo na ukubwa wa karatasi jinsi eneo lingine linavyofanya (Kiingereza chenye tarehe za Ulaya na saa ya masaa 24, kwa mfano), chagua eneo chini ya _Usanidi > Eneo > Miundo_, ambapo kila chaguo huonyesha sampuli, au endesha `omarchy region formats <code>` (`omarchy region formats list` inaonyesha misimbo). _Sawa na lugha_ hurudi kwenye miundo ya lugha yenyewe. Kama ubadilishaji wa lugha, hufikia programu unazofungua baadaye.

Omarchy huja katika matoleo mawili. Toleo la China lina vioo vya China vya Omarchy, na programu zinazofanya kazi China bara badala ya zilizozuiwa, pamoja na mikato yake ya kibodi; toleo la ulimwenguni ni kila kitu kingine. Kisakinishi huchagua toleo la China kutoka eneo la saa la China bara. Kubadilisha, chagua _China_ au _Ulimwenguni_ chini ya _Usanidi > Eneo > Toleo_, au endesha `omarchy region set cn` au `omarchy region set global`. Huongeza programu na mikato ya kibodi ya toleo hilo na kusasisha mfumo kutoka vioo vyake mara moja; zana za wasanidi programu kama npm, pip na Go hufuata baada ya kuwasha upya kwako kunakofuata.

### Msaada ukikwama

Ukikwama, kwa kawaida unaweza kupata mtu aliye tayari kusaidia katika chaneli ya _#omarchy-help_ kwenye [Discord ya jumuiya](https://omarchy.org/discord).
