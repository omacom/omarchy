# Masasisho

Ingizo moja la menyu huweka kila kitu katika hali ya kisasa: _Sasisha > Omarchy_ katika menyu ya Omarchy (`Super + Space`), au `omarchy update` katika terminali. Husasisha Omarchy yenyewe na kila kifurushi kilicho kwenye mfumo, na huchukua [picha ya mfumo](48-system-snapshots.md) kwanza, hivyo sasisho baya haliko mbali zaidi ya kuwasha upya mara moja ili libatilishwe.

Toleo jipya linapotoka, aikoni ya mshale wa duara huonekana kulia kwa saa yako. Ibofye na mchakato wa kusasisha utaanza.

![Aikoni ya sasisho karibu na saa kwenye upau wa juu](images/update-available.webp)

### Kile ambacho sasisho hufanya

Omarchy yenyewe husakinishwa kama vifurushi vya kawaida vya pacman (pacman ni kidhibiti vifurushi cha Arch) kutoka [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs). Sasisho:

1. Huchukua picha ya mfumo jinsi ulivyo.
2. Husakinisha [toleo jipya zaidi la Omarchy](https://github.com/omacom/omarchy/releases) na kusasisha vifurushi vyote vya mfumo kutoka [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror).
3. Huendesha uhamishaji wowote unaosubiri, skripti ndogo zinazofanya usanidi wako uliopo uendane na toleo jipya.
4. Husasisha vifurushi kutoka [AUR](https://aur.archlinux.org/), ikiwa umesakinisha vyovyote.

### Usisasisha kwa pacman au yay moja kwa moja

Ikiwa tayari unaifahamu Arch, unaweza kujaribiwa kuendesha tu `pacman -Syu` au `yay -Syu` mwenyewe. Lakini basi utakosa picha ya mfumo, uhamishaji, na masasisho ya usanidi ambayo Omarchy huendesha pamoja na vifurushi vipya. Ndiyo maana Omarchy huzuia uboreshaji wa moja kwa moja wa mfumo na kukuelekeza badala yake kwenye `omarchy update`. (Ikiwa kweli unajua unachofanya, kilinzi kitakuambia jinsi ya kukipita kwa muamala mmoja.)

### Kurudisha masasisho mabaya

Ukipata tatizo baada ya sasisho, rudisha mfumo kwenye picha ya mfumo iliyochukuliwa kabla tu yake. Chagua _Mfumo > Picha za Mfumo_ katika menyu ya Omarchy, au shikilia `Space` mashine inapoanza, na uchague picha ya mfumo ya kabla ya sasisho. Kwenye usakinishaji wa zamani unaoanzisha kwa Limine, bonyeza kitufe chochote Limine inapoanza na uchague picha ya mfumo hapo. Tazama [picha za mfumo](48-system-snapshots.md) kwa utaratibu kamili, ikiwa ni pamoja na cha kufanya mashine isipoanza kabisa.

Ikiwa ni faili zako za usanidi zilizoharibika badala ya sasisho, tazama [kuweka upya mipangilio chaguo-msingi](44-dotfiles.md#resetting-to-the-defaults).

### Masasisho ya firmware

Vifurushi vyako siyo pekee vinavyopitwa na wakati. Kompyuta nyingi za mkononi na vifaa vya pembeni hutuma firmware ya BIOS, SSD, na dock kupitia Linux Vendor Firmware Service, na _Sasisha > Firmware_ katika menyu ya Omarchy itachukua na kusakinisha chochote ambacho maunzi yako yanasubiri. Husakinisha `fwupd` mara ya kwanza unapoiendesha. Firmware nyingi inaweza kuandikwa tu wakati wa kuwasha upya, hivyo usishangae ukiombwa kufanya hivyo.

Unapohitaji kubadilisha mpangilio katika BIOS yenyewe, shikilia `Alt` katika menyu ya mfumo (`Super + Escape`) na _Washa Upya_ hubadilika kuwa _Washa Upya hadi BIOS_, ambayo huwasha upya moja kwa moja hadi kwenye usanidi wa firmware bila kulazimika kuwahi kitufe sahihi wakati wa kuwasha. Kutoka kwenye terminali, ni `omarchy system firmware`.

### Chaneli nne

Chaneli huamua jinsi masasisho yako yalivyo mapya. Watu wengi wanapaswa kubaki kwenye stable.

| Chaneli | Unachopata | Ni kwa ajili ya nani |
| --- | --- | --- |
| stable | [Matoleo rasmi](https://github.com/omacom/omarchy/releases/), pamoja na [kioo cha Omarchy Arch cha stable](https://github.com/omacom-io/omarchy-mirror), ambacho kiko mwezi mmoja nyuma ya vifurushi vipya zaidi vya Arch hivyo kutopatana kuku mpya kunagunduliwa kabla hakujakuletea matatizo | Kila mtu. Usakinishaji mpya huanzia hapa (edge kwenye Apple Silicon, ambapo unaweza kuchagua stable chini ya _Sasisha > Chaneli_). |
| RC | Toleo la mgombea la toleo kuu lijalo, kwa uthibitishaji wa mwisho | Mtu yeyote anayetaka kusaidia katika uboreshaji wa mwisho. Njoo ujumuike nasi katika #omarchy-release-candidates kwenye Discord. |
| edge | Miundo mipya zaidi ya maendeleo ya Omarchy, na vifurushi vipya zaidi vya Arch mara tu vinapopatikana | Watu wenye uzoefu wa Linux wanaojua jinsi ya kuokoa mfumo wenye matatizo, na wanaotaka kusaidia kuona matatizo mapema. |
| dev | Omarchy iliyounganishwa moja kwa moja na git checkout ya msimbo wa chanzo katika `~/omarchy`, pamoja na vifurushi vya edge | Watumiaji wenye uzoefu wa Linux wanaofanya kazi moja kwa moja kwenye Omarchy, na walio tayari kuvumilia uharibifu. |

Badilisha kati ya chaneli kwa kutumia _Sasisha > Chaneli_ kutoka menyu ya Omarchy, au `omarchy channel set <stable|rc|edge|dev>` katika terminali, ukitumia `omarchy channel current` kuona ulipo.

### Kubadilisha kernel

Kernel ni kiini cha Linux, sehemu inayowasiliana na maunzi yako. Omarchy huwasha kernel yake yenyewe ya `linux-omarchy`, lakini unaweza kuweka nyingine zilizosakinishwa kando yake, kama kernel ya kawaida ya Arch `linux` au muundo wa majaribio unaoujaribu.

Kukiwa na zaidi ya moja, _Sasisha > Kernel_ katika menyu ya Omarchy huziordhesha ikiwa na alama ya tiki karibu na ile inayoanza kwa chaguo-msingi. Chagua nyingine, ingiza nenosiri lako mara moja, nayo itaanza baada ya kuwasha upya ijayo. Kernel nyingine hubaki kwenye menyu ya kuwasha, hivyo bado unaweza kuchagua moja kwa mkono ikiwa chaguo-msingi jipya litakuletea shida.

Katika terminali:

- `omarchy kernel` huonyesha chaguo-msingi la sasa.
- `omarchy kernel list` huonyesha kilichosakinishwa.
- `omarchy kernel set <kernel>` hubadilisha.
