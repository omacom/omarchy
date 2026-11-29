# Nabigasyon

Lahat sa Omarchy ay nangyayari sa pamamagitan ng keyboard — _LAHAT-LAHAT!_ Kapag unang nagbukas ang system, literal na wala kang magagawa gamit ang mouse lang. Pero maaari mong pindutin ang `Super + Space` para ilabas ang Omarchy Menu at mula rito, halos lahat ay magagawa mo na.

Pero hindi pa nga nilalayong maging pangunahing paraan ang Omarchy menu para patakbuhin ang system sa karamihan ng oras. Kaya nating maging mas mabilis pa riyan! Lahat ng pinakamahahalagang application ay direktang nakatali sa kani-kanilang hotkey. Sinisimulan mo ang terminal gamit ang `Super + Return` at ang browser gamit ang `Super + Shift + Return`. Subukan mong gawin ang isa pagkatapos ang isa pa, at makikita mo ang mahika ng tiling ng Hyprland na gumagana:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Maaari mong pindutin ang `Super + J` para patung-patungin sila sa ibabaw ng isa't isa sa halip na magkatabi:

 ![navigation-stacked](images/navigation-stacked.webp)

Pindutin ulit ang `Super + J` para ibalik sila sa magkatabing posisyon. Pagkatapos ay subukan ang `Super + Shift + Arrow Right` habang nasa browser para pagpalitin ang mga window.

Ngayon, subukan ang `Super + Shift + T` para simulan ang Activity monitor. Lilitaw iyon bilang floating na window, na may titlebar na panghila rito at mga button para i-minimize, i-maximize, i-tile, at isara ito. Lahat ng floating na window ay nagkakaroon nito, saan man ito naroon. Maaari mo itong i-tile gamit ang tile button nito o ang `Super + T` (at pindutin ulit iyon para gawin ulit itong floating, dahil walang titlebar ang naka-tile na window). Ngayon, pindutin ang `Super + Shift + F` para buksan ang file manager. Magkakaroon ka ng maayos na apatang ayos:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Magna-navigate ka sa pagitan ng mga window na gusto mong maging aktibo gamit ang `Super + Arrow`. Ililipat nito ang focus at ililipat ang cursor sa gitna ng bagong application. Sa gilid ng isang screen, tutuloy ito sa monitor sa panig na iyon.

Kung pipindutin mo ang `Super + Shift + 2`, ililipat mo ang kasalukuyang naka-focus na application sa ikalawang workspace. Ibinabalik ito ng `Super + Shift + 1`. (At ililipat ng `Super + Shift + Alt + 2` ang kasalukuyang naka-focus na application sa ikalawang workspace nang hindi lumilipat papunta roon).

Kapag higit sa isa ang monitor, bawat monitor ay may sarili nitong workspace 1 hanggang 10. Pupunta ang `Super + 2` sa ikalawang workspace ng monitor na kinaroroonan mo, at ipinapakita ng top bar ng bawat monitor ang sarili nitong mga workspace at ang kasalukuyang ipinapakita nito. Paikot na dumaraan ang `Super + Tab` sa mga workspace sa monitor na kinaroroonan mo. Inililipat ng `Super + Shift + Ctrl + Arrows` ang window na kinaroroonan mo papunta sa monitor sa direksyong iyon, sa workspace na ipinapakita nito, at inililipat ng `Super + Shift + Alt + Arrows` ang workspace na kinaroroonan mo papunta sa monitor sa direksyong iyon, kung saan kukunin nito ang parehong numero kung bakante iyon. Pinananatili ng monitor ang mga workspace nito kapag tinanggal mo ito sa saksak: sasama ang mga iyon sa isa pang screen, na binibigyan ng numero pagkatapos ng mga mayroon na ito, at babalik sa dati nilang mga numero kapag bumalik ang monitor.

Kung pipigilin mo ang `Super` at gagamitin ang mouse para mag-click sa isang window, magagawa mong baguhin ang ayos kung saan ito nakapuwesto. Kung pipigilin mo ang `Super` at gagamitin ang kanang button ng mouse, malaya mong mababago ang laki ng window.

Isinasara mo ang isang window gamit ang `Super + W` o `Super + Q` (at isinasara ang lahat ng window gamit ang `Ctrl + Alt + Delete`).

Maaari ka ring mag-full screen gamit ang `Super + F` o kahit full-width lang (na pinananatili ang top bar) gamit ang `Super + Alt + F` o full-screen sa loob ng isang window gamit ang `Super + Ctrl + F` (maganda para sa YouTube!).

### Dwindle kumpara sa scrolling layout

Ang default na layout ng Omarchy ay tinatawag na dwindle. Pinananatili nitong nakikita sa lahat ng oras ang lahat ng window na binubuksan mo sa iisang workspace, kahit kailangan pa nitong paliitin ang mga iyon.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Pero maaari mo ring piliing gawing scrolling layout ang isang workspace kung saan nakahilera ang mga window nang magkatabi, lagpas sa nakikitang gilid ng display. O maaari mo itong gawing floating, kung saan malayang nagpapatong-patong ang mga window at ikaw mismo ang naglalagay sa kanila.

Ang pagpindot sa `Super + L` ay ginagawang floating ang isang workspace, ang pagpindot ulit dito ay ginagawa itong scrolling, at ang ikatlong pagpindot ay ibinabalik ito sa dwindle. Ang `Super + Alt + L` ay dumaraan sa kanila sa kabaligtarang paraan. Ang window na floating na talaga — ang inilabas mo gamit ang `Super + T`, o isang app na palaging bumubukas nang floating — ay mananatiling floating kapag bumalik sa tiling ang workspace. Minamarkahan ng top bar ang workspace na kinaroroonan mo ng layout nito: isang parisukat para sa dwindle, isang tatsulok para sa floating, at isang bilog para sa scrolling. Ang pag-click sa markang iyon ay nagpapalitan din ng layout nang paikot, at ganoon din ang display key sa mga laptop na mayroon nito.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Ang pinili ay kada workspace, at nananatili ito. Kaya maaari mong panatilihin ang workspace 1 sa dwindle para sa pagba-browse at ang workspace 2 sa scrolling para sa code, at babalik sila nang ganoon pagkatapos mag-restart.

Kung gusto mong gamitin ang scrolling layout bilang default, maaari mong itakda iyon sa `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Mga floating na workspace

Gumagana ang floating na workspace tulad ng tradisyonal na desktop: nagpapatong-patong ang mga window, at ikaw mismo ang naglilipat at nagsasaayos ng laki ng mga ito. Bawat window ay nagkakaroon ng titlebar sa mga kulay ng tema mo, na may mga button para i-minimize, i-maximize, i-tile, at isara. Ini-minimize rin ng `Super + M` ang naka-focus na window. Ang naka-minimize na window ay naghihintay sa dock; i-click ang app nito para ibalik ito. I-click ang isang window para dalhin ito sa unahan. Baguhin ang laki nito mula sa anumang gilid o sulok. I-double-click ang titlebar para i-maximize ang window habang pinananatiling nakikita ang top bar, at ulitin ulit para maibalik ang dati nitong laki. Ang Chrome at iba pang browser na batay sa Chromium, ang Disks at ang Document Viewer ay nilalaktawan ang titlebar at gumagamit ng sarili nilang header sa halip; ini-maximize sila ng `Super + Alt + F`, at ini-minimize sila ng `Super + M`.

Bawat workspace ay may dock, na may mga naka-pin mong app, lahat ng tumatakbo, at isang grid ng bawat app sa likod ng apps button, na binubuksan din ng `Super + Alt + Space` at ng _Apps_ sa Omarchy menu. I-right-click ang isang app sa grid, o pindutin ang `Delete`, para i-uninstall ito. I-click ang isang app para buksan ito, o para dalhin sa unahan ang window nito; i-click ulit para paikot na dumaan sa mga window nito. Ang Files ay nagbabalik lang ng window mula sa workspace na kinaroroonan mo at kung hindi ay magbubukas ng bago, at ang Terminal at Agent ay palaging magsisimula ng isa pa, bagaman nauunang bumalik ang naka-minimize na window. Ang middle-click ay magbubukas ng bagong window. I-drag ang isang icon sa kahabaan ng dock para ilipat ito; ang pag-drag sa tumatakbong app papunta sa pagitan ng iba ay mananatili ito roon. I-right-click para panatilihin ang isang app sa dock, alisin ito roon, o i-quit ito. Nananatiling nakalabas ang dock habang walang laman ang isang workspace, at kapag nagkaroon na ng window ang workspace, magtatago ito hanggang maabot ng pointer ang gilid nito. Ang fullscreen na window ay lubos itong itinatago. I-drag ang apps button patungo sa ibang gilid ng screen para ilipat ang dock doon. I-right-click ito para sa _Position_, para pumili ng gilid, _Layout_, para itakda ang default na layout gaya ng ginagawa ng _Appearance > Workspace Layout_, at _Visibility_, para panatilihing laging naka-on ang dock, hayaan ang unang app na itago ito, o panatilihin itong laging nakatago. Itinatakda iyon ng `omarchy dock visibility always` mula sa terminal. Ang posisyon ay nasa ilalim din ng _Appearance > Dock > Dock Position_, at itinatakda ito ng `omarchy dock position left` mula sa terminal. Ang mga app na pinananatili mo sa dock ay kupas habang hindi sila tumatakbo. Para patayin ang dock, gamitin ang _Appearance > Dock > Dock Visibility > Disable Dock_ o ang `omarchy dock visibility off`.

Ang mga bagong workspace, at anumang hindi mo pa nabibigyan ng sarili nitong layout gamit ang `Super + L`, ay gumagamit ng default na layout. Ang pagbabago sa default ay nagre-reset papunta rito sa bawat workspace na walang window, habang ang may mga window dito ay pinananatili ang layout na mayroon ito. Ang window na naka-minimize sa dock ay binibilang pa rin bilang window sa workspace na iniwan nito. Piliin ito sa ilalim ng _Appearance > Workspace Layout_: Tiling, Floating, o Scrolling. Itinatakda ito ng `omarchy hyprland workspace layout default scrolling` mula sa terminal.

### Pagpapangkat ng mga window

Maaaring ipangkat ang mga window gamit ang `Super + G`. Kapag nasa isang grupo ka na, bawat window na sisimulan mo habang aktibo iyon ay mapapabilang sa grupo. Maaari kang lumipat sa pagitan ng mga nakapangkat na window na ito gamit ang `Super + Ctrl + Arrow Left/Right` o ang `Super + Alt + 1/2/3/4` para direktang pumunta sa mga nakapangkat na window ayon sa pagkakasunod-sunod.

Maaari mong ilipat ang isang window palabas ng pagpapangkat gamit ang `Super + Alt + G` o buwagin ang buong grupo sa pamamagitan ng pagpindot ulit sa `Super + G`. Panghuli, maaari mong ilipat ang mga window sa labas ng grupo papasok dito gamit ang `Super + Alt + Arrows`.

### Pag-pop ng mga window

Maaari mong ilabas ang isang window mula sa pagkakatalaga nito sa workspace gamit ang `Super + O`. Ipi-pin nito iyon bilang floating na window na susunod sa iyo sa anumang workspace na pupuntahan mo. Maganda ito para sa mga video player at mga katulad nito.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad workspace

May espesyal na full-size na scratchpad workspace na pumapatong sa anumang workspace na kasalukuyan mong kinaroroonan. Makukuha mo ang naroon gamit ang `Super + S`, at maglalagay ka ng mga window doon gamit ang `Super + Alt + S`.

Maganda itong gamitin para sa mga control o terminal na gusto mong gamitin nang mabilis nang hindi umaalis sa kasalukuyang workspace.

### Quake console

Panghuli, may kalahating-taas na Quake console na bumababa sa ibabaw ng anumang workspace na kasalukuyan mong kinaroroonan. I-toggle ito gamit ang `Super + the key above Tab` (grave sa mga layout na US), at maglagay ng window doon gamit ang `Super + Shift + the key above Tab`.

Sa unang pagbukas nito, sisimulan nito ang default mong agent, o hihilingin nitong pumili ka ng isa kung wala ka pang napipili. Habang iisang window lang ang laman ng console, bumababa ito bilang naka-center na panel sa halip na sumakop sa buong screen. Maglagay ka ng ikalawang app dito at babalik ito sa buong lapad, para may puwang ang dalawa na magkatabi.

Para ilipat ang isang window palabas ng scratchpad o ng console, direktang ipadala ito sa ibang workspace gamit ang tulad ng `Super + Shift + 1`.

### Kailangan lang masanay!

Medyo magtatagal bago ka masanay sa pag-navigate sa desktop mo nang ganito, pero kapag nasanay ka na, mahihirapan ka nang bumalik sa tradisyonal na karanasan sa desktop na pinapatakbo ng mouse!
