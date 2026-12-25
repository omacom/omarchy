# Mga Desktop App

Ito ang mga graphical na app na kasama ng Omarchy, para sa mga bagay na mas gusto mong hindi gawin sa terminal. Karamihan ay nagsisimula mula sa menu ng Omarchy (`Super + Space`, pagkatapos ay i-type ang pangalan), at ang mga gagamitin mo araw-araw ay may sarili nilang hotkey. May [sariling kabanata ang mga browser](18-browsers.md), gayundin ang mga [web app](19-web-apps.md) at [terminal app](29-tuis.md).

## Mga file at disk

### Files

Ang Files (Folio) ang graphical na file manager. Binubuksan ito ng `Super + Shift + F`, at binubuksan naman ito ng `Super + Shift + Alt + F` sa directory na kinaroroonan ng terminal mo, kaya malaki ang matitipid mong pag-click. Hinahayaan ka ng `Ctrl + L` na mag-type ng path, at ipinapakita ng pagpindot sa `Space` sa anumang file ang buong laki nitong preview nang hindi ito binubuksan.

![Files na nagpapakita ng folder na Pictures sa mga column na may preview at mga detalye ng napiling larawan](images/guis-folio.webp)

Magsaksak ka ng USB stick o SD card at awtomatiko itong mai-mount, kaya lalabas na lang ito sa sidebar. Para sa anumang mas maselang gawain — pag-format ng drive, pagsuri sa SMART health, paggawa ng mga partition — ilunsad ang _Disks_ mula sa menu ng Omarchy (`Super + Space`). Ang SMART ang sariling ulat ng drive tungkol sa kalusugan nito.

Hihingi ng password ang isang naka-encrypt na drive kapag isinaksak ito. Para hayaan itong mag-unlock nang mag-isa:

1. Magdagdag ng keyfile dito gamit ang `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Hanapin ang UUID ng naka-encrypt na partition gamit ang `lsblk -dno UUID /dev/sdX1`.
3. Ilagay ang keyfile sa `~/.config/omarchy/drive-keys/<UUID>`, na ikaw lang ang makakabasa (`chmod 600`).

Kung nawawala o tinanggihan ang keyfile na iyon, hihingin sa iyo ang password gaya ng dati.

Sumusunod ang pag-double-click sa mga makatwirang default: bumubukas ang mga larawan, video, at musika sa Omaview, ang mga PDF sa Document Viewer, ang Markdown sa Omawrite, at ang plain text sa editor mo, Plain maliban kung pipili ka ng iba sa ilalim ng _Setup > Defaults > Editor_.

#### Ibang mga computer, mga network share, at mga telepono

Ang mga machine sa network ng [Tailscale](36-networking.md#tailscale) mo ay kusang lumalabas sa sidebar ng Files, at bumubukas sa pamamagitan ng SFTP. Iyon ang pinakamadaling paraan para maabot ang sarili mong mga computer.

Isang command muna sa terminal ang kailangan para sa isang Windows share o NAS. Kasama sa Omarchy ang kailangan para i-mount ang mga ito, pero walang button para dito ang Files:

```
gio mount smb://nas.local/photos
```

Hihingi ito ng username at password kung kailangan ng share ang mga iyon. Lalabas pagkatapos ang share bilang isang folder sa ilalim ng `/run/user/$UID/gvfs/`, na mabubuksan mo sa Files sa pamamagitan ng pagpindot sa `Ctrl + L` at pag-type sa path na iyon, at mai-pin gamit ang `Ctrl + P` para isang click na lang ito sa susunod. Gumagana rin ang NFS sa parehong paraan gamit ang `nfs://server/path`. Dinidiskonekta ito ng `gio mount -u smb://nas.local/photos`.

Gumagana rin ang isang Android phone sa parehong paraan sa pamamagitan ng USB cable. Itakda ang telepono sa _File transfer_ kapag tinanong nito kung para saan ang cable, pagkatapos ay patakbuhin ang `gio mount -li` para makita ang address nito (nagsisimula ito sa `mtp://`), i-mount iyon gamit ang `gio mount`, at lalabas ang storage nito sa parehong folder.

iPhones ay hindi sinusuportahan sa pamamagitan ng cable. Gamitin na lang ang [LocalSend](#localsend), na gumagana sa anumang teleponong nasa parehong Wi-Fi at hindi nangangailangan ng anumang cable.

#### Pagbukas ng file sa ibang app

Para magbukas ng isang file sa iba kaysa sa default, i-right-click ito sa Files (o pindutin ang `Alt + Enter`) at piliing buksan ito gamit ang ibang app.

Pinipili ang browser, terminal, at editor mo sa ilalim ng _Setup > Defaults_ sa menu ng Omarchy, at sinusunod ng bawat app ang pinili mong iyon.

Para sa anumang ibang uri ng file, babaguhin mo ang default mula sa terminal. Sabihin nating gusto mong bumukas ang mga PDF sa Chrome sa halip na sa Document Viewer:

1. Itanong kung anong uri ng file ito: sumasagot ang `xdg-mime query filetype ~/Documents/report.pdf` ng `application/pdf`.
2. Hanapin ang pangalan ng app: inililista ng `ls /usr/share/applications ~/.local/share/applications` ang bawat app bilang isang file na `.desktop`, at ang sa Chrome ay `google-chrome.desktop`.
3. Pagsamahin ang dalawa: `xdg-mime default google-chrome.desktop application/pdf`.

Ipinapakita ng `xdg-mime query default application/pdf` kung ano ang nakatakda ngayon.

### Disktree

Kapag napuno ang drive at wala kang ideya kung ano ang kumakain dito, ilunsad ang [Disktree](https://github.com/tobi/disktree) mula sa menu ng Omarchy (`Super + Space`). Ipinapakita nito ang isang graphical na treemap ng home directory mo. Mas maraming espasyo ang sinasakop ng mas malalaking bloke; pasukin ang mga directory gamit ang keyboard o mouse, markahan kung ano ang dapat alisin, at suriin ang mga pinili mo bago mag-alis ng anuman. Patakbuhin ang `disktree --disk` para i-scan ang buong disk.

## Pagsusulat at opisina

### Plain

Ang [Plain](https://github.com/omacom/plain) ay ang sariling napakasimpleng text editor ng Omarchy para sa mga config file, na may mga regular na key gaya ng `Ctrl + S`, `Ctrl + Z`, at `Ctrl + F`. Ito ang default na editor sa mga bagong install, kaya ito ang nagbubukas sa mga config at text file maliban kung pipili ka ng iba sa ilalim ng _Setup > Defaults > Editor_.

![Plain na nag-e-edit ng isang Lua config file na may listahan ng mga file sa sidebar](images/guis-plain.webp)

Sinisimulan mo ang Plain gamit ang `Super + Shift + N`, o bilang _Text Editor_ sa pamamagitan ng menu ng Omarchy (`Super + Space`).

### Omawrite

Ang [Omawrite](https://github.com/omacom-io/omawrite) ay ang sariling napakasimpleng Markdown writing app ng Omarchy. Walang mga vault, walang mga plugin, ikaw lang at ang mga salita.

Sinisimulan mo ang Omawrite gamit ang `Super + Shift + W`.

### Obsidian

Ang [Obsidian](https://obsidian.md/) ay isang libre at lubos na napapalawak na application para sa pagkuha ng mga tala na gumagamit ng mga simpleng Markdown file para sa storage.

Libre ang Obsidian para sa lahat ng layunin, kabilang ang personal, komersyal, at non-profit na paggamit. Nag-aalok din ito ng isang [komersyal na add-on para sa pag-sync](https://obsidian.md/sync) sa mga mobile app sa iOS at Android (tingnan ang [pagpepresyo](https://obsidian.md/pricing)).

Sinisimulan mo ang Obsidian gamit ang `Super + Shift + O`. Para sundin nito ang tema ng Omarchy mo, piliin ang tema ng Omarchy sa pamamagitan ng _Appearance > Themes_ sa loob ng app.

### LibreOffice

Ang [LibreOffice](https://www.libreoffice.org/) ay isang kumpletong office package na may word processor, spreadsheet, mga presentation, drawing application, at marami pang iba. Compatible ito sa mga file mula sa Microsoft Office, kaya mahusay itong paraan para mabuksan ang mga dokumentong Word na iyon.

Sinisimulan mo ang LibreOffice sa pamamagitan ng menu ng Omarchy (`Super + Space`).

### Hype

Ang [Hype](https://github.com/omacom/hype) ay ang sariling presentation app ng Omarchy. Ang deck mo ay isang Markdown file na katabi ang mga larawan at video nito: isulat ang bawat slide sa ibaba ng isang live preview, i-drag ang mga slide sa pagkakasunod-sunod, pagkatapos ay mag-present nang fullscreen o mag-export sa PDF at PowerPoint. Sinusunod pa nito ang tema ng Omarchy mo.

![Hype na nag-e-edit ng isang slide, na may mga thumbnail ng slide sa kaliwa at ang Markdown ng slide sa ibaba ng preview](images/guis-hype.webp)

Sinisimulan mo ang Hype sa pamamagitan ng menu ng Omarchy (`Super + Space`). Pindutin ang `?` sa loob nito para makita ang bawat hotkey.

### Signed

Ang [Signed](https://github.com/omacom/signed) ay ang sariling paraan ng Omarchy para pumirma ng mga PDF at sagutan ang mga ito. Ilagay ang naka-save mong pirma, teksto, at petsa ngayon kahit saan sa isang pahina, pagkatapos ay mag-save ng isang pinirmahang kopya sa tabi ng orihinal. Tingnan ang [Filling out PDFs](21-filling-out-pdfs.md) para sa kung paano.

![Signed na may isang kasunduan sa pag-upa na sinagutan ng mga petsa at isang pirma](images/guis-signed.webp)

Sinisimulan mo ang Signed sa pamamagitan ng menu ng Omarchy (`Super + Space`), o magbukas ng PDF gamit ito mula sa file manager.

## Mga larawan, video at musika

### Omaview

Ang [Omaview](https://github.com/omacom/omaview) ay ang sariling picture viewer at media player ng Omarchy: isang window para sa mga larawan, video, at musika mo. Magbukas ng isang larawan at dadalhin ka ng mga arrow key sa iba pa sa folder nito, ginagawa ito ng `N` at `P` para sa anuman, at ipinapakita ng `Ctrl + M` ang buong folder bilang isang grid. Ipinapakita rin nito ang mga larawang HEIC, AVIF, at JPEG XL, at nagpapatuloy kung saan ka tumigil sa anumang mahaba.

![Omaview na nagpapakita ng isang folder ng mga larawan bilang isang grid ng mga thumbnail](images/guis-omaview.webp)

Pindutin ang `F` para sa fullscreen, ang `E` para mag-edit ng larawan sa Omasnap o mag-trim ng video sa Omacut, ang `Ctrl + P` para mag-print ng larawan, at ang `Delete` para ilipat ang isang file sa Trash (ibabalik ito ng `Ctrl + Z`). Pindutin ang `?` sa loob nito para makita ang bawat hotkey.

Sinisimulan mo ang Omaview bilang _Media Viewer_ sa pamamagitan ng menu ng Omarchy (`Super + Space`), o mag-double-click na lang ng isang larawan, video, o awit sa file manager.

### Omacut

Ang [Omacut](https://github.com/omacom-io/omacut) ay ang sariling video trimmer ng Omarchy. Kapag ang kailangan mo lang ay putulin ang simula at dulo ng isang clip, tatalunin nito ang pagbukas ng isang buong video editor.

Sinisimulan mo ang Omacut sa pamamagitan ng menu ng Omarchy (`Super + Space`).

### Monologue

Ang [Monologue](https://github.com/omacom/monologue) ay ang sariling webcam recorder ng Omarchy. Piliin ang camera at mikropono mo nang isang beses, pagkatapos ay pindutin ang `Space` para mag-record, at muli para i-pause at ipagpatuloy ang parehong take. Lagi itong nagre-record sa pinakamataas na resolution ng camera mo, na may live na microphone meter para masuri mo ang mga level mo bago ka magsimula.

Itigil ang take at bubukas ito kaagad sa isang built-in na editor. I-double-click ang isang clip para hatiin ito, i-drag ang mga handle para i-trim ang bawat piraso, at alisin ang mga bahaging ayaw mo. Pagkatapos ay i-save ito bilang isang MP4. Mananatiling itinatago ang orihinal mong recording hanggang sa itapon mo ito, kaya lagi kang makakabalik at makakaputol nito nang iba.

Sinisimulan mo ang Monologue sa pamamagitan ng menu ng Omarchy (`Super + Space`).

### Fantasi

Gumagawa ang [Fantasi](https://github.com/omacom/fantasi) ng mga larawan, video clip, at awit sa sarili mong machine gamit ang [mga lokal na modelo](32-ai.md#local-models) ng Omarchy. Ilarawan ang isang larawan at panoorin itong lumabas, pagkatapos ay baguhin ito sa pamamagitan ng pagsasabi kung ano ang dapat magbago.

![Fantasi na nagpapakita ng isang nabuong larawan na may mga naunang resulta sa gilid](images/guis-fantasi.webp)

Sinisimulan mo ang Fantasi sa pamamagitan ng menu ng Omarchy (`Super + Space`).

### Flowtunes

Tumutugtog ang [Flowtunes](https://github.com/omacom/flowtunes) ng walang katapusang musika sa genre na pipiliin mo, na ginawa sa sarili mong machine ng lokal na modelo ng musika.

![Flowtunes na tumutugtog ng isang lo-fi na himig na may waveform at mga playback control](images/guis-flowtunes.webp)

Sinisimulan mo ang Flowtunes sa pamamagitan ng menu ng Omarchy (`Super + Space`).

## Pagbabahagi at pagmemensahe

### LocalSend

Hinahayaan ka ng [LocalSend](https://localsend.org/) na magpadala ng mga file sa ibang mga device sa parehong network na nagpapatakbo ng app, gaya ng AirDrop ng Apple. Cross-platform nga lang ito, kaya makakapagpadala ka ng mga file papunta at mula sa Windows, macOS, Android, iOS, at siyempre Linux.

Mabubuksan mo ang Share menu sa `Super + Ctrl + S` o sa ilalim ng _Trigger > Share_ sa menu ng Omarchy. Binibigyan ka nito ng apat na opsyon:

- Ipinapadala ng **Clipboard** ang anumang kinopya mo bilang isang text file. Mahusay ito para mailagay ang isang link o snippet sa telepono mo nang hindi nag-e-email sa sarili mo.
- Binubuksan ng **File** ang isang file picker kung saan makakapili ka ng marami nang sabay-sabay.
- Ipinapadala ng **Folder** ang isang buong directory.
- Binubuksan ng **Receive** ang LocalSend mismo para makapagpadala sa iyo ang ibang device ng isang bagay.

Gumagana rin ang parehong bagay mula sa terminal gamit ang `omarchy share clipboard`, `omarchy share file [path]`, at `omarchy share folder [path]`. Huwag ilagay ang path at makukuha mo ang picker.

Makakapagpadala ka rin nang diretso mula sa file manager: i-right-click ang anumang pinili sa Files at ibahagi ito gamit ang LocalSend.

Sarado ang firewall ng Omarchy bilang default maliban sa port ng LocalSend, kaya gumagana ito agad sa isang bagong install. Tingnan ang [security](49-security.md).

### Signal

Ang [Signal](https://signal.org/) ay ang tagapanguna ng end-to-end encrypted na pagmemensahe, at isang mahusay na opsyon sa komunikasyon para sa sinumang mas gugustuhing hindi dumaan sa isa sa malalaking tech conglomerate.

Sinisimulan mo ang Signal gamit ang `Super + Shift + G`. Hindi ito bahagi ng base install, kaya sa unang pagkakataong pindutin mo iyon, aalukin ka ng Omarchy na i-install ito para sa iyo (nasa ilalim din ito ng _Install > Service_ sa menu ng Omarchy).

## Mga utility at laro

### Omacalc

Ang [Omacalc](https://github.com/omacom-io/omacalc) ay ang sariling calculator ng Omarchy, na bumubukas sa isang floating window.

Sinisimulan mo ang Omacalc gamit ang `Super + Shift + Q` (o ang calculator key, kung mayroon nito ang keyboard mo).

### Aether

Ang [Aether](https://github.com/bjarneo/aether) ay isang theming application na makakakuha ng mga kulay mula sa isang background image at gagawin itong isang kumpleto at magkakaugnay na tema. Ito ang pinakamadaling paraan para [gumawa ng sarili mong tema](43-making-your-own-theme.md).

Sinisimulan mo ang Aether sa pamamagitan ng menu ng Omarchy (`Super + Space`).

### Game Vibes

Ang Game Vibes, sa menu ng Omarchy (`Super + Space`), ang kinaroroonan ng maliliit na laro ng Omarchy. Bawat isa ay isang web page na sumusunod sa tema mo:

![Ang launcher ng Game Vibes na napili ang Cards at may marami pang laro sa kanan](images/guis-game-vibes.webp)

- Ang **Checkmate** ay isang 3D na larong chess laban sa isang kaibigan o sa built-in na kalaban.
- Ang **Cards** ay Klondike solitaire.
- Ang **Death Wish** ay isang pixel-precise na platformer ng sampung kuwartong puno ng mga spike at lagari.
- Ang **Neon Swarm** ay isang arcade shooter.

Bumubukas nang full screen ang Game Vibes: ginagawa itong window ng `Super + F`, at isinasara ito ng `Super + W`.

| Key | Tungkulin |
| --- | --- |
| Mga arrow at `Return` | Pumili ng laro |
| `Esc` mula sa title screen ng isang laro, o `Q` habang naka-pause ito | Bumalik sa listahan |
| `N` sa listahan | Magsimula ng bagong laro kasama ang [agent](32-ai.md) mo |
| `T` sa listahan | Palitan ang tema ng launcher: Cracktro, Synthwave, Arcade, o Terminal |
| `V` sa isang laro | Buksan ito na katabi ang agent chat at patuloy na gawin ito nang live |

Lumlalabas din dito ang mga larong ginagawa mo kasama ang isang agent: piliin ang _Make something cool > Game_ sa panel ng mga agent at ilarawan ang isa, o pangalanan ang isang larong nasa Game Vibes na para patuloy na gawin ito. Kinokopya ito ng agent sa `~/Games/vibes`, kung saan iyo itong baguhin, at binubuksan ito kapag tapos na. Magagawa mo mismo ang kopyang iyon gamit ang `omarchy games vibes copy <game>`.

Nag-i-install ang isang larong ibinahagi ng iba gaya ng isang tema: piliin ang _Install > Gaming > Game Vibes_ at i-paste ang git address nito, o patakbuhin ang `omarchy games vibes install <git-repo-url>`. Inaalis muli ang isa ng _Remove > Gaming_, at kumukuha ang _Update > Game Vibes Games_ ng mga bagong bersyon. Ginagamit ng mga laro ang kopya ng three.js na kasama ng Omarchy, kaya naglalaro ang mga ito nang walang koneksyon.
