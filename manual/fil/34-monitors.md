# Mga Monitor

Halos lahat tungkol sa iyong mga screen ay itinatakda sa iisang lugar: ang panel ng display sa bar sa itaas, na binubuksan mo sa pamamagitan ng pag-click sa icon ng display o pagpindot sa `Super + Ctrl + D`. Itinatakda nito ang scale, brightness, resolution, refresh rate, rotation, at posisyon ng bawat monitor, pati na rin ang laki ng text para sa buong desktop. Sakop ng kabanatang ito ang panel, ang mga hotkey na kasama nito, at ang config file para sa ilang bagay na hindi naaabot ng panel.

![Ang panel ng display na may slider ng laki ng text, mga button ng scale mula 1x hanggang 4x, at isang layout ng dalawang monitor](images/monitors-display-panel.webp)

### Pag-scale

Ang scale ay kung gaano kalaki iginuguhit ang lahat. Hinahayaan ng Omarchy na Hyprland ang pumili ng scale para sa bawat monitor, kaya hindi napipilitang mag-2x ang isang display na mas mababa ang density. Kung hindi mo gusto ang napili, halimbawa sa isang 27" o 32" 4K, baguhin ito:

- Pumili ng scale sa panel ng display (`Super + Ctrl + D`), o
- Hakbangin ang mga pangunahing scale (1x, 1.25x, 1.6x, 2x, 3x, 4x) gamit ang `Super + /` para tumaas at `Super + Alt + /` para bumaba.

Alinman ang piliin mo, sa monitor lang na naka-focus sa iyo magkakabisa ang pagbabago, kaya maaaring magkaroon ng sariling scale ang screen ng laptop at ang panlabas na display.

Naka-save ang mga pinili mo sa panel ayon sa bawat pisikal na monitor sa `~/.local/state/omarchy/monitors/settings`, kaya mananatili ang mga ito kahit mag-reboot ka at susundan nito ang monitor sa anumang port o dock na pagsaksakan mo rito sa susunod.

#### Kapag lumalabas na napakalaki ang ilang app

Ang mga GTK at X11 app ang eksepsiyon sa pag-scale ayon sa monitor. Iisa ang scale na ginagamit nila para sa lahat ng screen, na itinatakda ng isang environment variable na tinatawag na `GDK_SCALE`, at sa simula ay iginuguhit sila para sa isang 2x display hanggang sa pumili ka ng scale sa panel ng display. Kaya sa isang 1080p o 1440p display, maaari silang lumabas na napakalaki.

Ang solusyon ay pumili ng 1x para sa monitor na iyon sa panel, pagkatapos ay isara at buksang muli ang mga napakalaking app, dahil umaabot lang ang pagbabago sa mga application na sinimulan pagkatapos nito. (Maaari mong isara ang lahat ng window nang sabay-sabay gamit ang `Ctrl + Alt + Del`!)

Kapag nakapili ka na ng scale, susundin ng `GDK_SCALE` ang monitor na may pinakamababang scale, kaya sa dalawang magkaibang screen, lalabas nang medyo maliit ang mga app na ito sa mas siksik na screen sa halip na napakalaki sa isa pa.

### Pagpapalaki o pagpapaliit ng text

Binabago ng pag-scale ng monitor ang laki ng lahat. Kung _text_ lang ang gusto mong palakihin o paliitin, gamitin ang slider ng laki ng text sa panel ng display, o ang command sa likod nito:

```
omarchy display text size 14
```

Kinakailangan nito ang laki sa pixel sa pagitan ng 9 at 20, at sabay nitong ginagalaw ang Omarchy shell, mga GTK application, at ang iyong terminal, kaya nananatiling proporsyonal ang buong desktop. Patakbuhin ito nang walang argument para makita kung nasaan ka na, at `omarchy display text size reset` para bumalik sa default. Ang Foot ang nag-iisang nahuhuli: wala itong paraan para i-reload ang config nito, kaya mananatili ang lumang laki sa mga tumatakbong terminal hanggang sa magbukas ka ng bago.

### Pagkontrol sa brightness

Kinokontrol ang brightness ng monitor ng mga nakalaang function key para sa pagtaas/pagbaba ng brightness. Pindutin nang matagal ang `Shift` habang pinipindot mo ang mga ito para pumunta sa maximum o minimum na brightness. Kinokontrol ng mga key ang display na naka-focus sa iyo, kaya inaayos ang mga panlabas na monitor sa parehong paraan tulad ng screen ng laptop, alinman sa pamamagitan ng kernel backlight na inilalantad ng monitor o sa pamamagitan ng DDC/CI (ang pamantayan para sa pagkontrol ng monitor sa pamamagitan ng cable nito).

### Pagpapalawak at pag-mirror ng mga display ng laptop

Kapag nagkonekta ka ng panlabas na screen sa iyong laptop, awtomatikong pinapalawak ang display. Maaari mo itong baguhin sa pag-mirror sa halip gamit ang _Extend_ | _Mirror_ sa panel ng display, _Trigger > Hardware_ sa menu ng Omarchy, o `Super + Ctrl + Alt + Delete`. Lalo itong kapaki-pakinabang kung projector ang panlabas na screen na iyon, at gusto mong may ipakita habang nagtatrabaho.

Kapag nagpapalawak ka, awtomatikong namamatay ang panloob na screen kapag isinara mo ang takip ng laptop, at nabubuhay itong muli kapag binuksan mo ang takip. Maaari mo rin itong kontrolin nang manu-mano gamit ang _Trigger > Hardware_ sa menu ng Omarchy o `Super + Ctrl + Delete`.

Depende sa kuryente at mga screen kung ano ang ginagawa ng pagsasara ng takip:

| Sitwasyon | Pagsasara ng takip |
| --- | --- |
| Nakasaksak, may nakakabit na panlabas na screen | Gising pa rin ang laptop, kahit pansamantalang madiskonekta ang panlabas na screen |
| Nakasaksak, walang panlabas na screen | Nagla-lock ang laptop, pero hindi natutulog |
| Nasa baterya | Nagsu-suspend ang laptop gaya ng dati |

### Pag-aayos ng maraming screen

Iginuguhit ng panel ng display ang iyong mga screen kung saan sila nakapuwesto: i-drag ang isa sa gilid ng isa pa para ilipat ito roon, at mase-save ang ayos kasama ng iba pang setting ng bawat monitor.

Para sa anumang hindi sakop ng panel, magdagdag ng mga `hl.monitor` entry sa `~/.config/hypr/monitors.lua`. May kasama nang mga naka-comment na halimbawa ang file para sa pagpapanatiling naka-off ang isang monitor, mga mode na hindi inaalok ng panel, 10-bit color, at variable refresh rate, at nasa [ang dokumentasyon ng monitor ng Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) ang iba pa. Maaari mo ring tingnan ang [Hyprmon](https://github.com/erans/hyprmon/), kung gusto mo ng TUI na tutulong sa iyo sa pagpoposisyon ng maraming screen.

Hindi kailanman ine-edit ng Omarchy ang `monitors.lua`, at nangunguna ang mga pinili sa panel kaysa anumang rule para sa parehong monitor na naroon. Kung mas gusto mong itakda nang buo ang iyong mga monitor sa file na iyon, idagdag ang `omarchy_monitor_panel_settings = false` rito, at tatagal lang ang mga pagbabago ng panel hanggang sa mag-reload ang Hyprland.

### Paglipat sa pagitan ng mga screen

Gumagana ang mga arrow key sa mga monitor na may magkatabing gilid sa iyong layout. Ang mga screen na nagkakadikit lang sa isang sulok, o may puwang sa pagitan, ay hindi magkapitbahay, kaya gamitin ang `Ctrl + Alt + Tab` para makalipat sa pagitan ng mga ito.

| Hotkey | Sa pagitan ng mga monitor |
| --- | --- |
| `Super + Arrow` | Inililipat ang focus sa monitor sa panig na iyon kapag wala nang window na natitira sa direksyong iyon |
| `Super + Shift + Arrow` | Nakikipagpalitan sa isang window sa monitor sa panig na iyon |
| `Super + Alt + Arrow` | Inililipat ang window sa isang grupo sa monitor sa panig na iyon |
| `Super + Shift + Ctrl + Arrow` | Inililipat ang window sa monitor sa panig na iyon, sa workspace na ipinapakita nito |
| `Super + Shift + Alt + Arrow` | Inililipat ang workspace sa monitor sa panig na iyon, pinapanatili ang numero nito kung libre ito |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Inililipat ang focus sa susunod o nakaraang monitor, anuman ang layout |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Mananatili sa monitor na kinaroroonan mo |

### Mga workspace sa bawat monitor

May sariling mga workspace 1 hanggang 10 ang bawat monitor, kaya ang `Super + 1` ay palaging nangangahulugang unang workspace ng monitor na kinaroroonan mo.

Kailangan mo lang ang natitirang bahagi nito kung magsusulat ka ng mga [workspace rule](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) ng Hyprland o mga window rule para sa isang partikular na monitor. Sa likod ng mga eksena, binibilang pa rin ng Hyprland ang mga workspace sa lahat ng monitor: nakakakuha ang screen ng iyong laptop (o unang monitor) ng 1–10, ang susunod na monitor ng 11–20, at iba pa, at pinapanatili ng bawat monitor ang block nito tuwing isasaksak mo ito. Gamitin ang mga numerong iyon sa iyong mga rule, kaya ang workspace 12 ay ang pangalawang workspace ng iyong pangalawang monitor. Inililista ng `~/.local/state/omarchy/monitors/workspaces` kung aling block ang mayroon ang bawat monitor.

### Mga display ng Apple

Kung gumagamit ka ng Apple display, awtomatiko ring gumagana ang mga regular na keyboard brightness key kapag naka-focus ka rito. Ginagawa ito sa pamamagitan ng kernel backlight kapag may inilalantad ang display, at sa pamamagitan ng `asdcontrol` command kung hindi.

Sa mga Intel machine, kumonekta sa mga Apple display gamit ang isang regular na Thunderbolt cable. Sa ibang machine na walang Thunderbolt, karaniwan mong kakailanganing gumamit ng [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) para mapagana ito. Ang cable na iyon din ang nagpapagana nang maaasahan sa mga speaker at webcam ng isang Studio Display.

Kung gumagamit ka ng Apple 6K XDR display, maaari kang makakita ng phantom screen sa iyong `hyprctl monitors` listing. Maaari mo itong i-off gamit ang tulad ng `hl.monitor({ output = "DP-2", disabled = true })` sa `~/.config/hypr/monitors.lua`.

### Aling monitor ang bibilhin

Pinakamahusay ang Omarchy sa isang 2x-capable na retina-class display. Ito ang kailangan mo para makuha ang mga maganda at malinaw na programmer font na iyon, at dito naka-optimize ang halos lahat ng bagong premium laptop na may high-resolution screen. Sa desktop, nangangahulugan iyon ng isang 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) o isang 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
