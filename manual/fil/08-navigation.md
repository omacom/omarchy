# Mga Window at Workspace

Ang Omarchy ay isang tiling desktop: nag-aayos ang mga window para punan ang screen sa halip na magpatong-patong, at lumilipat ka sa pagitan nila, at sa pagitan ng mga workspace (mga virtual desktop), mula sa keyboard. Lahat ng bagay sa Omarchy ay nangyayari sa pamamagitan ng keyboard. _LAHAT!_

Kapag unang nagbukas ang sistema, makakakuha ka ng walang laman na workspace na may top bar at dock, at maaari mong i-click ang isang app sa dock o ang logo ng Omarchy sa top bar. Pero ang mabilis na paraan ay pindutin ang `Super + Space` para ipakita ang menu ng Omarchy, at mula rito ay magagawa mo na halos lahat.

![Walang laman na workspace na may top bar sa itaas at dock ng mga naka-pin na app sa ibaba](images/navigation-dock.webp)

Pero hindi pa nga nilalayon ang menu ng Omarchy na maging pangunahing paraan para patakbuhin ang sistema sa karamihan ng oras. Mas bibilis ka pa riyan! Lahat ng pinakamahahalagang app ay direktang nakatali sa kani-kanilang hotkey. Sinisimulan mo ang terminal gamit ang `Super + Return` at ang browser gamit ang `Super + Shift + Return`. Subukan mong gawin ang isa pagkatapos ang isa pa, at makikita mo ang mahika ng tiling ng Hyprland sa aksyon:

![Browser at terminal na naka-tile nang magkatabi](images/navigation-browser-terminal.webp)

Maaari mo ring pindutin ang `Super + J` para patungin sila sa ibabaw ng isa't isa sa halip na magkatabi:

![Browser na nakapatong sa ibabaw ng terminal](images/navigation-stacked.webp)

Pindutin ulit ang `Super + J` para ibalik sila sa magkatabi nilang posisyon. Pagkatapos ay subukan ang `Super + Shift + Arrow Right` habang nasa browser para pagpalitin ang mga window.

Ngayon subukan ang `Super + Shift + T` para simulan ang Activity Monitor. Lalabas iyon bilang lumulutang na window, na may titlebar para hilahin ito at mga button para i-minimize, i-maximize, i-tile, at isara ito. Bawat lumulutang na window ay nakakakuha nito, nasaan man ito. Maaari mo itong i-tile gamit ang tile button nito o ang `Super + T` (at pindutin ulit iyon para gawin ulit itong lumulutang, dahil walang titlebar ang naka-tile na window). Ngayon pindutin ang `Super + Shift + F` para buksan ang file manager. Magkakaroon ka ng maayos na apat-na-bahaging setup:

![Apat na naka-tile na window: browser, terminal, activity monitor, at file manager](images/navigation-fourway-tiling.webp)

### Paglibot

Ito ang mga hotkey na gagamitin mo buong araw. Nasa [mga hotkey](10-hotkeys.md) ang buong listahan, at ipinapakita ito ng `Super + K` sa screen.

| Hotkey | Gamit |
| --- | --- |
| `Super + Arrow` | Ilipat ang focus sa window sa direksyong iyon. Lilipat ang cursor sa gitna nito, at sa gilid ng screen, magpapatuloy ang focus sa monitor sa panig na iyon |
| `Super + Shift + Arrow` | Pagpalitin ang window sa window sa direksyong iyon |
| `Super + 2` | Pumunta sa ikalawang workspace |
| `Super + Shift + 2` | Ilipat ang naka-focus na window sa ikalawang workspace (`Super + Shift + 1` ang magbabalik nito) |
| `Super + Shift + Alt + 2` | Ilipat ang naka-focus na window sa ikalawang workspace nang hindi lumilipat dito |
| `Super + W` o `Super + Q` | Isara ang window |
| `Ctrl + Alt + Delete` | Isara lahat ng window |
| `Super + F` | Buong screen |
| `Super + Alt + F` | Buong lapad, pinapanatili ang top bar |
| `Super + Ctrl + F` | Buong screen sa loob ng window (maganda para sa YouTube!) |

Kung hahawakan mo ang `Super` at gagamitin ang mouse para mag-click sa isang window, magagawa mong muling ayusin kung saan ito nakaupo. Kung hahawakan mo ang `Super` at gagamitin ang kanang button sa mouse, malaya mong mababago ang laki ng window.

### Mahigit sa isang monitor

Sa mahigit sa isang monitor, bawat monitor ay may sariling mga workspace 1 hanggang 10, at ipinapakita ng top bar ng bawat monitor ang sarili nitong mga workspace at ang kasalukuyang ipinapakita nito.

- `Super + 2` ay pumupunta sa ikalawang workspace ng monitor na kinaroroonan mo.
- `Super + Tab` ay umiikot sa mga workspace sa monitor na kinaroroonan mo.
- `Super + Shift + Ctrl + Arrows` ay inililipat ang window na kinaroroonan mo sa monitor sa direksyong iyon, sa workspace na ipinapakita nito.
- `Super + Shift + Alt + Arrows` ay inililipat ang workspace na kinaroroonan mo sa monitor sa direksyong iyon, kung saan kukunin nito ang parehong numero kung bakante ito.

Pinapanatili ng monitor ang mga workspace nito kapag tinanggal mo ito: sumasali sila sa mga workspace ng ibang screen, binibilang pagkatapos ng mga mayroon na ito, at bumabalik sa dati nilang numero kapag bumalik ang monitor.

### Dwindle laban sa scrolling layout

Tinatawag na dwindle ang default na layout ng Omarchy. Pinapanatili nitong nakikita sa lahat ng oras lahat ng window na binubuksan mo sa iisang workspace, kahit kailangan nitong paliitin ang mga ito.

![Ang dwindle layout na may tatlong window na nagbabahagi ng iisang workspace](images/navigation-dwindle-layout.webp)

Pero maaari mo ring piliing gawing scrolling layout ang isang workspace kung saan nakahilera ang mga window nang magkatabi, lampas sa nakikitang gilid ng display. O maaari mo itong gawing floating, kung saan malayang nagpapatong-patong ang mga window at ikaw mismo ang naglalagay sa kanila.

![Ang scrolling layout na may dalawang window na buong taas at paunawang nakatakda sa scrolling ang layout ng workspace](images/navigation-scrolling-layout.webp)

Ang pagpindot sa `Super + L` ay ginagawang floating ang iisang workspace, ang pagpindot ulit dito ay ginagawa itong scrolling, at ang ikatlong pagpindot ay ibinabalik ito sa dwindle. Ang `Super + Alt + L` ay dumaraan sa kanila sa kabaligtarang direksyon.

Minamarkahan ng top bar ang workspace na kinaroroonan mo ayon sa layout nito: parisukat para sa dwindle, tatsulok para sa floating, at bilog para sa scrolling. Iniikot din ng pag-click sa markang iyon ang layout, at ganoon din ang ginagawa ng display key sa mga laptop na mayroon nito.

Para sa bawat workspace ang pagpipilian, at nananatili ito. Kaya maaari mong panatilihin ang workspace 1 sa dwindle para sa pagba-browse at ang workspace 2 sa scrolling para sa code, at babalik sila nang ganoon pagkatapos ng restart.

Ang window na lumulutang pa rin (isa na inilabas mo gamit ang `Super + T`, o app na palaging bumubukas na lumulutang) ay nananatiling lumulutang kapag bumalik sa tiling ang workspace.

### Ang default na layout

Gumagamit ng default na layout ang mga bagong workspace, at anumang hindi mo pa nabigyan ng sarili nitong layout gamit ang `Super + L`. Piliin ito sa ilalim ng _Appearance > Workspace Layout_: Tiling, Floating, o Scrolling. Itinatakda ito ng `omarchy hyprland workspace layout default scrolling` mula sa terminal.

Binabago ng pagpapalit sa default ang bawat workspace na walang window papunta rito, habang pinapanatili ng workspace na may mga window rito ang layout na mayroon ito. Ang window na na-minimize sa dock ay binibilang pa rin bilang window sa workspace na iniwan nito.

### Mga lumulutang na workspace

Gumagana ang lumulutang na workspace tulad ng tradisyonal na desktop: nagpapatong-patong ang mga window, at ikaw mismo ang naglilipat at nagsusukat sa kanila. Nakakakuha ang bawat window ng titlebar sa mga kulay ng iyong theme, na may mga button para i-minimize, i-maximize, i-tile, at isara.

![Lumulutang na workspace na may nagpapatong-patong na mga window, bawat isa ay may titlebar at mga button para i-minimize, i-maximize, i-tile, at isara](images/navigation-floating-workspace.webp)

- I-click ang window para dalhin ito sa harapan.
- Baguhin ang laki nito mula sa anumang gilid o sulok.
- I-double-click ang titlebar para i-maximize ang window habang pinapanatiling nakikita ang top bar, at ulitin para maibalik ang dati nitong laki.
- Mini-minimize din ng `Super + M` ang naka-focus na window. Naghihintay sa dock ang na-minimize na window; i-click ang app nito para ibalik ito.

Nakakakuha ang Chrome at iba pang browser na batay sa Chromium ng parehong titlebar, dahil itinatakda sila ng Omarchy na gamitin ang title bar ng sistema. Nilalaktawan ng browser na ibinalik mo sa sarili nitong frame ang titlebar at ginagamit ang sarili nitong header sa halip; ini-maximize ito ng `Super + Alt + F`, at mini-minimize ito ng `Super + M`.

### Ang dock

May dock ang bawat workspace, kasama ang iyong mga naka-pin na app, lahat ng tumatakbo, at apps button na nagbubukas ng grid ng bawat app. Binubuksan din ng `Super + Alt + Space` at ng _Apps_ sa menu ng Omarchy ang grid na iyon. Nananatiling nakalabas ang dock habang walang laman ang workspace, at kapag may window na ang workspace ay nagtatago ito hanggang maabot ng pointer ang gilid nito. Ganap itong itinatago ng fullscreen na window.

![Ang dock na ipinapakita sa ibabaw ng dalawang naka-tile na window, ang file manager at Neovim](images/navigation-dock-windows.webp)

![Ang apps grid na may search field at icon para sa bawat naka-install na app](images/navigation-apps-grid.webp)

| Gawin ito | Para |
| --- | --- |
| I-click ang app | Buksan ito, o dalhin sa harapan ang window nito. I-click ulit para umikot sa mga window nito |
| I-middle-click ang app | Magbukas ng bagong window |
| I-right-click ang app | Panatilihin ito sa dock, alisin ito roon, o isara ito |
| Hilahin ang icon sa dock | Ilipat ito. Ang paghila ng tumatakbong app sa pagitan ng iba ay pinapanatili ito roon |
| Hilahin ang apps button patungo sa ibang gilid ng screen | Ilipat ang dock roon |
| I-right-click ang apps button | Itakda ang _Position_, _Layout_, _Visibility_, at _Background_ |
| I-right-click ang app sa grid, o pindutin ang `Delete` | I-uninstall ito |

Iba ang sagot ng ilang app sa pag-click. Ibinabalik lang ng Files ang window mula sa workspace na kinaroroonan mo at kung hindi ay nagbubukas ng bago. Palaging nagsisimula ang Terminal at Agent ng isa pang window, bagaman bumabalik muna ang na-minimize na window. Malabo ang mga app na pinapanatili mo sa dock habang hindi sila tumatakbo.

Binabago ng menu ng apps button, ng _Appearance_ sa menu ng Omarchy, at ng mga command sa terminal ang parehong mga setting:

| Setting | Ano ang ginagawa nito | Sa menu ng Omarchy | Mula sa terminal |
| --- | --- | --- | --- |
| _Position_ | Pinipili ang gilid ng screen na kinaroroonan ng dock | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Itinatakda ang [default na layout](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Pinapanatiling palaging nakabukas ang dock, pinapatago ito sa unang app, o pinapanatiling palaging nakatago | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Pinapanatiling palaging _Glassy_ o _Clear_ ang mga icon | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Maliban kung magtatakda ka ng background, nakatayo nang hubad ang mga icon sa walang laman na workspace, at sa malasalaming shelf na nagpapalabo sa anumang nasa likod nila kapag may window na ang workspace.

Para patayin ang dock, gamitin ang _Appearance > Dock > Visibility > Disable_ o ang `omarchy dock visibility off`.

### Pagpapangkat ng mga window

Ang grupo ay ilang window na nagbabahagi ng iisang tile, tulad ng mga tab. Pinapangkat mo ang mga window gamit ang `Super + G`. Kapag nasa grupo ka na, bawat window na sisimulan mo habang aktibo iyon ay mapapabilang sa grupo. Maaari kang lumipat sa pagitan ng mga nakagrupong window na ito gamit ang `Super + Ctrl + Arrow Left/Right` o ang `Super + Alt + 1/2/3/4` para direktang pumunta sa mga nakagrupong window ayon sa pagkakasunod.

Maaari mong ilipat ang window palabas ng grupo gamit ang `Super + Alt + G` o buwagin ang buong grupo sa pamamagitan ng pagpindot ulit sa `Super + G`. Sa huli, maaari mong ilipat ang mga window sa labas ng grupo papasok dito gamit ang `Super + Alt + Arrows`.

### Paglalabas ng mga window

Maaari mong ilabas ang window mula sa alokasyon nito sa workspace gamit ang `Super + O`. Ipi-pin nito ito bilang lumulutang na window na sumusunod sa iyo sa anumang workspace na pupuntahan mo. Maganda para sa mga video player at katulad nito.

![Ang activity monitor na inilabas at lumulutang sa ibabaw ng dalawang naka-tile na window](images/navigation-popped-window.webp)

### Scratchpad workspace

May espesyal na full-size na scratchpad workspace na nagpapatong sa anumang workspace na kasalukuyan mong kinaroroonan. Ina-access mo ang nasa loob nito gamit ang `Super + S`, at naglalagay ka ng mga window roon gamit ang `Super + Alt + S`.

Mahusay itong gumagana para sa mga control o terminal na gusto mong gamitin nang mabilis nang hindi umaalis sa kasalukuyang workspace.

### Quake console

Sa huli, may half-height na Quake console na bumababa sa ibabaw ng anumang workspace na kasalukuyan mong kinaroroonan. I-toggle ito gamit ang `Super + the key above Tab` (grave sa mga US layout), at maglagay ng window roon gamit ang `Super + Shift + the key above Tab`.

Sa unang pagbukas nito, sinisimulan nito ang iyong default na [agent](32-ai.md), o hihilingin nito sa iyo na pumili ng isa kung hindi ka pa nakakapili. Habang iisang window lang ang laman ng console, bumababa ito bilang naka-center na panel sa halip na sakupin ang screen. Maglagay ng ikalawang app dito at babalik ito sa buong lapad, para may puwang ang dalawa na maupo nang magkatabi.

Para ilipat ang window mula sa scratchpad o sa console, ipadala ito nang direkta sa ibang workspace gamit ang tulad ng `Super + Shift + 1`.

### Kailangan lang masanay!

Medyo matatagalan bago masanay sa paglibot sa iyong desktop nang ganito, pero kapag nasanay ka na, mahihirapan ka nang bumalik sa tradisyonal na karanasan sa desktop na pinapatakbo ng mouse!
