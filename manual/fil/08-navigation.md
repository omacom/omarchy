# Mga Window at Workspace

Ang Omarchy ay isang tiling desktop: inaayos ng mga window ang sarili nila para punuin ang screen imbes na magpatong-patong, at lumilipat ka sa pagitan nila, at sa pagitan ng mga workspace (mga virtual desktop), mula sa keyboard. Lahat ng bagay sa Omarchy ay nangyayari sa pamamagitan ng keyboard. _LAHAT!_

Kapag unang nag-start ang system, makakakuha ka ng walang lamang workspace na may top bar at dock, at maaari mong i-click ang isang app sa dock o ang logo ng Omarchy sa top bar. Pero ang mabilis na paraan ay pindutin ang `Super + Space` para ipakita ang menu ng Omarchy, at mula rito ay magagawa mo na ang halos lahat ng bagay.

![Isang walang lamang workspace na may top bar sa itaas at dock ng mga naka-pin na app sa ibaba](images/navigation-dock.webp)

Pero hindi pa nga inilaan ang menu ng Omarchy na maging pangunahing paraan ng pagpapatakbo ng system sa karamihan ng oras. Mas bibilis ka pa riyan! Lahat ng pinakamahahalagang app ay direktang nakatali sa mga indibidwal na hotkey. Sinisimulan mo ang terminal gamit ang `Super + Return` at ang browser gamit ang `Super + Shift + Return`. Subukan mong gawin ang isa pagkatapos ang isa pa, at makikita mo ang mahika ng tiling ng Hyprland sa aksyon:

![Isang browser at isang terminal na naka-tile nang magkatabi](images/navigation-browser-terminal.webp)

Maaari mo pagkatapos pindutin ang `Super + J` para pagpatungin sila sa ibabaw ng isa't isa imbes na magkatabi:

![Ang browser na nakapatong sa ibabaw ng terminal](images/navigation-stacked.webp)

Pindutin ulit ang `Super + J` para ibalik sila sa magkatabing posisyon nila. Pagkatapos ay subukan ang `Super + Shift + Arrow Right` habang nasa browser ka para pagpalitin ang mga window.

Ngayon subukan ang `Super + Shift + T` para simulan ang Activity Monitor. Lilitaw iyon bilang isang floating window, na may titlebar na maaari mong hilahin at mga button para i-minimize, i-maximize, i-tile, at isara ito. Bawat floating window ay nakakakuha ng isa, nasaan man ito. Maaari mo itong i-tile gamit ang tile button nito o ang `Super + T` (at pindutin iyon ulit para gawin itong floating ulit, dahil walang titlebar ang isang tiled window). Ngayon pindutin ang `Super + Shift + F` para buksan ang file manager. Magkakaroon ka ng maayos na apatang setup:

![Apat na naka-tile na window: browser, terminal, activity monitor, at file manager](images/navigation-fourway-tiling.webp)

### Paggalaw sa paligid

Ito ang mga hotkey na gagamitin mo buong araw. Ang buong listahan ay nasa [mga hotkey](10-hotkeys.md), at ipinapakita ito ng `Super + K` sa screen.

| Hotkey | Gamit |
| --- | --- |
| `Super + Arrow` | Ilipat ang focus sa window sa direksyong iyon. Lilipat ang cursor sa gitna nito, at sa gilid ng isang screen, magpapatuloy ang focus sa monitor sa panig na iyon |
| `Super + Shift + Arrow` | Pagpalitin ang window sa window sa direksyong iyon |
| `Super + 2` | Pumunta sa pangalawang workspace |
| `Super + Shift + 2` | Ilipat ang naka-focus na window sa pangalawang workspace (ibinabalik ito ng `Super + Shift + 1`) |
| `Super + Shift + Alt + 2` | Ilipat ang naka-focus na window sa pangalawang workspace nang hindi lumilipat dito |
| `Super + W` o `Super + Q` | Isara ang window |
| `Ctrl + Alt + Delete` | Isara ang lahat ng window |
| `Super + F` | Full screen |
| `Super + Alt + F` | Buong lapad, habang pinapanatili ang top bar |
| `Super + Ctrl + F` | Full screen sa loob ng window (maganda para sa YouTube!) |

Kung hahawakan mo ang `Super` at gagamitin ang mouse para mag-click sa isang window, magagawa mong muling ayusin kung saan ito nakaupo. Kung hahawakan mo ang `Super` at gagamitin ang kanang button sa mouse, malaya mong mababago ang laki ng window.

### Mahigit sa isang monitor

Sa mahigit sa isang monitor, bawat monitor ay may sariling mga workspace 1 hanggang 10, at ipinapakita ng top bar ng bawat monitor ang sarili nitong mga workspace at ang ipinapakita nito.

- Pumupunta ang `Super + 2` sa pangalawang workspace ng monitor na kinaroroonan mo.
- Nagpapalipat-lipat ang `Super + Tab` sa mga workspace sa monitor na kinaroroonan mo.
- Inililipat ng `Super + Shift + Ctrl + Arrows` ang window na kinaroroonan mo sa monitor sa direksyong iyon, papunta sa workspace na ipinapakita nito.
- Inililipat ng `Super + Shift + Alt + Arrows` ang workspace na kinaroroonan mo papunta sa monitor sa direksyong iyon, kung saan kinukuha nito ang parehong numero kung bakante ito.

Pinapanatili ng isang monitor ang mga workspace nito kapag tinanggal mo ito: sumasama sila sa isa pang screen, na binibilang pagkatapos ng mga mayroon na ito, at bumabalik sa ilalim ng dati nilang mga numero kapag bumalik ang monitor.

### Dwindle vs scrolling na layout

Ang default na layout ng Omarchy ay tinatawag na dwindle. Pinapanatili nitong nakikita sa lahat ng oras ang lahat ng window na binubuksan mo sa isang workspace, kahit kailangan nitong paliitin ang mga ito.

![Ang dwindle layout na may tatlong window na nagbabahagi ng isang workspace](images/navigation-dwindle-layout.webp)

Pero maaari mo ring piliing gawing scrolling layout ang isang workspace kung saan nakahilera ang mga window nang magkatabi, lampas sa nakikitang gilid ng display. O maaari mo itong gawing floating, kung saan malayang nagpapatong-patong ang mga window at ikaw mismo ang naglalagay sa kanila.

![Ang scrolling layout na may dalawang full-height na window at isang abiso na nakatakda sa scrolling ang layout ng workspace](images/navigation-scrolling-layout.webp)

Ang pagpindot sa `Super + L` ay ginagawang floating ang isang workspace, ang pagpindot dito ulit ay ginagawa itong scrolling, at ang pangatlong pagpindot ay ibinabalik ito sa dwindle. Ang `Super + Alt + L` ay dumadaan sa kanila sa kabaligtarang paraan.

Minamarkahan ng top bar ang workspace na kinaroroonan mo gamit ang layout nito: isang parisukat para sa dwindle, isang tatsulok para sa floating, at isang bilog para sa scrolling. Ang pag-click sa markang iyon ay nagpapalipat-lipat din sa layout, at ganoon din ang display key sa mga laptop na mayroon nito.

Ang pagpili ay bawat workspace, at nananatili ito. Kaya maaari mong panatilihin ang workspace 1 sa dwindle para sa pagba-browse at ang workspace 2 sa scrolling para sa code, at babalik sila sa ganoong paraan pagkatapos ng isang restart.

Ang isang window na lumulutang pa rin (isa na inilabas mo gamit ang `Super + T`, o isang app na palaging bumubukas nang floating) ay mananatiling floating kapag bumalik sa tiling ang workspace.

### Ang default na layout

Ang mga bagong workspace, at anumang hindi mo pa nabigyan ng sarili nilang layout gamit ang `Super + L`, ay gumagamit ng default na layout. Piliin ito sa ilalim ng _Appearance > Workspace Layout_: Tiling, Floating, o Scrolling. Itinatakda ito ng `omarchy hyprland workspace layout default scrolling` mula sa isang terminal.

Ang pagbabago ng default ay nagre-reset sa bawat workspace na walang window patungo rito, habang ang isang may mga window dito ay pinapanatili ang layout na mayroon ito. Ang isang window na naka-minimize sa dock ay binibilang pa rin bilang isang window sa workspace na iniwan nito.

### Mga floating workspace

Gumagana ang isang floating workspace tulad ng isang tradisyunal na desktop: nagpapatong-patong ang mga window, at ikaw mismo ang gumagalaw at nagbabago ng laki sa kanila. Bawat window ay nakakakuha ng titlebar sa mga kulay ng theme mo, na may mga button para i-minimize, i-maximize, i-tile, at isara.

![Isang floating workspace na may mga nagpapatong-patong na window, bawat isa ay may titlebar at mga button para i-minimize, i-maximize, i-tile, at isara](images/navigation-floating-workspace.webp)

- I-click ang isang window para dalhin ito sa harapan.
- Baguhin ang laki nito mula sa anumang gilid o sulok.
- I-double-click ang isang titlebar para i-maximize ang window habang pinapanatiling nakikita ang top bar, at ulit para maibalik ang dati nitong laki.
- Mini-minimize din ng `Super + M` ang naka-focus na window. Naghihintay sa dock ang isang naka-minimize na window; i-click ang app nito para ibalik ito.

Nakakakuha ang Chrome at iba pang browser na batay sa Chromium ng parehong titlebar, dahil itinatakda sila ng Omarchy na gamitin ang title bar ng system. Ang isang browser na ibinalik mo sa sarili nitong frame ay nilalaktawan ang titlebar at ginagamit ang sarili nitong header sa halip; ini-maximize ito ng `Super + Alt + F`, at mini-minimize ito ng `Super + M`.

### Ang dock

Bawat workspace ay may dock, na may mga naka-pin mong app, lahat ng tumatakbo, at isang apps button na nagbubukas ng grid ng bawat app. Binubuksan din ng `Super + Alt + Space` at ng _Apps_ sa menu ng Omarchy ang grid na iyon. Nananatiling nakalabas ang dock habang walang laman ang isang workspace, at kapag may window na ang workspace ay nagtatago ito hanggang maabot ng pointer ang gilid nito. Ganap itong itinatago ng isang fullscreen na window.

![Ang dock na ipinapakita sa ibabaw ng dalawang naka-tile na window, ang file manager at Neovim](images/navigation-dock-windows.webp)

![Ang apps grid na may search field at isang icon para sa bawat naka-install na app](images/navigation-apps-grid.webp)

| Gawin ito | Para |
| --- | --- |
| I-click ang isang app | Buksan ito, o dalhin ang window nito sa harapan. I-click ulit para magpalipat-lipat sa mga window nito |
| I-middle-click ang isang app | Magbukas ng bagong window |
| I-right-click ang isang app | Panatilihin ito sa dock, alisin ito, o i-quit ito |
| I-drag ang isang icon sa kahabaan ng dock | Ilipat ito. Ang pag-drag ng isang tumatakbong app sa gitna ng iba ay pinapanatili ito roon |
| I-drag ang apps button patungo sa ibang gilid ng screen | Ilipat ang dock doon |
| I-right-click ang apps button | Itakda ang _Position_, _Layout_, _Visibility_, at _Background_ |
| I-right-click ang isang app sa grid, o pindutin ang `Delete` | I-uninstall ito |

Iba ang sagot ng ilang app sa isang click. Ibinabalik lang ng Files ang isang window mula sa workspace na kinaroroonan mo at kung hindi ay nagbubukas ng bago. Palaging nagsisimula ang Terminal at Agent ng isa pang window, bagaman bumabalik muna ang isang naka-minimize na window. Malabo ang mga app na pinapanatili mo sa dock habang hindi sila tumatakbo.

Ang menu ng apps button, ang _Appearance_ sa menu ng Omarchy, at ang mga command sa isang terminal ay pawang nagbabago ng parehong mga setting:

| Setting | Ano ang ginagawa nito | Sa menu ng Omarchy | Mula sa isang terminal |
| --- | --- | --- | --- |
| _Position_ | Pinipili ang gilid ng screen na kinauupuan ng dock | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Itinatakda [ang default na layout](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Pinapanatiling palaging naka-on ang dock, pinapatago ito sa unang app, o pinapanatiling palaging nakatago ito | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Pinapanatiling palaging _Glassy_ o _Clear_ ang mga icon | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Maliban kung magtakda ka ng background, nakatayo nang hubad ang mga icon sa isang walang lamang workspace, at sa isang glassy na shelf na nagpapalabo ng anumang nasa likod nila kapag may window na ang workspace.

Para i-off ang dock, gamitin ang _Appearance > Dock > Visibility > Disable_ o ang `omarchy dock visibility off`. Lalabas lang ito pagkatapos habang naka-minimize ang isang window, para maibalik mo ang window na iyon, maliban kung may [listahan ng window o menu bar](09-the-top-bar.md#a-taskbar-or-a-menu-bar) ang bar.

### Mga icon sa desktop

Hubad ang desktop pagdating nito. Ang _Appearance > Desktop Icons_ ay naglalagay ng mga icon sa kaliwa o kanang bahagi nito, para sa computer mo, home folder, documents, disk, network, browser, terminal, settings at trash. I-double-click ang isa para buksan ito.

Para magkaroon lang ng ilan sa kanila, pangalanan ang mga gusto mo, nang magkakasunod:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Pagpapangkat ng mga window

Ang grupo ay ilang window na nagbabahagi ng isang tile, tulad ng mga tab. Nagpapangkat ka ng mga window gamit ang `Super + G`. Kapag nasa isang grupo ka na, bawat window na sisimulan mo habang aktibo iyon ay mapapabilang sa grupo. Maaari kang lumipat sa pagitan ng mga nakapangkat na window na ito gamit ang `Super + Ctrl + Arrow Left/Right` o `Super + Alt + 1/2/3/4` para direktang pumunta sa mga nakapangkat na window nang magkakasunod.

Maaari mong ilipat ang isang window palabas ng pagpapangkat gamit ang `Super + Alt + G` o buwagin ang buong grupo sa pamamagitan ng pagpindot ulit sa `Super + G`. Sa wakas, maaari mong ilipat ang mga window sa labas ng grupo papasok dito gamit ang `Super + Alt + Arrows`.

### Paglalabas ng mga window

Maaari mong ilabas ang isang window mula sa alokasyon nito sa workspace gamit ang `Super + O`. Ipi-pin nito iyon bilang isang floating window na sumusunod sa iyo sa anumang workspace na puntahan mo. Mahusay para sa mga video player at mga katulad nito.

![Ang activity monitor na inilabas at lumulutang sa ibabaw ng dalawang naka-tile na window](images/navigation-popped-window.webp)

### Scratchpad na workspace

May espesyal na full-size na scratchpad workspace na nag-o-overlay sa anumang workspace na kasalukuyan mong kinaroroonan. Ina-access mo kung ano ang naroroon gamit ang `Super + S`, at naglalagay ka ng mga window doon gamit ang `Super + Alt + S`.

Gumagana ito nang maayos para sa mga control o isang terminal na gusto mong mabilis na makipag-ugnayan nang hindi umaalis sa kasalukuyang workspace.

### Quake console

Sa wakas, may half-height na Quake console na bumababa sa ibabaw ng anumang workspace na kasalukuyan mong kinaroroonan. I-toggle ito gamit ang `Super + the key above Tab` (grave sa mga US layout), at maglagay ng window doon gamit ang `Super + Shift + the key above Tab`.

Sa unang pagkakataong bumukas ito, nagsisimula ito ng terminal. Kung mas gusto mo ang default mong [agent](32-ai.md) doon, piliin ito sa ilalim ng _Setup > Keyboard > Qconsole_. Ang mga machine na na-install bago umiral ang setting na ito ay mananatili sa agent hanggang baguhin mo ito.

Habang iisang window lang ang hawak ng console, bumababa ito bilang isang naka-center na panel imbes na sumaklaw sa screen. Maglagay ng pangalawang app dito at babalik ito sa buong lapad, para may puwang ang dalawa na umupo nang magkatabi.

Para ilipat ang isang window mula sa scratchpad o sa console, ipadala ito nang direkta sa isa pang workspace gamit ang katulad ng `Super + Shift + 1`.

### Kailangan ng kaunting pagsanay!

Kailangan ng kaunting panahon para masanay sa pag-navigate sa desktop mo nang ganito, pero kapag nasanay ka na, mahihirapan ka nang bumalik sa isang tradisyunal na karanasan sa desktop na pinapatakbo ng mouse!
