# Mga Window at Workspace

Ang Omarchy ay isang tiling desktop: inaayos ng mga window ang kanilang sarili para punan ang screen sa halip na magpatong-patong, at lumilipat ka sa pagitan ng mga ito, at sa pagitan ng mga workspace (mga virtual desktop), mula sa keyboard. Lahat ng bagay sa Omarchy ay nangyayari sa pamamagitan ng keyboard. _LAHAT!_

Ang pinakamabilis na paraan para matutunan ito ay hayaan si Omi na ipakita sa iyo: piliin ang _Matuto > Tour kasama si Omi_ sa menu ng Omarchy, o i-click ang notification na makukuha mo sa bagong install. Magbubukas siya ng ilang app, gagalawin ang mga ito, at pagkatapos ay ipapasubok sa iyo ang mga hotkey. Aabutin ito ng ilang minuto, bubuksan nito ang tunog mo kung naka-mute ito, at hihinto ito sa `Super + D`.

Kapag unang nag-start ang system, makakakuha ka ng walang lamang workspace na may top bar at dock, at maaari mong i-click ang isang app sa dock o ang logo ng Omarchy sa top bar. Pero ang mabilis na paraan ay pindutin ang `Super + Space` para ipakita ang menu ng Omarchy, at mula rito ay magagawa mo na ang halos lahat ng bagay.

![Isang walang lamang workspace na may top bar sa itaas at dock ng mga naka-pin na app sa ibaba](images/navigation-dock.webp)

Pero hindi pa nga nilalayon ang menu ng Omarchy na maging pangunahing paraan ng pagpapatakbo ng system sa karamihan ng oras. Mas bibilis ka pa riyan! Lahat ng pinakamahahalagang app ay direktang naka-bind sa mga indibidwal na hotkey. Sinisimulan mo ang terminal sa `Super + Return` at ang browser sa `Super + Shift + Return`. Subukan mong gawin ang isa pagkatapos ang isa pa, at makikita mo ang mahika ng tiling ng Hyprland sa aksyon:

![Isang browser at isang terminal na naka-tile nang magkatabi](images/navigation-browser-terminal.webp)

Pagkatapos ay maaari mong pindutin ang `Super + J` para pagpatungin ang mga ito sa halip na magkatabi:

![Ang browser na nakapatong sa terminal](images/navigation-stacked.webp)

Pindutin ulit ang `Super + J` para ibalik ang mga ito sa magkatabing posisyon. Pagkatapos ay subukan ang `Super + Shift + Arrow Right` habang nasa browser para pagpalitin ang mga window.

Ngayon ay subukan ang `Super + Shift + T` para simulan ang Activity Monitor. Lalabas iyon bilang isang floating window, na may titlebar na maaari mong hilahin at mga button para i-minimize, i-maximize, i-tile, at isara ito. Bawat floating window ay nakakakuha ng isa, nasaan man ito. Maaari mo itong i-tile gamit ang tile button nito o ang `Super + T` (at pindutin iyon ulit para gawin itong floating ulit, dahil walang titlebar ang isang naka-tile na window). Ngayon ay pindutin ang `Super + Shift + F` para buksan ang file manager. Magkakaroon ka ng maayos na four-way na setup:

![Apat na naka-tile na window: browser, terminal, activity monitor, at file manager](images/navigation-fourway-tiling.webp)

### Paglipat-lipat

Ito ang mga hotkey na gagamitin mo buong araw. Nasa [mga hotkey](10-hotkeys.md) ang buong listahan, at ipinapakita ito ng `Super + K` sa screen.

| Hotkey | Tungkulin |
| --- | --- |
| `Super + Arrow` | Ilipat ang focus sa window sa direksyong iyon. Lilipat ang cursor sa gitna nito, at sa gilid ng isang screen, magpapatuloy ang focus sa monitor sa panig na iyon |
| `Super + Shift + Arrow` | Pagpalitin ang window sa window sa direksyong iyon |
| `Super + 2` | Pumunta sa ikalawang workspace |
| `Super + Shift + 2` | Ilipat ang naka-focus na window sa ikalawang workspace (ibabalik ito ng `Super + Shift + 1`) |
| `Super + Shift + Alt + 2` | Ilipat ang naka-focus na window sa ikalawang workspace nang hindi lumilipat dito |
| `Super + W` o `Super + Q` | Isara ang window |
| `Ctrl + Alt + Delete` | Isara ang lahat ng window |
| `Super + F` | Full screen |
| `Super + Alt + F` | Full width, pinapanatili ang top bar |
| `Super + Ctrl + F` | Full screen sa loob ng window (maganda para sa YouTube!) |

Kung hahawakan mo ang `Super` at gagamitin ang mouse para mag-click sa isang window, magagawa mong muling ayusin kung saan ito nakaupo. Kung hahawakan mo ang `Super` at gagamitin ang kanang button sa mouse, malaya mong mababago ang laki ng window.

### Higit sa isang monitor

Sa higit sa isang monitor, bawat monitor ay may sariling workspace 1 hanggang 10, at ipinapakita ng top bar ng bawat monitor ang sarili nitong mga workspace at ang kasalukuyang ipinapakita nito.

- Pumupunta ang `Super + 2` sa ikalawang workspace ng monitor na kinaroroonan mo.
- Umiikot ang `Super + Tab` sa mga workspace sa monitor na kinaroroonan mo.
- Inililipat ng `Super + Shift + Ctrl + Arrows` ang window na kinaroroonan mo sa monitor sa direksyong iyon, papunta sa workspace na ipinapakita nito.
- Inililipat ng `Super + Shift + Alt + Arrows` ang workspace na kinaroroonan mo papunta sa monitor sa direksyong iyon, kung saan kukunin nito ang parehong numero kung bakante ito.

Pinapanatili ng isang monitor ang mga workspace nito kapag tinanggal mo ito sa saksak: sumasali ang mga ito sa ibang screen, na binibilang pagkatapos ng mga mayroon na ito, at bumabalik sa ilalim ng kanilang lumang mga numero kapag bumalik ang monitor.

### Dwindle vs scrolling na layout

Ang default na layout ng Omarchy ay tinatawag na dwindle. Pinapanatili nitong nakikita sa lahat ng oras ang lahat ng window na binubuksan mo sa isang workspace, kahit pa kailangan nitong paliitin ang mga ito.

![Ang dwindle na layout na may tatlong window na naghahati sa isang workspace](images/navigation-dwindle-layout.webp)

Pero maaari mo ring piliing gawing scrolling na layout ang isang workspace kung saan nakahanay ang mga window nang magkatabi, lampas sa nakikitang gilid ng display. O maaari mo itong gawing floating, kung saan malayang nagpapatong-patong ang mga window at ikaw mismo ang naglalagay sa mga ito.

![Ang scrolling na layout na may dalawang full-height na window at isang paunawa na nakatakda sa scrolling ang layout ng workspace](images/navigation-scrolling-layout.webp)

Ang pagpindot sa `Super + L` ay ginagawang floating ang isang workspace, ang pagpindot dito ulit ay ginagawa itong scrolling, at ang ikatlong pagpindot ay ibinabalik ito sa dwindle. Dumadaan ang `Super + Alt + L` sa mga ito sa kabilang direksyon.

Minamarkahan ng top bar ang workspace na kinaroroonan mo gamit ang layout nito: isang parisukat para sa dwindle, isang tatsulok para sa floating, at isang bilog para sa scrolling. Umiikot din ang pag-click sa markang iyon sa layout, at ganoon din ang ginagawa ng display key sa mga laptop na mayroon nito.

Ang pagpili ay bawat workspace, at nananatili ito. Kaya maaari mong panatilihin ang workspace 1 sa dwindle para sa pagba-browse at ang workspace 2 sa scrolling para sa code, at babalik ang mga ito nang ganoon pagkatapos ng restart.

Ang isang window na lumulutang pa rin (isa na pinalabas mo gamit ang `Super + T`, o isang app na palaging bumubukas nang floating) ay mananatiling floating kapag bumalik ang workspace sa tiling.

### Ang default na layout

Ginagamit ng mga bagong workspace, at ng anumang hindi mo pa nabibigyan ng sarili nitong layout gamit ang `Super + L`, ang default na layout. Piliin ito sa ilalim ng _Itsura > Layout ng Workspace_: Tiling, Floating, o Scrolling. Itinatakda ito ng `omarchy hyprland workspace layout default scrolling` mula sa isang terminal.

Ang pagpapalit ng default ay nagre-reset dito ng bawat workspace na walang window, habang pinapanatili ng isang may mga window ang layout na mayroon ito. Ang isang window na naka-minimize sa dock ay binibilang pa rin bilang isang window sa workspace na iniwan nito.

### Mga floating na workspace

Gumagana ang isang floating workspace tulad ng isang tradisyonal na desktop: nagpapatong-patong ang mga window, at ikaw mismo ang gumagalaw at nagpapalaki sa mga ito. Nakakakuha ang bawat window ng titlebar sa mga kulay ng iyong tema, na may mga button para i-minimize, i-maximize, i-tile, at isara.

![Isang floating na workspace na may nagpapatong-patong na mga window, bawat isa ay may titlebar at mga button na minimize, maximize, tile, at close](images/navigation-floating-workspace.webp)

- Mag-click ng isang window para dalhin ito sa harapan.
- Baguhin ang laki nito mula sa anumang gilid o sulok.
- Mag-double-click ng isang titlebar para i-maximize ang window habang pinapanatiling nakikita ang top bar, at ulit para maibalik ang lumang laki nito.
- Mini-minimize din ng `Super + M` ang naka-focus na window. Naghihintay ang isang naka-minimize na window sa dock; i-click ang app nito para ibalik ito.

Nakakakuha ang Chrome at iba pang browser na batay sa Chromium ng parehong titlebar, dahil itinatakda ng Omarchy ang mga ito para gamitin ang system title bar. Ang isang browser na ibinalik mo sa sarili nitong frame ay nilalaktawan ang titlebar at ginagamit ang sarili nitong header sa halip; mina-maximize ito ng `Super + Alt + F`, at mini-minimize ito ng `Super + M`.

### Ang dock

Bawat workspace ay may dock, kasama ang iyong mga naka-pin na app, lahat ng tumatakbo, at isang apps button na nagbubukas ng grid ng bawat app. Binubuksan din ng `Super + Alt + Space` at ng _Apps_ sa menu ng Omarchy ang grid na iyon. Nananatiling nakalabas ang dock habang walang laman ang isang workspace, at kapag nagkaroon na ng window ang workspace ay nagtatago ito hanggang sa maabot ng pointer ang gilid nito. Ganap itong itinatago ng isang fullscreen na window.

![Ang dock na ipinapakita sa ibabaw ng dalawang naka-tile na window, ang file manager at Neovim](images/navigation-dock-windows.webp)

![Ang grid ng mga app na may field ng paghahanap at isang icon para sa bawat naka-install na app](images/navigation-apps-grid.webp)

| Gawin ito | Para |
| --- | --- |
| Mag-click ng isang app | Buksan ito, o dalhin sa harapan ang window nito. Mag-click ulit para umikot sa mga window nito |
| Mag-middle-click ng isang app | Magbukas ng bagong window |
| Mag-right-click ng isang app | Panatilihin ito sa dock, alisin ito, o isara ito |
| I-drag ang isang icon sa kahabaan ng dock | Ilipat ito. Ang pag-drag ng isang tumatakbong app sa pagitan ng iba ay pinapanatili ito roon |
| I-drag ang apps button patungo sa ibang gilid ng screen | Ilipat ang dock doon |
| Mag-right-click sa apps button | Itakda ang _Position_, _Layout_, _Visibility_, at _Background_ |
| Mag-right-click ng isang app sa grid, o pindutin ang `Delete` | I-uninstall ito |

Ilang app ang sumasagot nang iba sa isang click. Ibinabalik lang ng Files ang isang window mula sa workspace na kinaroroonan mo at kung hindi ay nagbubukas ng bago. Palaging nagsisimula ang Terminal at Agent ng isa pang window, bagaman bumabalik muna ang isang naka-minimize na window. Ang mga app na pinapanatili mo sa dock ay kupas habang hindi tumatakbo ang mga ito.

Ang menu ng apps button, ang _Itsura_ sa menu ng Omarchy, at mga command sa isang terminal ay pawang nagbabago ng parehong mga setting:

| Setting | Ano ang ginagawa nito | Sa menu ng Omarchy | Mula sa isang terminal |
| --- | --- | --- | --- |
| _Position_ | Pinipili ang gilid ng screen kung saan nakaupo ang dock | _Itsura > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Itinatakda [ang default na layout](#the-default-layout) | _Itsura > Layout ng Workspace_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Pinapanatiling palaging nakabukas ang dock, pinapatago ito sa unang app, o pinapanatili itong palaging nakatago | _Itsura > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Pinapanatiling palaging _Glassy_ o _Clear_ ang mga icon | _Itsura > Dock > Background_ | `omarchy dock background glassy` |

Maliban kung magtatakda ka ng background, nakatayo nang hubad ang mga icon sa isang walang lamang workspace, at sa isang glassy na shelf na nagpapalabo sa anumang nasa likod ng mga ito kapag nagkaroon na ng window ang workspace.

Para patayin ang dock, gamitin ang _Itsura > Dock > Visibility > Disable_ o ang `omarchy dock visibility off`. Lalabas lang ito pagkatapos habang naka-minimize ang isang window, para maibalik mo ang window na iyon, maliban kung may [listahan ng window o menu bar](09-the-top-bar.md#a-taskbar-or-a-menu-bar) ang bar.

### Mga icon sa desktop

Hubad ang desktop pagdating nito. Naglalagay ang _Itsura > Mga Icon sa Desktop_ ng mga icon sa kaliwa o kanang panig nito, para sa iyong computer, home folder, mga dokumento, disk, network, browser, terminal, mga setting at trash. Mag-double-click ng isa para buksan ito.

Para magkaroon lang ng ilan sa mga ito, pangalanan ang mga gusto mo, sa pagkakasunud-sunod:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Pagpapangkat ng mga window

Ang isang grupo ay ilang window na naghahati sa isang tile, tulad ng mga tab. Nagpapangkat ka ng mga window gamit ang `Super + G`. Kapag nasa isang grupo ka na, bawat window na sisimulan mo habang aktibo iyon ay mapapabilang sa grupo. Maaari kang lumipat sa pagitan ng mga nakapangkat na window na ito gamit ang `Super + Ctrl + Arrow Left/Right` o ang `Super + Alt + 1/2/3/4` para direktang pumunta sa mga nakapangkat na window sa pagkakasunud-sunod.

Maaari mong ilipat ang isang window palabas ng pagpapangkat gamit ang `Super + Alt + G` o buwagin ang buong grupo sa pamamagitan ng pagpindot ulit sa `Super + G`. Panghuli, maaari mong ilipat ang mga window sa labas ng grupo papasok dito gamit ang `Super + Alt + Arrows`.

### Pag-pop ng mga window

Maaari mong i-pop out ang isang window mula sa alokasyon nito sa workspace gamit ang `Super + O`. Ipi-pin nito iyon bilang isang floating window na sumusunod sa iyo sa anumang workspace na puntahan mo. Maganda para sa mga video player at mga katulad nito.

![Ang activity monitor na pinalabas at lumulutang sa ibabaw ng dalawang naka-tile na window](images/navigation-popped-window.webp)

### Scratchpad na workspace

May espesyal na full-size na scratchpad na workspace na pumapatong sa anumang workspace na kasalukuyan mong kinaroroonan. Ina-access mo ang nasa loob nito gamit ang `Super + S`, at naglalagay ka ng mga window doon gamit ang `Super + Alt + S`.

Gumagana ito nang maayos para sa mga control o isang terminal na gusto mong mabilis na makipag-ugnayan nang hindi umaalis sa kasalukuyang workspace.

### Quake console

Panghuli, may kalahating-taas na Quake console na bumababa sa ibabaw ng anumang workspace na kasalukuyan mong kinaroroonan. I-toggle ito gamit ang `Super + the key above Tab` (grave sa mga US layout), at maglagay ng window doon gamit ang `Super + Shift + the key above Tab`.

Sa unang pagbukas nito, magsisimula ito ng isang terminal. Kung mas gusto mong naroon ang iyong default na [agent](32-ai.md), piliin ito sa ilalim ng _Setup > Keyboard > Qconsole_. Ang mga makinang na-install bago nagkaroon ng setting na ito ay mananatili sa agent hanggang sa baguhin mo ito.

Habang isang window lang ang hawak ng console, bumababa ito bilang isang nakagitnang panel sa halip na sumaklaw sa screen. Maglagay ng ikalawang app dito at babalik ito sa buong lapad, para magkaroon ng puwang ang dalawa na maupo nang magkatabi.

Para ilipat ang isang window palabas ng scratchpad o ng console, direktang ipadala ito sa ibang workspace gamit ang tulad ng `Super + Shift + 1`.

### Kailangan lang masanay rito!

Aabutin ng kaunting panahon para masanay sa pag-navigate sa iyong desktop nang ganito, pero kapag nasanay ka na, mahihirapan ka nang bumalik sa isang tradisyonal na karanasan sa desktop na pinapatakbo ng mouse!
