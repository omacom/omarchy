# Nabigasyon

Lahat sa Omarchy ay nangyayari sa pamamagitan ng keyboard — _LAHAT-LAHAT!_ Kapag unang nag-start ang system, literal na wala kang magagawa gamit lang ang mouse. Pero maaari mong pindutin ang `Super + Space` para ipakita ang Omarchy Menu at mula rito ay magagawa mo na ang halos lahat.

Pero hindi pa nga nilalayon ang Omarchy menu na maging pangunahing paraan ng pagpapatakbo ng system sa karamihan ng oras. Kaya nating maging mas mabilis kaysa riyan! Lahat ng pinakamahahalagang application ay direktang naka-bind sa indibidwal na mga hotkey. Sinisimulan mo ang terminal gamit ang `Super + Return` at ang browser gamit ang `Super + Shift + Return`. Subukang gawin ang isa pagkatapos ang isa pa, at makikita mo ang mahika ng tiling ng Hyprland sa aktwal na pagkilos:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Pagkatapos ay maaari mong pindutin ang `Super + J` para patung-patungin sila sa ibabaw ng isa't isa sa halip na magkatabi:

 ![navigation-stacked](images/navigation-stacked.webp)

Pindutin ulit ang `Super + J` para ibalik sila sa magkatabing posisyon. Pagkatapos ay subukan ang `Super + Shift + Arrow Right` habang nasa browser para pagpalitin ang mga window.

Ngayon subukan ang `Super + Shift + T` para simulan ang Activity monitor. Lalabas iyon bilang floating window, na may titlebar na maaari mong hilahin para i-drag ito at mga button para i-minimize, i-maximize, i-tile, at isara ito. Bawat floating window ay nagkakaroon nito, nasaan man ito. Maaari mo itong i-tile gamit ang tile button nito o ang `Super + T` (at pindutin ulit iyon para gawin itong floating ulit, dahil walang titlebar ang tiled window). Ngayon pindutin ang `Super + Shift + F` para buksan ang file manager. Magkakaroon ka ng maayos na four-way na setup:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Magna-navigate ka sa pagitan ng mga window na gusto mong maging active gamit ang `Super + Arrow`. Ililipat nito ang focus at ililipat ang cursor sa gitna ng bagong application. Sa gilid ng isang screen, tutuloy ito sa monitor sa panig na iyon.

Kung pipindutin mo ang `Super + Shift + 2`, ililipat mo ang kasalukuyang naka-focus na application sa pangalawang workspace. Ibinabalik ito ng `Super + Shift + 1`. (At ililipat ng `Super + Shift + Alt + 2` ang kasalukuyang naka-focus na application sa pangalawang workspace nang hindi lumilipat dito).

Kapag may higit sa isang monitor, bawat monitor ay may sariling workspace 1 hanggang 10. Pupunta ang `Super + 2` sa pangalawang workspace ng monitor na kinaroroonan mo, at ipinapakita ng top bar ng bawat monitor ang sarili nitong mga workspace at ang ipinapakita nito. Paikot na dumadaan ang `Super + Tab` sa mga workspace sa monitor na kinaroroonan mo. Inililipat ng `Super + Shift + Ctrl + Arrows` ang window na kinaroroonan mo sa monitor sa direksyong iyon, sa workspace na ipinapakita nito, at inililipat ng `Super + Shift + Alt + Arrows` ang workspace na kinaroroonan mo patungo sa monitor sa direksyong iyon, kung saan kukunin nito ang parehong numero kung bakante iyon. Pinananatili ng monitor ang mga workspace nito kapag tinanggal mo ito sa saksak: sumasama ang mga ito sa isa pang screen, na binibilang pagkatapos ng mga mayroon na ito, at bumabalik sa dati nilang mga numero kapag bumalik ang monitor.

Kung pipindutin mo nang matagal ang `Super` at gagamitin ang mouse para mag-click sa isang window, magagawa mong baguhin ang ayos kung saan ito nakapuwesto. Kung pipindutin mo nang matagal ang `Super` at gagamitin ang kanang button sa mouse, malaya mong mababago ang laki ng window.

Isinasara mo ang isang window gamit ang `Super + W` o `Super + Q` (at isinasara ang lahat ng window gamit ang `Ctrl + Alt + Delete`).

Maaari ka ring mag-full screen gamit ang `Super + F` o kahit full-width lang (na pinananatili ang top bar) gamit ang `Super + Alt + F` o full-screen sa loob ng isang window gamit ang `Super + Ctrl + F` (maganda para sa YouTube!).

### Dwindle vs scrolling layout

Ang default layout ng Omarchy ay tinatawag na dwindle. Pinananatili nitong nakikita sa lahat ng oras ang lahat ng window na binubuksan mo sa isang workspace, kahit kailangan pa nitong paliitin ang mga ito.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Pero maaari mo ring piliing gawing scrolling layout ang isang workspace kung saan nakahanay nang magkatabi ang mga window, lampas sa nakikitang gilid ng display. O maaari mo itong gawing floating, kung saan malayang nagpapatong-patong ang mga window at ikaw mismo ang naglalagay sa kanila.

Ang pagpindot sa `Super + L` ay ginagawang floating ang isang workspace, ang pagpindot ulit dito ay ginagawa itong scrolling, at ang pangatlong pagpindot ay ibinabalik ito sa dwindle. Dumadaan ang `Super + Alt + L` sa mga ito sa kabilang direksyon. Ang window na floating na talaga — ang isa na inilabas mo gamit ang `Super + T`, o isang app na palaging bumubukas nang floating — ay mananatiling floating kapag bumalik ang workspace sa tiling. Minamarkahan ng top bar ang workspace na kinaroroonan mo ng layout nito: isang parisukat para sa dwindle, isang tatsulok para sa floating, at isang bilog para sa scrolling. Ang pag-click sa markang iyon ay paikot ding dumadaan sa layout, at ganoon din ang ginagawa ng display key sa mga laptop na mayroon nito.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Ang pagpili ay bawat workspace, at mananatili ito. Kaya maaari mong panatilihin ang workspace 1 sa dwindle para sa pag-browse at ang workspace 2 sa scrolling para sa code, at babalik sila nang ganoon pagkatapos ng restart.

Kung nais mong gamitin ang scrolling layout bilang default, maaari mong itakda iyon sa `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Mga floating workspace

Gumagana ang floating workspace tulad ng tradisyonal na desktop: nagpapatong-patong ang mga window, at ikaw mismo ang naglilipat at nagbabago ng laki ng mga ito. Bawat window ay nagkakaroon ng titlebar sa mga kulay ng theme mo, na may mga button para i-minimize, i-maximize, i-tile, at isara. Mini-minimize din ng `Super + M` ang naka-focus na window. Naghihintay ang minimized window sa dock; i-click ang app nito para ibalik ito. I-click ang isang window para dalhin ito sa harapan. Baguhin ang laki nito mula sa anumang gilid o sulok. I-double-click ang titlebar para i-maximize ang window habang pinananatiling nakikita ang top bar, at ulitin para maibalik ang dati nitong laki. Nilalaktawan ng Chrome at iba pang Chromium-based na browser, ng Disks at Document Viewer ang titlebar at ginagamit ang sarili nilang header sa halip; mini-maximize sila ng `Super + Alt + F`, at mini-minimize sila ng `Super + M`.

Bawat workspace ay may dock, na may mga naka-pin mong app, lahat ng tumatakbo, at isang grid ng bawat app sa likod ng apps button, na binubuksan din ng `Super + Alt + Space` at ng _Apps_ sa Omarchy menu. I-right-click ang isang app sa grid, o pindutin ang `Delete`, para i-uninstall ito. I-click ang isang app para buksan ito, o para dalhin ang window nito sa harapan; i-click ulit para paikot na dumaan sa mga window nito. Ibinabalik lang ng Files ang isang window mula sa workspace na kinaroroonan mo at kung hindi ay bubukas ng bago, at palaging magsisimula ng isa pa ang Terminal at Agent, bagaman mauunang bumalik ang minimized window. Nagbubukas ng bagong window ang middle-click. I-drag ang isang icon sa dock para ilipat ito; ang pag-drag ng tumatakbong app papasok sa pagitan ng iba ay pinananatili ito roon. I-right-click para panatilihin ang isang app sa dock, alisin ito roon, o isara ito. Mananatiling nakalabas ang dock habang walang laman ang workspace, at kapag may window na ang workspace ay magtatago ito hanggang maabot ng pointer ang gilid nito. Ganap itong itinatago ng fullscreen window. I-drag ang apps button patungo sa ibang gilid ng screen para ilipat ang dock roon. I-right-click ito para sa _Position_, para pumili ng gilid, _Layout_, para itakda ang default layout tulad ng ginagawa ng _Appearance > Workspace Layout_, at _Visibility_, para panatilihing palaging nakabukas ang dock, hayaan ang unang app na itago ito, o panatilihin itong palaging nakatago. Itinatakda iyon ng `omarchy dock visibility always` mula sa terminal. Nakatayo nang hubad ang mga icon sa walang laman na workspace, at sa isang glassy na shelf na nagba-blur sa anumang nasa likod nila kapag may window na ang workspace; pinananatili sila ng _Background_ sa parehong menu na _Glassy_ o _Clear_ palagi sa halip, tulad ng ginagawa ng _Appearance > Dock > Dock Background_ at `omarchy dock background glassy`. Nasa ilalim din ng _Appearance > Dock > Dock Position_ ang position, at itinatakda ito ng `omarchy dock position left` mula sa terminal. Malabo ang mga app na pinananatili mo sa dock habang hindi sila tumatakbo. Para i-off ang dock, gamitin ang _Appearance > Dock > Dock Visibility > Disable Dock_ o `omarchy dock visibility off`.

Gumagamit ng default layout ang mga bagong workspace, at anumang hindi mo pa nabibigyan ng sarili nitong layout gamit ang `Super + L`. Ang pagpapalit ng default ay nagre-reset dito ng bawat workspace na walang window, habang pinananatili ng isa na may mga window ang layout na mayroon ito. Ang window na na-minimize sa dock ay binibilang pa rin bilang window sa workspace na iniwan nito. Piliin ito sa ilalim ng _Appearance > Workspace Layout_: Tiling, Floating, o Scrolling. Itinatakda ito ng `omarchy hyprland workspace layout default scrolling` mula sa terminal.

### Pagpapangkat ng mga window

Maaaring ipangkat ang mga window gamit ang `Super + G`. Kapag nasa isang grupo ka na, bawat window na sisimulan mo habang active iyon ay mapapabilang sa grupo. Maaari kang lumipat sa pagitan ng mga nakapangkat na window na ito gamit ang `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` para direktang pumunta sa mga nakapangkat na window ayon sa pagkakasunod-sunod.

Maaari mong ilipat ang isang window palabas ng pagpapangkat gamit ang `Super + Alt + G` o buwagin ang buong grupo sa pamamagitan ng pagpindot ulit sa `Super + G`. Panghuli, maaari mong ilipat ang mga window sa labas ng grupo papasok dito gamit ang `Super + Alt + Arrows`.

### Pag-pop ng mga window

Maaari mong i-pop out ang isang window mula sa allocation ng workspace nito gamit ang `Super + O`. Ipi-pin nito iyon bilang floating window na susunod sa iyo sa anumang workspace na pupuntahan mo. Maganda para sa mga video player at mga katulad nito.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad na workspace

May espesyal na full-size na scratchpad workspace na nag-o-overlay sa anumang workspace na kasalukuyan mong kinaroroonan. Ina-access mo ang nasa loob nito gamit ang `Super + S`, at naglalagay ka ng mga window roon gamit ang `Super + Alt + S`.

Mahusay itong gumagana para sa mga control o terminal na gusto mong gamitin nang mabilis nang hindi umaalis sa kasalukuyang workspace.

### Quake console

Panghuli, may half-height na Quake console na bumababa sa ibabaw ng anumang workspace na kasalukuyan mong kinaroroonan. I-toggle ito gamit ang `Super + the key above Tab` (grave sa mga US layout), at maglagay ng window roon gamit ang `Super + Shift + the key above Tab`.

Sa unang pagkakataong bumukas ito, sinisimulan nito ang default agent mo, o hihilingin sa iyo na pumili ng isa kung wala ka pang napipili. Habang isang window lang ang laman ng console, bumababa ito bilang naka-center na panel sa halip na sakupin ang buong screen. Maglagay ng pangalawang app dito at babalik ito sa buong lapad, para may puwang ang dalawa na magkatabi.

Para ilipat ang isang window mula sa scratchpad o sa console, ipadala ito nang direkta sa ibang workspace gamit ang tulad ng `Super + Shift + 1`.

### Kailangan lang masanay dito!

Kakailanganin ng kaunting panahon para masanay sa pag-navigate sa desktop mo nang ganito, pero kapag nasanay ka na, mahihirapan ka nang bumalik sa tradisyonal na karanasan sa desktop na pinapatakbo ng mouse!
