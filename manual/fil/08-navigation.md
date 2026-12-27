# Mga Window at Workspace

Ang Omarchy ay isang tiling desktop: inaayos ng mga window ang kanilang mga sarili upang punan ang screen sa halip na magpatong-patong, at lumilipat ka sa pagitan ng mga ito, at sa pagitan ng mga workspace (mga virtual desktop), mula sa keyboard. Lahat sa Omarchy ay nangyayari sa pamamagitan ng keyboard. _LAHAT!_

Kapag unang nagbukas ang system, makakakuha ka ng walang laman na workspace na may top bar at dock, at maaari mong i-click ang isang app sa dock o ang logo ng Omarchy sa top bar. Ngunit ang mabilis na paraan ay pindutin ang `Super + Space` upang ilabas ang menu ng Omarchy, at mula rito ay magagawa mo na ang halos lahat ng bagay.

![Isang walang laman na workspace na may top bar sa itaas at dock ng mga naka-pin na app sa ibaba](images/navigation-dock.webp)

Ngunit ang menu ng Omarchy ay hindi pa nga nilalayon na maging pangunahing paraan upang patakbuhin ang system sa karamihan ng oras. Maaari ka pang maging mas mabilis kaysa riyan! Lahat ng pinakamahahalagang app ay direktang nakatali sa mga indibidwal na hotkey. Sinisimulan mo ang terminal gamit ang `Super + Return` at ang isang browser gamit ang `Super + Shift + Return`. Subukang gawin ang isa pagkatapos ang isa pa, at makikita mo ang mahika ng tiling ng Hyprland sa pagkilos:

![Isang browser at isang terminal na magkatabing naka-tile](images/navigation-browser-terminal.webp)

Pagkatapos ay maaari mong pindutin ang `Super + J` upang pagsapin-sapin ang mga ito sa ibabaw ng isa't isa sa halip na magkatabi:

![Ang browser na nakapatong sa ibabaw ng terminal](images/navigation-stacked.webp)

Pindutin muli ang `Super + J` upang ibalik ang mga ito sa kanilang magkatabing posisyon. Pagkatapos ay subukan ang `Super + Shift + Arrow Right` habang nasa browser upang pagpalitin ang mga window.

Ngayon subukan ang `Super + Shift + T` upang simulan ang Activity Monitor. Lalabas iyon bilang isang lumulutang na window, na may titlebar na maaari mong hilahin at mga button upang i-minimize, i-maximize, i-tile, at isara ito. Bawat lumulutang na window ay nagkakaroon ng isa, nasaan man ito. Maaari mo itong i-tile gamit ang tile button nito o ang `Super + T` (at pindutin muli iyon upang gawin itong lumulutang muli, dahil ang isang naka-tile na window ay walang titlebar). Ngayon pindutin ang `Super + Shift + F` upang buksan ang file manager. Magkakaroon ka ng isang maayos na apat-na-bahaging setup:

![Apat na naka-tile na window: browser, terminal, activity monitor, at file manager](images/navigation-fourway-tiling.webp)

### Paggalaw sa paligid

Ito ang mga hotkey na gagamitin mo buong araw. Ang buong listahan ay nasa [mga hotkey](10-hotkeys.md), at ipinapakita ito ng `Super + K` sa screen.

| Hotkey | Tungkulin |
| --- | --- |
| `Super + Arrow` | Ilipat ang focus sa window sa direksyong iyon. Lilipat ang cursor sa gitna nito, at sa gilid ng isang screen, magpapatuloy ang focus sa monitor sa panig na iyon |
| `Super + Shift + Arrow` | Ipagpalit ang window sa window sa direksyong iyon |
| `Super + 2` | Pumunta sa ikalawang workspace |
| `Super + Shift + 2` | Ilipat ang window na may focus sa ikalawang workspace (ibabalik ito ng `Super + Shift + 1`) |
| `Super + Shift + Alt + 2` | Ilipat ang window na may focus sa ikalawang workspace nang hindi lumilipat dito |
| `Super + W` o `Super + Q` | Isara ang window |
| `Ctrl + Alt + Delete` | Isara ang lahat ng window |
| `Super + F` | Full screen |
| `Super + Alt + F` | Buong lapad, habang pinapanatili ang top bar |
| `Super + Ctrl + F` | Full screen sa loob ng window (maganda para sa YouTube!) |

Kung pinipindot mo nang matagal ang `Super` at ginagamit mo ang mouse upang mag-click sa isang window, maaayos mo kung saan ito nakaupo. Kung pinipindot mo nang matagal ang `Super` at ginagamit mo ang kanang button ng mouse, malaya mong mababago ang laki ng window.

### Higit sa isang monitor

Sa higit sa isang monitor, ang bawat monitor ay may sarili nitong mga workspace 1 hanggang 10, at ipinapakita ng top bar ng bawat monitor ang sarili nitong mga workspace at ang kasalukuyang ipinapakita nito.

- Pumupunta ang `Super + 2` sa ikalawang workspace ng monitor na kinaroroonan mo.
- Iniikot ng `Super + Tab` ang mga workspace sa monitor na kinaroroonan mo.
- Inililipat ng `Super + Shift + Ctrl + Arrows` ang window na kinaroroonan mo sa monitor sa direksyong iyon, sa workspace na ipinapakita nito.
- Inililipat ng `Super + Shift + Alt + Arrows` ang workspace na kinaroroonan mo sa monitor sa direksyong iyon, kung saan kukunin nito ang parehong numero kung libre ito.

Pinapanatili ng isang monitor ang mga workspace nito kapag tinanggal mo ito sa saksakan: sasama ang mga ito sa ibang screen, na binibilang pagkatapos ng mga mayroon na ito, at babalik sa kanilang mga dating numero kapag bumalik ang monitor.

### Dwindle kumpara sa scrolling layout

Ang default na layout ng Omarchy ay tinatawag na dwindle. Pinapanatili nitong nakikita sa lahat ng oras ang lahat ng window na binubuksan mo sa isang workspace, kahit kailangan pa nitong paliitin ang mga ito.

![Ang dwindle layout na may tatlong window na naghahati sa isang workspace](images/navigation-dwindle-layout.webp)

Ngunit maaari mo ring piliing gawing scrolling layout ang isang workspace kung saan ang mga window ay nakahilera nang magkatabi, lampas sa nakikitang gilid ng display. O maaari mo itong gawing floating, kung saan malayang nagpapatong-patong ang mga window at ikaw mismo ang naglalagay sa mga ito.

![Ang scrolling layout na may dalawang window na kasingtaas ng buong screen at isang paunawang nagsasabing nakatakda sa scrolling ang layout ng workspace](images/navigation-scrolling-layout.webp)

Ginagawang floating ng pagpindot sa `Super + L` ang isang workspace, ginagawa itong scrolling ng isa pang pagpindot, at ibinabalik ito sa dwindle ng ikatlong pagpindot. Dumadaan ang `Super + Alt + L` sa mga ito sa kabaligtarang direksyon.

Minamarkahan ng top bar ang workspace na kinaroroonan mo ayon sa layout nito: isang parisukat para sa dwindle, isang tatsulok para sa floating, at isang bilog para sa scrolling. Iniikot din ng pag-click sa markang iyon ang layout, at ganoon din ang ginagawa ng display key sa mga laptop na mayroon nito.

Ang pagpili ay bawat workspace, at nananatili ito. Kaya maaari mong panatilihin ang workspace 1 sa dwindle para sa pagba-browse at ang workspace 2 sa scrolling para sa code, at babalik ang mga ito sa ganoong ayos pagkatapos ng isang restart.

Ang isang window na lumulutang pa rin (isa na inilabas mo gamit ang `Super + T`, o isang app na palaging bumubukas nang lumulutang) ay mananatiling lumulutang kapag bumalik ang workspace sa tiling.

### Ang default na layout

Ang mga bagong workspace, at anumang hindi mo pa nabibigyan ng sarili nitong layout gamit ang `Super + L`, ay gumagamit ng default na layout. Piliin ito sa ilalim ng _Appearance > Workspace Layout_: Tiling, Floating, o Scrolling. Itinatakda ito ng `omarchy hyprland workspace layout default scrolling` mula sa isang terminal.

Nire-reset ng pagbabago sa default ang bawat workspace na walang window patungo rito, habang pinapanatili ng isang workspace na may mga window ang layout na mayroon ito. Ang isang window na naka-minimize sa dock ay binibilang pa rin bilang isang window sa workspace na iniwan nito.

### Mga floating workspace

Gumagana ang isang floating workspace tulad ng isang tradisyonal na desktop: nagpapatong-patong ang mga window, at ikaw mismo ang gumagalaw at nagpapalaki o nagpapaliit sa mga ito. Nagkakaroon ang bawat window ng titlebar sa mga kulay ng iyong tema, na may mga button upang i-minimize, i-maximize, i-tile, at isara.

![Isang floating workspace na may nagpapatong-patong na mga window, bawat isa ay may titlebar at mga button para sa minimize, maximize, tile, at close](images/navigation-floating-workspace.webp)

- I-click ang isang window upang dalhin ito sa unahan.
- Baguhin ang laki nito mula sa anumang gilid o sulok.
- I-double-click ang isang titlebar upang i-maximize ang window habang pinapanatiling nakikita ang top bar, at muli upang maibalik ang dati nitong laki.
- Mini-minimize din ng `Super + M` ang window na may focus. Naghihintay sa dock ang isang naka-minimize na window; i-click ang app nito upang ibalik ito.

Nakakakuha ang Chrome at iba pang browser na nakabatay sa Chromium ng parehong titlebar, dahil itinatakda ng Omarchy ang mga ito upang gamitin ang system title bar. Lalaktawan ng isang browser na ibinalik mo sa sarili nitong frame ang titlebar at gagamitin nito ang sarili nitong header sa halip; mini-maximize ito ng `Super + Alt + F`, at mini-minimize ito ng `Super + M`.

### Ang dock

Ang bawat workspace ay may dock, kasama ang iyong mga naka-pin na app, lahat ng tumatakbo, at isang apps button na nagbubukas ng grid ng bawat app. Binubuksan din ng `Super + Alt + Space` at ng _Apps_ sa menu ng Omarchy ang grid na iyon. Nanatiling nakalabas ang dock habang walang laman ang isang workspace, at kapag nagkaroon na ng window ang workspace ay nagtatago ito hanggang maabot ng pointer ang gilid nito. Ganap itong itinatago ng isang fullscreen na window.

![Ang dock na ipinapakita sa ibabaw ng dalawang naka-tile na window, ang file manager at Neovim](images/navigation-dock-windows.webp)

![Ang apps grid na may field para sa paghahanap at isang icon para sa bawat naka-install na app](images/navigation-apps-grid.webp)

| Gawin ito | Upang |
| --- | --- |
| I-click ang isang app | Buksan ito, o dalhin sa unahan ang window nito. I-click muli upang umikot sa mga window nito |
| I-middle-click ang isang app | Magbukas ng bagong window |
| I-right-click ang isang app | Panatilihin ito sa dock, alisin ito roon, o isara ito |
| I-drag ang isang icon sa kahabaan ng dock | Ilipat ito. Ang pag-drag sa isang tumatakbong app sa pagitan ng iba ay nagpapanatili rito roon |
| I-drag ang apps button patungo sa ibang gilid ng screen | Ilipat ang dock roon |
| I-right-click ang apps button | Itakda ang _Position_, _Layout_, _Visibility_, at _Background_ |
| I-right-click ang isang app sa grid, o pindutin ang `Delete` | I-uninstall ito |

Iba ang sagot ng ilang app sa isang click. Ibinabalik lamang ng Files ang isang window mula sa workspace na kinaroroonan mo at kung hindi ay magbubukas ito ng bago. Palaging nagsisimula ang Terminal at Agent ng isa pang window, bagaman nauunang bumalik ang isang naka-minimize na window. Malabo ang mga app na pinapanatili mo sa dock habang hindi tumatakbo ang mga ito.

Binabago ng menu ng apps button, ng _Appearance_ sa menu ng Omarchy, at ng mga command sa isang terminal ang parehong mga setting:

| Setting | Ano ang ginagawa nito | Sa menu ng Omarchy | Mula sa isang terminal |
| --- | --- | --- | --- |
| _Position_ | Pinipili ang gilid ng screen kung saan nakaupo ang dock | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Itinatakda [ang default na layout](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Pinapanatiling palaging nakabukas ang dock, pinatatago ito ng unang app, o pinapanatili itong palaging nakatago | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Pinapanatiling palaging _Glassy_ o _Clear_ ang mga icon | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Maliban kung magtakda ka ng background, nakatayo nang hubad ang mga icon sa isang walang laman na workspace, at sa isang glassy na istante na nagpapalabo sa anumang nasa likod ng mga ito kapag nagkaroon na ng window ang workspace.

Upang patayin ang dock, gamitin ang _Appearance > Dock > Visibility > Disable_ o ang `omarchy dock visibility off`.

### Mga icon sa desktop

Hubad ang desktop pagdating nito. Naglalagay ang _Appearance > Desktop Icons_ ng mga icon sa kaliwa o kanang bahagi nito, para sa iyong computer, home folder, mga dokumento, disk, network, browser, terminal, mga setting at trash. I-double-click ang isa upang buksan ito.

Upang ilan lamang sa mga ito ang magkaroon, pangalanan ang mga gusto mo, sa pagkakasunud-sunod:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Pagpapangkat ng mga window

Ang isang grupo ay ilang window na naghahati sa isang tile, tulad ng mga tab. Pinapangkat mo ang mga window gamit ang `Super + G`. Kapag nasa isang grupo ka na, ang bawat window na sisimulan mo habang aktibo iyon ay mapapabilang sa grupo. Maaari kang lumipat sa pagitan ng mga nakagrupong window na ito gamit ang `Super + Ctrl + Arrow Left/Right` o ang `Super + Alt + 1/2/3/4` upang direktang pumunta sa mga nakagrupong window ayon sa pagkakasunud-sunod.

Maaari mong ilipat ang isang window palabas ng pagpapangkat gamit ang `Super + Alt + G` o buwagin ang buong grupo sa pamamagitan ng pagpindot muli sa `Super + G`. Panghuli, maaari mong ilipat ang mga window sa labas ng grupo papasok dito gamit ang `Super + Alt + Arrows`.

### Paglalabas ng mga window

Maaari mong ilabas ang isang window mula sa alokasyon nito sa workspace gamit ang `Super + O`. Ipi-pin nito iyon bilang isang lumulutang na window na sumusunod sa iyo sa anumang workspace na puntahan mo. Maganda para sa mga video player at mga katulad nito.

![Ang activity monitor na inilabas at lumulutang sa ibabaw ng dalawang naka-tile na window](images/navigation-popped-window.webp)

### Scratchpad workspace

May isang espesyal na full-size na scratchpad workspace na pumapatong sa anumang workspace na kasalukuyan mong kinaroroonan. Ina-access mo ang nasa loob nito gamit ang `Super + S`, at naglalagay ka ng mga window roon gamit ang `Super + Alt + S`.

Mahusay itong gumagana para sa mga control o isang terminal na gusto mong mabilis na gamitin nang hindi umaalis sa kasalukuyang workspace.

### Quake console

Panghuli, may isang kalahating-taas na Quake console na bumababa sa ibabaw ng anumang workspace na kasalukuyan mong kinaroroonan. I-toggle ito gamit ang `Super + the key above Tab` (grave sa mga US layout), at maglagay ng window roon gamit ang `Super + Shift + the key above Tab`.

Sa unang pagbukas nito, magsisimula ito ng isang terminal. Kung mas gusto mong naroon ang iyong default na [agent](32-ai.md), piliin ito sa ilalim ng _Setup > Keyboard > Qconsole_. Mananatili sa agent ang mga makinang na-install bago pa umiral ang setting na ito hanggang baguhin mo ito.

Habang isang window lamang ang hawak ng console, bumababa ito bilang isang panel na nakagitna sa halip na sumaklaw sa screen. Maglagay ka ng ikalawang app dito at babalik ito sa buong lapad, upang magkaroon ng puwang ang dalawa na magkatabing maupo.

Upang ilipat ang isang window palabas sa scratchpad o sa console, ipadala ito nang direkta sa ibang workspace gamit ang isang bagay tulad ng `Super + Shift + 1`.

### Kailangan lang masanay!

Kailangan ng kaunting panahon upang masanay sa paggalaw sa iyong desktop nang ganito, ngunit kapag nasanay ka na, mahihirapan ka nang bumalik sa isang tradisyonal na karanasan sa desktop na pinapatakbo ng mouse!
