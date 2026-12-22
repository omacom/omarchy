# Mga Desktop App

Ito ang mga graphical na app na kasama ng Omarchy, para sa mga bagay na mas gusto mong hindi gawin sa terminal. Karamihan ay nagsisimula mula sa Omarchy menu (`Super + Space`, pagkatapos ay i-type ang pangalan), at ang mga gagamitin mo araw-araw ay may sarili nilang hotkey. May [sariling kabanata ang mga browser](18-browsers.md), gayundin ang mga [web app](19-web-apps.md) at [terminal app](29-tuis.md).

## Mga file at disk

### Files

Ang Files (Folio) ang graphical na file manager. Binubuksan ito ng `Super + Shift + F`, at binubuksan ito ng `Super + Shift + Alt + F` sa directory kung nasaan ang terminal mo, na nakakatipid ng maraming pag-click. Hinahayaan ka ng `Ctrl + L` na mag-type ng path, at ang pagpindot ng `Space` sa anumang file ay pinapakita ito nang buong laki nang hindi ito binubuksan.

![Ipinapakita ng Files ang Pictures folder sa mga column na may preview at mga detalye ng napiling larawan](images/guis-folio.webp)

Isaksak mo ang isang USB stick o isang SD card at awtomatiko itong mai-mo-mount, kaya lalabas na lang ito sa sidebar. Para sa anumang mas komplikado — pag-format ng drive, pag-check ng SMART health, paglikha ng mga partition — ilunsad ang _Disks_ mula sa Omarchy menu (`Super + Space`). Ang SMART ang sariling health report ng drive.

Hihingi ng password ang isang encrypted na drive kapag isinaksak ito. Para hayaan ang isa na mag-unlock nang mag-isa:

1. Magdagdag ng keyfile dito gamit ang `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Hanapin ang UUID ng encrypted na partition gamit ang `lsblk -dno UUID /dev/sdX1`.
3. Ilagay ang keyfile sa `~/.config/omarchy/drive-keys/<UUID>`, na ikaw lang ang makakabasa (`chmod 600`).

Kung nawawala o tinanggihan ang keyfile na iyon, hihingin sa iyo ang password gaya ng dati.

Sumusunod ang pag-double-click sa mga makatwirang default: bumubukas ang mga larawan, video, at musika sa Omaview, ang mga PDF sa Document Viewer, ang Markdown sa Omawrite, at ang plain text sa editor mo, Plain maliban kung pipili ka ng iba sa ilalim ng _Setup > Defaults > Editor_.

#### Ibang mga computer, mga network share, at mga telepono

Lumalabas nang kusa sa sidebar ng Files ang mga machine sa [Tailscale](36-networking.md#tailscale) network mo, at bumubukas sa pamamagitan ng SFTP. Iyon ang pinakamadaling paraan para maabot ang sarili mong mga computer.

Isang command muna sa terminal ang kailangan para sa isang Windows share o isang NAS. Kasama ng Omarchy ang kailangan para i-mount ang mga ito, pero walang button ang Files para dito:

```
gio mount smb://nas.local/photos
```

Hihingi ito ng username at password kung kailangan ng share ang mga iyon. Lalabas pagkatapos ang share bilang isang folder sa ilalim ng `/run/user/$UID/gvfs/`, na mabubuksan mo sa Files sa pamamagitan ng pagpindot ng `Ctrl + L` at pag-type ng path na iyon, at maipe-pin gamit ang `Ctrl + P` para isang click na lang ito sa susunod. Gumagana ang NFS sa parehong paraan gamit ang `nfs://server/path`. Dinidisconnect ito ng `gio mount -u smb://nas.local/photos`.

Gumagana ang isang Android phone sa parehong paraan sa pamamagitan ng USB cable. Itakda ang telepono sa _File transfer_ kapag tinanong nito kung para saan ang cable, pagkatapos ay patakbuhin ang `gio mount -li` para makita ang address nito (nagsisimula ito sa `mtp://`), i-mount iyon gamit ang `gio mount`, at lalabas ang storage nito sa parehong folder.

Hindi sinusuportahan ang mga iPhone sa pamamagitan ng cable. Gamitin sa halip ang [LocalSend](#localsend), na gumagana sa anumang teleponong nasa parehong Wi-Fi at hindi nangangailangan ng cable kahit ano.

#### Pagbukas ng file sa ibang app

Para buksan ang isang file sa iba kaysa sa default, i-right-click ito sa Files (o pindutin ang `Alt + Enter`) at piliing buksan ito sa ibang app.

Pinipili ang browser, terminal, at editor mo sa ilalim ng _Setup > Defaults_ sa Omarchy menu, at sinusunod ng bawat app ang pagpipiliang iyon.

Para sa anumang ibang uri ng file, binabago mo ang default mula sa terminal. Sabihin nating gusto mong bumukas ang mga PDF sa Chrome sa halip na sa Document Viewer:

1. Itanong kung anong uri ng file ito: sumasagot ang `xdg-mime query filetype ~/Documents/report.pdf` ng `application/pdf`.
2. Hanapin ang pangalan ng app: inililista ng `ls /usr/share/applications ~/.local/share/applications` ang bawat app bilang isang `.desktop` file, at ang sa Chrome ay `google-chrome.desktop`.
3. Pagsamahin ang dalawa: `xdg-mime default google-chrome.desktop application/pdf`.

Ipinapakita ng `xdg-mime query default application/pdf` kung ano ang nakatakda ngayon.

### Disktree

Kapag napuno ang drive at wala kang ideya kung ano ang kumakain dito, ilunsad ang [Disktree](https://github.com/tobi/disktree) mula sa Omarchy menu (`Super + Space`). Nagpapakita ito ng graphical na treemap ng home directory mo. Mas maraming espasyo ang kinukuha ng mas malalaking block; pumasok sa mga directory gamit ang keyboard o mouse, markahan kung ano ang dapat mawala, at suriin ang mga pinili mo bago mag-alis ng kahit ano. Patakbuhin ang `disktree --disk` para i-scan ang buong disk.

## Pagsusulat at opisina

### Plain

Ang [Plain](https://github.com/omacom/plain) ang sariling napakasimpleng text editor ng Omarchy para sa mga config file, na may mga regular na key tulad ng `Ctrl + S`, `Ctrl + Z`, at `Ctrl + F`. Ito ang default na editor sa mga bagong install, kaya ito ang nagbubukas ng mga config at text file maliban kung pipili ka ng iba sa ilalim ng _Setup > Defaults > Editor_.

![Ine-edit ng Plain ang isang Lua config file na may listahan ng file sa sidebar](images/guis-plain.webp)

Sinisimulan mo ang Plain gamit ang `Super + Shift + N`, o bilang _Text Editor_ sa pamamagitan ng Omarchy menu (`Super + Space`).

### Omawrite

Ang [Omawrite](https://github.com/omacom-io/omawrite) ang sariling napakasimpleng Markdown writing app ng Omarchy. Walang mga vault, walang mga plugin, ikaw at ang mga salita lang.

Sinisimulan mo ang Omawrite gamit ang `Super + Shift + W`.

### Obsidian

Ang [Obsidian](https://obsidian.md/) ay isang libre at lubos na napapalawak na note taking application na gumagamit ng mga simpleng Markdown file para sa storage.

Libre ang Obsidian para sa lahat ng layunin, kabilang ang personal, komersyal, at non-profit na paggamit. Nag-aalok din ito ng isang [komersyal na add-on para sa pag-sync](https://obsidian.md/sync) sa mga mobile app sa iOS at Android (tingnan ang [pagpepresyo](https://obsidian.md/pricing)).

Sinisimulan mo ang Obsidian gamit ang `Super + Shift + O`. Para sumunod ito sa Omarchy theme mo, piliin ang Omarchy theme sa pamamagitan ng _Appearance > Themes_ sa loob ng app.

### LibreOffice

Ang [LibreOffice](https://www.libreoffice.org/) ay isang kumpletong office package na may word processor, spreadsheet, mga presentation, drawing application, at higit pa. Compatible ito sa mga file mula sa Microsoft Office, kaya isa itong mahusay na paraan para mabuksan ang mga Word document na iyon.

Sinisimulan mo ang LibreOffice sa pamamagitan ng Omarchy menu (`Super + Space`).

### Hype

Ang [Hype](https://github.com/omacom/hype) ang sariling presentation app ng Omarchy. Ang deck mo ay isang solong Markdown file na katabi ang mga larawan at video nito: isulat ang bawat slide sa ibaba ng isang live preview, i-drag ang mga slide ayon sa pagkakasunod, pagkatapos ay mag-present nang fullscreen o mag-export sa PDF at PowerPoint. Kinukuha pa nito ang Omarchy theme mo.

![Ine-edit ng Hype ang isang slide, na may mga slide thumbnail sa kaliwa at ang Markdown ng slide sa ibaba ng preview](images/guis-hype.webp)

Sinisimulan mo ang Hype sa pamamagitan ng Omarchy menu (`Super + Space`). Pindutin ang `?` sa loob nito para makita ang bawat hotkey.

### Signed

Ang [Signed](https://github.com/omacom/signed) ang sariling paraan ng Omarchy para pumirma ng mga PDF at fill-out-an ang mga ito. Ilagay ang naka-save mong signature, text, at petsa ngayon kahit saan sa isang page, pagkatapos ay mag-save ng signed na kopya katabi ng orihinal. Tingnan ang [Pag-fill out ng mga PDF](21-filling-out-pdfs.md) para sa kung paano.

![Signed na may isang rental agreement na ni-fill out ng mga petsa at isang signature](images/guis-signed.webp)

Sinisimulan mo ang Signed sa pamamagitan ng Omarchy menu (`Super + Space`), o buksan ang isang PDF gamit ito mula sa file manager.

## Mga larawan, video at musika

### Omaview

Ang [Omaview](https://github.com/omacom/omaview) ang sariling picture viewer at media player ng Omarchy: isang window para sa mga larawan, video, at musika mo. Magbukas ng larawan at lilipat ang mga arrow key sa iba pang laman ng folder nito, ginagawa ito ng `N` at `P` para sa kahit ano, at ipinapakita ng `Ctrl + M` ang buong folder bilang isang grid. Ipinapakita rin nito ang mga HEIC, AVIF, at JPEG XL na larawan, at nagpapatuloy kung saan ka tumigil sa anumang mahaba.

![Ipinapakita ng Omaview ang isang folder ng mga larawan bilang isang grid ng mga thumbnail](images/guis-omaview.webp)

Pindutin ang `F` para sa fullscreen, `E` para mag-edit ng larawan sa Omasnap o mag-trim ng video sa Omacut, `Ctrl + P` para mag-print ng larawan, at `Delete` para ilipat ang isang file sa Trash (ibabalik ito ng `Ctrl + Z`). Pindutin ang `?` sa loob nito para makita ang bawat hotkey.

Sinisimulan mo ang Omaview bilang _Media Viewer_ sa pamamagitan ng Omarchy menu (`Super + Space`), o mag-double-click na lang ng larawan, video, o kanta sa file manager.

### Omacut

Ang [Omacut](https://github.com/omacom-io/omacut) ang sariling video trimmer ng Omarchy. Kapag ang kailangan mo lang ay putulin ang simula at dulo ng isang clip, daig nito ang pagbubukas ng isang buong video editor.

Sinisimulan mo ang Omacut sa pamamagitan ng Omarchy menu (`Super + Space`).

### Monologue

Ang [Monologue](https://github.com/omacom/monologue) ang sariling webcam recorder ng Omarchy. Piliin ang camera at microphone mo nang isang beses, pagkatapos ay pindutin ang `Space` para mag-record, at ulit para i-pause at ipagpatuloy ang parehong take. Palagi itong nagre-record sa pinakamataas na resolution ng camera mo, na may live na microphone meter para masuri mo ang levels mo bago ka magsimula.

Itigil ang take at bubukas ito kaagad sa isang built-in na editor. I-double-click ang isang clip para hatiin ito, i-drag ang mga handle para i-trim ang bawat piraso, at alisin ang mga bahaging ayaw mo. Pagkatapos ay i-save ito bilang isang MP4. Mananatiling naka-save ang orihinal mong recording hanggang sa i-discard mo ito, kaya palagi kang makakabalik at makakapag-cut nito nang iba.

Sinisimulan mo ang Monologue sa pamamagitan ng Omarchy menu (`Super + Space`).

### Fantasi

Gumagawa ang [Fantasi](https://github.com/omacom/fantasi) ng mga larawan, video clip, at kanta sa sarili mong machine gamit ang mga [local model](32-ai.md#local-models) ng Omarchy. Maglarawan ng isang larawan at panoorin itong lumabas, pagkatapos ay baguhin ito sa pamamagitan ng pagsasabi kung ano ang dapat magbago.

![Ipinapakita ng Fantasi ang isang generated na larawan na may mga naunang resulta sa gilid pababa](images/guis-fantasi.webp)

Sinisimulan mo ang Fantasi sa pamamagitan ng Omarchy menu (`Super + Space`).

### Flowtunes

Tumutugtog ang [Flowtunes](https://github.com/omacom/flowtunes) ng walang katapusang musika sa genre na pipiliin mo, na ginawa sa sarili mong machine ng local music model.

![Tumutugtog ang Flowtunes ng isang lo-fi na tune na may waveform at mga playback control](images/guis-flowtunes.webp)

Sinisimulan mo ang Flowtunes sa pamamagitan ng Omarchy menu (`Super + Space`).

## Pagbabahagi at pagmemensahe

### LocalSend

Hinahayaan ka ng [LocalSend](https://localsend.org/) na magpadala ng mga file sa ibang mga device sa parehong network na nagpapatakbo ng app, tulad ng AirDrop ng Apple. Cross-platform nga lang ito, kaya makakapagpadala ka ng mga file papunta at mula sa Windows, macOS, Android, iOS, at siyempre Linux.

Mabubuksan mo ang Share menu sa `Super + Ctrl + S` o sa ilalim ng _Trigger > Share_ sa Omarchy menu. Binibigyan ka nito ng apat na opsyon:

- Ipinapadala ng **Clipboard** ang anumang kinopya mo bilang isang text file. Mahusay para mailagay ang isang link o isang snippet sa telepono mo nang hindi nag-i-email sa sarili mo.
- Nagbubukas ang **File** ng isang file picker kung saan makakapili ka ng ilan nang sabay-sabay.
- Ipinapadala ng **Folder** ang isang buong directory.
- Binubuksan ng **Receive** ang LocalSend mismo para makapagpadala sa iyo ang ibang device ng isang bagay.

Gumagana ang parehong bagay mula sa terminal gamit ang `omarchy share clipboard`, `omarchy share file [path]`, at `omarchy share folder [path]`. Iwanan ang path at makukuha mo ang picker.

Makakapagpadala ka rin nang diretso mula sa file manager: i-right-click ang anumang pinili sa Files at ibahagi ito gamit ang LocalSend.

Sarado ang firewall ng Omarchy bilang default maliban sa port ng LocalSend, kaya gumagana ito agad sa isang bagong install. Tingnan ang [seguridad](49-security.md).

### Signal

Ang [Signal](https://signal.org/) ang pioneer ng end-to-end encrypted messaging, at isang mahusay na opsyon sa komunikasyon para sa sinumang mas gugustuhing hindi dumaan sa isa sa malalaking tech conglomerate.

Sinisimulan mo ang Signal gamit ang `Super + Shift + G`. Hindi ito bahagi ng base install, kaya sa unang pagkakataong pindutin mo iyon, aalukin ka ng Omarchy na i-install ito para sa iyo (nasa ilalim din ito ng _Install > Service_ sa Omarchy menu).

## Mga utility at laro

### Omacalc

Ang [Omacalc](https://github.com/omacom-io/omacalc) ang sariling calculator ng Omarchy, na bumubukas sa isang floating window.

Sinisimulan mo ang Omacalc gamit ang `Super + Shift + Q` (o ang calculator key, kung mayroon ang keyboard mo).

### Aether

Ang [Aether](https://github.com/bjarneo/aether) ay isang theming application na makakakuha ng mga kulay mula sa isang background image at gagawin ang mga ito bilang isang kumpleto at magkakaugnay na theme. Ito ang pinakamadaling paraan para [gumawa ng sarili mong theme](43-making-your-own-theme.md).

Sinisimulan mo ang Aether sa pamamagitan ng Omarchy menu (`Super + Space`).

### Game Vibes

Ang Game Vibes, sa Omarchy menu (`Super + Space`), ang tinitirhan ng maliliit na laro ng Omarchy. Ang bawat isa ay isang solong web page na sumusunod sa theme mo:

![Ang Game Vibes launcher na napili ang Cards at may iba pang mga laro sa kanan](images/guis-game-vibes.webp)

- Ang **Checkmate** ay isang 3D chess game laban sa isang kaibigan o sa built-in na kalaban.
- Ang **Cards** ay Klondike solitaire.
- Ang **Death Wish** ay isang pixel-precise na platformer ng sampung room na puno ng mga spike at saw.
- Ang **Neon Swarm** ay isang arcade shooter.

Bumubukas nang full screen ang Game Vibes: ginagawa itong window ng `Super + F`, at isinasara ito ng `Super + W`.

| Susi | Gamit |
| --- | --- |
| Mga arrow at `Return` | Pumili ng laro |
| `Esc` mula sa title screen ng isang laro, o `Q` habang naka-pause ito | Bumalik sa listahan |
| `N` sa listahan | Magsimula ng bagong laro kasama ang [agent](32-ai.md) mo |
| `V` sa isang laro | Buksan ito na katabi ang agent chat at patuloy na gawin ito nang live |

Lumalabas din dito ang mga larong ginagawa mo kasama ang isang agent: piliin ang _Make something cool > Game_ sa agents panel at maglarawan ng isa, o pangalanan ang isang larong nasa Game Vibes na para patuloy na gawin ito. Kinokopya ito ng agent sa `~/Games/vibes`, kung saan sa iyo ito para baguhin, at binubuksan ito kapag tapos na ito. Magagawa mo mismo ang kopyang iyon gamit ang `omarchy games vibes copy <game>`.

Nag-i-install ang isang larong ibinahagi ng iba tulad ng isang theme: piliin ang _Install > Gaming > Game Vibes_ at i-paste ang git address nito, o patakbuhin ang `omarchy games vibes install <git-repo-url>`. Inaalis ulit ng _Remove > Gaming_ ang isa, at kumukuha ng mga bagong bersyon ang _Update > Game Vibes Games_. Ginagamit ng mga laro ang kopya ng three.js na kasama ng Omarchy, kaya naglalaro ang mga ito nang walang koneksyon.
