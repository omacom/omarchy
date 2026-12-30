# Mga Monitor

Halos lahat ng tungkol sa mga screen mo ay itinatakda sa iisang lugar: ang display panel sa top bar, na binubuksan mo sa pamamagitan ng pag-click sa display icon o pagpindot sa `Super + Ctrl + D`. Itinatakda nito ang scale, brightness, resolution, refresh rate, rotation, at position ng bawat monitor, pati na rin ang laki ng text para sa buong desktop. Saklaw ng kabanatang ito ang panel, ang mga hotkey na kasama nito, at ang config file para sa iilang bagay na hindi naaabot ng panel.

![Ang display panel na may slider para sa laki ng text, mga scale button mula 1x hanggang 4x, at layout ng dalawang monitor](images/monitors-display-panel.webp)

### Pag-scale

Ang scale ang nagsasabi kung gaano kalaki iginuguhit ang lahat. Hinahayaan ng Omarchy na si Hyprland ang pumili ng scale para sa bawat monitor, kaya hindi napipilitang mag-2x ang display na mas mababa ang density. Kung hindi mo gusto ang napili, halimbawa sa isang 27" o 32" na 4K, palitan mo ito:

- Pumili ng scale sa display panel (`Super + Ctrl + D`), o
- Magpalit-palit sa mga pangunahing scale (1x, 1.25x, 1.5x, 2x, 3x, 4x) gamit ang `Super + /` para tumaas at `Super + Alt + /` para bumaba.

Alinman ang piliin mo, sa monitor lang na naka-focus sa iyo magkakabisa ang pagbabago, kaya puwedeng magkani-kaniyang scale ang screen ng laptop at ang isang external display.

Sine-save ang mga pinili mo sa panel ayon sa bawat pisikal na monitor sa `~/.local/state/omarchy/monitors/settings`, kaya mananatili ang mga ito kahit mag-reboot ka at susundan nito ang monitor sa alinmang port o dock mo ito isaksak sa susunod.

#### Kapag napakalaki ng lumalabas na ilang app

Iisa lang ang scale na ginagamit ng mga GTK at X11 app para sa lahat ng screen. Itinatakda ng Omarchy ang `GDK_SCALE` mula sa pinakamababang scale ng nakakonektang monitor, na ni-round sa isang buong numero, kahit bago mo pa buksan ang display panel. Sa dalawang magkaibang screen, puwedeng magmukhang medyo maliit ang mga app na iyon sa mas mataas ang density.

Kung mali ang automatic na scale para sa display mo, pumili ng scale sa panel at i-restart ang mga app na mukhang mali. Kung ginagamit pa rin ng mga app na binuksan mula sa launcher ang dating scale, mag-sign out at mag-sign in ulit. Puwede mo ring itakda ang `GDK_SCALE` gamit ang isang linyang tulad ng `hl.env("GDK_SCALE", "1")` sa `~/.config/hypr/monitors.lua`. Mas matimbang ang scale na na-save sa panel para sa isang nakakonektang monitor.

### Pagpapalaki o pagpapaliit ng text

Binabago ng monitor scaling ang laki ng lahat. Kung _text_ lang ang gusto mong palakihin o paliitin, gamitin ang slider para sa laki ng text sa display panel, o ang command sa likod nito:

```
omarchy display text size 14
```

Tumatanggap ito ng pixel size sa pagitan ng 9 at 20, at sabay-sabay nitong binabago ang Omarchy shell, mga GTK application, at ang terminal mo, kaya nananatiling proporsyonal ang buong desktop. Patakbuhin ito nang walang argument para makita kung nasaan ka na, at `omarchy display text size reset` para bumalik sa default. Si Foot ang nag-iisang nahuhuli: wala itong paraan para i-reload ang config nito, kaya mananatili ang lumang laki sa mga tumatakbong terminal hanggang magbukas ka ng bago.

### Pagkontrol sa brightness

Kinokontrol ang brightness ng monitor gamit ang mga nakatalagang function key para sa pagtaas at pagbaba ng brightness. Pindutin nang matagal ang `Shift` habang pinipindot ang mga ito para pumunta sa maximum o minimum na brightness. Kinokontrol ng mga key ang display na naka-focus sa iyo, kaya ina-adjust ang mga external monitor sa parehong paraan tulad ng screen ng laptop, sa pamamagitan man ng kernel backlight na inilalantad ng monitor o sa pamamagitan ng DDC/CI (ang pamantayan para sa pagkontrol ng monitor sa pamamagitan ng cable nito).

### Pag-extend at pag-mirror ng mga display ng laptop

Kapag nagkonekta ka ng external screen sa laptop mo, awtomatikong mae-extend ang display. Puwede mong palitan iyon at gawing mirroring sa halip gamit ang _Extend_ | _Mirror_ sa display panel, _Trigger > Hardware_ sa Omarchy menu, o `Super + Ctrl + Alt + Delete`. Lalo itong kapaki-pakinabang kung projector ang external screen na iyon, at gusto mong may ipakita habang nagtatrabaho.

Kapag naka-extend ka, awtomatikong mamamatay ang internal screen kapag isinara mo ang takip ng laptop, at bubukas itong muli kapag binuksan mo ang takip. Puwede mo rin itong kontrolin nang mano-mano gamit ang _Trigger > Hardware_ sa Omarchy menu o `Super + Ctrl + Delete`.

Depende sa power at mga screen kung ano ang gagawin ng pagsasara ng takip:

| Sitwasyon | Pagsasara ng takip |
| --- | --- |
| Naka-plug in, may nakakabit na external screen | Mananatiling gising ang laptop, kahit panandaliang madiskonekta ang external screen |
| Naka-plug in, walang external screen | Magla-lock ang laptop, pero hindi ito matutulog |
| Nasa battery | Mag-suspend ang laptop gaya ng dati |

### Pag-aayos ng maraming screen

Iginuguhit ng display panel ang mga screen mo kung saan sila nakaupo: i-drag ang isa papunta sa gilid ng isa pa para ilipat ito roon, at mase-save ang ayos kasama ng iba pang setting ng bawat monitor.

Para sa anumang hindi saklaw ng panel, magdagdag ng mga `hl.monitor` entry sa `~/.config/hypr/monitors.lua`. May kasama nang mga naka-comment na halimbawa ang file para sa pagpapanatiling naka-off ang isang monitor, mga mode na hindi inaalok ng panel, 10-bit color, at variable refresh rate, at nasa [dokumentasyon ng Hyprland tungkol sa mga monitor](https://wiki.hypr.land/Configuring/Basics/Monitors/) ang iba pa. Puwede mo ring tingnan ang [Hyprmon](https://github.com/erans/hyprmon/), kung gusto mo ng TUI na tutulong sa iyo sa pagpoposisyon ng maraming screen.

Hindi kailanman ine-edit ng Omarchy ang `monitors.lua`, at mas matimbang ang mga pinili sa panel kaysa anumang rule para sa parehong monitor na naroon dito. Kung mas gusto mong doon sa file na iyon itakda nang buo ang mga monitor mo, idagdag ang `omarchy_monitor_panel_settings = false` dito, at tatagal lang ang mga pagbabago ng panel hanggang mag-reload si Hyprland.

### Paglipat sa pagitan ng mga screen

Gumagana ang mga arrow key sa mga monitor na magkatabi ang gilid sa layout mo. Hindi magkapitbahay ang mga screen na sa sulok lang nagtatagpo, o may puwang sa pagitan, kaya gamitin ang `Ctrl + Alt + Tab` para makalipat sa pagitan ng mga ito.

| Hotkey | Sa pagitan ng mga monitor |
| --- | --- |
| `Super + Arrow` | Ililipat ang focus sa monitor sa panig na iyon kapag wala nang window na natitira sa direksyong iyon |
| `Super + Shift + Arrow` | Makikipagpalit sa isang window sa monitor sa panig na iyon |
| `Super + Alt + Arrow` | Ililipat ang window sa isang grupo sa monitor sa panig na iyon |
| `Super + Shift + Ctrl + Arrow` | Ililipat ang window sa monitor sa panig na iyon, sa workspace na ipinapakita nito |
| `Super + Shift + Alt + Arrow` | Ililipat ang workspace sa monitor sa panig na iyon, pinapanatili ang numero nito kung libre ito |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Ililipat ang focus sa susunod o nakaraang monitor, anuman ang layout |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Mananatili sa monitor na kinaroroonan mo |

### Mga workspace sa bawat monitor

May sariling workspace 1 hanggang 10 ang bawat monitor, kaya ang `Super + 1` ay palaging nangangahulugang unang workspace ng monitor na kinaroroonan mo.

Kailangan mo lang ang natitirang bahagi nito kung magsusulat ka ng mga [workspace rule](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) ng Hyprland o mga window rule para sa isang partikular na monitor. Sa likod ng eksena, binibilang pa rin ni Hyprland ang mga workspace sa lahat ng monitor: makakakuha ng 1–10 ang screen ng laptop mo (o unang monitor), 11–20 ang susunod na monitor, at iba pa, at pinapanatili ng bawat monitor ang block nito sa tuwing isasaksak mo ito. Gamitin ang mga numerong iyon sa mga rule mo, kaya ang workspace 12 ay ang pangalawang workspace ng pangalawa mong monitor. Inililista ng `~/.local/state/omarchy/monitors/workspaces` kung aling block ang mayroon ang bawat monitor.

### Mga Apple display

Kung gumagamit ka ng Apple display, awtomatiko ring gumagana ang mga regular na keyboard brightness key kapag naka-focus ka rito. Ginagawa ito sa pamamagitan ng kernel backlight kapag naglalantad ang display ng isa, at sa pamamagitan ng `asdcontrol` command kung hindi.

Sa mga Intel machine, kumonekta sa mga Apple display gamit ang isang regular na Thunderbolt cable. Sa ibang machine na walang Thunderbolt, kadalasan ay kailangan mong gumamit ng [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) para mapagana ito. Ang cable na iyon din ang maaasahang nagpapagana sa mga speaker at webcam ng isang Studio Display.

Kung gumagamit ka ng Apple 6K XDR display, puwede kang makakita ng phantom screen sa listahan ng `hyprctl monitors` mo. Puwede mo itong i-off gamit ang tulad ng `hl.monitor({ output = "DP-2", disabled = true })` sa `~/.config/hypr/monitors.lua`.

### Aling monitor ang bibilhin

Pinakamaganda ang Omarchy sa isang display na retina-class at may kakayahang mag-2x. Ito ang kailangan mo para makuha ang magaganda at malilinaw na programmer font na iyon, at dito naka-optimize ang halos lahat ng bagong premium laptop na may mga high-resolution screen. Sa desktop, ibig sabihin niyan ay isang 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) o isang 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
