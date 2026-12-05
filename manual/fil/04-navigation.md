# Nabigasyon

Lahat sa Omarchy ay nangyayari sa pamamagitan ng keyboard — _LAHAT-LAHAT!_ Kapag unang nagbukas ang system, makakakuha ka ng walang lamang workspace na may top bar at dock, at maaari mong i-click ang isang app sa dock o ang logo ng Omarchy sa bar. Pero ang mabilis na paraan ay pindutin ang `Super + Space` upang ilabas ang Omarchy Menu, at mula rito ay magagawa mo na halos lahat ng bagay.

Pero ang Omarchy menu ay hindi pa nga nilalayon na maging pangunahing paraan upang patakbuhin ang system sa karamihan ng oras. Mas bibilis pa tayo riyan! Lahat ng pinakamahahalagang application ay direktang nakatali sa mga indibidwal na hotkey. Sinisimulan mo ang terminal gamit ang `Super + Return` at ang browser gamit ang `Super + Shift + Return`. Subukang gawin ang isa pagkatapos ang isa pa, at makikita mo ang mahika ng tiling ng Hyprland na kumikilos:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Maaari mo pagkatapos pindutin ang `Super + J` upang patung-patungin sila sa ibabaw ng isa't isa sa halip na magkatabi:

 ![navigation-stacked](images/navigation-stacked.webp)

Pindutin muli ang `Super + J` upang ibalik sila sa magkatabi nilang posisyon. Pagkatapos ay subukan ang `Super + Shift + Arrow Right` habang nasa browser upang pagpalitin ang mga window.

Ngayon subukan ang `Super + Shift + T` upang simulan ang Activity monitor. Lilitaw iyon bilang isang floating window, na may titlebar na paghihilahan dito at mga button upang i-minimize, i-maximize, i-tile, at isara ito. Bawat floating window ay nakakakuha ng isa, nasaan man ito. Maaari mo itong i-tile gamit ang tile button nito o ang `Super + T` (at pindutin iyon muli upang gawin itong floating muli, dahil ang isang tiled window ay walang titlebar). Ngayon pindutin ang `Super + Shift + F` upang buksan ang file manager. Magkakaroon ka ng maayos na four-way na setup:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Nag-navigate ka sa pagitan ng window na gusto mong maging aktibo gamit ang `Super + Arrow`. Ililipat nito ang focus at ililipat ang cursor sa gitna ng bagong application. Sa gilid ng isang screen, tutuloy ito sa monitor sa panig na iyon.

Kung pipindutin mo ang `Super + Shift + 2`, ililipat mo ang kasalukuyang naka-focus na application sa pangalawang workspace. Ibinabalik ito ng `Super + Shift + 1`. (At ililipat ng `Super + Shift + Alt + 2` ang kasalukuyang naka-focus na application sa pangalawang workspace nang hindi lumilipat dito).

Sa higit sa isang monitor, bawat monitor ay may sariling mga workspace 1 hanggang 10. Pupunta ang `Super + 2` sa pangalawang workspace ng monitor na kinaroroonan mo, at ipinapakita ng top bar ng bawat monitor ang sarili nitong mga workspace at ang kasalukuyang ipinapakita nito. Iniikot ng `Super + Tab` ang mga workspace sa monitor na kinaroroonan mo. Inililipat ng `Super + Shift + Ctrl + Arrows` ang window na kinaroroonan mo sa monitor sa direksyong iyon, sa workspace na ipinapakita nito, at inililipat ng `Super + Shift + Alt + Arrows` ang workspace na kinaroroonan mo sa monitor sa direksyong iyon, kung saan kukunin nito ang parehong numero kung libre ito. Pinapanatili ng isang monitor ang mga workspace nito kapag tinanggal mo ito sa saksak: sumasali sila sa ibang screen, na binibilang pagkatapos ng mga mayroon na ito, at bumabalik sa dati nilang mga numero kapag bumalik ang monitor.

Kung hahawakan mo ang `Super` at gagamitin ang mouse upang mag-click sa isang window, magagawa mong muling ayusin kung saan ito nakaupo. Kung hahawakan mo ang `Super` at gagamitin ang kanang button sa mouse, malaya mong mababago ang laki ng window.

Isinasara mo ang isang window gamit ang `Super + W` o `Super + Q` (at isinasara ang lahat ng window gamit ang `Ctrl + Alt + Delete`).

Maaari ka ring mag-full screen gamit ang `Super + F` o kahit full-width lang (na pinapanatili ang top bar) gamit ang `Super + Alt + F` o full-screen sa loob ng isang window gamit ang `Super + Ctrl + F` (maganda para sa YouTube!).

### Dwindle vs scrolling layout

Ang default layout ng Omarchy ay tinatawag na dwindle. Pinapanatili nitong nakikita sa lahat ng oras ang lahat ng window na bubuksan mo sa isang workspace, kahit kailangan pa nitong paliitin sila.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Pero maaari mo ring piliing gawing scrolling layout ang isang workspace kung saan ang mga window ay nakahanay nang magkatabi, lampas sa nakikitang gilid ng display. O maaari mo itong gawing floating, kung saan malayang nagpapatong-patong ang mga window at ikaw mismo ang naglalagay sa kanila.

Ang pagpindot sa `Super + L` ay ginagawang floating ang isang workspace, ang pagpindot dito muli ay ginagawa itong scrolling, at ang pangatlong pagpindot ay ibinabalik ito sa dwindle. Ang `Super + Alt + L` ay dumadaan sa kanila sa kabaligtarang direksyon. Ang isang window na lumulutang pa rin — isa na inilabas mo gamit ang `Super + T`, o isang app na palaging bumubukas nang floating — ay nananatiling floating kapag bumalik ang workspace sa tiling. Minamarkahan ng top bar ang workspace na kinaroroonan mo ng layout nito: isang parisukat para sa dwindle, isang tatsulok para sa floating, at isang bilog para sa scrolling. Ang pag-click sa markang iyon ay iniikot din ang layout, at gayundin ang ginagawa ng display key sa mga laptop na mayroon nito.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Ang pagpili ay bawat workspace, at nananatili ito. Kaya maaari mong panatilihin ang workspace 1 sa dwindle para sa pagba-browse at ang workspace 2 sa scrolling para sa code, at babalik sila sa ganoong paraan pagkatapos ng isang restart.

Kung nais mong gamitin ang scrolling layout bilang default, maaari mong itakda iyon sa `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Mga floating na workspace

Ang isang floating na workspace ay gumagana tulad ng isang tradisyunal na desktop: nagpapatong-patong ang mga window, at ikaw mismo ang naglilipat at nagpapalit ng laki sa kanila. Bawat window ay nakakakuha ng titlebar sa mga kulay ng iyong theme, na may mga button upang i-minimize, i-maximize, i-tile, at isara. I-minimize din ng `Super + M` ang naka-focus na window. Ang isang naka-minimize na window ay naghihintay sa dock; i-click ang app nito upang ibalik ito. Mag-click ng isang window upang dalhin ito sa harapan. Baguhin ang laki nito mula sa anumang gilid o sulok. Mag-double-click ng isang titlebar upang i-maximize ang window habang pinapanatiling nakikita ang top bar, at muli upang maibalik ang dati nitong laki. Nakakakuha ang Chrome at iba pang browser na nakabase sa Chromium ng parehong titlebar, dahil itinatakda sila ng Omarchy upang gamitin ang system title bar. Ang isang browser na ibinalik mo sa sarili nitong frame ay laktawan ang titlebar at sa halip ay gagamit ng sarili nitong header; i-maximize ito ng `Super + Alt + F`, at i-minimize ito ng `Super + M`.

Bawat workspace ay may dock, kasama ang iyong mga naka-pin na app, lahat ng tumatakbo, at isang grid ng bawat app sa likod ng apps button, na binubuksan din ng `Super + Alt + Space` at ng _Apps_ sa Omarchy menu. Mag-right-click ng isang app sa grid, o pindutin ang `Delete`, upang i-uninstall ito. Mag-click ng isang app upang buksan ito, o upang dalhin ang window nito sa harapan; mag-click muli upang umikot sa mga window nito. Ibinabalik lamang ng Files ang isang window mula sa workspace na kinaroroonan mo at kung hindi ay magbubukas ng bago, at palaging nagsisimula ng isa pa ang Terminal at Agent, bagaman unang bumabalik ang isang naka-minimize na window. Ang middle-click ay magbubukas ng bagong window. I-drag ang isang icon sa kahabaan ng dock upang ilipat ito; ang pag-drag ng isang tumatakbong app sa gitna ng iba ay pinapanatili ito roon. Mag-right-click upang panatilihin ang isang app sa dock, alisin ito roon, o isara ito. Nananatiling nakalabas ang dock habang walang laman ang isang workspace, at kapag may window na ang workspace ay nagtatago ito hanggang sa maabot ng pointer ang gilid nito. Ganap itong itinatago ng isang fullscreen na window. I-drag ang apps button patungo sa ibang gilid ng screen upang ilipat ang dock roon. Mag-right-click dito para sa _Position_, upang pumili ng gilid, _Layout_, upang itakda ang default layout tulad ng ginagawa ng _Appearance > Workspace Layout_, at _Visibility_, upang panatilihing palaging naka-on ang dock, patagoin ito sa unang app, o panatilihin itong palaging nakatago. Itinatakda iyon ng `omarchy dock visibility always` mula sa isang terminal. Ang mga icon ay nakatayo nang mag-isa sa isang walang lamang workspace, at sa isang glassy na shelf na nagpapalabo ng anumang nasa likod nila kapag may window na ang workspace; pinapanatili sila ng _Background_ sa parehong menu na _Glassy_ o _Clear_ palagi sa halip, tulad ng ginagawa ng _Appearance > Dock > Dock Background_ at ng `omarchy dock background glassy`. Ang posisyon ay nasa ilalim din ng _Appearance > Dock > Dock Position_, at itinatakda ito ng `omarchy dock position left` mula sa isang terminal. Ang mga app na pinapanatili mo sa dock ay kumukupas habang hindi sila tumatakbo. Upang patayin ang dock, gamitin ang _Appearance > Dock > Dock Visibility > Disable Dock_ o ang `omarchy dock visibility off`.

Ang mga bagong workspace, at anumang hindi mo pa nabibigyan ng sarili nilang layout gamit ang `Super + L`, ay gumagamit ng default layout. Ang pagpapalit ng default ay nagre-reset dito ng bawat workspace na walang window, habang ang isa na may mga window ay pinapanatili ang layout na mayroon ito. Ang isang window na naka-minimize sa dock ay binibilang pa rin bilang isang window sa workspace na iniwan nito. Piliin ito sa ilalim ng _Appearance > Workspace Layout_: Tiling, Floating, o Scrolling. Itinatakda ito ng `omarchy hyprland workspace layout default scrolling` mula sa isang terminal.

### Pagpapangkat ng mga window

Maaaring ipangkat ang mga window gamit ang `Super + G`. Kapag nasa isang grupo ka na, bawat window na sisimulan mo habang aktibo iyon ay mapapabilang sa grupo. Maaari kang gumalaw sa pagitan ng mga nakapangkat na window na ito gamit ang `Super + Ctrl + Arrow Left/Right` o ang `Super + Alt + 1/2/3/4` upang direktang pumunta sa mga nakapangkat na window nang magkakasunod.

Maaari mong ilipat ang isang window palabas ng pagpapangkat gamit ang `Super + Alt + G` o buwagin ang buong grupo sa pamamagitan ng pagpindot muli sa `Super + G`. Panghuli, maaari mong ilipat ang mga window sa labas ng grupo papasok dito gamit ang `Super + Alt + Arrows`.

### Pag-pop ng mga window

Maaari mong i-pop out ang isang window mula sa alokasyon nito sa workspace gamit ang `Super + O`. Ipi-pin nito ito bilang isang floating window na sumusunod sa iyo sa anumang workspace na puntahan mo. Mahusay para sa mga video player at mga katulad nito.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad na workspace

May isang espesyal na full-size na scratchpad workspace na nag-o-overlay sa anumang workspace na kasalukuyan mong kinaroroonan. Ina-access mo ang nasa loob nito gamit ang `Super + S`, at inilalagay mo ang mga window roon gamit ang `Super + Alt + S`.

Mahusay itong gumagana para sa mga control o isang terminal na gusto mong gamitin nang mabilis nang hindi umaalis sa kasalukuyang workspace.

### Quake console

Panghuli, may isang kalahating-taas na Quake console na bumababa sa ibabaw ng anumang workspace na kasalukuyan mong kinaroroonan. I-toggle ito gamit ang `Super + the key above Tab` (grave sa mga US layout), at maglagay ng window roon gamit ang `Super + Shift + the key above Tab`.

Sa unang pagkakataong bumukas ito, sinisimulan nito ang iyong default agent, o hihilingin sa iyo na pumili ng isa kung hindi ka pa nakakapili. Habang isang window lamang ang hawak ng console, bumababa ito bilang isang naka-gitnang panel sa halip na sumaklaw sa screen. Maglagay ng pangalawang app dito at babalik ito sa buong lapad, upang may puwang ang dalawa na magkatabi.

Upang ilipat ang isang window mula sa scratchpad o sa console, ipadala ito nang direkta sa ibang workspace gamit ang isang bagay tulad ng `Super + Shift + 1`.

### Kailangan ng kaunting pagsasanay!

Medyo magtatagal bago masanay sa pag-navigate sa iyong desktop nang ganito, pero kapag nasanay ka na, mahihirapan ka nang bumalik sa isang tradisyunal na karanasan sa desktop na pinapatakbo ng mouse!
