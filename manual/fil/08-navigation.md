# Mga Window at Workspace

Ang Omarchy ay isang tiling desktop: inaayos ng mga window ang kanilang sarili para punuin ang screen sa halip na magpatong-patong, at lumilipat ka sa pagitan ng mga ito, at sa pagitan ng mga workspace (mga virtual desktop), mula sa keyboard. Lahat ng bagay sa Omarchy ay nangyayari sa pamamagitan ng keyboard. _LAHAT!_

Kapag unang nag-start ang system, makakakuha ka ng isang walang laman na workspace na may top bar at dock, at maaari mong i-click ang isang app sa dock o ang logo ng Omarchy sa top bar. Pero ang mabilis na paraan ay pindutin ang `Super + Space` para ilabas ang menu ng Omarchy, at mula rito ay magagawa mo na ang halos lahat ng bagay.

![Isang walang laman na workspace na may top bar sa itaas at dock ng mga naka-pin na app sa ibaba](images/navigation-dock.webp)

Pero hindi pa nga nilalayon ang menu ng Omarchy na maging pangunahing paraan para patakbuhin ang system sa karamihan ng oras. Mas bibilis ka pa riyan! Lahat ng pinakamahahalagang app ay direktang naka-bind sa mga indibidwal na hotkey. Sinisimulan mo ang terminal gamit ang `Super + Return` at ang isang browser gamit ang `Super + Shift + Return`. Subukang gawin ang isa pagkatapos ang isa pa, at makikita mo ang mahika ng tiling ng Hyprland sa aksyon:

![Isang browser at isang terminal na naka-tile nang magkatabi](images/navigation-browser-terminal.webp)

Maaari mo nang pindutin ang `Super + J` para patungin sila sa ibabaw ng isa't isa sa halip na magkatabi:

![Ang browser na nakapatong sa ibabaw ng terminal](images/navigation-stacked.webp)

Pindutin ulit ang `Super + J` para ibalik sila sa kanilang magkatabing posisyon. Pagkatapos ay subukan ang `Super + Shift + Arrow Right` habang nasa browser ka para pagpalitin ang mga window.

Ngayon ay subukan ang `Super + Shift + T` para simulan ang Activity Monitor. Lalabas iyon bilang isang floating window, na may titlebar na maaari mong hilahin para i-drag ito at mga button para i-minimize, i-maximize, i-tile, at isara ito. Bawat floating window ay nagkakaroon ng isa, nasaan man ito. Maaari mo itong i-tile gamit ang tile button nito o ang `Super + T` (at pindutin iyon ulit para gawin itong floating ulit, dahil walang titlebar ang isang naka-tile na window). Ngayon ay pindutin ang `Super + Shift + F` para buksan ang file manager. Magkakaroon ka ng isang maayos na four-way setup:

![Apat na naka-tile na window: browser, terminal, activity monitor, at file manager](images/navigation-fourway-tiling.webp)

### Paglipat-lipat

Ito ang mga hotkey na gagamitin mo buong araw. Ang buong listahan ay nasa [mga hotkey](10-hotkeys.md), at ipinapakita ito ng `Super + K` sa screen.

| Hotkey | Gamit |
| --- | --- |
| `Super + Arrow` | Ilipat ang focus sa window sa direksyong iyon. Lilipat ang cursor sa gitna nito, at sa gilid ng isang screen, magpapatuloy ang focus papunta sa monitor sa panig na iyon |
| `Super + Shift + Arrow` | Pagpalitin ang window sa window sa direksyong iyon |
| `Super + 2` | Pumunta sa ikalawang workspace |
| `Super + Shift + 2` | Ilipat ang naka-focus na window sa ikalawang workspace (ibinabalik ito ng `Super + Shift + 1`) |
| `Super + Shift + Alt + 2` | Ilipat ang naka-focus na window sa ikalawang workspace nang hindi lumilipat dito |
| `Super + W` or `Super + Q` | Isara ang window |
| `Ctrl + Alt + Delete` | Isara ang lahat ng window |
| `Super + F` | Full screen |
| `Super + Alt + F` | Buong lapad, habang pinapanatili ang top bar |
| `Super + Ctrl + F` | Full screen sa loob ng window (maganda para sa YouTube!) |

Kung pipindutin mo nang matagal ang `Super` at gagamitin mo ang mouse para mag-click sa isang window, magagawa mong muling ayusin kung saan ito nakaupo. Kung pipindutin mo nang matagal ang `Super` at gagamitin mo ang kanang button sa mouse, malaya mong mababago ang laki ng window.

### Higit sa isang monitor

Sa higit sa isang monitor, bawat monitor ay may sarili nitong mga workspace 1 hanggang 10, at ipinapakita ng top bar ng bawat monitor ang sarili nitong mga workspace at ang kasalukuyang ipinapakita nito.

- Pumupunta ang `Super + 2` sa ikalawang workspace ng monitor na kinaroroonan mo.
- Iniikot ng `Super + Tab` ang mga workspace sa monitor na kinaroroonan mo.
- Inililipat ng `Super + Shift + Ctrl + Arrows` ang window na kinaroroonan mo papunta sa monitor sa direksyong iyon, sa workspace na ipinapakita nito.
- Inililipat ng `Super + Shift + Alt + Arrows` ang workspace na kinaroroonan mo papunta sa monitor sa direksyong iyon, kung saan kukunin nito ang parehong numero kung libre ito.

Pinapanatili ng isang monitor ang mga workspace nito kapag tinanggal mo ito sa saksak: sumasama ang mga ito sa mga workspace ng isa pang screen, na binibigyan ng numero pagkatapos ng mga mayroon na ito, at bumabalik sa ilalim ng kanilang dating mga numero kapag bumalik ang monitor.

### Dwindle kumpara sa scrolling layout

Ang default layout ng Omarchy ay tinatawag na dwindle. Pinapanatili nitong nakikita sa lahat ng oras ang lahat ng window na binubuksan mo sa isang workspace, kahit na kailangan nitong paliitin ang mga ito.

![Ang layout na dwindle na may tatlong window na naghahati sa isang workspace](images/navigation-dwindle-layout.webp)

Pero maaari mo ring piliing gawing scrolling layout ang isang workspace kung saan nakahilera ang mga window nang magkatabi, lampas sa nakikitang gilid ng display. O maaari mo itong gawing floating, kung saan malayang nagpapatong-patong ang mga window at ikaw mismo ang naglalagay sa mga ito.

![Ang scrolling layout na may dalawang window na buong taas at isang abiso na nakatakda sa scrolling ang layout ng workspace](images/navigation-scrolling-layout.webp)

Ang pagpindot sa `Super + L` ay ginagawang floating ang isang workspace, ang pagpindot dito ulit ay ginagawa itong scrolling, at ang ikatlong pagpindot ay ibinabalik ito sa dwindle. Ang `Super + Alt + L` ay dumadaan sa mga ito sa kabaligtarang direksyon.

Minamarkahan ng top bar ang workspace na kinaroroonan mo gamit ang layout nito: isang parisukat para sa dwindle, isang tatsulok para sa floating, at isang bilog para sa scrolling. Ang pag-click sa markang iyon ay nagpapaikot din sa layout, at ganoon din ang display key sa mga laptop na mayroon nito.

Ang pagpili ay bawat workspace, at nananatili ito. Kaya maaari mong panatilihin ang workspace 1 sa dwindle para sa pag-browse at ang workspace 2 sa scrolling para sa code, at babalik ang mga ito nang ganoon pagkatapos ng isang restart.

Ang isang window na floating pa rin kahit ano pa man (isa na inilabas mo gamit ang `Super + T`, o isang app na palaging bumubukas nang floating) ay nananatiling floating kapag bumalik ang workspace sa tiling.

### Ang default na layout

Ang mga bagong workspace, at anumang hindi mo pa nabibigyan ng sarili nitong layout gamit ang `Super + L`, ay gumagamit ng default na layout. Piliin ito sa ilalim ng _Appearance > Workspace Layout_: Tiling, Floating, o Scrolling. Itinatakda ito ng `omarchy hyprland workspace layout default scrolling` mula sa isang terminal.

Ang pagpapalit ng default ay nagre-reset dito sa bawat workspace na walang mga window, habang pinapanatili ng isang workspace na may mga window ang layout na mayroon ito. Ang isang window na naka-minimize sa dock ay binibilang pa rin bilang isang window sa workspace na iniwan nito.

### Mga floating na workspace

Gumagana ang isang floating workspace tulad ng isang tradisyonal na desktop: nagpapatong-patong ang mga window, at ikaw mismo ang naglilipat at nagsusukat sa mga ito. Bawat window ay nagkakaroon ng titlebar na nasa mga kulay ng iyong theme, na may mga button para i-minimize, i-maximize, i-tile, at isara.

![Isang floating workspace na may nagpapatong-patong na mga window, bawat isa ay may titlebar at mga button para sa minimize, maximize, tile, at close](images/navigation-floating-workspace.webp)

- I-click ang isang window para dalhin ito sa harapan.
- Baguhin ang laki nito mula sa anumang gilid o sulok.
- I-double-click ang isang titlebar para i-maximize ang window habang pinapanatiling nakikita ang top bar, at ulitin para maibalik ang dati nitong laki.
- Ini-minimize din ng `Super + M` ang naka-focus na window. Naghihintay ang isang naka-minimize na window sa dock; i-click ang app nito para ibalik ito.

Nakakakuha ang Chrome at iba pang browser na batay sa Chromium ng parehong titlebar, dahil itinatakda sila ng Omarchy na gamitin ang system title bar. Ang isang browser na ibinalik mo sa sarili nitong frame ay nilalaktawan ang titlebar at ginagamit ang sarili nitong header sa halip; ini-maximize ito ng `Super + Alt + F`, at ini-minimize ito ng `Super + M`.

### Ang dock

Bawat workspace ay may dock, na may iyong mga naka-pin na app, lahat ng tumatakbo, at isang apps button na nagbubukas ng isang grid ng bawat app. Binubuksan din ng `Super + Alt + Space` at ng _Apps_ sa menu ng Omarchy ang grid na iyon. Nananatiling nakalabas ang dock habang walang laman ang isang workspace, at kapag nagkaroon na ng window ang workspace ay nagtatago ito hanggang sa maabot ng pointer ang gilid nito. Ganap itong itinatago ng isang fullscreen na window.

![Ang dock na ipinapakita sa ibabaw ng dalawang naka-tile na window, ang file manager at Neovim](images/navigation-dock-windows.webp)

![Ang grid ng mga app na may search field at isang icon para sa bawat naka-install na app](images/navigation-apps-grid.webp)

| Gawin ito | Para |
| --- | --- |
| I-click ang isang app | Buksan ito, o dalhin ang window nito sa harapan. I-click ulit para umikot sa mga window nito |
| I-middle-click ang isang app | Magbukas ng isang bagong window |
| I-right-click ang isang app | Panatilihin ito sa dock, alisin ito, o i-quit ito |
| I-drag ang isang icon sa kahabaan ng dock | Ilipat ito. Ang pag-drag sa isang tumatakbong app papasok sa pagitan ng iba ay pinapanatili ito roon |
| I-drag ang apps button patungo sa isa pang gilid ng screen | Ilipat ang dock roon |
| I-right-click ang apps button | Itakda ang _Position_, _Layout_, _Visibility_, at _Background_ |
| I-right-click ang isang app sa grid, o pindutin ang `Delete` | I-uninstall ito |

Iba ang sagot ng ilang app sa isang click. Ang Files ay nagbabalik lamang ng isang window mula sa workspace na kinaroroonan mo at kung hindi ay nagbubukas ng bago. Ang Terminal at Agent ay palaging nagsisimula ng isa pang window, bagaman bumabalik muna ang isang naka-minimize na window. Ang mga app na pinapanatili mo sa dock ay malabo habang hindi sila tumatakbo.

Ang menu ng apps button, ang _Appearance_ sa menu ng Omarchy, at mga command sa isang terminal ay pawang nagpapalit ng parehong mga setting:

| Setting | Ano ang ginagawa nito | Sa menu ng Omarchy | Mula sa isang terminal |
| --- | --- | --- | --- |
| _Position_ | Pinipili ang gilid ng screen na kinaroroonan ng dock | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Itinatakda ang [default na layout](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Pinapanatiling palaging naka-on ang dock, pinapatago ito sa unang app, o pinapanatili itong palaging nakatago | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Pinapanatiling palaging _Glassy_ o _Clear_ ang mga icon | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Maliban kung magtakda ka ng background, nakatayo nang hubad ang mga icon sa isang walang laman na workspace, at sa isang glassy na shelf na nagpapalabo sa anumang nasa likod ng mga ito kapag nagkaroon na ng window ang workspace.

Para patayin ang dock, gamitin ang _Appearance > Dock > Visibility > Disable_ o `omarchy dock visibility off`.

### Mga icon sa desktop

Hubad ang desktop pagdating nito. Ang _Appearance > Desktop Icons_ ay naglalagay ng mga icon sa kaliwa o kanang bahagi nito, para sa iyong computer, home folder, mga dokumento, disk, network, browser, terminal, settings at trash. I-double-click ang isa para buksan ito.

Para ilan lamang sa mga ito ang magkaroon, pangalanan ang mga gusto mo, nang magkakasunod:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Pagpapangkat ng mga window

Ang isang group ay ilang window na naghahati sa isang tile, tulad ng mga tab. Pinapangkat mo ang mga window gamit ang `Super + G`. Kapag nasa isang group ka na, bawat window na sisimulan mo habang aktibo iyon ay mapapabilang sa group. Maaari kang lumipat sa pagitan ng mga nakapangkat na window na ito gamit ang `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` para direktang pumunta sa mga nakapangkat na window nang magkakasunod.

Maaari mong ilipat ang isang window palabas ng pagpapangkat gamit ang `Super + Alt + G` o buwagin ang buong group sa pamamagitan ng pagpindot ulit sa `Super + G`. Panghuli, maaari mong ilipat ang mga window sa labas ng group papasok dito gamit ang `Super + Alt + Arrows`.

### Paglalabas ng mga window

Maaari mong ilabas ang isang window mula sa alokasyon nito sa workspace gamit ang `Super + O`. Ipi-pin nito iyon bilang isang floating window na sumusunod sa iyo sa anumang workspace na pupuntahan mo. Maganda para sa mga video player at mga katulad nito.

![Ang activity monitor na inilabas at lumulutang sa ibabaw ng dalawang naka-tile na window](images/navigation-popped-window.webp)

### Scratchpad workspace

May isang espesyal na full-size na scratchpad workspace na pumapatong sa anumang workspace na kasalukuyang kinaroroonan mo. Ina-access mo ang nasa loob nito gamit ang `Super + S`, at naglalagay ka ng mga window roon gamit ang `Super + Alt + S`.

Maganda itong gumagana para sa mga control o isang terminal na gusto mong mabilis na gamitin nang hindi umaalis sa kasalukuyang workspace.

### Quake console

Panghuli, may isang kalahating taas na Quake console na bumababa sa ibabaw ng anumang workspace na kasalukuyang kinaroroonan mo. I-toggle ito gamit ang `Super + the key above Tab` (grave sa mga layout ng US), at maglagay ng window roon gamit ang `Super + Shift + the key above Tab`.

Sa unang pagkakataon na bumukas ito, sinisimulan nito ang iyong default na [agent](32-ai.md), o hihilingin sa iyo na pumili ng isa kung wala ka pang napipili. Habang isang window lamang ang hawak ng console, bumababa ito bilang isang panel na nakagitna sa halip na sumakop sa buong screen. Maglagay ng ikalawang app dito at babalik ito sa buong lapad, para may puwang ang dalawa na umupo nang magkatabi.

Para ilipat ang isang window palabas ng scratchpad o ng console, ipadala ito nang direkta sa isa pang workspace gamit ang isang bagay tulad ng `Super + Shift + 1`.

### Kailangan ng kaunting pagsasanay!

Kailangan ng kaunting panahon para masanay sa pag-navigate sa iyong desktop nang ganito, pero kapag nasanay ka na, mahihirapan ka nang bumalik sa isang tradisyonal na karanasan sa desktop na pinapatakbo ng mouse!
