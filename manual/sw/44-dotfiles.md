# Faili za Usanidi (Dotfiles)

Karibu kila kitu kuhusu Omarchy kimewekwa katika faili za maandishi ya kawaida, na kubadilisha usanidi wako kunamaanisha kuhariri mojawapo. Kwenye Linux hizi huitwa dotfiles, kwa sababu zinaishi katika folda zilizofichwa ambazo majina yake huanza na nukta. Kuna sehemu mbili za kujua:

- `~/.config` huhifadhi faili zako, kwa mabadiliko yako. Masasisho huwa hayazigusi, isipokuwa katika tukio adimu ambapo sasisho linapaswa kurejesha usanidi katika hali yake ya asili, na hapo toleo lako huhifadhiwa kando yake kama faili ya `.bak.<timestamp>`.
- `/usr/share/omarchy` huhifadhi chaguo-msingi za Omarchy yenyewe. Usizihariri hizi: zinamilikiwa na kifurushi cha Omarchy, kwa hivyo mabadiliko yako huandikwa upya tu katika sasisho linalofuata. Ili kubadilisha chaguo-msingi, batilisha thamani yake katika `~/.config` badala yake.

Njia rahisi zaidi ya kuingia ni menyu ya Omarchy (`Super + Space`): _Usanidi > Kibodi > Ufungaji wa Vitufe_, _Usanidi > Ingizo_, na _Usanidi > Usanidi > [faili]_ hufungua usanidi muhimu katika kihariri chako (Plain katika usakinishaji mpya, Neovim katika mashine zilizosakinishwa kabla ya 4.6; kibadilishe chini ya _Usanidi > Chaguo-msingi > Kihariri_). Unapohariri faili kwa njia hii, chochote kinachohitaji kuwashwa upya huwashwa upya kwa ajili yako unapofunga kihariri.

### Faili muhimu

| Faili                  | Madhumuni              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Usanidi mkuu wa Hyprland. Hupakia chaguo-msingi za Omarchy pamoja na faili zako za kubatilisha zilizo hapa chini. [Pata maelezo zaidi kuhusu usanidi wa Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Vitufe vyako mwenyewe vya mkato na ubatilishaji wa chaguo-msingi. |
| `~/.config/hypr/monitors.lua` | Mipangilio ya kifuatilizi ambayo paneli ya kifuatilizi haishughulikii, kama mzunguko, hali za ziada, au kuacha kifuatilizi kikiwa kimezimwa. |
| `~/.config/hypr/input.lua` | Hudhibiti mpangilio wa kibodi yako, kipanya, na mipangilio ya trackpad. |
| `~/.config/hypr/looknfeel.lua` | Hudhibiti mapengo, mipaka, uhuishaji, na mwonekano uliosalia. |
| `~/.config/hypr/autostart.lua` | Hudhibiti michakato ya ziada inayoanzishwa na kipindi. |
| `~/.config/omarchy/shell.json` | Hudhibiti ganda la Omarchy: nafasi ya upau, mpangilio, na wijeti, pamoja na muda wa kiokoa skrini, kufuli, na kutokuwa na shughuli. |
| `~/.config/foot/foot.ini` | Hudhibiti terminali yako (foot ndiyo chaguo-msingi). |
| `~/.XCompose` | Hufafanua emoji zako za ufikiaji wa haraka na ukamilishaji otomatiki wa jina na barua pepe. Hakikisha unaendesha `omarchy restart xcompose` baada ya kufanya mabadiliko. |

Ukiishia kufanya mabadiliko mengi ili kurekebisha usanidi wako mwenyewe, ni wazo zuri kuhifadhi nakala za dotfiles hizi zote. [Stow ni njia nzuri ya kufanya hivyo](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Kurejesha katika chaguo-msingi

Ukitia vurugu katika usanidi wako, kuna viwango vitatu vya kutendua, kutoka kidogo hadi vikali:

| Nini | Jinsi | Inafanya nini |
| --- | --- | --- |
| Usanidi mmoja | _Sasisha > Usanidi_ katika menyu ya Omarchy | Hurejesha usanidi unaouchagua katika chaguo-msingi la Omarchy |
| Usanidi wote | `omarchy reinstall configs` | Hurejesha kila usanidi katika chaguo-msingi |
| Usanidi na vifurushi | `omarchy reinstall` | Husakinisha upya vifurushi vyote chaguo-msingi vya Omarchy, hukuweka katika kituo thabiti (edge katika Apple Silicon), hushusha toleo la vifurushi vyovyote vilivyo vipya mno, na kurejesha faili zote za usanidi |

Zote tatu huandika upya mabadiliko yako mwenyewe katika usanidi wanaourejesha, kwa hivyo nakili chochote unachotaka kuhifadhi kwanza.

Ikiwa tatizo lilitokana na sasisho badala ya uhariri wako mwenyewe, [rejesha katika snapshot](48-system-snapshots.md) badala yake.

### Kubadilisha kitufe cha mkato

Unaweza kubadilisha karibu kila chaguo-msingi kutoka `~/.config`, kama vitufe chaguo-msingi vya mkato. Hariri `~/.config/hypr/bindings.lua` ili, kwa mfano, kuchukua nafasi ya [Obsidian](https://obsidian.md/) na [Joplin](https://joplinapp.org/) (sakinisha kwa `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` huondoa ufungaji uliopo kabla ya kuongeza mbadala wake. Huchukua hoja sawa na `o.bind`, ikiwa ni pamoja na visaidizi vya uzinduzi na chaguo za ufungaji. Tumia `o.bind` kuongeza ufungaji, au `hl.unbind` kuondoa mmoja bila kuubadilisha.

### Kuanzisha programu zako mwenyewe na kipindi

Ukitaka kitu kiendeshe kila unapoingia, kama daemon ya usawazishaji, programu ya gumzo, au hati yako mwenyewe, kiweke katika `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Hiyo huanzisha amri kama sehemu ya kipindi, kwa hivyo husafishwa ipasavyo unapotoka tena.

### Kuongeza exports, vitendakazi, na lakabu zako mwenyewe za ganda

Omarchy huja na lakabu nyingi rahisi kutumia na vitendakazi vya kusaidia, lakini ni kawaida sana kutaka kuongeza vyako mwenyewe. Ongeza lakabu, vitendakazi, na exports katika `~/.bashrc`. Faili hii haitaandikwa upya katika masasisho. Ukitaka kubadilisha chaguo-msingi chochote cha Omarchy, unaweza pia kufanya hivyo kwa usalama hapa.

### Kuweka vigezo vya mazingira kwa desktop

Vigezo ambavyo desktop nzima inapaswa kuviona, ikiwa ni pamoja na programu za picha, vinapaswa kuwa katika faili zilizo chini ya `~/.config/uwsm/env.d/`. Kisaidizi cha kipindi cha Omarchy husoma faili hizi za Bash kabla ya kuanzisha Hyprland. Weka terminali inayofanya kazi wazi unapozihariri. Ili kuzima ubatilishaji, uhamishe nje ya `env.d`. Tazama [urejeshaji wa kuingia](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) ikiwa mabadiliko yanazuia kuingia.

### Kuongeza maingizo yako mwenyewe ya menyu

Menyu ya Omarchy (`Super + Space`) inaweza kupanuliwa kwa safu zako mwenyewe kwa kuhariri `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Maingizo hufungwa kwa kitambulisho chenye nukta, na kitambulisho ndicho kinachoyaweka katika mti, kwa hivyo `personal` huonekana katika menyu ya mizizi na `personal.notes` huonekana ndani yake:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Tumia tena kitambulisho kilichopo na unabatilisha safu hiyo badala ya kuongeza mpya. Faili huja na sehemu zote zinazopatikana zikiwa zimeandikwa kama maoni.

### Kuendesha hati katika matukio ya mfumo

Omarchy huwasha hooks katika nyakati chache, na unaweza kutundika hati zako mwenyewe juu yake. Zinaishi katika `~/.config/omarchy/hooks/<event>.d/`, saraka moja kwa kila tukio, na kila faili iliyo huko ambayo haiishii na `.sample` huendeshwa na bash, kama mtumiaji wako, tukio linapotokea:

| Tukio | Wakati inapoendeshwa |
| ----- | ------------ |
| `post-boot` | Mara tu baada ya desktop kuanza |
| `post-update` | Karibu na mwisho wa `omarchy update`, baada ya vifurushi, uhamishaji, na kuwasha upya huduma, kabla ya zana za mise kusasishwa |
| `pre-refresh-pacman` | Baada ya `omarchy refresh pacman` kusawazisha upya usanidi wa kifurushi, kabla ya kusasisha vifurushi; ubadilishaji wa kituo huuendesha wakati wa hatua hiyo hiyo ya kuonyesha upya |
| `theme-set` | Baada ya mabadiliko ya mandhari (jina la mandhari katika `$1`) |
| `font-set` | Baada ya mabadiliko ya fonti (jina la fonti katika `$1`) |
| `battery-low` | Betri inapopungua (asilimia katika `$1`) |

Kila moja ya saraka hizo tayari ina faili ya `.sample` inayoonyesha umbo la hook. Ondoa `.sample` kutoka katika jina ili kuifanya ifanye kazi. Ili kusakinisha hati uliyoiandika mahali pengine, tumia `omarchy hook install post-boot ~/my-hook`, ambayo huinakili ndani na kuifanya iweze kuendeshwa.

Vidokezo viwili kwa hooks za vifurushi:

- `pre-refresh-pacman` ndipo hazina maalum au mistari ya `IgnorePkg` inapopaswa kuwa, kwa kuwa huendeshwa kabla ya muamala wa kifurushi.
- Hook inayotumia `sudo` haitakuomba nenosiri lako tena: `post-update` huendeshwa wakati idhini ya sudo ya `omarchy update` bado ni mpya, na `pre-refresh-pacman` huendeshwa mara tu baada ya `omarchy refresh pacman` kutumia sudo yenyewe.

### Kurekebisha Omarchy yenyewe kwa undani

Sikiliza, hii ni kompyuta yako. Unaweza kufanya chochote unachotaka nayo. Lakini ukisisitiza kubadilisha faili za ndani za Omarchy, usihariri `/usr/share/omarchy`. Badilisha uende katika kituo cha dev kupitia _Sasisha > Kituo > Dev_ badala yake. Hiyo huunganisha Omarchy na nakala ya git ya msimbo wa chanzo katika `~/omarchy`, ambayo uko huru kuibadilisha kadiri unavyotaka. Hakuna yeyote hapa wa kukuambia cha kufanya!
