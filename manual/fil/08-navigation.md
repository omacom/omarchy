# Mga Window at Workspace

Ang Omarchy ay isang tiling na desktop: kusang inaayos ng mga window ang kanilang mga sarili para punan ang screen sa halip na magpatong-patong, at lumilipat ka sa pagitan nila, at sa pagitan ng mga workspace (mga virtual na desktop), mula sa keyboard. Lahat sa Omarchy ay nangyayari sa pamamagitan ng keyboard. _LAHAT!_

Kapag unang nag-start ang system, makakakuha ka ng isang bakanteng workspace na may top bar at dock, at maaari mong i-click ang isang app sa dock o ang logo ng Omarchy sa top bar. Pero ang mabilis na paraan ay pindutin ang `Super + Space` para ipakita ang menu ng Omarchy, at mula rito ay magagawa mo na halos lahat.

![Isang bakanteng workspace na may top bar sa itaas at dock ng mga naka-pin na app sa ibaba](images/navigation-dock.webp)

Pero hindi man lang layunin ng menu ng Omarchy na maging pangunahing paraan ng pagpapatakbo ng system sa karamihan ng oras. Mas bibilis ka pa riyan! Lahat ng pinakamahahalagang app ay direktang naka-bind sa kani-kaniyang hotkey. Sinisimulan mo ang terminal gamit ang `Super + Return` at ang isang browser gamit ang `Super + Shift + Return`. Subukan mong gawin ang isa pagkatapos ang isa pa, at makikita mo ang mahika ng tiling ng Hyprland sa aksyon:

![Isang browser at isang terminal na naka-tile nang magkatabi](images/navigation-browser-terminal.webp)

Pagkatapos ay maaari mong pindutin ang `Super + J` para pagpatungin sila sa halip na pagtabihin:

![Ang browser na nakapatong sa terminal](images/navigation-stacked.webp)

Pindutin ulit ang `Super + J` para ibalik sila sa magkatabing posisyon. Pagkatapos ay subukan ang `Super + Shift + Arrow Right` habang nasa browser ka para pagpalitin ang mga window.

Ngayon subukan ang `Super + Shift + T` para simulan ang Activity Monitor. Lalabas iyon bilang isang floating na window, na may titlebar na maaari mong hilahin at mga button para i-minimize, i-maximize, i-tile, at isara ito. Bawat floating na window ay nagkakaroon nito, nasaan man ito. Maaari mo itong i-tile gamit ang tile button nito o ang `Super + T` (at pindutin ulit iyon para gawin itong floating ulit, dahil walang titlebar ang isang naka-tile na window). Ngayon pindutin ang `Super + Shift + F` para buksan ang file manager. Magkakaroon ka ng maayos na apat na hati:

![Apat na naka-tile na window: browser, terminal, activity monitor, at file manager](images/navigation-fourway-tiling.webp)

### Paglipat-lipat

Ito ang mga hotkey na gagamitin mo buong araw. Ang buong listahan ay nasa [mga hotkey](10-hotkeys.md), at ipinapakita ito ng `Super + K` sa screen.

| Hotkey | Gamit |
| --- | --- |
| `Super + Arrow` | Ilipat ang focus sa window sa direksyong iyon. Lilipat ang cursor sa gitna nito, at sa gilid ng isang screen, magpapatuloy ang focus sa monitor sa panig na iyon |
| `Super + Shift + Arrow` | Ipagpalit ang window sa isa sa direksyong iyon |
| `Super + 2` | Pumunta sa pangalawang workspace |
| `Super + Shift + 2` | Ilipat ang naka-focus na window sa pangalawang workspace (ibinabalik ito ng `Super + Shift + 1`) |
| `Super + Shift + Alt + 2` | Ilipat ang naka-focus na window sa pangalawang workspace nang hindi lumilipat dito |
| `Super + W` o `Super + Q` | Isara ang window |
| `Ctrl + Alt + Delete` | Isara ang lahat ng window |
| `Super + F` | Full screen |
| `Super + Alt + F` | Buong lapad, habang nananatili ang top bar |
| `Super + Ctrl + F` | Full screen sa loob ng window (maganda para sa YouTube!) |

Kung hahawakan mo ang `Super` at gagamitin ang mouse para i-click ang isang window, magagawa mong muling ayusin kung saan ito nakaupo. Kung hahawakan mo ang `Super` at gagamitin ang kanang button sa mouse, malaya mong mababago ang laki ng window.

### Higit sa isang monitor

Sa higit sa isang monitor, bawat monitor ay may sariling mga workspace 1 hanggang 10, at ipinapakita ng top bar ng bawat monitor ang sarili nitong mga workspace at ang kasalukuyang ipinapakita nito.

- Pumupunta ang `Super + 2` sa pangalawang workspace ng monitor na kinaroroonan mo.
- Iniikot ng `Super + Tab` ang mga workspace sa monitor na kinaroroonan mo.
- Inililipat ng `Super + Shift + Ctrl + Arrows` ang window na kinaroroonan mo sa monitor sa direksyong iyon, sa workspace na ipinapakita nito.
- Inililipat ng `Super + Shift + Alt + Arrows` ang workspace na kinaroroonan mo sa monitor sa direksyong iyon, kung saan kukunin nito ang parehong numero kung bakante ito.

Pinapanatili ng isang monitor ang mga workspace nito kapag tinanggal mo ito sa pagkakasaksak: sasama ang mga ito sa iba pang screen, na binibilang pagkatapos ng mga mayroon na ito, at babalik sa dati nilang mga numero kapag bumalik ang monitor.

### Dwindle laban sa scrolling na layout

Ang default na layout ng Omarchy ay tinatawag na dwindle. Pinapanatili nitong nakikita sa lahat ng oras ang lahat ng window na bubuksan mo sa iisang workspace, kahit kailangan pa nitong paliitin ang mga ito.

![Ang dwindle na layout na may tatlong window na naghahati sa iisang workspace](images/navigation-dwindle-layout.webp)

Pero maaari mo ring piliing gawing scrolling na layout ang isang workspace kung saan nakahilera ang mga window nang magkatabi, lampas sa nakikitang gilid ng display. O maaari mo itong gawing floating, kung saan malayang nagpapatong-patong ang mga window at ikaw mismo ang naglalagay sa kanila.

![Ang scrolling na layout na may dalawang window na buong taas at isang paunawang nakatakda sa scrolling ang layout ng workspace](images/navigation-scrolling-layout.webp)

Ang pagpindot sa `Super + L` ay ginagawang floating ang iisang workspace, ang muling pagpindot dito ay ginagawa itong scrolling, at ang pangatlong pagpindot ay ibinabalik ito sa dwindle. Dadaan ang `Super + Alt + L` sa mga ito sa kabaligtarang direksyon.

Minamarkahan ng top bar ang workspace na kinaroroonan mo gamit ang layout nito: isang parisukat para sa dwindle, isang tatsulok para sa floating, at isang bilog para sa scrolling. Iniikot din ng pag-click sa markang iyon ang layout, at ganoon din ang ginagawa ng display key sa mga laptop na mayroon nito.

Bawat workspace ang pinipili, at nananatili ito. Kaya maaari mong panatilihin ang workspace 1 sa dwindle para sa pagba-browse at ang workspace 2 sa scrolling para sa code, at babalik ang mga ito nang ganoon pagkatapos ng isang restart.

Ang isang window na lumulutang pa rin (isa na inilabas mo gamit ang `Super + T`, o isang app na palaging bumubukas nang floating) ay mananatiling floating kapag bumalik sa tiling ang workspace.

### Ang default na layout

Ginagamit ng mga bagong workspace, at ng anumang hindi mo pa binibigyan ng sarili nitong layout gamit ang `Super + L`, ang default na layout. Piliin ito sa ilalim ng _Appearance > Workspace Layout_: Tiling, Floating, o Scrolling. Itinatakda ito ng `omarchy hyprland workspace layout default scrolling` mula sa isang terminal.

Ang pagpapalit ng default ay nagre-reset dito ng bawat workspace na walang window, habang pinapanatili ng isang may mga window ang layout na mayroon ito. Ang isang window na naka-minimize sa dock ay binibilang pa rin bilang isang window sa workspace na iniwan nito.

### Mga floating na workspace

Gumagana ang isang floating na workspace tulad ng isang tradisyonal na desktop: nagpapatong-patong ang mga window, at ikaw mismo ang naglilipat at nagpapalaki o nagpapaliit sa kanila. Bawat window ay nagkakaroon ng titlebar sa mga kulay ng theme mo, na may mga button para i-minimize, i-maximize, i-tile, at isara.

![Isang floating na workspace na may nagpapatong-patong na mga window, bawat isa ay may titlebar at mga button para i-minimize, i-maximize, i-tile, at isara](images/navigation-floating-workspace.webp)

- I-click ang isang window para dalhin ito sa harapan.
- Baguhin ang laki nito mula sa anumang gilid o sulok.
- I-double-click ang isang titlebar para i-maximize ang window habang nananatiling nakikita ang top bar, at ulitin para maibalik ang dati nitong laki.
- Pina-minimize din ng `Super + M` ang naka-focus na window. Naghihintay sa dock ang isang naka-minimize na window; i-click ang app nito para ibalik ito.

Nakukuha ng Chrome at iba pang browser na nakabatay sa Chromium ang parehong titlebar, dahil itinatakda sila ng Omarchy na gamitin ang system title bar. Nilalaktawan ng isang browser na ibinalik mo sa sarili nitong frame ang titlebar at ginagamit ang sarili nitong header sa halip; pina-maximize ito ng `Super + Alt + F`, at pina-minimize ito ng `Super + M`.

### Ang dock

Bawat workspace ay may dock, kasama ang iyong mga naka-pin na app, lahat ng tumatakbo, at isang apps button na nagbubukas ng isang grid ng bawat app. Binubuksan din ng `Super + Alt + Space` at ng _Apps_ sa menu ng Omarchy ang grid na iyon. Nananatiling nakalabas ang dock habang bakante ang isang workspace, at kapag nagkaroon na ng window ang workspace ay nagtatago ito hanggang maabot ng pointer ang gilid nito. Ganap itong itinatago ng isang fullscreen na window.

![Ang dock na ipinapakita sa ibabaw ng dalawang naka-tile na window, ang file manager at Neovim](images/navigation-dock-windows.webp)

![Ang grid ng mga app na may search field at isang icon para sa bawat naka-install na app](images/navigation-apps-grid.webp)

| Gawin ito | Para |
| --- | --- |
| I-click ang isang app | Buksan ito, o dalhin sa harapan ang window nito. I-click ulit para umikot sa mga window nito |
| I-middle-click ang isang app | Magbukas ng bagong window |
| I-right-click ang isang app | Panatilihin ito sa dock, alisin ito, o i-quit ito |
| I-drag ang isang icon sa kahabaan ng dock | Ilipat ito. Ang pag-drag ng isang tumatakbong app sa gitna ng iba ay nagpapanatili dito roon |
| I-drag ang apps button patungo sa ibang gilid ng screen | Ilipat ang dock doon |
| I-right-click ang apps button | Itakda ang _Position_, _Layout_, _Visibility_, at _Background_ |
| I-right-click ang isang app sa grid, o pindutin ang `Delete` | I-uninstall ito |

Ilang app ang sumasagot nang iba sa isang click. Ibinabalik lang ng Files ang isang window mula sa workspace na kinaroroonan mo at kung hindi ay magbubukas ng bago. Palaging nagsisimula ang Terminal at Agent ng isa pang window, bagaman mauunang bumalik ang isang naka-minimize na window. Malabo ang mga app na pinapanatili mo sa dock habang hindi sila tumatakbo.

Ang menu ng apps button, ang _Appearance_ sa menu ng Omarchy, at mga command sa isang terminal ay pawang nagbabago ng parehong mga setting:

| Setting | Ano ang ginagawa nito | Sa menu ng Omarchy | Mula sa isang terminal |
| --- | --- | --- | --- |
| _Position_ | Pinipili ang gilid ng screen na kinauupuan ng dock | _Appearance > Dock > Dock Position_ | `omarchy dock position left` |
| _Layout_ | Itinatakda [ang default na layout](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Pinapanatiling palaging nakabukas ang dock, pinapagtatago ito sa unang app, o pinapanatili itong palaging nakatago | _Appearance > Dock > Dock Visibility_ | `omarchy dock visibility always` |
| _Background_ | Pinapanatiling palaging _Glassy_ o _Clear_ ang mga icon | _Appearance > Dock > Dock Background_ | `omarchy dock background glassy` |

Maliban kung magtatakda ka ng background, nakatayo nang walang anumang nasa likod ang mga icon sa isang bakanteng workspace, at sa isang glassy na shelf na nagpapalabo ng anumang nasa likod nila kapag nagkaroon na ng window ang workspace.

Para patayin ang dock, gamitin ang _Appearance > Dock > Dock Visibility > Disable Dock_ o ang `omarchy dock visibility off`.

### Pagpapangkat ng mga window

Ang isang group ay ilang window na naghahati sa iisang tile, tulad ng mga tab. Pinapangkat mo ang mga window gamit ang `Super + G`. Kapag nasa isang group ka na, bawat window na sisimulan mo habang aktibo iyon ay mapapabilang sa group. Maaari kang lumipat sa pagitan ng mga nakapangkat na window na ito gamit ang `Super + Ctrl + Arrow Left/Right` o ang `Super + Alt + 1/2/3/4` para direktang pumunta sa mga nakapangkat na window ayon sa pagkakasunod-sunod.

Maaari mong ilipat ang isang window palabas ng pagpapangkat gamit ang `Super + Alt + G` o buwagin ang buong group sa pamamagitan ng muling pagpindot sa `Super + G`. Sa huli, maaari mong ilipat ang mga window sa labas ng group papasok dito gamit ang `Super + Alt + Arrows`.

### Pag-pop out ng mga window

Maaari mong i-pop out ang isang window mula sa alokasyon nito sa workspace gamit ang `Super + O`. Ipi-pin ito bilang isang floating na window na susunod sa iyo sa anumang workspace na puntahan mo. Mahusay para sa mga video player at mga katulad nito.

![Ang activity monitor na naka-pop out at lumulutang sa ibabaw ng dalawang naka-tile na window](images/navigation-popped-window.webp)

### Scratchpad na workspace

May isang espesyal na full-size na scratchpad na workspace na pumapatong sa anumang workspace na kasalukuyan mong kinaroroonan. Ina-access mo ang naroon gamit ang `Super + S`, at naglalagay ka ng mga window doon gamit ang `Super + Alt + S`.

Mahusay itong gumagana para sa mga control o isang terminal na gusto mong mabilis na gamitin nang hindi umaalis sa kasalukuyang workspace.

### Quake console

Sa huli, may isang kalahating-taas na Quake console na bumababa sa ibabaw ng anumang workspace na kasalukuyan mong kinaroroonan. I-toggle ito gamit ang `Super + the key above Tab` (grave sa mga US na layout), at maglagay ng window doon gamit ang `Super + Shift + the key above Tab`.

Sa unang pagbukas nito, sinisimulan nito ang iyong default na [agent](32-ai.md), o hihilingin sa iyong pumili ng isa kung hindi ka pa nakakapili. Habang iisang window lang ang laman ng console, bumababa ito bilang isang panel na nasa gitna sa halip na sumaklaw sa screen. Maglagay ng pangalawang app dito at babalik ito sa buong lapad, para magkaroon ng puwang ang dalawa na maupo nang magkatabi.

Para ilipat ang isang window palabas ng scratchpad o ng console, direktang ipadala ito sa ibang workspace gamit ang tulad ng `Super + Shift + 1`.

### Masasanay ka rin dito!

Medyo magtatagal bago masanay sa pag-navigate sa desktop mo nang ganito, pero kapag nasanay ka na, mahihirapan ka nang bumalik sa isang tradisyonal na karanasang desktop na pinapatakbo ng mouse!
