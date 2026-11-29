# Nabigasyon

Lahat sa Omarchy ay nangyayari sa pamamagitan ng keyboard — _LAHAT!_ Kapag unang nagbukas ang system, literal na wala kang magagawa gamit lang ang mouse. Pero maaari mong pindutin ang `Super + Space` para ipakita ang Omarchy Menu at mula rito ay magagawa mo na halos lahat.

Pero ang menu ng Omarchy ay hindi man lang nilalayong maging pangunahing paraan ng pagpapatakbo ng system sa karamihan ng oras. Kaya nating maging mas mabilis kaysa riyan! Lahat ng pinakamahahalagang application ay direktang nakatali sa indibidwal na mga hotkey. Sinisimulan mo ang terminal gamit ang `Super + Return` at ang browser gamit ang `Super + Shift + Return`. Subukang gawin ang isa pagkatapos ang isa pa, at makikita mo ang mahika ng tiling ng Hyprland habang kumikilos ito:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Pagkatapos ay maaari mong pindutin ang `Super + J` para pagpatung-patungin sila sa ibabaw ng isa't isa sa halip na magkatabi:

 ![navigation-stacked](images/navigation-stacked.webp)

Pindutin ulit ang `Super + J` para ibalik sila sa kanilang magkatabing posisyon. Pagkatapos ay subukan ang `Super + Shift + Arrow Right` habang nasa browser para pagpalitin ang mga window.

Ngayon subukan ang `Super + Shift + T` para simulan ang Activity monitor. Lalabas iyon bilang isang floating window, na may titlebar na maaari mong hatakin para i-drag ito at mga button para i-minimize, i-maximize, i-tile, at isara ito. Bawat floating window ay nagkakaroon ng isa, nasaan man ito. Maaari mo itong i-tile gamit ang tile button nito o ang `Super + T` (at pindutin ulit iyon para gawin ulit itong floating, dahil walang titlebar ang isang tiled window). Ngayon pindutin ang `Super + Shift + F` para buksan ang file manager. Magkakaroon ka ng maayos na four-way setup:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Magna-navigate ka sa pagitan ng window na gusto mong maging aktibo gamit ang `Super + Arrow`. Lilipat nito ang focus at ililipat ang cursor sa gitna ng bagong application. Sa gilid ng isang screen, nagpapatuloy ito sa monitor sa panig na iyon.

Kung pipindutin mo ang `Super + Shift + 2`, ililipat mo ang kasalukuyang naka-focus na application sa pangalawang workspace. Ibinabalik ito ng `Super + Shift + 1`. (At ililipat ng `Super + Shift + Alt + 2` ang kasalukuyang naka-focus na application sa pangalawang workspace nang hindi lumilipat dito).

Kapag may higit sa isang monitor, bawat monitor ay may sariling workspaces 1 hanggang 10. Ang `Super + 2` ay pumupunta sa pangalawang workspace ng monitor na kinaroroonan mo, at ang top bar ng bawat monitor ay nagpapakita ng sarili nitong mga workspace at ng ipinapakita nito. Ang `Super + Tab` ay nagpapalit-palit sa mga workspace sa monitor na kinaroroonan mo. Ang `Super + Shift + Ctrl + Arrows` ay naglilipat sa window na kinaroroonan mo sa monitor sa direksyong iyon, sa workspace na ipinapakita nito, at ang `Super + Shift + Alt + Arrows` ay naglilipat sa workspace na kinaroroonan mo sa monitor sa direksyong iyon, kung saan kinukuha nito ang parehong numero kung bakante iyon. Pinananatili ng isang monitor ang mga workspace nito kapag tinanggal mo ito sa saksakan: sumasali sila sa ibang screen, na binibilang pagkatapos ng mga mayroon na ito, at bumabalik sa ilalim ng kanilang lumang mga numero kapag bumalik ang monitor.

Kung hahawakan mo ang `Super` at gagamitin ang mouse para mag-click sa isang window, magagawa mong muling ayusin kung saan ito nakaupo. Kung hahawakan mo ang `Super` at gagamitin ang kanang button sa mouse, malaya mong mababago ang laki ng window.

Isinasara mo ang isang window gamit ang `Super + W` o `Super + Q` (at isinasara ang lahat ng window gamit ang `Ctrl + Alt + Delete`).

Maaari ka ring mag-full screen gamit ang `Super + F` o kahit full-width lang (na pinananatili ang top bar) gamit ang `Super + Alt + F` o full-screen sa loob ng isang window gamit ang `Super + Ctrl + F` (maganda para sa YouTube!).

### Dwindle vs scrolling layout

Ang default layout ng Omarchy ay tinatawag na dwindle. Pinananatili nitong nakikita sa lahat ng oras ang lahat ng window na binubuksan mo sa isang workspace, kahit pa kailangan nitong paliitin sila.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Pero maaari mo ring piliing gawing scrolling layout ang isang workspace kung saan ang mga window ay nakahilera nang magkatabi, lampas sa nakikitang gilid ng display. O maaari mo itong gawing floating, kung saan malayang nagpapatong-patong ang mga window at ikaw mismo ang naglalagay sa kanila.

Ang pagpindot sa `Super + L` ay ginagawang floating ang isang workspace, ang pagpindot ulit dito ay ginagawa itong scrolling, at ang pangatlong pagpindot ay ibinabalik ito sa dwindle. Ang `Super + Alt + L` ay dumaraan sa kanila sa kabaligtarang paraan. Ang isang window na lumulutang pa rin — isa na inilabas mo gamit ang `Super + T`, o isang app na palaging nagbubukas nang floating — ay nananatiling floating kapag bumalik ang workspace sa tiling. Minamarkahan ng top bar ang workspace na kinaroroonan mo ng layout nito: isang parisukat para sa dwindle, isang tatsulok para sa floating, at isang bilog para sa scrolling. Ang pag-click sa markang iyon ay nagpapalit-palit din sa layout, at gayundin ang display key sa mga laptop na mayroon nito.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Ang pagpili ay bawat workspace, at nananatili ito. Kaya maaari mong panatilihin ang workspace 1 sa dwindle para sa pagba-browse at ang workspace 2 sa scrolling para sa code, at babalik sila sa ganoong paraan pagkatapos ng isang restart.

Kung nais mong gamitin ang scrolling layout bilang default, maaari mong itakda iyan sa `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Mga floating workspace

Ang isang floating workspace ay gumagana tulad ng isang tradisyonal na desktop: nagpapatong-patong ang mga window, at ikaw mismo ang naglilipat at nagsusukat sa kanila. Bawat window ay nagkakaroon ng titlebar sa mga kulay ng iyong theme, na may mga button para i-minimize, i-maximize, i-tile, at isara. Ang `Super + M` ay nagmi-minimize din sa naka-focus na window. Ang isang naka-minimize na window ay naghihintay sa dock; i-click ang app nito para ibalik ito. I-click ang isang window para dalhin ito sa harap. Baguhin ang laki nito mula sa anumang gilid o sulok. I-double-click ang isang titlebar para i-maximize ang window habang pinananatiling nakikita ang top bar, at ulitin para maibalik ang lumang laki nito. Ang Chrome at iba pang browser na nakabatay sa Chromium, ang Disks at Document Viewer ay lumalaktaw sa titlebar at gumagamit ng sarili nilang header sa halip; ang `Super + Alt + F` ay nagma-maximize sa kanila, at ang `Super + M` ay nagmi-minimize sa kanila.

Bawat workspace ay may dock, kasama ang iyong mga naka-pin na app, lahat ng tumatakbo, at isang grid ng bawat app sa likod ng apps button, na binubuksan din ng `Super + Alt + Space` at ng _Apps_ sa menu ng Omarchy. Mag-right-click sa isang app sa grid, o pindutin ang `Delete`, para i-uninstall ito. I-click ang isang app para buksan ito, o para dalhin ang window nito sa harap; mag-click ulit para magpalit-palit sa mga window nito. Ang Files ay nagbabalik lang ng isang window mula sa workspace na kinaroroonan mo at kung hindi ay nagbubukas ng bago, at ang Terminal at Agent ay palaging nagsisimula ng isa pa, bagaman nauunang bumalik ang isang naka-minimize na window. Ang middle-click ay nagbubukas ng bagong window. I-drag ang isang icon sa dock para ilipat ito; ang pag-drag sa isang tumatakbong app papunta sa gitna ng iba ay pinananatili ito roon. Mag-right-click para panatilihin ang isang app sa dock, alisin ito roon, o isara ito. Nananatiling nakalabas ang dock habang walang laman ang isang workspace, at kapag nagkaroon na ng window ang workspace ay nagtatago ito hanggang sa maabot ng pointer ang gilid nito. Ang isang fullscreen window ay tuluyan itong itinatago. I-drag ang apps button patungo sa ibang gilid ng screen para ilipat ang dock roon. Mag-right-click dito para sa _Position_, para pumili ng gilid, _Layout_, para itakda ang default layout gaya ng ginagawa ng _Appearance > Workspace Layout_, at _Visibility_, para panatilihing palaging nakabukas ang dock, hayaan ang unang app na itago ito, o panatilihin itong palaging nakatago. Itinatakda iyon ng `omarchy dock visibility always` mula sa isang terminal. Ang posisyon ay nasa ilalim din ng _Appearance > Dock > Dock Position_, at itinatakda ito ng `omarchy dock position left` mula sa isang terminal. Ang mga app na pinananatili mo sa dock ay malabo habang hindi sila tumatakbo. Para panatilihin ang dock sa mga floating workspace lang, gamitin ang _Appearance > Dock > Dock Only on Floating_ o ang `omarchy dock tiling off`.

Ang mga bagong workspace, at anumang hindi mo pa nabibigyan ng sarili nilang layout gamit ang `Super + L`, ay gumagamit ng default layout. Ang pagbabago sa default ay nagre-reset sa bawat workspace na walang mga window dito, habang ang isa na may mga window dito ay pinananatili ang layout na mayroon ito. Ang isang window na naka-minimize sa dock ay binibilang pa rin bilang isang window sa workspace na iniwan nito. Piliin ito sa ilalim ng _Appearance > Workspace Layout_: Tiling, Floating, o Scrolling. Itinatakda ito ng `omarchy hyprland workspace layout default scrolling` mula sa isang terminal.

### Pagpapangkat ng mga window

Maaaring ipangkat ang mga window gamit ang `Super + G`. Kapag nasa isang grupo ka na, bawat window na sisimulan mo habang aktibo iyon ay mapapabilang sa grupo. Maaari kang lumipat sa pagitan ng mga nakapangkat na window na ito gamit ang `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` para direktang pumunta sa mga nakapangkat na window nang magkakasunod.

Maaari mong ilipat ang isang window palabas ng pagpapangkat gamit ang `Super + Alt + G` o buwagin ang buong grupo sa pamamagitan ng pagpindot ulit sa `Super + G`. Sa huli, maaari mong ilipat ang mga window sa labas ng grupo papasok dito gamit ang `Super + Alt + Arrows`.

### Paglalabas ng mga window

Maaari mong ilabas ang isang window mula sa alokasyon nito sa workspace gamit ang `Super + O`. Ipi-pin nito iyon bilang isang floating window na sumusunod sa iyo sa anumang workspace na puntahan mo. Mahusay para sa mga video player at katulad nito.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad workspace

Mayroong isang espesyal na full-size scratchpad workspace na nagpapatong sa anumang workspace na kasalukuyan mong kinaroroonan. Ina-access mo ang naroon gamit ang `Super + S`, at naglalagay ka ng mga window roon gamit ang `Super + Alt + S`.

Gumagana ito nang mahusay para sa mga control o isang terminal na gusto mong makipag-ugnayan nang mabilis nang hindi umaalis sa kasalukuyang workspace.

### Quake console

Sa huli, mayroong isang half-height Quake console na bumababa sa ibabaw ng anumang workspace na kasalukuyan mong kinaroroonan. I-toggle ito gamit ang `Super + the key above Tab` (grave sa mga layout ng US), at maglagay ng window roon gamit ang `Super + Shift + the key above Tab`.

Sa unang pagkakataon na magbukas ito, sinisimulan nito ang iyong default agent, o hihilingin sa iyo na pumili ng isa kung hindi ka pa nakakapili. Habang isang window lang ang hawak ng console, bumababa ito bilang isang panel na nakagitna sa halip na sumasaklaw sa screen. Maglagay ng pangalawang app dito at babalik ito sa buong lapad, para magkaroon ng puwang ang dalawa na maupo nang magkatabi.

Para ilipat ang isang window palabas ng scratchpad o ng console, direktang ipadala ito sa ibang workspace gamit ang isang bagay tulad ng `Super + Shift + 1`.

### Kailangan ng kaunting pagsasanay!

Kailangan ng kaunting panahon para masanay sa pag-navigate sa iyong desktop nang ganito, pero kapag nasanay ka na, mahihirapan ka nang bumalik sa isang tradisyonal na karanasang desktop na pinapatakbo ng mouse!
