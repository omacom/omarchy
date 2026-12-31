# Mga App sa Desktop

Ito ang mga graphical na app na kasama ng Omarchy, para sa mga bagay na ayaw mong gawin sa terminal. Karamihan ay nagsisimula mula sa menu ng Omarchy (`Super + Space`, pagkatapos ay i-type ang pangalan), at ang mga gagamitin mo araw-araw ay may sarili nilang hotkey. May [sariling kabanata](18-browsers.md) ang mga browser, gayundin ang [mga web app](19-web-apps.md) at [mga terminal app](29-tuis.md).

## Mga file at disk

### Files

Ang Files (Folio) ang graphical na file manager. Binubuksan ito ng `Super + Shift + F`, at binubuksan ito ng `Super + Shift + Alt + F` sa direktoryong kinaroroonan ng terminal mo, kaya makakatipid ka sa maraming pag-click. Hinahayaan ka ng `Ctrl + L` na mag-type ng path, at ipinapakita ng pagpindot ng `Space` sa anumang file ang preview nito nang buong laki nang hindi ito binubuksan.

![Ipinapakita ng Files ang folder na Pictures sa mga column na may preview at mga detalye ng napiling larawan](images/guis-folio.webp)

Isaksak mo ang isang USB stick o SD card at awtomatiko itong mai-mount, kaya lalabas na lang ito sa sidebar. Para sa anumang mas maselang gawain — pag-format ng drive, pagsuri sa kalusugan ng SMART, paggawa ng mga partition — ilunsad ang _Disks_ mula sa menu ng Omarchy (`Super + Space`). Ang SMART ang sariling ulat ng kalusugan ng drive.

Hihingin ng isang naka-encrypt na drive ang password nito kapag isinaksak ito. Para hayaan itong mag-unlock nang mag-isa:

1. Magdagdag ng keyfile dito gamit ang `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Hanapin ang UUID ng naka-encrypt na partition gamit ang `lsblk -dno UUID /dev/sdX1`.
3. Ilagay ang keyfile sa `~/.config/omarchy/drive-keys/<UUID>`, na ikaw lang ang makakabasa (`chmod 600`).

Kung nawawala o tinanggihan ang keyfile na iyon, hihingin sa iyo ang password gaya ng dati.

Ang pag-double-click ay sumusunod sa mga makatwirang default: nagbubukas ang mga larawan, video, at musika sa Omaview, ang mga PDF sa Document Viewer, ang Markdown sa Omawrite, at ang plain text sa editor mo, Plain maliban kung pumili ka ng iba sa ilalim ng _Setup > Defaults > Editor_.

#### Iba pang computer, network share, at telepono

Awtomatikong lalabas sa sidebar ng Files ang mga makina sa network mo ng [Tailscale](36-networking.md#tailscale), at nagbubukas ang mga ito sa SFTP. Iyan ang pinakamadaling paraan para maabot ang sarili mong mga computer.

Isang command lang sa terminal ang kailangan para sa Windows share o NAS. Kasama ng Omarchy ang kailangan para i-mount ang mga ito, pero walang button ang Files para doon:

```
gio mount smb://nas.local/photos
```

Hihingin nito ang username at password kung kailangan ng share ang mga iyon. Lalabas pagkatapos ang share bilang folder sa ilalim ng `/run/user/$UID/gvfs/`, na mabubuksan mo sa Files sa pagpindot ng `Ctrl + L` at pag-type ng path na iyon, at mai-pin gamit ang `Ctrl + P` para isang click na lang ito sa susunod. Gumagana ang NFS sa parehong paraan gamit ang `nfs://server/path`. Dinidiskonekta ito ng `gio mount -u smb://nas.local/photos`.

Gumagana ang Android phone sa parehong paraan sa pamamagitan ng USB cable. Itakda ang telepono sa _File transfer_ kapag tinanong nito kung para saan ang cable, pagkatapos ay patakbuhin ang `gio mount -li` para makita ang address nito (nagsisimula ito sa `mtp://`), i-mount iyon gamit ang `gio mount`, at lalabas ang storage nito sa parehong folder.

Hindi suportado ang mga iPhone sa pamamagitan ng cable. Gamitin sa halip ang [LocalSend](#localsend), na gumagana sa anumang teleponong nasa parehong Wi-Fi at hindi kailangan ng cable.

#### Pagbubukas ng file sa ibang app

Para magbukas ng isang file sa iba maliban sa default, i-right-click ito sa Files (o pindutin ang `Alt + Enter`) at piliing buksan ito sa ibang app.

Pinipili ang browser, terminal, at editor mo sa ilalim ng _Setup > Defaults_ sa menu ng Omarchy, at sinusunod ng bawat app ang pinili mong iyon.

Para sa anumang iba pang uri ng file, babaguhin mo ang default mula sa terminal. Sabihin nating gusto mong magbukas ang mga PDF sa Chrome sa halip na sa Document Viewer:

1. Tanungin kung anong uri ng file ito: sumasagot ang `xdg-mime query filetype ~/Documents/report.pdf` ng `application/pdf`.
2. Hanapin ang pangalan ng app: inililista ng `ls /usr/share/applications ~/.local/share/applications` ang bawat app bilang `.desktop` file, at `google-chrome.desktop` ang para sa Chrome.
3. Pagsamahin ang dalawa: `xdg-mime default google-chrome.desktop application/pdf`.

Ipinapakita ng `xdg-mime query default application/pdf` kung ano ang nakatakda ngayon.

### Disktree

Kapag napuno ang drive at wala kang ideya kung ano ang kumakain dito, ilunsad ang [Disktree](https://github.com/tobi/disktree) mula sa menu ng Omarchy (`Super + Space`). Ipinapakita nito ang graphical na treemap ng home directory mo. Mas malaking espasyo ang sinasakop ng mas malalaking block; pasukin ang mga direktoryo gamit ang keyboard o mouse, markahan ang dapat alisin, at suriin ang mga pinili mo bago mag-alis ng anuman. Patakbuhin ang `disktree --disk` para i-scan ang buong disk.

## Pagsusulat at opisina

### Plain

Ang [Plain](https://github.com/omacom/plain) ang sariling napakasimpleng text editor ng Omarchy para sa mga config file, na may mga regular na key tulad ng `Ctrl + S`, `Ctrl + Z`, at `Ctrl + F`. Ito ang default na editor sa mga bagong install, kaya ito ang nagbubukas ng mga config at text file maliban kung pumili ka ng iba sa ilalim ng _Setup > Defaults > Editor_.

![Nag-e-edit ang Plain ng Lua config file na may listahan ng file sa sidebar](images/guis-plain.webp)

Sinisimulan mo ang Plain gamit ang `Super + Shift + N`, o bilang _Text Editor_ sa pamamagitan ng menu ng Omarchy (`Super + Space`).

### Omawrite

Ang [Omawrite](https://github.com/omacom-io/omawrite) ang sariling napakasimpleng Markdown na app sa pagsusulat ng Omarchy. Walang vault, walang plugin, ikaw lang at ang mga salita.

Sinisimulan mo ang Omawrite gamit ang `Super + Shift + W`.

### Obsidian

Ang [Obsidian](https://obsidian.md/) ay isang libre at napakalawak na napapalawak na application sa pagkuha ng tala na gumagamit ng mga simpleng Markdown file para sa storage.

Libre ang Obsidian para sa lahat ng layunin, kabilang ang personal, komersyal, at non-profit na paggamit. Nag-aalok din ito ng [komersyal na add-on para sa pag-sync](https://obsidian.md/sync) sa mga mobile app sa iOS at Android (tingnan ang [pagpepresyo](https://obsidian.md/pricing)).

Sinisimulan mo ang Obsidian gamit ang `Super + Shift + O`. Para sumunod ito sa tema mo sa Omarchy, piliin ang temang Omarchy sa pamamagitan ng _Appearance > Themes_ sa loob ng app.

### LibreOffice

Ang [LibreOffice](https://www.libreoffice.org/) ay isang kumpletong office package na may word processor, spreadsheet, mga presentation, drawing application, at marami pa. Compatible ito sa mga file mula sa Microsoft Office, kaya mahusay itong paraan para mabuksan ang mga dokumentong Word na iyon.

Sinisimulan mo ang LibreOffice sa pamamagitan ng menu ng Omarchy (`Super + Space`).

### Hype

Ang [Hype](https://github.com/omacom/hype) ang sariling presentation app ng Omarchy. Ang deck mo ay isang Markdown file na katabi ang mga larawan at video nito: isulat ang bawat slide sa ibaba ng live na preview, i-drag ang mga slide ayon sa pagkakasunod-sunod, pagkatapos ay mag-present nang fullscreen o mag-export sa PDF at PowerPoint. Kinukuha pa nito ang tema mo sa Omarchy.

![Nag-e-edit ang Hype ng slide, na may mga thumbnail ng slide sa kaliwa at ang Markdown ng slide sa ibaba ng preview](images/guis-hype.webp)

Sinisimulan mo ang Hype sa pamamagitan ng menu ng Omarchy (`Super + Space`). Pindutin ang `?` sa loob nito para makita ang bawat hotkey.

### Signed

Ang [Signed](https://github.com/omacom/signed) ang sariling paraan ng Omarchy para pumirma ng mga PDF at sagutan ang mga ito. Ilagay ang naka-save mong lagda, teksto, at petsa ngayon saanman sa isang page, pagkatapos ay mag-save ng nilagdaang kopya sa tabi ng orihinal. Tingnan ang [Pagsagot sa mga PDF](21-filling-out-pdfs.md) para sa kung paano.

![Signed na may kasunduan sa upa na sinagutan ng mga petsa at lagda](images/guis-signed.webp)

Sinisimulan mo ang Signed sa pamamagitan ng menu ng Omarchy (`Super + Space`), o magbukas ng PDF gamit ito mula sa file manager.

## Mga larawan, video at musika

### Omaview

Ang [Omaview](https://github.com/omacom/omaview) ang sariling picture viewer at media player ng Omarchy: isang window para sa mga photo, video, at musika mo. Magbukas ng photo at dadaan ang mga arrow key sa iba pa sa folder nito, ginagawa ito ng `N` at `P` para sa anuman, at ipinapakita ng `Ctrl + M` ang buong folder bilang grid. Ipinapakita rin nito ang mga photo na HEIC, AVIF, at JPEG XL, at nagpapatuloy kung saan ka tumigil sa anumang mahaba.

![Ipinapakita ng Omaview ang folder ng mga larawan bilang grid ng mga thumbnail](images/guis-omaview.webp)

Pindutin ang `F` para sa fullscreen, `E` para mag-edit ng larawan sa Omasnap o mag-trim ng video sa Omacut, `Ctrl + P` para mag-print ng larawan, at `Delete` para ilipat ang file sa Trash (ibabalik ito ng `Ctrl + Z`). Pindutin ang `?` sa loob nito para makita ang bawat hotkey.

Sinisimulan mo ang Omaview bilang _Media Viewer_ sa pamamagitan ng menu ng Omarchy (`Super + Space`), o mag-double-click na lang ng larawan, video, o kanta sa file manager.

### Omacut

Ang [Omacut](https://github.com/omacom-io/omacut) ang sariling video trimmer ng Omarchy. Kapag ang kailangan mo lang ay putulin ang simula at dulo ng isang clip, mas mahusay ito kaysa magbukas ng buong video editor.

Sinisimulan mo ang Omacut sa pamamagitan ng menu ng Omarchy (`Super + Space`).

### Monologue

Ang [Monologue](https://github.com/omacom/monologue) ang sariling webcam recorder ng Omarchy. Piliin ang camera at mikropono mo nang isang beses, pagkatapos ay pindutin ang `Space` para mag-record, at muli para i-pause at ipagpatuloy ang parehong take. Palagi itong nagre-record sa pinakamataas na resolution ng camera mo, na may live na microphone meter para masuri mo ang levels mo bago ka magsimula.

Itigil ang take at agad itong magbubukas sa built-in na editor. I-double-click ang clip para hatiin ito, i-drag ang mga handle para i-trim ang bawat piraso, at alisin ang mga bahaging ayaw mo. Pagkatapos ay i-save ito bilang MP4. Mananatili ang orihinal mong recording hanggang itapon mo ito, kaya palagi kang makakabalik at puputulin ito nang iba.

Sinisimulan mo ang Monologue sa pamamagitan ng menu ng Omarchy (`Super + Space`).

### Fantasi

Gumagawa ang [Fantasi](https://github.com/omacom/fantasi) ng mga larawan, video clip, at kanta sa sarili mong makina gamit ang [mga local model](32-ai.md#local-models) ng Omarchy. Ilarawan ang isang larawan at panoorin itong lumitaw, pagkatapos ay baguhin ito sa pagsasabi kung ano ang dapat magbago.

![Ipinapakita ng Fantasi ang nabuong larawan na may mga naunang resulta sa gilid](images/guis-fantasi.webp)

Sinisimulan mo ang Fantasi sa pamamagitan ng menu ng Omarchy (`Super + Space`).

### Flowtunes

Tumutugtog ang [Flowtunes](https://github.com/omacom/flowtunes) ng walang katapusang musika sa genre na pinili mo, na ginawa sa sarili mong makina ng local na music model.

![Tumutugtog ang Flowtunes ng lo-fi na tugtugin na may waveform at mga kontrol sa playback](images/guis-flowtunes.webp)

Sinisimulan mo ang Flowtunes sa pamamagitan ng menu ng Omarchy (`Super + Space`).

## Pagbabahagi at pagmemensahe

### LocalSend

Hinahayaan ka ng [LocalSend](https://localsend.org/) na magpadala ng mga file sa iba pang device sa parehong network na nagpapatakbo ng app, tulad ng AirDrop ng Apple. Cross-platform nga lang ito, kaya makakapagpadala ka ng mga file papunta at mula sa Windows, macOS, Android, iOS, at siyempre Linux.

Mabubuksan mo ang menu na Share sa `Super + Ctrl + S` o sa ilalim ng _Trigger > Share_ sa menu ng Omarchy. Binibigyan ka nito ng apat na opsyon:

- **Clipboard** ipinapadala ang anumang kinopya mo bilang text file. Mahusay para mailagay ang link o snippet sa telepono mo nang hindi nag-e-email sa sarili mo.
- **File** nagbubukas ng file picker kung saan makakapili ka ng ilan nang sabay-sabay.
- **Folder** nagpapadala ng buong direktoryo.
- **Receive** binubuksan ang LocalSend mismo para makapagpadala sa iyo ang ibang device ng anuman.

Gumagana ang parehong bagay mula sa terminal gamit ang `omarchy share clipboard`, `omarchy share file [path]`, at `omarchy share folder [path]`. Iwanang walang path at makukuha mo ang picker.

Makakapagpadala ka rin nang diretso mula sa file manager: i-right-click ang anumang pinili sa Files at ibahagi ito gamit ang LocalSend.

Sarado ang firewall ng Omarchy bilang default maliban sa port ng LocalSend, kaya gumagana ito agad sa bagong install. Tingnan ang [seguridad](49-security.md).

### Signal

Ang [Signal](https://signal.org/) ang nanguna sa end-to-end encrypted na pagmemensahe, at isang mahusay na opsyon sa komunikasyon para sa sinumang mas gustong hindi dumaan sa isa sa malalaking tech conglomerate.

Sinisimulan mo ang Signal gamit ang `Super + Shift + G`. Hindi ito bahagi ng base install, kaya sa unang beses na pindutin mo iyon, mag-aalok ang Omarchy na i-install ito para sa iyo (nasa ilalim din ito ng _Install > Service_ sa menu ng Omarchy).

## Mga utility at laro

### Omacalc

Ang [Omacalc](https://github.com/omacom-io/omacalc) ang sariling calculator ng Omarchy, na nagbubukas sa floating window.

Sinisimulan mo ang Omacalc gamit ang `Super + Shift + Q` (o ang calculator key, kung mayroon ang keyboard mo).

### Aether

Ang [Aether](https://github.com/bjarneo/aether) ay isang theming application na makakakuha ng mga kulay mula sa background image at gagawin ang mga itong kumpleto at magkakaugnay na tema. Ito ang pinakamadaling paraan para [gumawa ng sarili mong tema](43-making-your-own-theme.md).

Sinisimulan mo ang Aether sa pamamagitan ng menu ng Omarchy (`Super + Space`).

### Game Vibes

Ang Game Vibes, sa menu ng Omarchy (`Super + Space`), ang kinaroroonan ng maliliit na laro ng Omarchy. Ang bawat isa ay isang web page na sumusunod sa tema mo:

![Ang launcher ng Game Vibes na napili ang Cards at may iba pang laro sa kanan](images/guis-game-vibes.webp)

- **Checkmate** ay isang 3D na larong chess laban sa kaibigan o sa built-in na kalaban.
- **Cards** ay Klondike solitaire.
- **Death Wish** ay isang pixel-precise na platformer ng sampung kuwartong puno ng mga spike at lagari.
- **Neon Swarm** ay isang arcade shooter.

Nagbubukas ang Game Vibes nang full screen: ginagawa itong window ng `Super + F`, at isinasara ito ng `Super + W`.

| Key | Gawain |
| --- | --- |
| Mga arrow at `Return` | Pumili ng laro |
| `Esc` mula sa title screen ng laro, o `Q` habang naka-pause ito | Bumalik sa listahan |
| `N` sa listahan | Magsimula ng bagong laro kasama ang [agent](32-ai.md) mo |
| `T` sa listahan | Palitan ang tema ng launcher: Cracktro, Synthwave, Arcade, o Terminal |
| `V` sa isang laro | Buksan ito na katabi ang agent chat at patuloy na gawin ito nang live |

Lalabas din dito ang mga larong ginawa mo kasama ang isang agent: piliin ang _Vibe Studios > Game_ sa panel ng mga agent at ilarawan ang isa, o pangalanan ang larong nasa Game Vibes na para patuloy na gawin ito. Kinokopya ito ng agent sa `~/Games/vibes`, kung saan sa iyo ito para baguhin, at binubuksan ito kapag tapos na. Magagawa mo mismo ang kopyang iyon gamit ang `omarchy games vibes copy <game>`.

Ang larong ibinahagi ng ibang tao ay nag-i-install tulad ng tema: piliin ang _Install > Gaming > Game Vibes_ at i-paste ang git address nito, o patakbuhin ang `omarchy games vibes install <git-repo-url>`. Inaalis muli ng _Remove > Gaming_ ang isa, at kinukuha ng _Update > Game Vibes Games_ ang mga bagong bersyon. Ginagamit ng mga laro ang kopya ng three.js na kasama ng Omarchy, kaya naglalaro ang mga ito nang walang koneksyon.
