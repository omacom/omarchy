# Mga Monitor

Halos lahat tungkol sa iyong mga screen ay nakatakda sa iisang lugar: ang display panel sa top bar, na bubuksan mo sa pamamagitan ng pag-click sa display icon o pagpindot sa `Super + Ctrl + D`. Itinatakda nito ang scale, brightness, resolution, refresh rate, rotation, at position ng bawat monitor, pati na rin ang laki ng text para sa buong desktop. Saklaw ng kabanatang ito ang panel, ang mga hotkey na kasama nito, at ang config file para sa iilang bagay na hindi naaabot ng panel.

![Ang display panel na may slider para sa laki ng text, mga button ng scale mula 1x hanggang 4x, at layout ng dalawang monitor](images/monitors-display-panel.webp)

### Pag-scale

Ang scale ay kung gaano kalaki iginuguhit ang lahat. Hinahayaan ng Omarchy na ang Hyprland ang pumili ng scale para sa bawat monitor, kaya hindi napipilitang mag-2x ang isang display na mas mababa ang density. Kung hindi mo gusto ang napili, halimbawa sa isang 27" o 32" 4K, baguhin ito:

- Pumili ng scale sa display panel (`Super + Ctrl + D`), o
- Magpalit-palit sa mga pangunahing scale (1x, 1.25x, 1.5x, 2x, 3x, 4x) gamit ang `Super + /` para tumaas at `Super + Alt + /` para bumaba.

Alinman ang piliin mo, ang pagbabago ay nalalapat lamang sa monitor na pinagtutuunan mo, kaya maaaring magkaroon ng kanya-kanyang scale ang isang laptop screen at isang external display.

Ang mga pinili mo sa panel ay nase-save bawat pisikal na monitor sa `~/.local/state/omarchy/monitors/settings`, kaya nananatili ang mga ito pagkatapos mag-reboot at sumusunod sa monitor sa anumang port o dock na susunod mo itong isaksak.

#### Kapag lumalabas na napakalaki ang ilang app

Ang mga GTK at X11 app ang eksepsyon sa pag-scale bawat monitor. Nagbabahagi sila ng iisang scale para sa lahat ng screen, na itinakda ng isang environment variable na tinatawag na `GDK_SCALE`, at nagsisimula silang iguhit para sa isang 2x display hanggang sa pumili ka ng scale sa display panel. Kaya sa isang 1080p o 1440p display ay maaari silang lumabas na napakalaki.

Ang solusyon ay pumili ng 1x para sa monitor na iyon sa panel, pagkatapos ay isara at muling buksan ang mga napakalaking app, dahil ang pagbabago ay umaabot lamang sa mga application na sinimulan pagkatapos nito. (Maaari mong isara ang lahat ng window nang sabay-sabay gamit ang `Ctrl + Alt + Del`!)

Kapag nakapili ka na ng scale, sumusunod ang `GDK_SCALE` sa monitor na may pinakamababang scale, kaya sa dalawang magkaibang screen, lumalabas nang medyo maliit ang mga app na ito sa mas dense na screen sa halip na napakalaki sa isa pa.

### Pagpapalaki o pagpapaliit ng text

Binabago ng pag-scale ng monitor ang laki ng lahat. Kung ang gusto mo lang ay mas malaki o mas maliit na _text_, gamitin ang slider para sa laki ng text sa display panel, o ang command sa likod nito:

```
omarchy display text size 14
```

Tumatanggap iyon ng laki sa pixel sa pagitan ng 9 at 20, at sabay-sabay nitong ginagalaw ang Omarchy shell, mga GTK application, at ang iyong terminal, kaya nananatiling proporsyonal ang buong desktop. Patakbuhin ito nang walang argument para makita kung nasaan ka na, at `omarchy display text size reset` para bumalik sa default. Ang Foot ang nag-iisang nahuhuli: wala itong paraan para i-reload ang config nito, kaya pinapanatili ng mga tumatakbong terminal ang dati nilang laki hanggang sa magbukas ka ng bago.

### Pagkontrol sa brightness

Kinokontrol ang brightness ng monitor gamit ang nakatalagang mga function key para sa pagtaas/pagbaba ng brightness. Pindutin nang matagal ang `Shift` habang pinipindot ang mga ito para pumunta sa maximum o minimum na brightness. Kinokontrol ng mga key ang display na pinagtutuunan mo, kaya inaayos ang mga external monitor sa parehong paraan gaya ng laptop screen, sa pamamagitan man ng kernel backlight na inilalantad ng monitor o sa pamamagitan ng DDC/CI (ang pamantayan para sa pagkontrol ng monitor sa pamamagitan ng cable nito).

### Pag-extend at pag-mirror ng mga laptop display

Kapag nagkonekta ka ng external screen sa iyong laptop, awtomatikong ine-extend ang display. Maaari mong baguhin iyon at gawing pag-mirror sa halip gamit ang _Extend_ | _Mirror_ sa display panel, _Trigger > Hardware_ sa Omarchy menu, o `Super + Ctrl + Alt + Delete`. Lalo itong nakakatulong kung projector ang external screen na iyon, at gusto mong may ipakita habang nagtatrabaho.

Kapag nag-e-extend ka, ang pagsasara ng takip ng laptop ay awtomatikong nagpapatay sa internal screen, at ang pagbubukas ng takip ay nagbubukas muli nito. Maaari mo rin itong kontrolin nang mano-mano gamit ang _Trigger > Hardware_ sa Omarchy menu o `Super + Ctrl + Delete`.

Ang ginagawa ng pagsasara ng takip ay nakadepende sa power at mga screen:

| Sitwasyon | Pagsasara ng takip |
| --- | --- |
| Nakasaksak, may nakakabit na external screen | Nananatiling gising ang laptop, kahit pansamantalang madiskonekta ang external screen |
| Nakasaksak, walang external screen | Nagla-lock ang laptop, pero hindi natutulog |
| Naka-baterya | Nagsu-suspend ang laptop gaya ng dati |

### Pag-aayos ng maraming screen

Iginuguhit ng display panel ang iyong mga screen kung saan sila nakaupo: i-drag ang isa sa tabi ng isa pa para ilipat ito roon, at nase-save ang pagkakaayos kasama ng iba pang setting ng bawat monitor.

Para sa anumang hindi saklaw ng panel, magdagdag ng mga entry na `hl.monitor` sa `~/.config/hypr/monitors.lua`. May kasama ang file na mga halimbawang naka-comment para sa pagpapanatiling nakapatay ng isang monitor, mga mode na hindi inaalok ng panel, 10-bit color, at variable refresh rate, at nasa [dokumentasyon ng Hyprland para sa monitor](https://wiki.hypr.land/Configuring/Basics/Monitors/) ang iba pa. Maaari mo ring tingnan ang [Hyprmon](https://github.com/erans/hyprmon/), kung gusto mo ng TUI na tutulong sa iyo sa pagpoposisyon ng maraming screen.

Hindi kailanman ine-edit ng Omarchy ang `monitors.lua`, at ang mga pinili sa panel ay nangunguna kaysa anumang panuntunan para sa parehong monitor na naroon. Kung mas gusto mong itakda nang buo ang iyong mga monitor sa file na iyon, idagdag ang `omarchy_monitor_panel_settings = false` dito, at ang mga pagbabago ng panel ay tatagal lamang hanggang sa mag-reload ang Hyprland.

### Paglipat sa pagitan ng mga screen

Gumagana ang mga arrow key sa mga monitor na nagbabahagi ng gilid sa iyong layout. Ang mga screen na nagdidikit lamang sa isang sulok, o may puwang sa pagitan, ay hindi magkapitbahay, kaya gamitin ang `Ctrl + Alt + Tab` para makalipat sa pagitan ng mga ito.

| Hotkey | Sa pagitan ng mga monitor |
| --- | --- |
| `Super + Arrow` | Inililipat ang focus sa monitor sa panig na iyon kapag wala nang natitirang window sa direksyong iyon |
| `Super + Shift + Arrow` | Nakikipagpalit sa isang window sa monitor sa panig na iyon |
| `Super + Alt + Arrow` | Inililipat ang window sa isang grupo sa monitor sa panig na iyon |
| `Super + Shift + Ctrl + Arrow` | Inililipat ang window sa monitor sa panig na iyon, sa workspace na ipinapakita nito |
| `Super + Shift + Alt + Arrow` | Inililipat ang workspace sa monitor sa panig na iyon, pinapanatili ang numero nito kung libre iyon |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Inililipat ang focus sa susunod o nakaraang monitor, anuman ang layout |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Nananatili sa monitor na kinaroroonan mo |

### Mga workspace sa bawat monitor

Ang bawat monitor ay may sariling mga workspace 1 hanggang 10, kaya ang `Super + 1` ay palaging nangangahulugang unang workspace ng monitor na kinaroroonan mo.

Kailangan mo lang ang iba pa rito kung nagsusulat ka ng mga [panuntunan sa workspace](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) ng Hyprland o mga panuntunan sa window para sa isang partikular na monitor. Sa likod ng mga eksena, binibilang pa rin ng Hyprland ang mga workspace sa lahat ng monitor: ang iyong laptop screen (o unang monitor) ay nakakakuha ng 1–10, ang susunod na monitor ay 11–20, at iba pa, at pinapanatili ng bawat monitor ang block nito sa bawat pagkakataong isaksak mo ito. Gamitin ang mga numerong iyon sa iyong mga panuntunan, kaya ang workspace 12 ay ang pangalawang workspace ng iyong pangalawang monitor. Inililista ng `~/.local/state/omarchy/monitors/workspaces` kung aling block ang mayroon ang bawat monitor.

### Mga Apple display

Kung gumagamit ka ng Apple display, awtomatiko ring gumagana ang regular na mga key para sa brightness ng keyboard kapag nakatuon ka rito. Ginagawa ito sa pamamagitan ng kernel backlight kapag naglalantad ang display ng isa, at sa pamamagitan ng command na `asdcontrol` kung hindi.

Sa mga Intel machine, kumonekta sa mga Apple display gamit ang isang regular na Thunderbolt cable. Sa ibang machine na walang Thunderbolt, karaniwang kailangan mong gumamit ng [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) para mapagana ito. Ang cable na iyon din ang nagpapaandar nang maaasahan sa mga speaker at webcam ng isang Studio Display.

Kung gumagamit ka ng Apple 6K XDR display, maaari kang makakita ng phantom screen sa iyong listahan ng `hyprctl monitors`. Maaari mo itong patayin gamit ang isang bagay na tulad ng `hl.monitor({ output = "DP-2", disabled = true })` sa `~/.config/hypr/monitors.lua`.

### Aling monitor ang bibilhin

Pinakamahusay ang Omarchy sa isang 2x-capable na retina-class display. Ito ang kailangan mo para makakuha ng magaganda at malinaw na programmer font, at dito ino-optimize ang halos lahat ng bagong premium laptop na may mga high-resolution screen. Sa desktop, nangangahulugan iyon ng isang 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) o isang 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
