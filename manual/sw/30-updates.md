# Masasisho

Omarchy na vifurushi vyako huwekwa kisasa kupitia _Sasisha > Omarchy_ katika menyu ya Omarchy (`Super + Space`).

Omarchy yenyewe imesakinishwa kama vifurushi vya kawaida vya pacman kutoka [Hifadhi ya Vifurushi ya Omarchy](https://github.com/omacom-io/omarchy-pkgs), kwa hivyo sasisho husakinisha [toleo jipya zaidi la Omarchy](https://github.com/omacom/omarchy/releases), huendesha uhamishaji wowote unaosubiri ili mfumo wako uendane na toleo jipya zaidi, na husasisha vifurushi vyote vya mfumo kutoka [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) na [AUR](https://aur.archlinux.org/) (ikiwa umesakinisha vifurushi vyovyote vya AUR).

Matoleo mapya yanapotolewa, aikoni ya mshale wa mviringo itaonekana upande wa kulia wa saa yako. Ibofye na mchakato wa kusasisha utaanza.

![update-available](images/update-available.webp)

### Chaneli nne

Omarchy husasishwa kupitia chaneli nne: stable, RC, edge, na dev. Usakinishaji mpya huanza kwenye chaneli ya stable (edge kwenye Apple Silicon, ambapo unaweza kuchagua stable chini ya _Sasisha > Chaneli_), ambayo hufuata [matoleo rasmi](https://github.com/omacom/omarchy/releases/), pamoja na [kioo thabiti cha Omarchy Arch](https://github.com/omacom-io/omarchy-mirror) ambacho kiko nyuma kwa mwezi mmoja dhidi ya cha hivi karibuni zaidi, ili tuweze kubaini hali zozote mpya za kutopatana zinazohitaji mabadiliko ya usanidi kabla hazijasababisha matatizo kwa watu.

Lakini kama ungependa kusaidia kugundua matatizo hayo yanayowezekana, unaweza kutumia chaneli ya edge. Hiyo itaweka vifurushi vyako vya Omarchy vikifuata miundo ya hivi karibuni zaidi ya uendelezaji, na itakuwezesha kusasisha hadi vifurushi vipya zaidi vya Arch mara vinapopatikana. Unapaswa kufanya hivi tu kama una uzoefu na Linux, na unajua jinsi ya kurejesha mfumo wenye matatizo.

Kabla ya toleo lolote kubwa jipya, tutafanya uthibitishaji wa mwisho kwa kutumia chaneli ya RC. Kama una nia ya kusaidia katika uboreshaji wa mwisho, karibu ujiunge nasi katika #omarchy-release-candidates kwenye Discord.

Mwishowe, kuna chaneli ya dev, ambayo huunganisha Omarchy moja kwa moja na nakala ya git ya msimbo chanzo katika `~/omarchy`, ikiunganishwa na vifurushi vya edge. Unapaswa kutumia chaneli hii tu kama wewe ni mtumiaji mwenye uzoefu wa Linux, unafanya kazi moja kwa moja kwenye Omarchy, na uko tayari kuvumilia kuharibika kwa mfumo.

Unaweza kubadilisha kati ya chaneli kwa kutumia _Sasisha > Chaneli_ kutoka menyu ya Omarchy (au `omarchy channel set <stable|rc|edge|dev>` kwenye terminal, ukitumia `omarchy channel current` kuona ulipo).

### Kubadilisha kernel

Omarchy huwasha kernel yake yenyewe ya `linux-omarchy`, lakini unaweza kuweka nyingine zimesakinishwa kando yake, kama kernel ya kawaida ya Arch ya `linux` au muundo wa majaribio unaoujaribu. Kunapokuwa na zaidi ya moja, _Sasisha > Kernel_ katika menyu ya Omarchy huziorodhesha huku ikiwa na alama ya tiki kando ya ile inayowashwa kwa chaguo-msingi. Chagua nyingine, ingiza nenosiri lako mara moja, na itawashwa baada ya kuwasha upya kunakofuata. Kernel nyingine hubaki kwenye menyu ya kuwasha, kwa hivyo bado unaweza kuchagua moja mwenyewe kama chaguo-msingi jipya litakupa matatizo. Kwenye terminal, ni `omarchy kernel` kuona chaguo-msingi la sasa, `omarchy kernel list` kwa zilizosakinishwa, na `omarchy kernel set <kernel>` kubadilisha.

### Masasisho ya firmware

Vifurushi vyako siyo pekee vinavyopitwa na wakati. Laptop nyingi na vifaa vya pembeni hutoa firmware ya BIOS, SSD, na dock kupitia Linux Vendor Firmware Service, na _Sasisha > Firmware_ katika menyu ya Omarchy itachukua na kusakinisha chochote ambacho maunzi yako inasubiri. Husakinisha `fwupd` mara ya kwanza unapoiendesha. Firmware nyingi zinaweza kuandikwa tu wakati wa kuwasha upya, kwa hivyo usishangae ukiombwa kufanya hivyo.

Unapohitaji kubadilisha mpangilio katika BIOS yenyewe, shikilia `Alt` katika menyu ya mfumo (`Super + Escape`) na _Washa Upya_ hubadilika kuwa _Washa Upya hadi BIOS_, ambayo huwasha upya moja kwa moja hadi kwenye usanidi wa firmware bila kulazimika kukamata kitufe sahihi wakati wa kuwasha. Kutoka kwenye terminal, ni `omarchy system firmware`.

### Onyo kuhusu masasisho ya moja kwa moja ya pacman/yay

Kama tayari unaifahamu Arch, unaweza kujaribiwa kuendesha tu `pacman -Syu` au `yay -Syu` mwenyewe, lakini ukifanya hivyo, utakosa snapshot, uhamishaji, na masasisho ya usanidi ambayo Omarchy huendesha pamoja na vifurushi vipya. Ndiyo sababu Omarchy itasimamisha uboreshaji wa moja kwa moja wa mfumo na kukuelekeza kwenye `omarchy update` badala yake. (Kama kweli unajua unachofanya, kilinzi kitakuambia jinsi ya kukipita kwa muamala mmoja tu.)

### Kurejesha nyuma masasisho mabaya

Kama utawahi kupata tatizo baada ya kufanya sasisho, unaweza kurejesha mfumo wako kwenye snapshot iliyochukuliwa kabla ya sasisho. Kwenye usakinishaji mpya, chagua _Mfumo > Snapshots_ katika menyu ya Omarchy, au shikilia `Space` wakati mashine inaanza, na uchague snapshot ya kabla ya sasisho. Kwenye usakinishaji wa zamani unaowasha kwa Limine, bonyeza kitufe chochote Limine inapoanza na uchague snapshot hapo. Tazama [snapshot za mfumo](47-system-snapshots.md) kwa kufanya snapshot kuwa mfumo wako tena.

![bootloader](images/bootloader.webp)

Kama kwa namna fulani faili zako za usanidi zimeharibika, unaweza pia kufanya usakinishaji upya wa Omarchy kwa kutumia `omarchy reinstall` kwenye terminal. Hii itasakinisha upya vifurushi vyote chaguo-msingi vya Omarchy, itakuweka kwenye stable (edge kwenye Apple Silicon) na kushusha daraja vifurushi vyovyote vilivyo vipya kupita kiasi, na kuweka upya faili zote za usanidi. Kumbuka kuwa mabadiliko yako yote ya mtumiaji kwa chaguo-msingi za Omarchy yatafutwa kwa kufanya hivi!
