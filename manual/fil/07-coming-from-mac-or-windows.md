# Galing sa Mac o Windows

Kung gumugol ka ng maraming taon sa macOS o Windows, alam ng mga daliri mo ang isang daang bagay na nakalimutan na ng utak mo na natutunan niya kailanman. Ang kabanatang ito ang layer ng pagsasalin: kung saan napupunta ang mga instinct na iyon sa Omarchy. Malalim na tinalakay sa ibang bahagi ang mismong mga feature. Ito lang ang mapa.

### Ang Super ang sentro ng lahat

Lahat ng muscle memory na nabuo mo sa paligid ng Cmd o ng Windows key ay maililipat sa iisang key: Super. Iyon ang Windows key sa PC keyboard, at ito ang angkla ng halos bawat hotkey sa Omarchy.

Ang reflex mo sa Spotlight o Raycast o Start menu ay nagiging `Super + Space`. Binubuksan niyan ang menu ng Omarchy, na naglulunsad ng mga app, nagbabago ng mga setting, nag-i-install ng software, kumukuha ng screen, at halos lahat ng iba pa. Magsimulang mag-type para mag-filter. Ipinapakita ng `Super + Alt + Space` ang bawat app sa iisang grid, gaya ng ginagawa ng Launchpad. Tingnan ang [mga window at workspace](08-navigation.md).

### Walang mga icon sa desktop, at hindi nakikialam ang dock

Walang mga icon na aayusin sa desktop. May dock, pero nagtatago ito kapag may window na ang isang workspace, hanggang itulak mo ang pointer sa gilid nito ng screen (sa ibaba maliban kung ililipat mo ito). Tingnan ang [ang dock](08-navigation.md#the-dock).

Nagsisimula ang mga app mula sa isang hotkey o mula sa menu: `Super + Return` para sa terminal, `Super + Shift + Return` para sa browser, at `Super + K` para sa listahan ng lahat ng naka-map.

Ang iisang permanenteng bahagi ng UI ay [ang top bar](09-the-top-bar.md), na sumasaklaw sa dating ginagawa para sa iyo ng menu bar, system tray, at Notification Center. Halos bawat widget dito ay may ginagawa sa left, right, at middle click.

### Ang mga window ang nag-aayos ng sarili nila

Ang pinakamalaking pagbabago sa pag-iisip: hindi mo hinihila ang mga window kung saan-saan o ini-snap sa kalahati ng screen. Magbukas ka ng isang window at sasakupin nito ang buong screen. Magbukas ka ng pangalawa at hahatiin nila ito. Hindi mo kailanman huhukayin ang isang window mula sa ilalim ng isa pa, dahil hindi nagpapatong-patong ang mga window.

Kapag talagang kailangan mo ng floating window, ino-toggle ng `Super + T` ang aktibong window palabas ng tiling (at pabalik). Pero bigyan mo muna ng tunay na pagkakataon ang tiling. Ito ang puso ng buong bagay. Dadalhin ka ng [Mga window at workspace](08-navigation.md) dito.

Pamilyar ang pakiramdam ng mga workspace: sila ang Spaces ng macOS o mga virtual desktop ng Windows, maliban na talagang gagamitin mo sila, dahil dumidiretso ka sa isa gamit ang `Super + 1/2/3/4` at ipinapadala ng `Super + Shift + 1/2/3/4` ang aktibong window doon. Walang delay sa animation, instant na pagtalon lang. Ibig sabihin, baka hindi mo na nga kailangan ng maraming monitor, kung iyon ang nakasanayan mo noon.

### Gumagana lang ang copy at paste

Sa Mac, mayroon kang Cmd + C kahit saan. Sa Windows, mayroon kang Ctrl + C kahit saan, maliban sa terminal, kung saan pinapatay nito ang programa mo. Binibigyan ka ng Omarchy ng `Super + C`, `Super + X`, at `Super + V`, at gumagana sila kahit saan, pati sa terminal. Walang hiwalay na reflex na kailangang matutunan para sa shell.

Mga taga-Windows: ang clipboard history mo sa Win + V ay nasa `Super + Ctrl + V`, at naglalaman ito ng mga larawan pati na rin ng teksto. Tingnan ang [clipboard](11-unified-clipboard-history.md).

### Ang talahanayan ng pagsasalin

| Ang hinahanap mo | Sa Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / Start menu | `Super + Space`, ang menu ng Omarchy |
| AirDrop | LocalSend, sa pamamagitan ng `Super + Ctrl + S`. Tingnan ang [mga desktop app](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` o `Print Screen`. Tingnan ang [mga screenshot at recording](14-screenshots-recording.md) |
| I-share ang screen sa isang tawag | Simulan ito mula sa tawag, pagkatapos pumili ng screen, window, o region. Tingnan ang [pag-share ng screen](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Mga Printer at Scanner | _Print Settings_ sa grid ng mga app (`Super + Alt + Space`). Tingnan ang [paano ako magdadagdag ng printer?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Kasaysayan ng notification sa `Super + Shift + Alt + ,` |
| Time Machine (para sa system) | Awtomatikong [mga system snapshot](48-system-snapshots.md) sa bawat update |
| App Store / pag-download ng installer | _Install_ sa menu, o `omarchy pkg add`. Tingnan ang [iba pang mga package](17-other-packages.md) |
| System Settings / Control Panel | _Setup_ sa menu, na nag-e-edit ng mga plain na config file. Tingnan ang [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files, sa `Super + Shift + F`. Tingnan ang [mga desktop app](20-guis.md#files) |
| Safari / Edge | Google Chrome sa `Super + Shift + Return`; pumili ng iba sa ilalim ng _Setup > Defaults > Browser_. Tingnan ang [mga browser](18-browsers.md) |
| Preview / Photos | Omaview para sa mga larawan, video at musika, Document Viewer para sa mga PDF. Tingnan ang [mga desktop app](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, sa `Super + Shift + N`; pumili ng iba sa ilalim ng _Setup > Defaults > Editor_ |

### Talagang magkaiba ang ilang bagay

Maraming setting ang nasa mga text file na ine-edit mo, hindi sa mga panel na kini-click mo. Mukhang primitive iyon hanggang mapagtanto mo na ibig sabihin niyan, bawat tweak ay makikita, makokopya sa susunod mong machine, at mailalagay sa version control. Dadalhin ka ng menu na _Setup_ diretso sa tamang file at ire-restart ang anumang kailangang i-restart kapag tapos ka na.

Dumarating ang mga update sa pamamagitan ng iisang command, _Update > Omarchy_, na nag-a-update sa Omarchy mismo at sa bawat package sa system, na kumukuha muna ng snapshot. Walang mga per-app updater na nanggugulo sa iyo nang random. Tingnan ang [mga update](47-updates.md).

Nagmumula ang software sa isang package manager, hindi sa mga na-download na installer. Tingnan ang [iba pang mga package](17-other-packages.md).

At kapag nagsara ka ng window, talagang nagku-quit ang app. Walang limbo ng macOS kung saan patuloy na tumatakbo ang programa nang walang mga window. Ang `Super + W` (o `Super + Q`, kung iyon ang finger memory na dala mo) ay nangangahulugang wala na.

### Sa Mac hardware

Mahusay na tumatakbo ang Omarchy sa mga Intel Mac, at sa mga M1, M2 at M3 Mac gamit ang Omarchy for Apple Silicon. Tingnan ang [suporta sa Mac](05-mac-support.md). At mabait ang keyboard sa iyo: walang nire-remap ang Omarchy, at itinuturing ng Linux ang Command key bilang Super, kaya ang Super ay nasa eksaktong kinaroroonan ng Cmd dati. Hindi mapapansin ng hinlalaki mo ang paglipat.

### Bigyan mo ito ng dalawang linggo

Mas mabilis lumipat ang mga instinct kaysa sa inaakala mo. Basahin nang isang beses ang kabanata ng [mga hotkey](10-hotkeys.md), at tuwing mabablangko ka sa isang binding, pindutin ang `Super + K`. Ipinapakita nito sa iyo ang lahat. Iyon lang ang hotkey na talagang kailangan mong kabisaduhin.
