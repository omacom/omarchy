# Faili za Usanidi (Dotfiles)

Karibu kila kitu kuhusu Omarchy kimewekwa katika faili za maandishi ya kawaida, na kubadilisha usanidi wako kunamaanisha kuhariri mojawapo. Kwenye Linux hizi zinaitwa dotfiles, kwa sababu zinaishi katika folda zilizofichwa ambazo majina yake huanza na nukta. Kuna sehemu mbili za kujua:

- `~/.config` huhifadhi faili zako, kwa ajili ya mabadiliko yako. Masasisho huziacha zenyewe, isipokuwa katika tukio nadra ambapo sasisho linapaswa kurejesha usanidi katika hali yake ya awali, na hapo toleo lako huhifadhiwa kando yake kama faili ya `.bak.<timestamp>`.
- `/usr/share/omarchy` huhifadhi chaguo-msingi za Omarchy yenyewe. Usizihariri hizi: zinamilikiwa na kifurushi cha Omarchy, kwa hivyo mabadiliko yako huandikwa juu tu katika sasisho linalofuata. Ili kubadilisha chaguo-msingi, batilisha thamani yake katika `~/.config` badala yake.

Njia rahisi zaidi ya kuingia ni menyu ya Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_, na _Setup > Config > [file]_ hufungua usanidi muhimu katika kihariri chako (Plain kwenye usakinishaji mpya, Neovim kwenye mashine zilizosakinishwa kabla ya 4.6; ibadilishe chini ya _Setup > Defaults > Editor_). Unapohariri faili kwa njia hii, chochote kinachohitaji kuwashwa upya huwashwa upya kwa ajili yako unapofunga kihariri.

### Faili muhimu

| Faili                  | Kusudi              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Usanidi mkuu wa Hyprland. Hupakia chaguo-msingi za Omarchy pamoja na faili zako za kubatilisha zilizo hapa chini. [Pata maelezo zaidi kuhusu usanidi wa Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Hotkey zako mwenyewe na ubatilishaji wako wa chaguo-msingi. |
| `~/.config/hypr/monitors.lua` | Mipangilio ya monita ambayo paneli ya monita haishughulikii, kama vile mzunguko, modi za ziada, au kuweka monita ikiwa imezimwa. |
| `~/.config/hypr/input.lua` | Hudhibiti mpangilio wa kibodi yako, kipanya, na mipangilio ya trackpad. |
| `~/.config/hypr/looknfeel.lua` | Hudhibiti mapengo, mipaka, uhuishaji, na mwonekano uliobaki. |
| `~/.config/hypr/autostart.lua` | Hudhibiti michakato ya ziada inayoanzishwa pamoja na kipindi. |
| `~/.config/omarchy/shell.json` | Hudhibiti shell ya Omarchy: nafasi ya upau, mpangilio, na wijeti, pamoja na nyakati za kihifadhi skrini, kufunga, na kutokuwa na shughuli. |
| `~/.config/foot/foot.ini` | Hudhibiti terminal yako (foot ndiyo chaguo-msingi). |
| `~/.XCompose` | Hufafanua emoji zako za ufikiaji wa haraka na ukamilishaji otomatiki wa jina/barua pepe. Hakikisha unaendesha `omarchy restart xcompose` baada ya kufanya mabadiliko. |

Ukiishia kufanya mabadiliko mengi ili kurekebisha usanidi wako mwenyewe, ni wazo zuri kuhifadhi nakala rudufu za dotfiles hizi zote. [Stow ni njia nzuri ya kufanya hivyo](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Kurejesha kwenye chaguo-msingi

Ukichafua usanidi wako, kuna viwango vitatu vya kutendua, kutoka kidogo hadi vikali:

| Nini | Jinsi gani | Inafanya nini |
| --- | --- | --- |
| Usanidi mmoja | _Update > Config_ katika menyu ya Omarchy | Hurejesha usanidi unaouchagua kwenye chaguo-msingi la Omarchy |
| Usanidi wote | `omarchy reinstall configs` | Hurejesha kila usanidi kwenye chaguo-msingi |
| Usanidi na vifurushi | `omarchy reinstall` | Husakinisha upya vifurushi vyote chaguo-msingi vya Omarchy, hukuweka kwenye kituo thabiti (edge kwenye Apple Silicon), hushusha toleo la vifurushi vyovyote vilivyo vipya kupita kiasi, na kurejesha faili zote za usanidi |

Zote tatu huandika juu mabadiliko yako mwenyewe kwenye usanidi wanaourejesha, kwa hivyo nakili chochote unachotaka kuhifadhi kwanza.

Ikiwa tatizo lilitokana na sasisho badala ya uhariri wako mwenyewe, [rejea kwenye snapshot](48-system-snapshots.md) badala yake.

### Kubadilisha hotkey

Unaweza kubadilisha karibu kila chaguo-msingi kutoka `~/.config`, kama vile hotkey chaguo-msingi. Hariri `~/.config/hypr/bindings.lua` ili, kwa mfano, kubadilisha [Obsidian](https://obsidian.md/) na [Joplin](https://joplinapp.org/) (sakinisha kwa `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` huondoa kifungo kilichopo kabla ya kuongeza mbadala wake. Huchukua hoja sawa na `o.bind`, ikijumuisha visaidizi vya uzinduzi na chaguo za vifungo. Tumia `o.bind` kuongeza kifungo, au `hl.unbind` kuondoa kimoja bila kukibadilisha.

### Kuanzisha programu zako mwenyewe pamoja na kipindi

Ikiwa unataka kitu kiendeshe kila unapoingia, kama vile daemon ya ulandanishi, programu ya gumzo, au hati yako mwenyewe, kiweke katika `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Hiyo huanzisha amri kama sehemu ya kipindi, kwa hivyo husafishwa ipasavyo unapotoka tena.

### Kuongeza shell exports, functions, na aliases zako mwenyewe

Omarchy huja na rundo la aliases za kurahisisha kazi na functions zinazosaidia, lakini ni kawaida sana kutaka kuongeza zako mwenyewe. Ongeza aliases, functions, na exports katika `~/.bashrc`. Faili hii haitaandikwa juu kwenye masasisho. Ikiwa unataka kubadilisha chaguo-msingi zozote za Omarchy, unaweza pia kufanya hivyo kwa usalama hapa.

### Kuweka vigezo vya mazingira kwa ajili ya desktop

Vigezo ambavyo desktop nzima inapaswa kuviona, si terminal yako tu, vinapaswa kuwa katika faili zilizo chini ya `~/.config/uwsm/env.d/` (UWSM ni kidhibiti cha kipindi kinachoanzisha desktop). Faili hizi huendeshwa kabla ya desktop yako kuanza, kwa hivyo hitilafu ya shell katika mojawapo inaweza kukurudisha kwenye skrini ya kuingia. Acha terminal inayofanya kazi ikiwa wazi unapozihariri. Ili kulemaza ubatilishaji, uhamishe nje ya `env.d`. Tazama [urejeshaji wa kuingia](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) ikiwa mabadiliko yanakuzuia kuingia.

### Kuongeza maingizo yako mwenyewe ya menyu

Menyu ya Omarchy (`Super + Space`) inaweza kupanuliwa kwa maingizo yako mwenyewe kwa kuhariri `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Maingizo hufungwa kwa id yenye nukta, na id ndiyo inayoyaweka kwenye mti, kwa hivyo `personal` huonekana kwenye menyu ya mzizi na `personal.notes` huonekana ndani yake:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Ukitumia tena id iliyopo, unabatilisha safu hiyo badala ya kuongeza mpya. Faili huja na nyanja zote zinazopatikana zikiwa zimeandikwa kama maoni.

### Kuendesha hati kwenye matukio ya mfumo

Omarchy huanzisha hooks katika nyakati chache, na unaweza kutundika hati zako mwenyewe juu yake. Zinaishi katika `~/.config/omarchy/hooks/<event>.d/`, saraka moja kwa kila tukio, na kila faili iliyomo ambayo haiishii na `.sample` huendeshwa kwa bash, kama mtumiaji wako, tukio linapotokea:

| Tukio | Wakati inapoendeshwa |
| ----- | ------------ |
| `post-boot` | Mara tu baada ya desktop kuanza |
| `post-update` | Karibu na mwisho wa `omarchy update`, baada ya vifurushi, uhamiaji, na kuwashwa upya kwa huduma, kabla ya zana za mise kusasishwa |
| `pre-refresh-pacman` | Baada ya `omarchy refresh pacman` kulandanisha upya usanidi wa vifurushi, kabla haijasasisha vifurushi; ubadilishaji wa kituo huiendesha wakati wa hatua hiyo hiyo ya kuonyesha upya |
| `theme-set` | Baada ya mabadiliko ya mandhari (jina la mandhari katika `$1`) |
| `font-set` | Baada ya mabadiliko ya fonti (jina la fonti katika `$1`) |
| `battery-low` | Betri inapopungua (asilimia katika `$1`) |

Kila moja ya saraka hizo tayari ina faili ya `.sample` inayoonyesha umbo la hook. Ondoa `.sample` kwenye jina ili kuifanya ifanye kazi. Ili kusakinisha hati uliyoiandika mahali pengine, tumia `omarchy hook install post-boot ~/my-hook`, ambayo huinakili ndani na kuifanya iweze kuendeshwa.

Maelezo mawili kwa ajili ya hooks za vifurushi:

- `pre-refresh-pacman` ndipo hazina maalum au mistari ya `IgnorePkg` inapaswa kuwa, kwa kuwa huendeshwa kabla ya muamala wa kifurushi.
- Hook inayotumia `sudo` haitakuomba nenosiri lako tena: `post-update` huendeshwa wakati idhini ya sudo ya `omarchy update` bado ni mpya, na `pre-refresh-pacman` huendeshwa mara tu baada ya `omarchy refresh pacman` yenyewe kutumia sudo.

### Kuingia ndani ya Omarchy yenyewe

Sikia, hii ni kompyuta yako. Unaweza kufanya chochote unachotaka nayo. Lakini ukisisitiza kubadilisha faili za ndani za Omarchy, usihariri `/usr/share/omarchy`. Badili uende kwenye kituo cha dev kupitia _Update > Channel > Dev_ badala yake. Hiyo huunganisha Omarchy na git checkout ya msimbo wa chanzo katika `~/omarchy`, ambayo uko huru kuibadilisha upendavyo kabisa. Hakuna mtu hapa wa kukuambia la kufanya!
