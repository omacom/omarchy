# Nabigasyon

Lahat sa Omarchy ay nangyayari sa pamamagitan ng keyboard — _LAHAT!_ Kapag unang nag-start ang system, literal na wala kang magagawa gamit lang ang mouse. Pero maaari mong pindutin ang `Super + Space` para ipakita ang Omarchy Menu at mula rito ay magagawa mo na halos lahat.

Pero ang Omarchy menu ay hindi pa nga nilalayong maging pangunahing paraan ng pagpapatakbo ng system sa karamihan ng oras. Kaya nating maging mas mabilis pa riyan! Lahat ng pinakamahahalagang application ay direktang naka-bind sa mga indibidwal na hotkey. Sinisimulan mo ang terminal gamit ang `Super + Return` at ang browser gamit ang `Super + Shift + Return`. Subukang gawin ang isa pagkatapos ang isa pa, at makikita mo ang mahika ng tiling ng Hyprland sa aktwal:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Pagkatapos ay maaari mong pindutin ang `Super + J` para pagpatung-patungin sila sa ibabaw ng isa't isa sa halip na magkatabi:

 ![navigation-stacked](images/navigation-stacked.webp)

Pindutin ulit ang `Super + J` para ibalik sila sa magkatabing posisyon. Pagkatapos ay subukan ang `Super + Shift + Arrow Right` habang nasa browser para pagpalitin ang mga window.

Ngayon subukan ang `Super + Shift + T` para simulan ang Activity monitor. Lalabas iyon bilang floating na window, na may titlebar na maaari mong paghilahan dito at mga button para i-minimize, i-maximize, at isara ito. Bawat floating na window ay nagkakaroon ng isa, nasaan man ito. Maaari mo itong i-tile gamit ang `Super + T` (at pindutin ulit iyon para gawin ulit itong floating). Ngayon pindutin ang `Super + Shift + F` para buksan ang file manager. Magkakaroon ka ng maayos na four-way na setup:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Mag-navigate ka sa pagitan ng window na gusto mong maging active gamit ang `Super + Arrow`. Papalitan nito ang focus at ililipat ang cursor sa gitna ng bagong application. Sa gilid ng isang screen, tutuloy ito sa monitor sa panig na iyon.

Kung pipindutin mo ang `Super + Shift + 2`, ililipat mo ang kasalukuyang naka-focus na application sa pangalawang workspace. Ibabalik ito ng `Super + Shift + 1`. (At ililipat ng `Super + Shift + Alt + 2` ang kasalukuyang naka-focus na application sa pangalawang workspace nang hindi lumilipat dito).

Kapag higit sa isa ang monitor, bawat monitor ay may sarili nitong mga workspace 1 hanggang 10. Pupunta ang `Super + 2` sa pangalawang workspace ng monitor na kinaroroonan mo, at ipinapakita ng top bar ng bawat monitor ang sarili nitong mga workspace at ang ipinapakita nito. Iniikot ng `Super + Tab` ang mga workspace sa monitor na kinaroroonan mo. Inililipat ng `Super + Shift + Ctrl + Arrows` ang window na kinaroroonan mo sa monitor sa direksyong iyon, sa workspace na ipinapakita nito, at inililipat ng `Super + Shift + Alt + Arrows` ang workspace na kinaroroonan mo sa monitor sa direksyong iyon, kung saan kukunin nito ang parehong numero kung bakante iyon. Pinapanatili ng isang monitor ang mga workspace nito kapag tinanggal mo ito sa pagkakasaksak: sumasama ang mga ito sa isa pang screen, na binibigyan ng numero kasunod ng mga mayroon na ito, at bumabalik sa dati nilang mga numero kapag bumalik ang monitor.

Kung pipindutin mo nang matagal ang `Super` at gagamitin ang mouse para mag-click sa isang window, magagawa mong muling ayusin kung saan ito nakaupo. Kung pipindutin mo nang matagal ang `Super` at gagamitin ang kanang button sa mouse, malaya mong mababago ang laki ng window.

Isinasara mo ang isang window gamit ang `Super + W` o `Super + Q` (at isinasara ang lahat ng window gamit ang `Ctrl + Alt + Delete`).

Maaari ka ring mag-full screen gamit ang `Super + F` o kahit full-width lang (na pinapanatili ang top bar) gamit ang `Super + Alt + F` o full-screen sa loob ng isang window gamit ang `Super + Ctrl + F` (maganda para sa YouTube!).

### Dwindle vs scrolling na layout

Ang default na layout ng Omarchy ay tinatawag na dwindle. Pinapanatili nitong nakikita sa lahat ng oras ang lahat ng window na binubuksan mo sa iisang workspace, kahit kailangan pa nitong paliitin ang mga ito.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Pero maaari mo ring piliing gawing scrolling na layout ang isang workspace kung saan nakahanay nang magkatabi ang mga window, lampas sa nakikitang gilid ng display. O maaari mo itong gawing floating, kung saan malayang nagpapatong-patong ang mga window at ikaw mismo ang naglalagay sa mga ito.

Ang pagpindot sa `Super + L` ay ginagawang floating ang iisang workspace, ang pagpindot ulit dito ay ginagawa itong scrolling, at ang pangatlong pagpindot ay ibinabalik ito sa dwindle. Dadaan ang `Super + Alt + L` sa mga ito sa kabilang direksyon. Ang window na floating na talaga — isa na inilabas mo gamit ang `Super + T`, o isang app na palaging bumubukas nang floating — ay mananatiling floating kapag bumalik sa tiling ang workspace. Minamarkahan ng top bar ang workspace na kinaroroonan mo ng layout nito: isang parisukat para sa dwindle, isang tatsulok para sa floating, at isang bilog para sa scrolling. Iniikot din ng pag-click sa markang iyon ang layout, at ganoon din ang ginagawa ng display key sa mga laptop na mayroon nito.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Ang pagpili ay bawat workspace, at nananatili ito. Kaya maaari mong panatilihin ang workspace 1 sa dwindle para sa pag-browse at ang workspace 2 sa scrolling para sa code, at babalik sila sa ganoong ayos pagkatapos ng restart.

Kung gusto mong gamitin ang scrolling na layout bilang default, maaari mong itakda iyon sa `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Mga floating na workspace

Gumagana ang floating na workspace tulad ng tradisyonal na desktop: nagpapatong-patong ang mga window, at ikaw mismo ang naglilipat at nagpapalaki o nagpapaliit sa mga ito. Bawat window ay nagkakaroon ng titlebar sa mga kulay ng theme mo, na may mga button para i-minimize, i-maximize, at isara. Mini-minimize rin ng `Super + M` ang naka-focus na window. Naghihintay sa dock ang minimized na window; i-click ang app nito para ibalik ito. I-click ang isang window para dalhin ito sa harapan. Baguhin ang laki nito mula sa anumang gilid o sulok. I-double-click ang isang titlebar para i-maximize ang window habang pinapanatiling nakikita ang top bar, at ulitin para maibalik ang dati nitong laki. Nilalaktawan ng Chrome at iba pang browser na nakabatay sa Chromium, ng Disks at ng Document Viewer ang titlebar at sa halip ay ginagamit ang sarili nilang header; mini-maximize sila ng `Super + Alt + F`, at mini-minimize sila ng `Super + M`.

Bawat workspace ay may dock, na may mga naka-pin mong app, lahat ng tumatakbo, at isang grid ng bawat app sa likod ng apps button, na binubuksan din ng `Super + Alt + Space` at ng _Apps_ sa Omarchy menu. I-right-click ang isang app sa grid, o pindutin ang `Delete`, para i-uninstall ito. I-click ang isang app para buksan ito, o para dalhin sa harapan ang window nito; i-click ulit para umikot sa mga window nito. Ibinabalik lang ng Files ang isang window mula sa workspace na kinaroroonan mo at kung hindi ay bubukas ng bago, at palaging nagpapasimula ang Terminal at Agent ng isa pa, bagaman mauunang bumalik ang minimized na window. Nagbubukas ang middle-click ng bagong window. I-drag ang isang icon sa kahabaan ng dock para ilipat ito; ang pag-drag ng tumatakbong app sa gitna ng iba pa ay pinapanatili ito roon. I-right-click para panatilihin ang isang app sa dock, alisin ito, o i-quit ito. Nananatiling nakalabas ang dock habang walang laman ang isang workspace, at kapag nagkaroon na ng window ang workspace ay nagtatago ito hanggang maabot ng pointer ang gilid nito. Ganap itong itinatago ng fullscreen na window. I-drag ang apps button patungo sa ibang gilid ng screen para ilipat ang dock doon. I-right-click ito para sa _Position_, para pumili ng gilid, _Layout_, para itakda ang default na layout gaya ng ginagawa ng _Appearance > Workspace Layout_, at _Visibility_, para panatilihing palaging naka-on ang dock, ipagtago ito sa unang app, o panatilihin itong palaging nakatago. Itinatakda iyon ng `omarchy dock visibility always` mula sa terminal. Nasa ilalim din ng _Appearance > Dock > Dock Position_ ang posisyon, at itinatakda iyon ng `omarchy dock position left` mula sa terminal. Kupas ang mga app na pinapanatili mo sa dock habang hindi sila tumatakbo. Para panatilihin ang dock sa mga floating na workspace lang, gamitin ang _Appearance > Dock > Dock Only on Floating_ o ang `omarchy dock tiling off`.

Ginagamit ng mga bagong workspace, at ng anumang hindi mo pa nabibigyan ng sarili nitong layout gamit ang `Super + L`, ang default na layout. Ang pagpapalit ng default ay nagre-reset dito sa bawat workspace na walang mga window, habang pinapanatili ng workspace na may mga window ang layout na mayroon ito. Ang window na na-minimize sa dock ay binibilang pa rin bilang window sa workspace na iniwan nito. Piliin ito sa ilalim ng _Appearance > Workspace Layout_: Tiling, Floating, o Scrolling. Itinatakda iyon ng `omarchy hyprland workspace layout default scrolling` mula sa terminal.

### Pagpapangkat ng mga window

Maaaring ipangkat ang mga window gamit ang `Super + G`. Kapag nasa isang grupo ka na, bawat window na sisimulan mo habang active iyon ay mapapabilang sa grupo. Maaari kang gumalaw sa pagitan ng mga nakapangkat na window na ito gamit ang `Super + Ctrl + Arrow Left/Right` o ang `Super + Alt + 1/2/3/4` para direktang pumunta sa mga nakapangkat na window ayon sa pagkakasunod-sunod.

Maaari mong ilabas ang isang window mula sa pagpapangkat gamit ang `Super + Alt + G` o buwagin ang buong grupo sa pamamagitan ng pagpindot ulit sa `Super + G`. Panghuli, maaari mong ilipat ang mga window sa labas ng grupo papasok dito gamit ang `Super + Alt + Arrows`.

### Pag-pop ng mga window

Maaari mong i-pop ang isang window palabas sa alokasyon nito sa workspace gamit ang `Super + O`. Ipi-pin nito iyon bilang floating na window na sumusunod sa iyo sa anumang workspace na puntahan mo. Maganda para sa mga video player at mga katulad nito.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad na workspace

May espesyal na full-size na scratchpad na workspace na nagpapatong sa anumang workspace na kasalukuyan mong kinaroroonan. Ina-access mo kung ano ang naroon gamit ang `Super + S`, at naglalagay ka ng mga window doon gamit ang `Super + Alt + S`.

Gumagana ito nang maayos para sa mga control o terminal na gusto mong mabilis na gamitin nang hindi umaalis sa kasalukuyang workspace.

### Quake console

Panghuli, may half-height na Quake console na bumababa sa ibabaw ng anumang workspace na kasalukuyan mong kinaroroonan. I-toggle ito gamit ang `Super + the key above Tab` (grave sa mga US layout), at maglagay ng window doon gamit ang `Super + Shift + the key above Tab`.

Sa unang pagbukas nito, sinisimulan nito ang default agent mo, o hihilingin sa iyong pumili ng isa kung hindi ka pa nakakapili. Habang iisang window lang ang laman ng console, bumababa ito bilang panel na nasa gitna sa halip na sumaklaw sa screen. Maglagay ng pangalawang app dito at babalik ito sa buong lapad, para magkaroon ng puwang ang dalawa na magkatabing umupo.

Para ilipat ang isang window mula sa scratchpad o sa console, direktang ipadala ito sa ibang workspace gamit ang tulad ng `Super + Shift + 1`.

### Masasanay ka rin dito!

Kailangan ng kaunting panahon para masanay sa pag-navigate sa desktop mo nang ganito, pero kapag nasanay ka na, mahihirapan ka nang bumalik sa tradisyonal na karanasang desktop na pinapatakbo ng mouse!
