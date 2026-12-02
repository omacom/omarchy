# Nabigasyon

Lahat sa Omarchy ay nangyayari sa pamamagitan ng keyboard — _LAHAT-LAHAT!_ Kapag unang nag-start ang system, literal na wala kang magagawa gamit lang ang mouse. Pero maaari mong pindutin ang `Super + Space` para ipakita ang Omarchy Menu at mula rito ay magagawa mo na halos lahat.

Pero ang Omarchy menu ay hindi pa nga nilalayon na maging pangunahing paraan ng pagpapatakbo ng system sa karamihan ng oras. Kaya nating maging mas mabilis pa riyan! Lahat ng pinakamahahalagang application ay direktang naka-bind sa mga indibidwal na hotkey. Sinisimulan mo ang terminal gamit ang `Super + Return` at ang browser gamit ang `Super + Shift + Return`. Subukan mong gawin ang isa pagkatapos ang isa pa, at makikita mo ang mahika ng tiling ng Hyprland sa aktwal na pagkilos:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Pagkatapos ay maaari mong pindutin ang `Super + J` para patung-patungin sila sa ibabaw ng isa't isa sa halip na magkatabi:

 ![navigation-stacked](images/navigation-stacked.webp)

Pindutin ulit ang `Super + J` para ibalik sila sa magkatabing posisyon nila. Pagkatapos ay subukan ang `Super + Shift + Arrow Right` habang nasa browser para pagpalitin ang mga window.

Ngayon subukan ang `Super + Shift + T` para simulan ang Activity monitor. Lalabas iyon bilang isang lumulutang na window, na may titlebar na maaari mong hilahin at mga button para i-minimize, i-maximize, i-tile, at isara ito. Bawat lumulutang na window ay nagkakaroon ng isa, nasaan man ito. Maaari mo itong i-tile gamit ang tile button nito o ang `Super + T` (at pindutin ulit iyon para gawin itong lumulutang ulit, dahil walang titlebar ang isang naka-tile na window). Ngayon pindutin ang `Super + Shift + F` para buksan ang file manager. Magkakaroon ka ng maayos na four-way na setup:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Nag-navigate ka sa pagitan ng window na gusto mong maging aktibo gamit ang `Super + Arrow`. Ililipat nito ang focus at ililipat ang cursor sa gitna ng bagong application. Sa gilid ng isang screen, tutuloy ito sa monitor sa panig na iyon.

Kung pipindutin mo ang `Super + Shift + 2`, ililipat mo ang kasalukuyang naka-focus na application papunta sa ikalawang workspace. Ibinabalik ito ng `Super + Shift + 1`. (At ililipat ng `Super + Shift + Alt + 2` ang kasalukuyang naka-focus na application papunta sa ikalawang workspace nang hindi lumilipat papunta rito).

Kapag may higit sa isang monitor, bawat monitor ay may sariling mga workspace 1 hanggang 10. Pumupunta ang `Super + 2` sa ikalawang workspace ng monitor na kinaroroonan mo, at ang top bar ng bawat monitor ay nagpapakita ng sarili nitong mga workspace at ng kasalukuyang ipinapakita nito. Iniikot ng `Super + Tab` ang mga workspace sa monitor na kinaroroonan mo. Inililipat ng `Super + Shift + Ctrl + Arrows` ang window na kinaroroonan mo papunta sa monitor sa direksyong iyon, papunta sa workspace na ipinapakita nito, at inililipat ng `Super + Shift + Alt + Arrows` ang workspace na kinaroroonan mo papunta sa monitor sa direksyong iyon, kung saan kukunin nito ang parehong numero kung bakante iyon. Pinapanatili ng isang monitor ang mga workspace nito kapag tinanggal mo ito sa pagkakasaksak: sumasali ang mga ito sa iba pang screen, na binibilang pagkatapos ng mga mayroon na ito, at bumabalik sa ilalim ng mga dati nilang numero kapag bumalik ang monitor.

Kung hahawakan mo ang `Super` at gagamitin ang mouse para mag-click sa isang window, maaayos mo ulit kung saan ito nakaupo. Kung hahawakan mo ang `Super` at gagamitin ang kanang button sa mouse, malaya mong mai-resize ang window.

Isinasara mo ang isang window gamit ang `Super + W` o `Super + Q` (at isinasara ang lahat ng window gamit ang `Ctrl + Alt + Delete`).

Maaari ka ring mag-full screen gamit ang `Super + F` o kahit full-width lang (na pinapanatili ang top bar) gamit ang `Super + Alt + F` o full-screen sa loob ng isang window gamit ang `Super + Ctrl + F` (maganda para sa YouTube!).

### Dwindle vs scrolling layout

Ang default layout ng Omarchy ay tinatawag na dwindle. Pinapanatili nitong nakikita sa lahat ng oras ang lahat ng window na binubuksan mo sa isang workspace, kahit kailangan pa nitong paliitin ang mga ito.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Pero maaari mo ring piliing gawing scrolling layout ang isang workspace kung saan ang mga window ay nakahilera nang magkatabi, lampas sa nakikitang gilid ng display. O maaari mo itong gawing floating, kung saan malayang nagpapatong-patong ang mga window at ikaw mismo ang naglalagay sa kanila.

Ang pagpindot sa `Super + L` ay ginagawang floating ang isang workspace, ang pagpindot ulit dito ay ginagawa itong scrolling, at ang ikatlong pagpindot ay ibinabalik ito sa dwindle. Ang `Super + Alt + L` ay dumaraan sa kanila sa kabaligtarang direksyon. Ang isang window na lumulutang pa rin — ang isa na inilabas mo gamit ang `Super + T`, o isang app na palaging bumubukas nang lumulutang — ay nananatiling lumulutang kapag bumalik sa tiling ang workspace. Minamarkahan ng top bar ang workspace na kinaroroonan mo ng layout nito: isang parisukat para sa dwindle, isang tatsulok para sa floating, at isang bilog para sa scrolling. Ang pag-click sa markang iyon ay nagpapaikot din sa layout, at gayundin ang display key sa mga laptop na mayroon nito.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Ang pagpili ay bawat workspace, at nananatili ito. Kaya maaari mong panatilihin ang workspace 1 sa dwindle para sa pag-browse at ang workspace 2 sa scrolling para sa code, at babalik sila sa ganoong paraan pagkatapos ng isang restart.

Kung gusto mong gamitin ang scrolling layout bilang default, maaari mong itakda iyon sa `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Mga lumulutang na workspace

Ang isang lumulutang na workspace ay gumagana tulad ng isang tradisyonal na desktop: nagpapatong-patong ang mga window, at ikaw mismo ang naglilipat at nagtatakda ng laki nila. Bawat window ay nagkakaroon ng titlebar sa mga kulay ng theme mo, na may mga button para i-minimize, i-maximize, i-tile, at isara. Ini-minimize din ng `Super + M` ang naka-focus na window. Ang isang naka-minimize na window ay naghihintay sa dock; i-click ang app nito para ibalik ito. Mag-click sa isang window para dalhin ito sa harap. I-resize ito mula sa anumang gilid o sulok. I-double-click ang isang titlebar para i-maximize ang window habang pinapanatiling nakikita ang top bar, at ulit para maibalik ang dati nitong laki. Nilalaktawan ng Chrome at iba pang browser na batay sa Chromium, ng Disks at ng Document Viewer ang titlebar at ginagamit ang sarili nilang header sa halip; ini-maximize sila ng `Super + Alt + F`, at ini-minimize sila ng `Super + M`.

Bawat workspace ay may dock, na may mga naka-pin mong app, lahat ng tumatakbo, at isang grid ng bawat app sa likod ng apps button, na binubuksan din ng `Super + Alt + Space` at ng _Apps_ sa Omarchy menu. I-right-click ang isang app sa grid, o pindutin ang `Delete`, para i-uninstall ito. Mag-click sa isang app para buksan ito, o para dalhin sa harap ang window nito; mag-click ulit para umikot sa mga window nito. Ibinabalik lang ng Files ang isang window mula sa workspace na kinaroroonan mo at kung hindi ay nagbubukas ng bago, at ang Terminal at Agent ay palaging nagsisimula ng isa pa, bagaman ang isang naka-minimize na window ay bumabalik muna. Nagbubukas ang middle-click ng bagong window. I-drag ang isang icon sa kahabaan ng dock para ilipat ito; ang pag-drag sa isang tumatakbong app sa gitna ng iba pa ay pinapanatili ito roon. I-right-click para panatilihin ang isang app sa dock, alisin ito, o isara ito. Nananatiling nakalabas ang dock habang walang laman ang isang workspace, at kapag may window na ang workspace ay nagtatago ito hanggang sa maabot ng pointer ang gilid nito. Ganap itong itinatago ng isang fullscreen na window. I-drag ang apps button patungo sa ibang gilid ng screen para ilipat ang dock doon. I-right-click ito para sa _Position_, para pumili ng gilid, _Layout_, para itakda ang default layout tulad ng ginagawa ng _Appearance > Workspace Layout_, at _Visibility_, para panatilihing palaging nakabukas ang dock, ipagtago ito sa unang app, o panatilihin itong palaging nakatago. Itinatakda iyon ng `omarchy dock visibility always` mula sa isang terminal. Ang mga icon ay nakatayo sa isang mala-salaming shelf na nagba-blur sa anumang nasa likod nila; iniiwan sila ng _Background > Clear_ sa parehong menu na walang ganoon sa halip, tulad ng ginagawa ng _Appearance > Dock > Dock Background > Clear Dock_ at ng `omarchy dock background none`. Ang posisyon ay nasa ilalim din ng _Appearance > Dock > Dock Position_, at itinatakda ito ng `omarchy dock position left` mula sa isang terminal. Ang mga app na pinapanatili mo sa dock ay kupas habang hindi sila tumatakbo. Para patayin ang dock, gamitin ang _Appearance > Dock > Dock Visibility > Disable Dock_ o ang `omarchy dock visibility off`.

Ang mga bagong workspace, at anumang hindi mo pa nabibigyan ng sariling layout gamit ang `Super + L`, ay gumagamit ng default layout. Ang pagbabago sa default ay nagre-reset papunta rito sa bawat workspace na walang mga window, habang ang isang may mga window dito ay pinapanatili ang layout na mayroon ito. Ang isang window na naka-minimize sa dock ay binibilang pa rin bilang isang window sa workspace na iniwan nito. Piliin ito sa ilalim ng _Appearance > Workspace Layout_: Tiling, Floating, o Scrolling. Itinatakda ito ng `omarchy hyprland workspace layout default scrolling` mula sa isang terminal.

### Pagpapangkat ng mga window

Maaaring ipangkat ang mga window gamit ang `Super + G`. Kapag nasa isang grupo ka na, bawat window na sisimulan mo habang aktibo iyon ay mapapabilang sa grupo. Maaari kang lumipat sa pagitan ng mga nakagrupong window na ito gamit ang `Super + Ctrl + Arrow Left/Right` o ang `Super + Alt + 1/2/3/4` para direktang pumunta sa mga nakagrupong window ayon sa pagkakasunud-sunod.

Maaari mong ilipat ang isang window palabas ng pagpapangkat gamit ang `Super + Alt + G` o buwagin ang buong grupo sa pamamagitan ng pagpindot ulit sa `Super + G`. Sa huli, maaari mong ilipat ang mga window sa labas ng grupo papasok dito gamit ang `Super + Alt + Arrows`.

### Paglalabas ng mga window

Maaari mong ilabas ang isang window mula sa alokasyon ng workspace nito gamit ang `Super + O`. Ipi-pin nito iyon bilang isang lumulutang na window na sumusunod sa iyo sa anumang workspace na puntahan mo. Maganda para sa mga video player at mga katulad nito.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad workspace

May isang espesyal na full-size na scratchpad workspace na nagpapatong sa anumang workspace na kasalukuyan mong kinaroroonan. Ina-access mo ang naroon gamit ang `Super + S`, at naglalagay ka ng mga window doon gamit ang `Super + Alt + S`.

Gumagana ito nang maayos para sa mga control o isang terminal na gusto mong mabilis na pag-ugnayan nang hindi umaalis sa kasalukuyang workspace.

### Quake console

Sa huli, may isang half-height na Quake console na bumababa sa ibabaw ng anumang workspace na kasalukuyan mong kinaroroonan. I-toggle ito gamit ang `Super + the key above Tab` (grave sa mga US layout), at maglagay ng window doon gamit ang `Super + Shift + the key above Tab`.

Sa unang pagbukas nito, sinisimulan nito ang default agent mo, o hihilingin sa iyo na pumili ng isa kung hindi ka pa nakakapili. Habang isang window lang ang hawak ng console, bumababa ito bilang isang panel na nasa gitna sa halip na sumasaklaw sa screen. Maglagay ng ikalawang app dito at babalik ito sa buong lapad, para may puwang ang dalawa na magkatabi.

Para ilipat ang isang window palabas ng scratchpad o ng console, ipadala ito nang direkta sa ibang workspace gamit ang tulad ng `Super + Shift + 1`.

### Masasanay ka rin dito!

Medyo magtatagal bago masanay sa pag-navigate sa desktop mo nang ganito, pero kapag nasanay ka na, mahihirapan ka nang bumalik sa isang tradisyonal na karanasan sa desktop na pinapatakbo ng mouse!
