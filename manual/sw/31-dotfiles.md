# Dotfiles

Omarchy husanidiwa hasa kupitia faili zinazoitwa dotfiles zinazoishi katika `~/.config`. Hizo huchukuliwa kama faili zako kwa ajili ya mabadiliko yako. Faili zinazoishi katika `/usr/share/omarchy` ni za Omarchy yenyewe, na hupaswi kuzigusa. Ikiwa unahitaji kubadilisha chochote katika `/usr/share/omarchy`, unapaswa kuandika upya thamani hiyo katika `~/.config` badala yake.

Mipangilio mikuu inaweza kuhaririwa moja kwa moja kutoka kwenye menyu ya Omarchy (`Super + Space`), kama _Setup > Keyboard > Keybindings_, _Setup > Input_, na _Setup > Config > [file]_. Unapofanya hivi, mchakato wowote unaohitaji kuanzishwa upya baada ya kuhariri mipangilio utaanzishwa upya kiotomatiki utakapofunga kihariri (Plain kwenye usakinishaji mpya, Neovim kwenye mashine zilizosakinishwa kabla ya 4.6; kibadili kupitia _Setup > Defaults > Editor_).

Hapa kuna orodha ya faili muhimu katika `~/.config` na kile zinachodhibiti:

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Mipangilio mkuu ya Hyprland. Hupakia mipangilio chaguomsingi ya Omarchy pamoja na faili zako za kuandika upya zilizo hapa chini. [Jifunze zaidi kuhusu mipangilio ya Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Vifungo vyako vya vitufe na uandikaji upya wako wa vile chaguomsingi. |
| `~/.config/hypr/monitors.lua` | Mipangilio ya monita ambayo paneli ya monita haishughulikii, kama mzunguko, modi za ziada, au kuweka monita ikiwa imezimwa. |
| `~/.config/hypr/input.lua` | Hudhibiti mpangilio wa kibodi yako, kipanya, na mipangilio ya trackpad. |
| `~/.config/hypr/looknfeel.lua` | Hudhibiti mapengo, mipaka, uhuishaji, na mwonekano uliobaki. |
| `~/.config/hypr/autostart.lua` | Hudhibiti michakato ya ziada inayoanzishwa pamoja na kipindi. |
| `~/.config/omarchy/shell.json` | Hudhibiti shell ya Omarchy: nafasi ya upau, mpangilio, na wijeti, pamoja na nyakati za screensaver, kufuli, na kutokuwa na shughuli. |
| `~/.config/foot/foot.ini` | Hudhibiti terminal yako (foot ndiyo chaguomsingi). |
| `~/.XCompose` | Hufafanua emoji zako za ufikiaji wa haraka na ukamilishaji kiotomatiki wa jina/barua pepe. Hakikisha unaendesha `omarchy-restart-xcompose` baada ya kufanya mabadiliko. |

Ikiwa mwishowe utafanya mabadiliko mengi ili kurekebisha usanidi wako mwenyewe, ni wazo zuri kuhifadhi nakala rudufu za dotfiles hizi zote. [Stow ni njia nzuri ya kufanya hivyo](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Kuanzisha programu zako mwenyewe pamoja na kipindi

Ikiwa unataka kitu kiendeshwe kila unapoingia — daemon ya usawazishaji, programu ya gumzo, hati yako mwenyewe — kiweke katika `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Hiyo huanzisha amri hiyo kama sehemu ya kipindi, kwa hivyo husafishwa ipasavyo unapotoka tena.

### Kuendesha hati kwenye matukio ya mfumo

Omarchy huamsha hooks katika nyakati chache, na unaweza kutundika hati zako mwenyewe juu yake. Zinaishi katika `~/.config/omarchy/hooks/<event>.d/`, saraka moja kwa kila tukio, na kila faili iliyo humo ambayo haiishii na `.sample` huendeshwa kwa bash tukio linapotokea:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Mara tu baada ya eneo-kazi kuanza |
| `post-update` | Karibu na mwisho wa `omarchy update`, baada ya vifurushi, uhamiaji, na kuanzishwa upya kwa huduma, kabla ya zana za mise kusasishwa |
| `pre-refresh-pacman` | Baada ya `omarchy refresh pacman` kusawazisha upya mipangilio ya vifurushi, kabla ya kusasisha vifurushi; kubadili chaneli huiendesha wakati wa hatua hiyohiyo ya kuonyesha upya |
| `theme-set` | Baada ya kubadilisha mandhari (jina la mandhari katika `$1`) |
| `font-set` | Baada ya kubadilisha fonti (jina la fonti katika `$1`) |
| `battery-low` | Betri inapopungua (asilimia katika `$1`) |

Hook ya `pre-refresh-pacman` ndipo hazina maalum au mistari ya `IgnorePkg` inapaswa kuwa, kwani huendeshwa kabla ya muamala wa kifurushi. Zote mbili huendeshwa kama mtumiaji wako. `post-update` huendeshwa wakati idhini ya sudo ya `omarchy update` bado ni mpya, kwa hivyo hook inayotumia `sudo` haitakuomba nenosiri lako tena; `pre-refresh-pacman` huendeshwa mara tu baada ya `omarchy refresh pacman` yenyewe kutumia sudo.

Kila moja ya saraka hizo tayari ina faili ya `.sample` inayoonyesha umbo la hook — ondoa `.sample` kutoka kwenye jina ili kuifanya ifanye kazi. Ili kusakinisha hati uliyoiandika mahali pengine, tumia `omarchy hook install post-boot ~/my-hook`, ambayo huinakili ndani na kuifanya iweze kutekelezwa.

### Kuongeza maingizo yako mwenyewe ya menyu

Menyu ya Omarchy (`Super + Space`) inaweza kupanuliwa kwa safu zako mwenyewe kwa kuhariri `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Maingizo huwekewa ufunguo wa kitambulisho chenye nukta, na kitambulisho ndicho kinachoyaweka kwenye mti, kwa hivyo `personal` huonekana kwenye menyu ya mizizi na `personal.notes` huonekana ndani yake:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Tumia tena kitambulisho kilichopo na unaandika upya safu hiyo badala ya kuongeza mpya. Faili huja na sehemu zote zinazopatikana zikiwa zimeandikwa kama maoni.

### Kuongeza exports, vitendakazi, na lakabu zako mwenyewe za shell

Omarchy huja na rundo la lakabu zinazofaa na vitendakazi vya kusaidia, lakini ni kawaida sana kutaka kuongeza vyako mwenyewe. Unapaswa kuongeza lakabu, vitendakazi, na exports zote katika `~/.bashrc`. Faili hii haitaandikwa upya kwenye masasisho. Ikiwa unataka kubadilisha mipangilio yoyote chaguomsingi ya Omarchy, unaweza pia kuziongeza hapa kwa usalama.

### Kuweka vigezo vya mazingira kwa ajili ya eneo-kazi

Exports za kipindi cha eneo-kazi zinapaswa kuwa katika `~/.config/uwsm/env.d/`. Faili hizi huendeshwa kabla ya eneo-kazi lako kuanza, kwa hivyo hitilafu ya shell inaweza kukurudisha kwenye skrini ya kuingia. Weka terminal inayofanya kazi wazi unapozihariri. Ili kulemaza uandikaji upya, uhamishe nje ya `env.d`. Tazama [kurejesha uingiaji](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) ikiwa badiliko litazuia kuingia.

### Kubadilisha faili za ndani za Omarchy

Sikia, hii ni kompyuta yako. Unaweza kufanya chochote unachotaka nayo, lakini ningekushauri usifanye mabadiliko kwenye faili zilizo katika `/usr/share/omarchy` moja kwa moja. Ni za kifurushi cha pacman cha Omarchy, kwa hivyo mabadiliko yako yataandikwa upya tu kwenye sasisho linalofuata. Afadhali uandike upya tu thamani zozote chaguomsingi usizozipenda katika folda ya `~/.config/*` badala yake.

Unaweza kubadilisha karibu kila kitu kwa njia hiyo, kama vile vifungo vya vitufe chaguomsingi. Hariri tu `~/.config/hypr/bindings.lua` ili, kwa mfano, kubadilisha [Obsidian](https://obsidian.md/) na [Joplin](https://joplinapp.org/) (sakinisha kwa `omarchy-pkg-add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` huondoa kifungo kilichopo kabla ya kuongeza mbadala wake. Huchukua hoja zilezile kama `o.bind`, ikiwa ni pamoja na visaidizi vya kuzindua na chaguo za vifungo. Tumia `o.bind` kuongeza kifungo, au `hl.unbind` kuondoa kimoja bila kukibadilisha.

Ikiwa unasisitiza kugusa faili za ndani za Omarchy, badili hadi chaneli ya dev kupitia _Update > Channel > Dev_. Hiyo huunganisha Omarchy na nakala ya git ya msimbo asili katika `~/omarchy`, ambayo uko huru kuibadilisha upendavyo. Hakuna mtu hapa wa kukuambia cha kufanya!

### Kurejesha mabadiliko yoyote

Ikiwa mwishowe utaharibu mipangilio, unaweza kuirejesha kila wakati kwenye chaguomsingi kupitia _Update > Config_ katika menyu ya Omarchy. Au kwa kuendesha `omarchy reinstall configs` ili kuweka upya kila kitu.
