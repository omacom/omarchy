# Mga Monitor

Halos lahat ng tungkol sa mga screen mo ay nakatakda sa iisang lugar: ang display panel sa top bar, na bubuksan mo sa pag-click sa display icon o pagpindot sa `Super + Ctrl + D`. Itinatakda nito ang scale, liwanag, resolution, refresh rate, pag-ikot, at posisyon ng bawat monitor, pati ang laki ng teksto para sa buong desktop. Saklaw ng kabanatang ito ang panel, ang mga hotkey na kasama nito, at ang config file para sa iilang bagay na hindi naaabot ng panel.

![Ang display panel na may slider ng laki ng teksto, mga button ng scale mula 1x hanggang 4x, at layout ng dalawang monitor](images/monitors-display-panel.webp)

### Pag-scale

Ang scale ay kung gaano kalaki iginuguhit ang lahat. Hinahayaan ng Omarchy ang Hyprland na pumili ng scale para sa bawat monitor, kaya hindi sapilitang ginagawang 2x ang isang display na mas mababa ang density. Kung hindi mo gusto ang napili, sabihin nating sa isang 27" o 32" 4K, palitan ito:

- Pumili ng scale sa display panel (`Super + Ctrl + D`), o
- Hakbangan ang mga pangunahing scale (1x, 1.25x, 1.6x, 2x, 3x, 4x) gamit ang `Super + /` para tumaas at `Super + Alt + /` para bumaba.

Alinman ang piliin, sa monitor lang na naka-focus sa iyo magkakabisa ang pagbabago, kaya maaaring magkaroon ng sariling scale ang screen ng laptop at ang isang external display.

Naka-save ang mga pinili mo sa panel ayon sa pisikal na monitor sa `~/.local/state/omarchy/monitors/settings`, kaya mananatili ang mga ito kahit mag-reboot at susunod ang mga ito sa monitor sa alinmang port o dock ito isaksak sa susunod.

#### Kapag lumalabas na napakalaki ng ilang app

Ang mga GTK at X11 app ang eksepsiyon sa pag-scale ayon sa monitor. Iisa ang scale na ginagamit nila para sa lahat ng screen, na itinatakda ng isang environment variable na tinatawag na `GDK_SCALE`, at sa simula ay iginuguhit sila para sa isang 2x display hanggang pumili ka ng scale sa display panel. Kaya sa isang 1080p o 1440p display ay maaaring lumabas silang napakalaki.

Ang ayos dito ay pumili ng 1x para sa monitor na iyon sa panel, pagkatapos ay isara at buksang muli ang mga napakalaking app, dahil ang mga application lang na sinimulan pagkatapos ng pagbabago ang maaabot nito. (Maaari mong isara ang lahat ng window nang sabay-sabay gamit ang `Ctrl + Alt + Del`!)

Kapag nakapili ka na ng scale, susunod ang `GDK_SCALE` sa monitor na may pinakamababang scale, kaya sa dalawang magkaibang screen, lalabas nang medyo maliit ang mga app na ito sa mas siksik na screen sa halip na napakalaki sa isa pa.

### Pagpapalaki o pagpapaliit ng teksto

Binabago ng pag-scale ng monitor ang laki ng lahat. Kung _teksto_ lang ang gusto mong palakihin o paliitin, gamitin ang slider ng laki ng teksto sa display panel, o ang command sa likod nito:

```
omarchy display text size 14
```

Tumatanggap iyon ng laki sa pixel sa pagitan ng 9 at 20, at sabay nitong ginagalaw ang shell ng Omarchy, mga GTK application, at ang terminal mo, kaya nananatiling proporsiyonal ang buong desktop. Patakbuhin ito nang walang argument para makita kung nasaan ka na, at `omarchy display text size reset` para bumalik sa default. Ang Foot ang nag-iisang nahuhuli: wala itong paraan para i-reload ang config nito, kaya mananatili ang lumang laki sa mga tumatakbong terminal hanggang magbukas ka ng bago.

### Pagkontrol sa liwanag

Kinokontrol ang liwanag ng monitor ng mga nakalaang function key para sa pagtaas/pagbaba ng liwanag. Hawakan ang `Shift` habang pinipindot ang mga ito para pumunta sa pinakamataas o pinakamababang liwanag. Kinokontrol ng mga key ang display na naka-focus sa iyo, kaya ang mga external monitor na nagsasalita ng DDC/CI (ang pamantayan para sa pagkontrol ng monitor sa pamamagitan ng cable nito) ay inaayos sa parehong paraan tulad ng screen ng laptop.

### Pag-extend at pag-mirror ng mga display ng laptop

Kapag nagkonekta ka ng external screen sa laptop mo, awtomatikong mai-extend ang display. Maaari mong palitan iyon at gawing pag-mirror sa halip gamit ang _Extend_ | _Mirror_ sa display panel, _Trigger > Hardware_ sa menu ng Omarchy, o `Super + Ctrl + Alt + Delete`. Lalo itong kapaki-pakinabang kung projector ang external screen na iyon, at gusto mong may ipakita habang nagtatrabaho.

Kapag nag-e-extend ka, awtomatikong mamamatay ang internal screen kapag isinara mo ang takip ng laptop, at mabubuhay itong muli kapag binuksan mo ang takip. Maaari mo rin itong kontrolin nang mano-mano gamit ang _Trigger > Hardware_ sa menu ng Omarchy o `Super + Ctrl + Delete`.

Depende sa kuryente at mga screen kung ano ang ginagawa ng pagsasara ng takip:

| Sitwasyon | Pagsasara ng takip |
| --- | --- |
| Nakasaksak, may nakakabit na external screen | Mananatiling gising ang laptop, kahit sandaling madiskonekta ang external screen |
| Nakasaksak, walang external screen | Magla-lock ang laptop, pero hindi matutulog |
| Nasa baterya | Mag-suspend ang laptop gaya ng dati |

### Pag-aayos ng maraming screen

Iginuguhit ng display panel ang mga screen mo kung nasaan sila: i-drag ang isa sa gilid ng isa pa para ilipat ito roon, at mase-save ang ayos kasama ng iba pang setting ng bawat monitor.

Para sa anumang hindi saklaw ng panel, magdagdag ng mga entry na `hl.monitor` sa `~/.config/hypr/monitors.lua`. Kasama sa file ang mga naka-comment na halimbawa para sa pagpapanatiling nakapatay ng isang monitor, mga mode na hindi inaalok ng panel, 10-bit na kulay, at variable refresh rate, at nasa [dokumentasyon ng Hyprland tungkol sa mga monitor](https://wiki.hypr.land/Configuring/Basics/Monitors/) ang iba pa. Maaari mo ring tingnan ang [Hyprmon](https://github.com/erans/hyprmon/), kung gusto mo ng TUI na tutulong sa iyo sa pagpoposisyon ng maraming screen.

Hindi kailanman ine-edit ng Omarchy ang `monitors.lua`, at mananaig ang mga pinili sa panel kaysa anumang rule para sa parehong monitor sa loob nito. Kung mas gusto mong itakda ang mga monitor mo nang buo sa file na iyon, idagdag ang `omarchy_monitor_panel_settings = false` dito, at tatagal lang ang mga pagbabago ng panel hanggang mag-reload ang Hyprland.

### Paglipat sa pagitan ng mga screen

Gumagana ang mga arrow key sa mga monitor na may magkasamang gilid sa layout mo. Ang mga screen na nagkakadikit lang sa isang sulok, o may pagitan sa pagitan nila, ay hindi magkapitbahay, kaya gamitin ang `Ctrl + Alt + Tab` para makapunta sa pagitan nila.

| Hotkey | Sa pagitan ng mga monitor |
| --- | --- |
| `Super + Arrow` | Inililipat ang focus sa monitor sa gilid na iyon kapag wala nang window na natitira sa direksyong iyon |
| `Super + Shift + Arrow` | Nakikipagpalit sa isang window sa monitor sa gilid na iyon |
| `Super + Alt + Arrow` | Inililipat ang window sa isang grupo sa monitor sa gilid na iyon |
| `Super + Shift + Ctrl + Arrow` | Inililipat ang window sa monitor sa gilid na iyon, sa workspace na ipinapakita nito |
| `Super + Shift + Alt + Arrow` | Inililipat ang workspace sa monitor sa gilid na iyon, pinapanatili ang numero nito kung libre ito |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Inililipat ang focus sa susunod o nakaraang monitor, anuman ang layout |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Mananatili sa monitor na kinaroroonan mo |

### Mga workspace sa bawat monitor

May sariling mga workspace 1 hanggang 10 ang bawat monitor, kaya ang `Super + 1` ay palaging nangangahulugang unang workspace ng monitor na kinaroroonan mo.

Kailangan mo lang ang iba pa rito kung magsusulat ka ng mga [workspace rule](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) ng Hyprland o mga window rule para sa isang partikular na monitor. Sa likod ng mga eksena, binibilang pa rin ng Hyprland ang mga workspace sa lahat ng monitor: makakakuha ang screen ng laptop mo (o unang monitor) ng 1–10, ang susunod na monitor ng 11–20, at iba pa, at pananatilihin ng bawat monitor ang bloke nito tuwing isasaksak mo ito. Gamitin ang mga numerong iyon sa mga rule mo, kaya ang workspace 12 ay pangalawang workspace ng pangalawa mong monitor. Inililista ng `~/.local/state/omarchy/monitors/workspaces` kung aling bloke ang mayroon ang bawat monitor.

### Mga display ng Apple

Kung gumagamit ka ng display ng Apple, awtomatiko ring gagana ang mga regular na keyboard key para sa liwanag kapag naka-focus ka rito. Ginagawa ito sa pamamagitan ng command na `asdcontrol`.

Sa mga Intel machine, kumonekta sa mga display ng Apple gamit ang regular na Thunderbolt cable. Sa ibang machine na walang Thunderbolt, kadalasan ay kailangan mong gumamit ng [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) para mapagana ito. Ang cable na iyon din ang maaasahang nagpapagana sa mga speaker at webcam ng isang Studio Display.

Kung gumagamit ka ng Apple 6K XDR display, maaari kang makakita ng phantom screen sa listahan mo sa `hyprctl monitors`. Maaari mo itong patayin gamit ang tulad ng `hl.monitor({ output = "DP-2", disabled = true })` sa `~/.config/hypr/monitors.lua`.

### Aling monitor ang bibilhin

Pinakamaganda ang Omarchy sa isang 2x-capable na retina-class display. Ito ang kailangan mo para makuha ang magaganda at malinaw na programmer font na iyon, at ito ang pinag-optimize-an ng halos lahat ng bagong premium laptop na may mga high-resolution screen. Sa desktop, nangangahulugan iyon ng isang 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) o isang 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
