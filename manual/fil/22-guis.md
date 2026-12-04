# GUIs

## Files

Ang Files (Folio) ay ang graphical file manager. Binubuksan ito ng `Super + Shift + F`, at binubuksan ito ng `Super + Shift + Alt + F` sa directory na kinaroroonan ng iyong terminal, na nakakatipid sa maraming pag-click. Hinahayaan ka ng `Ctrl + L` na mag-type ng path, at ang pagpindot ng `Space` sa anumang file ay nagpapakita nito nang buong laki nang hindi ito binubuksan.

Isaksak mo ang isang USB stick o isang SD card at awtomatiko itong mai-mount, kaya lalabas lang ito sa sidebar. Para sa anumang mas maselan — pag-format ng drive, pagsuri ng SMART health, paggawa ng mga partition — ilunsad ang _Disks_ mula sa app launcher (`Super + Space`).

Humihingi ng password ang isang encrypted drive kapag isinaksak ito. Para mag-unlock ito nang mag-isa, magdagdag ng keyfile dito gamit ang `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` at ilagay ang keyfile na iyon sa `~/.config/omarchy/drive-keys/<UUID>`, pinangalanan ayon sa UUID na inilalabas ng `lsblk -dno UUID /dev/sdX1` para sa encrypted partition, at nababasa mo lang (`chmod 600`). Kung nawawala o tinanggihan ang keyfile na iyon, hihingan ka ng password gaya ng dati.

Sumusunod ang pag-double-click sa mga makatwirang default: bumubukas ang mga larawan, video, at musika sa Omaview, ang mga PDF sa Document Viewer, ang Markdown sa Omawrite, at ang plain text sa iyong editor, Plain maliban kung pumili ka ng iba sa ilalim ng _Setup > Defaults > Editor_.

## Disktree

Kapag napuno ang drive at wala kang ideya kung ano ang kumakain dito, ilunsad ang [Disktree](https://github.com/tobi/disktree) mula sa app launcher (`Super + Space`). Nagpapakita ito ng graphical treemap ng iyong home directory. Mas maraming space ang sinasakop ng mas malalaking block; pumasok sa mga directory gamit ang keyboard o mouse, markahan kung ano ang dapat alisin, at suriin ang iyong mga pinili bago mag-alis ng anuman. Patakbuhin ang `disktree --disk` para i-scan ang buong disk.

## Obsidian

Ang [Obsidian](https://obsidian.md/) ay isang libre at lubhang napapalawak na application sa pagkuha ng mga tala na gumagamit ng mga simpleng Markdown file para sa storage.

Libre ang Obsidian para sa lahat ng layunin, kabilang ang personal, komersyal, at non-profit na paggamit.

Nag-aalok din ang Obsidian ng isang [komersyal na add-on para sa pag-sync](https://obsidian.md/sync) sa mga mobile app sa iOS at Android. (https://obsidian.md/pricing).

Sinisimulan mo ang Obsidian gamit ang `Super + Shift + O`. Para gamitin ang theme syncing, dapat mong piliin ang `Omarchy` theme sa ilalim ng settings.

## Omawrite

Ang [Omawrite](https://github.com/omacom-io/omawrite) ay ang sariling napakasimpleng Markdown writing app ng Omarchy. Walang mga vault, walang mga plugin, ikaw lang at ang mga salita.

Sinisimulan mo ang Omawrite gamit ang `Super + Shift + W`.

## Plain

Ang [Plain](https://github.com/omacom/plain) ay ang sariling napakasimpleng text editor ng Omarchy para sa mga config file, na may mga regular na key tulad ng `Ctrl + S`, `Ctrl + Z`, at `Ctrl + F`. Ito ang default editor sa mga bagong install, kaya ito ang nagbubukas ng mga config at text file maliban kung pumili ka ng iba sa ilalim ng _Setup > Defaults > Editor_.

Sinisimulan mo ang Plain gamit ang `Super + Shift + N`, o bilang _Text Editor_ sa pamamagitan ng application launcher (`Super + Space`).

## Fantasi

Gumagawa ang [Fantasi](https://github.com/omacom/fantasi) ng mga larawan, video clip, at kanta sa sarili mong machine gamit ang [mga lokal na modelo](17-ai.md#local-models) ng Omarchy. Maglarawan ng isang larawan at panoorin itong lumitaw, pagkatapos ay baguhin ito sa pamamagitan ng pagsasabi kung ano ang dapat magbago.

Sinisimulan mo ang Fantasi sa pamamagitan ng application launcher (`Super + Space`).

## Flowtunes

Tumutugtog ang [Flowtunes](https://github.com/omacom/flowtunes) ng walang katapusang musika sa genre na pinili mo, na ginawa sa sarili mong machine ng lokal na music model.

Sinisimulan mo ang Flowtunes sa pamamagitan ng application launcher (`Super + Space`).

## Pinta

Ang [Pinta](https://www.pinta-project.com/) ay isang pangunahing tool sa pag-edit ng larawan na mahusay para sa pag-crop, pag-resize, at iba pang pangunahing pagmamanipula. Huwag lang umasa ng alternatibo sa Photoshop. Pero mayroon pa rin itong Magic Wand at mga layer!

Sinisimulan mo ang Pinta sa pamamagitan ng application launcher (`Super + Space`).

## Aether

Ang [Aether](https://github.com/bjarneo/aether) ay isang theming application na maaaring kumuha ng mga kulay mula sa isang background image at gawin itong isang kumpleto at magkakaugnay na theme. Ito ang pinakamadaling paraan para [gumawa ng sarili mong theme](43-making-your-own-theme.md).

Sinisimulan mo ang Aether sa pamamagitan ng application launcher (`Super + Space`).

## LocalSend

Hinahayaan ka ng [LocalSend](https://localsend.org/) na magpadala ng mga file sa iba pang device sa parehong network na nagpapatakbo ng app, tulad ng AirDrop ng Apple. Gayunpaman, cross-platform ito, kaya makakapagpadala ka ng mga file papunta at mula sa Windows, macOS, Android, iOS, at siyempre Linux.

Maaari mong buksan ang Share menu sa `Super + Ctrl + S` o sa ilalim ng _Trigger > Share_ sa Omarchy menu. Binibigyan ka nito ng apat na opsyon:

- Ipinapadala ng **Clipboard** ang anumang kinopya mo bilang isang text file. Mahusay para mailagay ang isang link o isang snippet sa iyong phone nang hindi nag-e-email sa sarili mo.
- Nagbubukas ang **File** ng isang file picker kung saan makakapili ka ng ilan nang sabay-sabay.
- Ipinapadala ng **Folder** ang isang buong directory.
- Binubuksan ng **Receive** ang LocalSend mismo para makapagpadala sa iyo ang ibang device ng isang bagay.

Gumagana rin ang parehong bagay mula sa terminal gamit ang `omarchy share clipboard`, `omarchy share file [path]`, at `omarchy share folder [path]`. Iwanan ang path at makukuha mo ang picker.

Maaari ka ring magpadala nang diretso mula sa file manager: i-right-click ang anumang pinili sa Files at ibahagi ito gamit ang LocalSend.

Nakasara bilang default ang firewall ng Omarchy maliban sa port ng LocalSend, kaya gumagana ito agad sa isang bagong install. Tingnan ang [seguridad](48-security.md).

## LibreOffice

Ang [LibreOffice](https://www.libreoffice.org/) ay isang kumpletong office package na may word processor, spreadsheet, mga presentation, drawing application, at marami pa. Tugma ito sa mga file mula sa Microsoft Office, kaya isa itong mahusay na paraan para mabuksan ang mga Word document na iyon.

Sinisimulan mo ang LibreOffice sa pamamagitan ng application launcher (`Super + Space`).

## Hype

Ang [Hype](https://github.com/omacom/hype) ay ang sariling napakasimpleng presentation app ng Omarchy. Ang iyong deck ay isang nag-iisang Markdown file na katabi ang mga larawan at video nito: isulat ang bawat slide sa ibaba ng isang live preview, i-drag ang mga slide ayon sa pagkakasunod-sunod, pagkatapos ay mag-present nang fullscreen o mag-export sa PDF at PowerPoint. Nasasaklaw pa nito ang iyong Omarchy theme.

Sinisimulan mo ang Hype sa pamamagitan ng application launcher (`Super + Space`). Pindutin ang `?` sa loob nito para makita ang bawat shortcut.

## Signed

Ang [Signed](https://github.com/omacom/signed) ay ang sariling napakasimpleng paraan ng Omarchy para pumirma ng mga PDF at punan ang mga ito. Ilagay ang iyong naka-save na pirma, text, at petsa ngayon saanman sa isang page, pagkatapos ay mag-save ng isang pinirmahang kopya katabi ng orihinal. Tingnan ang [Pagpuno ng mga PDF](27-filling-out-pdfs.md) para sa kung paano.

Sinisimulan mo ang Signed sa pamamagitan ng application launcher (`Super + Space`), o magbukas ng isang PDF gamit ito mula sa file manager.

## Game Vibes

Ang Game Vibes, sa application launcher (`Super + Space`), ay kung saan naroon ang maliliit na laro ng Omarchy: Checkmate, isang 3D chess game laban sa isang kaibigan o sa built-in na kalaban; Cards, Klondike solitaire; Death Wish, isang pixel-precise na platformer ng sampung kuwartong puno ng mga spike at lagari; at Neon Swarm, isang arcade shooter. Iisa ang bawat isa na web page na sumusunod sa iyong theme. Pumili ng isa gamit ang mga arrow at `Enter`, at bumalik sa listahan gamit ang `Esc` mula sa title screen ng isang laro o `Q` habang naka-pause ito. Bumubukas ito nang full screen: ginagawa itong window ng `Super + F`, at isinasara ito ng `Super + W`. Pindutin ang `N` sa listahan para magsimula ng isang bagong laro kasama ang iyong agent, o `V` sa isang laro para buksan ito nang katabi ang agent chat at patuloy itong gawin nang live.

Lumalabas din dito ang mga larong ginagawa mo kasama ang isang agent: piliin ang _Make something cool → Game_ sa agents panel at maglarawan ng isa, o pangalanan ang isang larong nasa Game Vibes na para patuloy itong gawin. Kinokopya ito ng agent sa `~/Games/vibes`, kung saan sa iyo ito para baguhin, at binubuksan ito kapag tapos na. Magagawa mo mismo ang kopyang iyon gamit ang `omarchy games vibes copy <game>`. Ang isang larong ibinahagi ng iba ay ini-install tulad ng isang theme: piliin ang _Install > Gaming > Game Vibes_ at i-paste ang git address nito, o patakbuhin ang `omarchy games vibes install <git-repo-url>`. Tinatanggal itong muli ng _Remove > Gaming_, at kumukuha ng mga bagong bersyon ang _Update > Game Vibes Games_. Ginagamit ng mga laro ang kopya ng three.js na kasama ng Omarchy, kaya naglalaro ang mga ito nang walang koneksyon.

## Omacalc

Ang [Omacalc](https://github.com/omacom-io/omacalc) ay ang sariling napakasimpleng calculator ng Omarchy, na bumubukas sa isang floating window.

Sinisimulan mo ang Omacalc gamit ang `Super + Shift + Q` (o ang calculator key, kung mayroon nito ang iyong keyboard).

## Signal

Ang [Signal](https://signal.org/) ay ang nanguna sa E2E encrypted messaging, at isang mahusay na opsyon sa komunikasyon para sa sinumang mas gustong hindi dumaan sa isa sa malalaking tech conglomerate.

Sinisimulan mo ang Signal gamit ang `Super + Shift + G`. Hindi ito bahagi ng base install, kaya sa unang pagkakataong pindutin mo iyon, aalukin ka ng Omarchy na i-install ito para sa iyo (nasa ilalim din ito ng _Install > Service_ sa Omarchy menu).

## Omaview

Ang [Omaview](https://github.com/omacom/omaview) ay ang sariling napakasimpleng picture viewer at media player ng Omarchy: isang window para sa iyong mga larawan, video, at musika. Magbukas ng isang larawan at dadalhin ka ng mga arrow key sa iba pa sa folder nito, ginagawa ito ng `N` at `P` para sa anumang bagay, at ipinapakita ng `Ctrl + M` ang buong folder bilang isang grid. Ipinapakita rin nito ang mga HEIC, AVIF, at JPEG XL na larawan, at ipinagpapatuloy kung saan ka tumigil sa anumang mahaba.

Pindutin ang `F` para sa fullscreen, `E` para mag-edit ng larawan sa Omasnap o mag-trim ng video sa Omacut, `Ctrl + P` para mag-print ng larawan, at `Delete` para ilipat ang isang file sa Trash (ibinabalik ito ng `Ctrl + Z`). Pindutin ang `?` sa loob nito para makita ang bawat shortcut.

Sinisimulan mo ang Omaview bilang _Media Viewer_ sa pamamagitan ng application launcher (`Super + Space`), o mag-double-click lang ng isang larawan, video, o kanta sa file manager.

## Omacut

Ang [Omacut](https://github.com/omacom-io/omacut) ay ang sariling napakasimpleng video trimmer ng Omarchy. Kapag ang kailangan mo lang ay putulin ang simula at dulo ng isang clip, mas mahusay ito kaysa magbukas ng isang buong video editor.

Sinisimulan mo ang Omacut sa pamamagitan ng application launcher (`Super + Space`).

## Monologue

Ang [Monologue](https://github.com/omacom/monologue) ay ang sariling napakasimpleng webcam recorder ng Omarchy. Piliin ang iyong camera at microphone nang isang beses, pagkatapos ay pindutin ang `Space` para mag-record, at muli para i-pause at ipagpatuloy ang parehong take. Palagi itong nagre-record sa pinakamataas na resolution ng iyong camera, na may isang live microphone meter para masuri mo ang iyong mga level bago ka magsimula.

Itigil ang take at bubukas ito kaagad sa isang built-in editor. Mag-double-click ng isang clip para hatiin ito, i-drag ang mga handle para i-trim ang bawat piraso, at alisin ang mga bahaging ayaw mo. Pagkatapos ay i-save ito bilang isang MP4. Mananatili ang iyong orihinal na recording hanggang sa itapon mo ito, kaya maaari kang laging bumalik at putulin ito nang iba.

Sinisimulan mo ang Monologue sa pamamagitan ng application launcher (`Super + Space`).
