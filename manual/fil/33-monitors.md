# Mga Monitor

Pinakamaganda ang Omarchy sa isang retina-class na display na may kakayahang 2x. Ito ang kailangan mo para makuha ang magagandang, malilinaw na font ng programmer. Ito ang pinag-optimize-an ng halos lahat ng bagong premium na laptop na may mga screen na mataas ang resolution. Ito ang gugustuhin mong gamitin sa isang 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) o 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).

Hinahayaan ng Omarchy na pumili ang Hyprland ng scale para sa bawat monitor, kaya hindi napipilitang mag-2x ang isang display na mas mababa ang density. Kung hindi mo gusto ang napili, halimbawa sa isang 27" o 32" 4K, pumili ng fractional scale mula sa display panel sa top bar (`Super + Ctrl + D`), o itakda ang default para sa bawat monitor sa pamamagitan ng pagbubukas ng `~/.config/hypr/monitors.lua` at paglipat sa rekomendasyon para sa kombinasyong iyon:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

Ang mga GTK at X11 app ang eksepsyon: nagsisimula silang iginuhit para sa isang 2x display hanggang pumili ka ng scale sa display panel. Kung gumagamit ka ng 1080p o 1440p display at lumalabas silang napakalaki, pumili ng 1x sa panel, o ikaw mismo ang magtakda nito:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

Nalalapat ang mga pagbabago sa `GDK_SCALE` sa mga application na sinimulan pagkatapos ng pagbabago (at buong numero lang ang tinatanggap ng GTK, kaya panatilihin ito sa pinakamalapit na integer ng scale ng monitor mo). Kaya siguraduhing isara mo ang mga window na mayroon kang napakalaki pagkatapos ng pagbabago (o isara lahat ng window gamit ang `Ctrl + Alt + Del`!).

Maaari mo ring mabilis na pagdaanan ang mga pangunahing ratio ng pag-scale ng monitor (1x, 1.25x, 1.6x, 2x, 3x, 4x) gamit ang `Super + /` para tumaas at `Super + Alt + /` para bumaba, o pumili ng isa mula sa display panel sa top bar. Binabago lang nito ang monitor na naka-focus sa iyo, kaya maaaring magkaroon ng sariling scale ang screen ng laptop at ang isang external display. Itinatakda rin ng panel ang liwanag, resolution, refresh rate at rotation ng bawat monitor, at mayroon itong slider ng laki ng teksto na inilalarawan sa ibaba. Sine-save ang mga pinili mo para sa pisikal na monitor na iyon sa `~/.local/state/omarchy/monitors/settings`, kaya mananatili ang mga ito pagkatapos mag-reboot at susundan ang monitor sa anumang port o dock na pagsasaksakan nito sa susunod. Mas matimbang ang mga ito kaysa anumang panuntunan para sa parehong monitor sa `~/.config/hypr/monitors.lua`, na hindi kailanman ine-edit ng Omarchy. Kung mas gusto mong itakda nang buo ang mga monitor mo sa file na iyon, idagdag ang `omarchy_monitor_panel_settings = false` dito, at ang mga pagbabago ng panel ay tatagal lang hanggang mag-reload ang Hyprland. Dahil iisang value lang ang `GDK_SCALE` para sa lahat ng screen, itinatakda ito ng isang napiling scale mula sa monitor na may pinakamababang scale, kaya medyo maliit ang lalabas na mga X11 app sa mas siksik na screen sa halip na napakalaki sa kabila.

### Pagpapalaki o pagpapaliit ng teksto

Binabago ng pag-scale ng monitor ang laki ng lahat. Kung ang gusto mo lang ay mas malaki o mas maliit na _teksto_, iisang knob lang ang para diyan:

```
omarchy display text size 14
```

Tumatanggap iyan ng laki sa pixel sa pagitan ng 9 at 20, at sabay-sabay na ginagalaw ang shell ng Omarchy, mga GTK application, at terminal mo, kaya nananatiling proporsyonal ang buong desktop. Patakbuhin ito nang walang argument para makita kung nasaan ka na, at `omarchy display text size reset` para bumalik sa default. Ang Foot ang nag-iisang nahuhuli: wala itong paraan para i-reload ang config nito, kaya mananatili ang lumang laki ng mga tumatakbong terminal hanggang magbukas ka ng bago.

### Pagpapalawak at pag-mirror ng mga display ng laptop

Kapag nagkonekta ka ng external screen sa laptop mo, awtomatikong pinapalawak ang display. Pero maaari mong baguhin iyon at gawing pag-mirror na lang gamit ang _Extend_ | _Mirror_ sa display panel sa top bar, _Trigger > Hardware_ sa menu ng Omarchy, o `Super + Ctrl + Alt + Delete`. Lalo itong nakakatulong kung projector ang external screen na iyon, at gusto mong may ipakita habang nagtatrabaho.

Kapag nagpapalawak ka, awtomatikong mamamatay ang internal screen kapag isinara mo ang takip ng laptop. Bubukas itong muli kapag binuksan mo ang takip. Maaari mo rin itong kontrolin nang manu-mano gamit ang _Trigger > Hardware_ sa menu ng Omarchy o `Super + Ctrl + Delete`.

Habang nakasaksak ang laptop, hindi ito kailanman pinapatulog ng pagsasara ng takip, kaya nananatiling gising ang isang naka-dock na laptop kahit pansamantalang madiskonekta ang external screen. Kapag walang nakakabit na external screen, ila-lock lang ito ng pagsasara ng takip habang nasa kuryente. Sa baterya, magsa-suspend ang pagsasara ng takip gaya ng dati.

### Pagsasaayos ng maraming screen

Mahusay gumana ang Hyprland sa maraming screen. Iginuguhit sila ng display panel sa top bar kung saan sila nakaupo: i-drag ang isa sa gilid ng isa pa para ilipat ito roon, at sine-save ang ayos kasama ng iba pang setting ng bawat monitor. Para sa anumang hindi saklaw ng panel, magbasa pa tungkol sa kung paano sila i-layout sa [dokumentasyon ng Hyprland tungkol sa mga monitor](https://wiki.hypr.land/Configuring/Basics/Monitors/). Sa Omarchy, napupunta ang mga ito sa `~/.config/hypr/monitors.lua` bilang mga entry na `hl.monitor` — may kasamang naka-comment na halimbawa ang file para sa pagpapanatiling naka-off ng isang monitor, mga mode na hindi inaalok ng panel, 10-bit na kulay, at variable refresh rate.

Bawat monitor ay may sarili nitong mga workspace 1 hanggang 10, kaya ang `Super + 1` ay palaging nangangahulugang unang workspace ng monitor na kinaroroonan mo. Sa likod ng eksena, binibilang pa rin ng Hyprland ang mga workspace sa lahat ng monitor: nakakakuha ng 1–10 ang screen ng laptop mo (o unang monitor), 11–20 ang susunod na monitor, at iba pa, at pinapanatili ng bawat monitor ang block nito sa tuwing ikakabit mo ito. Gamitin ang mga numerong iyon kung magsusulat ka ng [mga panuntunan sa workspace](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) o mga panuntunan sa window para sa isang partikular na monitor, kaya ang workspace 12 ay pangalawang workspace ng pangalawa mong monitor. Inililista ng `~/.local/state/omarchy/monitors/workspaces` kung aling block ang mayroon ang bawat monitor.

Gumagana ang mga arrow key sa pagitan ng mga monitor na may magkasamang gilid sa layout mo. Ang mga screen na nagdudugtong lang sa isang sulok, o may puwang sa pagitan nila, ay hindi magkapitbahay, kaya gamitin ang `Ctrl + Alt + Tab` para makapunta sa pagitan nila.

| Hotkey | Sa pagitan ng mga monitor |
| --- | --- |
| `Super + Arrow` | Inililipat ang focus sa monitor sa panig na iyon kapag wala nang window na natitira sa direksyong iyon |
| `Super + Shift + Arrow` | Nakikipagpalit sa isang window sa monitor sa panig na iyon |
| `Super + Alt + Arrow` | Inililipat ang window sa isang grupo sa monitor sa panig na iyon |
| `Super + Shift + Ctrl + Arrow` | Inililipat ang window sa monitor sa panig na iyon, sa workspace na ipinapakita nito |
| `Super + Shift + Alt + Arrow` | Inililipat ang workspace sa monitor sa panig na iyon, pinapanatili ang numero nito kung libre ito |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Inililipat ang focus sa susunod o nakaraang monitor, anuman ang layout |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Manatili sa monitor na kinaroroonan mo |

Maaari mo ring tingnan ang [Hyprmon](https://github.com/erans/hyprmon/), kung gusto mo ng TUI na tutulong sa iyo sa pagpoposisyon ng maraming screen.

### Pagkontrol sa liwanag

Kinokontrol ang liwanag ng monitor ng mga nakalaang function key para sa pagtaas/pagbaba ng liwanag. Kung pipindutin mo nang matagal ang shift habang pinipindot ang mga ito, mapupunta ka sa pinakamataas o pinakamababang liwanag. Kinokontrol ng mga key ang display na naka-focus sa iyo, kaya ina-adjust ang mga external monitor na nakikipag-usap ng DDC/CI sa parehong paraan gaya ng screen ng laptop.

### Mga Display ng Apple

Kung gumagamit ka ng Apple display, awtomatikong gagana rin ang mga regular na keyboard brightness key, kung naka-focus ka sa Apple display. Ginagawa ito sa pamamagitan ng command na `asdcontrol`.

Tandaan na kung gumagamit ka ng Apple 6K XDR display, maaari kang makakita ng phantom screen sa listahan ng `hyprctl monitors` mo. Maaari mo itong patayin gamit ang isang bagay tulad ng `hl.monitor({ output = "DP-2", disabled = true })` sa `~/.config/hypr/monitors.lua`.

Sa mga Intel machine, dapat kang kumonekta sa mga Apple display gamit ang regular na Thunderbolt cable. Sa ibang machine na walang Thunderbolt, karaniwang kailangan mong gumamit ng [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) para mapagana ito.
