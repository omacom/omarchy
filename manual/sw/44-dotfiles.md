# Faili za Usanidi (Dotfiles)

Karibu kila kitu kuhusu Omarchy kimewekwa katika faili za maandishi ya kawaida, na kubadilisha usanidi wako kunamaanisha kuhariri mojawapo. Kwenye Linux faili hizi huitwa dotfiles, kwa sababu zinaishi katika folda zilizofichwa ambazo majina yake huanza na nukta. Kuna sehemu mbili za kujua:

- `~/.config` huhifadhi faili zako, kwa ajili ya mabadiliko yako. Masasisho huziacha zenyewe, isipokuwa katika tukio adimu ambapo sasisho linapaswa kurejesha usanidi katika hali yake ya awali, na hapo toleo lako huhifadhiwa karibu nalo kama faili ya `.bak.<timestamp>`.
- `/usr/share/omarchy` huhifadhi chaguo-msingi za Omarchy yenyewe. Usizihariri hizi: ni za kifurushi cha Omarchy, kwa hivyo mabadiliko yako huandikwa upya tu katika sasisho linalofuata. Ili kubadilisha chaguo-msingi, badilisha thamani yake katika `~/.config` badala yake.

Njia rahisi zaidi ya kuingia ni menyu ya Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_, na _Setup > Config > [file]_ hufungua usanidi muhimu katika kihariri chako (Plain kwenye usakinishaji mpya, Neovim kwenye mashine zilizosakinishwa kabla ya 4.6; kibadilishe chini ya _Setup > Defaults > Editor_). Unapohariri faili kwa njia hii, chochote kinachohitaji kuanzishwa upya huazishwa upya kwa ajili yako unapofunga kihariri.

### Faili muhimu

| Faili | Madhumuni |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Usanidi mkuu wa Hyprland. Hupakia chaguo-msingi za Omarchy pamoja na faili zako za kubadilisha zilizo hapa chini. [Jifunze zaidi kuhusu usanidi wa Hyprland](https://wiki.hypr.land/Configuring/). |
| `~/.config/hypr/bindings.lua` | Vitufe vyako mwenyewe vya mkato na ubadilishaji wako wa chaguo-msingi. |
| `~/.config/hypr/monitors.lua` | Mipangilio ya monita ambayo paneli ya monita haishughulikii, kama vile mzunguko, modi za ziada, au kuacha monita ikiwa imezimwa. |
| `~/.config/hypr/input.lua` | Hudhibiti mpangilio wa kibodi yako, kipanya, na mipangilio ya trackpad. |
| `~/.config/hypr/looknfeel.lua` | Hudhibiti mapengo, mipaka, uhuishaji, na mwonekano uliobaki. |
| `~/.config/hypr/autostart.lua` | Hudhibiti michakato ya ziada inayoanzishwa pamoja na kipindi. |
| `~/.config/omarchy/shell.json` | Hudhibiti shell ya Omarchy: nafasi ya upau, mpangilio, na wijeti, pamoja na nyakati za screensaver, kufuli, na kutotumika. |
| `~/.config/foot/foot.ini` | Hudhibiti terminal yako (foot ndiyo chaguo-msingi). |
| `~/.XCompose` | Hufafanua emoji zako za ufikiaji wa haraka na ukamilishaji otomatiki wa jina/barua pepe. Hakikisha unaendesha `omarchy restart xcompose` baada ya kufanya mabadiliko. |

Ukifanya mabadiliko mengi ili kurekebisha usanidi wako mwenyewe, ni wazo zuri kuhifadhi nakala rudufu ya dotfiles hizi zote. [Stow ni njia nzuri ya kufanya hivyo](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Kurejesha kwenye chaguo-msingi

Ukichafua usanidi wako, kuna viwango vitatu vya kutendua, kutoka kidogo hadi vikali:

| Nini | Jinsi | Inafanya nini |
| --- | --- | --- |
| Usanidi mmoja | _Update > Config_ katika menyu ya Omarchy | Hurejesha usanidi unaouchagua katika chaguo-msingi cha Omarchy |
| Usanidi wote | `omarchy reinstall configs` | Hurejesha kila usanidi katika chaguo-msingi |
| Usanidi na vifurushi | `omarchy reinstall` | Husakinisha upya vifurushi vyote vya chaguo-msingi vya Omarchy, hukuweka kwenye chaneli thabiti (edge kwenye Apple Silicon), hushusha toleo la kifurushi chochote kilicho kipya kupita kiasi, na hurejesha faili zote za usanidi |

Zote tatu huandika upya mabadiliko yako mwenyewe kwenye usanidi wanaourejesha, kwa hivyo nakili chochote unachotaka kuhifadhi kwanza.

Tatizo likitokana na sasisho badala ya uhariri wako mwenyewe, [rejesha kwenye snapshot](48-system-snapshots.md) badala yake.

### Kubadilisha kitufe cha mkato

Unaweza kubadilisha karibu kila chaguo-msingi kutoka `~/.config`, kama vile vitufe vya mkato vya chaguo-msingi. Hariri `~/.config/hypr/bindings.lua` ili, kwa mfano, kubadilisha [Obsidian](https://obsidian.md/) na [Joplin](https://joplinapp.org/) (sakinisha kwa `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` huondoa ufungaji uliopo kabla ya kuongeza mbadala wake. Huchukua hoja zile zile kama `o.bind`, ikiwa ni pamoja na visaidizi vya uzinduzi na chaguo za ufungaji. Tumia `o.bind` kuongeza ufungaji, au `hl.unbind` kuondoa mmoja bila kuubadilisha.

### Kuanzisha programu zako mwenyewe pamoja na kipindi

Ukitaka kitu kiendeshwe kila unapoingia, kama vile daemon ya usawazishaji, programu ya gumzo, au script yako mwenyewe, kiweke katika `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Hiyo huanzisha amri kama sehemu ya kipindi, kwa hivyo husafishwa ipasavyo unapotoka tena.

### Kuongeza exports, functions, na aliases zako mwenyewe za shell

Omarchy huja na aliases nyingi zinazofaa na functions za kusaidia, lakini ni jambo la kawaida sana kutaka kuongeza zako mwenyewe. Ongeza aliases, functions, na exports katika `~/.bashrc`. Faili hii haitaandikwa upya wakati wa masasisho. Ukitaka kubadilisha chaguo-msingi yoyote ya Omarchy, unaweza pia kufanya hivyo hapa kwa usalama.

### Kuweka vigezo vya mazingira kwa ajili ya desktop

Vigezo ambavyo desktop yote inapaswa kuviona, ikiwa ni pamoja na programu za picha, ni vya faili zilizo chini ya `~/.config/uwsm/env.d/`. Kisaidizi cha kipindi cha Omarchy husoma faili hizi za Bash kabla ya kuanzisha Hyprland. Weka terminal inayofanya kazi wazi wakati unazihariri. Ili kulemaza ubadilishaji, uondoe katika `env.d`. Tazama [kurejesha uwezo wa kuingia](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) ikiwa mabadiliko yanakuzuia kuingia.

### Kuongeza vipengee vyako mwenyewe vya menyu

Menyu ya Omarchy (`Super + Space`) inaweza kupanuliwa kwa safu zako mwenyewe kwa kuhariri `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Vipengee vinafungwa kwa kitambulisho chenye nukta, na kitambulisho ndicho kinachoviweka katika mti, kwa hivyo `personal` huonekana kwenye menyu ya mizizi na `personal.notes` huonekana ndani yake:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Ukitumia tena kitambulisho kilichopo, unabadilisha safu hiyo badala ya kuongeza mpya. Faili huja na sehemu zote zinazopatikana zikielezwa kama maoni.

### Kuendesha scripts wakati wa matukio ya mfumo

Omarchy huwasha hooks katika nyakati chache, na unaweza kutundika scripts zako mwenyewe juu yake. Zinaishi katika `~/.config/omarchy/hooks/<event>.d/`, saraka moja kwa kila tukio, na kila faili humo isiyoishia na `.sample` huendeshwa kwa bash, kama mtumiaji wako, tukio linapotokea:

| Tukio | Wakati linapoendeshwa |
| ----- | ------------ |
| `post-boot` | Mara tu baada ya desktop kuanza |
| `post-update` | Karibu na mwisho wa `omarchy update`, baada ya vifurushi, uhamishaji, na uanzishaji upya wa huduma, kabla ya zana za mise kusasishwa |
| `pre-refresh-pacman` | Baada ya `omarchy refresh pacman` kusawazisha upya usanidi wa kifurushi, kabla ya kusasisha vifurushi; ubadilishaji wa chaneli huiendesha wakati wa hatua hiyo hiyo ya kuonyesha upya |
| `theme-set` | Baada ya mabadiliko ya mandhari (jina la mandhari katika `$1`) |
| `font-set` | Baada ya mabadiliko ya fonti (jina la fonti katika `$1`) |
| `battery-low` | Betri inapopungua (asilimia katika `$1`) |

Kila moja ya saraka hizo tayari ina faili ya `.sample` inayoonyesha umbo la hook. Ondoa `.sample` kutoka kwenye jina ili ianze kufanya kazi. Ili kusakinisha script uliyoiandika mahali pengine, tumia `omarchy hook install post-boot ~/my-hook`, ambayo huinakili ndani na kuifanya iweze kuendeshwa.

Vidokezo viwili kwa ajili ya hooks za vifurushi:

- `pre-refresh-pacman` ndipo hazina maalum au mistari ya `IgnorePkg` inapostahili, kwa kuwa huendeshwa kabla ya muamala wa kifurushi.
- Hook inayotumia `sudo` haitakuomba nenosiri lako tena: `post-update` huendeshwa wakati idhini ya sudo ya `omarchy update` bado ni mpya, na `pre-refresh-pacman` huendeshwa mara tu baada ya `omarchy refresh pacman` yenyewe kutumia sudo.

### Kuhariri Omarchy yenyewe

Sikiliza, hii ni kompyuta yako. Unaweza kufanya chochote unachotaka nayo. Lakini ukisisitiza kubadilisha faili za ndani za Omarchy, usihariri `/usr/share/omarchy`. Badilisha uende kwenye chaneli ya dev kupitia _Update > Channel > Dev_ badala yake. Hiyo huunganisha Omarchy na git checkout ya msimbo wa chanzo katika `~/omarchy`, ambayo uko huru kuibadilisha kadri moyo wako unavyotaka. Hakuna mtu hapa wa kukuambia la kufanya!
