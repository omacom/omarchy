# டெஸ்க்டாப் செயலிகள்

இவை terminal-இல் செய்ய விரும்பாத விஷயங்களுக்காக Omarchy உடன் வரும் வரைகலை செயலிகள். பெரும்பாலானவை Omarchy மெனுவிலிருந்து தொடங்குகின்றன (`Super + Space`, பின்னர் பெயரை type செய்யவும்), நீங்கள் தினமும் பயன்படுத்துபவற்றுக்கு அவற்றுக்கென தனி hotkey உள்ளது. Browsers-க்கு [அவற்றுக்கென தனி அத்தியாயம்](18-browsers.md) உள்ளது, [வலை செயலிகள்](19-web-apps.md) மற்றும் [terminal செயலிகள்](29-tuis.md) ஆகியவற்றுக்கும் அப்படியே.

## கோப்புகள் மற்றும் வட்டுகள்

### Files

Files (Folio) என்பது வரைகலை கோப்பு மேலாளர். `Super + Shift + F` அதைத் திறக்கும், `Super + Shift + Alt + F` உங்கள் terminal இருக்கும் directory-இல் அதைத் திறக்கும், இது நிறைய clicking-ஐ மிச்சப்படுத்தும். `Ctrl + L` ஒரு path-ஐ type செய்ய உங்களை அனுமதிக்கிறது, எந்தக் கோப்பின் மீதும் `Space` அழுத்தினால் அதைத் திறக்காமலேயே முழு அளவில் முன்னோட்டம் காட்டும்.

![Pictures folder-ஐ நெடுவரிசைகளில் காட்டும் Files, தேர்ந்தெடுக்கப்பட்ட படத்தின் முன்னோட்டம் மற்றும் விவரங்களுடன்](images/guis-folio.webp)

USB stick அல்லது SD card-ஐச் செருகினால் அது தானாகவே mount ஆகிவிடும், எனவே அது sidebar-இல் வெறுமனே தோன்றும். இன்னும் விரிவான எதற்கும் — drive-ஐ format செய்வது, SMART health-ஐச் சரிபார்ப்பது, partitions உருவாக்குவது — Omarchy மெனுவிலிருந்து (`Super + Space`) _Disks_ -ஐத் தொடங்கவும். SMART என்பது drive-இன் சொந்த health report.

மறைகுறியாக்கப்பட்ட drive செருகப்படும்போது அதன் கடவுச்சொல்லைக் கேட்கும். ஒன்று தானாகவே unlock ஆக வேண்டுமென்றால்:

1. `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` மூலம் அதில் keyfile-ஐச் சேர்க்கவும்.
2. `lsblk -dno UUID /dev/sdX1` மூலம் மறைகுறியாக்கப்பட்ட partition-இன் UUID-ஐக் கண்டறியவும்.
3. Keyfile-ஐ `~/.config/omarchy/drive-keys/<UUID>` இல் வைக்கவும், உங்களால் மட்டுமே படிக்க முடியும்படி (`chmod 600`).

அந்த keyfile காணாமல் போனாலோ மறுக்கப்பட்டாலோ, வழக்கம்போல உங்களிடம் கடவுச்சொல் கேட்கப்படும்.

Double-clicking விவேகமான இயல்புநிலைகளைப் பின்பற்றுகிறது: படங்கள், வீடியோக்கள் மற்றும் இசை Omaview-இல் திறக்கும், PDFs Document Viewer-இல், Markdown Omawrite-இல், சாதாரண text உங்கள் editor-இல், _Setup > Defaults > Editor_ கீழ் வேறொன்றை நீங்கள் தேர்ந்தெடுக்காவிட்டால் Plain-இல் திறக்கும்.

#### பிற கணினிகள், network shares மற்றும் phones

உங்கள் [Tailscale](36-networking.md#tailscale) network-இல் உள்ள machines Files-இன் sidebar-இல் தாமாகவே தோன்றும், SFTP வழியாகத் திறக்கும். உங்கள் சொந்தக் கணினிகளை அடைய இதுதான் எளிதான வழி.

Windows share அல்லது NAS-க்கு முதலில் terminal-இல் ஒரு command தேவை. அவற்றை mount செய்யத் தேவையானவற்றுடன் Omarchy வருகிறது, ஆனால் Files-இல் அதற்கான button இல்லை:

```
gio mount smb://nas.local/photos
```

Share விரும்பினால் அது username மற்றும் password கேட்கும். பின்னர் share `/run/user/$UID/gvfs/` கீழ் ஒரு folder ஆகத் தோன்றும், அதை Files-இல் `Ctrl + L` அழுத்தி அந்த path-ஐ type செய்து திறக்கலாம், அடுத்த முறை ஒரே click-இல் கிடைக்க `Ctrl + P` மூலம் pin செய்யலாம். NFS `nfs://server/path` உடன் அதே வழியில் செயல்படும். `gio mount -u smb://nas.local/photos` அதைத் துண்டிக்கும்.

Android phone USB cable வழியாக அதே வழியில் செயல்படும். Cable எதற்காக என்று phone கேட்கும்போது அதை _File transfer_ என அமைக்கவும், பின்னர் அதன் address-ஐக் காண `gio mount -li` இயக்கவும் (அது `mtp://` உடன் தொடங்கும்), அதை `gio mount` மூலம் mount செய்யவும், அதன் storage அதே folder-இல் தோன்றும்.

iPhones cable வழியாக ஆதரிக்கப்படாது. அதற்குப் பதிலாக [LocalSend](#localsend) பயன்படுத்தவும், இது ஒரே Wi-Fi-இல் உள்ள எந்த phone உடனும் செயல்படும், cable அறவே தேவையில்லை.

#### வேறொரு செயலியில் கோப்பைத் திறத்தல்

ஒரு கோப்பை இயல்புநிலை அல்லாத ஒன்றில் திறக்க, Files-இல் அதை right-click செய்யவும் (அல்லது `Alt + Enter` அழுத்தவும்), வேறொரு செயலியுடன் திறக்கத் தேர்ந்தெடுக்கவும்.

உங்கள் browser, terminal மற்றும் editor Omarchy மெனுவில் _Setup > Defaults_ கீழ் தேர்ந்தெடுக்கப்படுகின்றன, ஒவ்வொரு செயலியும் அந்தத் தேர்வைப் பின்பற்றும்.

வேறு எந்த வகை கோப்புக்கும், இயல்புநிலையை terminal-இலிருந்து மாற்றுவீர்கள். PDFs Document Viewer-க்குப் பதிலாக Chrome-இல் திறக்க வேண்டும் என்று வைத்துக்கொள்வோம்:

1. அது என்ன வகை கோப்பு என்று கேட்கவும்: `xdg-mime query filetype ~/Documents/report.pdf` என்பது `application/pdf` என்று பதிலளிக்கும்.
2. செயலியின் பெயரைக் கண்டறியவும்: `ls /usr/share/applications ~/.local/share/applications` ஒவ்வொரு செயலியையும் `.desktop` கோப்பாகப் பட்டியலிடும், Chrome-இனுடையது `google-chrome.desktop`.
3. இரண்டையும் சேர்க்கவும்: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` இப்போது என்ன அமைக்கப்பட்டுள்ளது என்பதைக் காட்டும்.

### Disktree

Drive நிரம்பிவிட்டு, எது அதைத் தின்கிறது என்று உங்களுக்குத் துளியும் தெரியாதபோது, Omarchy மெனுவிலிருந்து (`Super + Space`) [Disktree](https://github.com/tobi/disktree) -ஐத் தொடங்கவும். அது உங்கள் home directory-இன் வரைகலை treemap-ஐக் காட்டும். பெரிய blocks அதிக இடத்தை எடுக்கும்; keyboard அல்லது mouse மூலம் directories-க்குள் நடக்கவும், போக வேண்டியவற்றை mark செய்யவும், எதையும் அகற்றுவதற்கு முன் உங்கள் தேர்வுகளை மதிப்பாய்வு செய்யவும். முழு disk-ஐயும் scan செய்ய `disktree --disk` இயக்கவும்.

## எழுத்து மற்றும் அலுவலகம்

### Plain

[Plain](https://github.com/omacom/plain) என்பது config கோப்புகளுக்கான Omarchy-இன் சொந்த மிக எளிமையான text editor, `Ctrl + S`, `Ctrl + Z` மற்றும் `Ctrl + F` போன்ற வழக்கமான விசைகளுடன். புதிய installs-இல் இது இயல்புநிலை editor, எனவே _Setup > Defaults > Editor_ கீழ் வேறொன்றை நீங்கள் தேர்ந்தெடுக்காவிட்டால் config மற்றும் text கோப்புகளைத் திறப்பது இதுதான்.

![Sidebar-இல் கோப்புப் பட்டியலுடன் Lua config கோப்பைத் திருத்தும் Plain](images/guis-plain.webp)

Plain-ஐ `Super + Shift + N` மூலம் தொடங்குவீர்கள், அல்லது Omarchy மெனு (`Super + Space`) வழியாக _Text Editor_ ஆகத் தொடங்குவீர்கள்.

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) என்பது Omarchy-இன் சொந்த மிக எளிமையான Markdown எழுத்துச் செயலி. Vaults இல்லை, plugins இல்லை, நீங்களும் வார்த்தைகளும் மட்டுமே.

Omawrite-ஐ `Super + Shift + W` மூலம் தொடங்குவீர்கள்.

### Obsidian

[Obsidian](https://obsidian.md/) என்பது சேமிப்புக்கு எளிய Markdown கோப்புகளைப் பயன்படுத்தும் இலவசமான மற்றும் மிகவும் விரிவாக்கக்கூடிய note taking செயலி.

Obsidian தனிப்பட்ட, வணிக மற்றும் இலாப நோக்கற்ற பயன்பாடு உட்பட அனைத்து நோக்கங்களுக்கும் இலவசம். இது iOS மற்றும் Android-இல் mobile செயலிகளுடன் [syncing-க்கான வணிக add-on](https://obsidian.md/sync) -ஐயும் வழங்குகிறது ([pricing](https://obsidian.md/pricing) பார்க்கவும்).

Obsidian-ஐ `Super + Shift + O` மூலம் தொடங்குவீர்கள். அது உங்கள் Omarchy theme-ஐப் பின்பற்ற, செயலிக்குள் _Appearance > Themes_ வழியாக Omarchy theme-ஐத் தேர்ந்தெடுக்கவும்.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) என்பது word processor, spreadsheet, presentations, drawing செயலி மற்றும் பலவற்றுடன் கூடிய முழுமையான office தொகுப்பு. இது Microsoft Office கோப்புகளுடன் இணக்கமானது, எனவே அந்த Word documents-ஐத் திறக்க முடிவதற்கு இது சிறந்த வழி.

LibreOffice-ஐ Omarchy மெனு (`Super + Space`) வழியாகத் தொடங்குவீர்கள்.

### Hype

[Hype](https://github.com/omacom/hype) என்பது Omarchy-இன் சொந்த presentation செயலி. உங்கள் deck என்பது அதன் படங்கள் மற்றும் வீடியோக்கள் அருகில் உள்ள ஒற்றை Markdown கோப்பு: ஒவ்வொரு slide-ஐயும் live preview-க்குக் கீழே எழுதவும், slides-ஐ வரிசைக்கு இழுக்கவும், பின்னர் fullscreen-இல் வழங்கவும் அல்லது PDF மற்றும் PowerPoint-க்கு ஏற்றுமதி செய்யவும். இது உங்கள் Omarchy theme-ஐக் கூட எடுத்துக்கொள்ளும்.

![Slide-ஐத் திருத்தும் Hype, இடதுபுறம் slide thumbnails மற்றும் preview-க்குக் கீழே slide-இன் Markdown உடன்](images/guis-hype.webp)

Hype-ஐ Omarchy மெனு (`Super + Space`) வழியாகத் தொடங்குவீர்கள். ஒவ்வொரு hotkey-ஐயும் காண அதற்குள் `?` அழுத்தவும்.

### Signed

[Signed](https://github.com/omacom/signed) என்பது PDFs-இல் கையொப்பமிடவும் அவற்றை நிரப்பவும் Omarchy-இன் சொந்த வழி. உங்கள் சேமிக்கப்பட்ட கையொப்பம், text மற்றும் இன்றைய தேதியைப் பக்கத்தில் எங்கு வேண்டுமானாலும் வைக்கவும், பின்னர் அசலுக்கு அருகில் கையொப்பமிடப்பட்ட நகலைச் சேமிக்கவும். எப்படி என்பதற்கு [PDFs-ஐ நிரப்புதல்](21-filling-out-pdfs.md) பார்க்கவும்.

![தேதிகள் மற்றும் கையொப்பத்துடன் நிரப்பப்பட்ட வாடகை ஒப்பந்தத்துடன் Signed](images/guis-signed.webp)

Signed-ஐ Omarchy மெனு (`Super + Space`) வழியாகத் தொடங்குவீர்கள், அல்லது file manager-இலிருந்து PDF-ஐ அதனுடன் திறப்பீர்கள்.

## படங்கள், வீடியோ மற்றும் இசை

### Omaview

[Omaview](https://github.com/omacom/omaview) என்பது Omarchy-இன் சொந்த picture viewer மற்றும் media player: உங்கள் photos, வீடியோக்கள் மற்றும் இசைக்கான ஒரே window. ஒரு photo-வைத் திறந்தால் arrow விசைகள் அதன் folder-இன் மீதியைப் படிப்படியாகக் காட்டும், `N` மற்றும் `P` எதற்கும் அதைச் செய்யும், `Ctrl + M` முழு folder-ஐயும் grid ஆகக் காட்டும். இது HEIC, AVIF மற்றும் JPEG XL photos-ஐயும் காட்டும், நீளமான எதிலும் நீங்கள் விட்ட இடத்திலிருந்து தொடரும்.

![Pictures folder-ஐ thumbnails grid ஆகக் காட்டும் Omaview](images/guis-omaview.webp)

Fullscreen-க்கு `F` அழுத்தவும், picture-ஐ Omasnap-இல் திருத்த அல்லது வீடியோவை Omacut-இல் trim செய்ய `E`, picture-ஐ print செய்ய `Ctrl + P`, கோப்பை Trash-க்கு நகர்த்த `Delete` அழுத்தவும் (`Ctrl + Z` அதைத் திரும்பக் கொண்டுவரும்). ஒவ்வொரு hotkey-ஐயும் காண அதற்குள் `?` அழுத்தவும்.

Omaview-ஐ Omarchy மெனு (`Super + Space`) வழியாக _Media Viewer_ ஆகத் தொடங்குவீர்கள், அல்லது file manager-இல் picture, வீடியோ அல்லது பாடலை double-click செய்வீர்கள்.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) என்பது Omarchy-இன் சொந்த video trimmer. Clip-இன் தொடக்கத்தையும் முடிவையும் வெட்டுவது மட்டுமே உங்களுக்குத் தேவை என்றால், முழு video editor-ஐத் தொடங்குவதை இது வெல்லும்.

Omacut-ஐ Omarchy மெனு (`Super + Space`) வழியாகத் தொடங்குவீர்கள்.

### Monologue

[Monologue](https://github.com/omacom/monologue) என்பது Omarchy-இன் சொந்த webcam recorder. உங்கள் camera மற்றும் microphone-ஐ ஒருமுறை தேர்ந்தெடுக்கவும், பின்னர் record செய்ய `Space` அழுத்தவும், அதே take-ஐ pause செய்து resume செய்ய மீண்டும் அழுத்தவும். இது எப்போதும் உங்கள் camera-இன் மிக உயர்ந்த resolution-இல் record செய்யும், நீங்கள் தொடங்குவதற்கு முன் உங்கள் levels-ஐச் சரிபார்க்க live microphone meter உடன்.

Take-ஐ நிறுத்தினால் அது உடனடியாக built-in editor-இல் திறக்கும். Clip-ஐப் பிரிக்க அதை double-click செய்யவும், ஒவ்வொரு துண்டையும் trim செய்ய handles-ஐ இழுக்கவும், நீங்கள் விரும்பாத பகுதிகளை அகற்றவும். பின்னர் அதை MP4 ஆகச் சேமிக்கவும். நீங்கள் அதை discard செய்யும் வரை உங்கள் அசல் recording வைக்கப்படும், எனவே நீங்கள் எப்போதும் திரும்பி வந்து அதை வேறுவிதமாக வெட்டலாம்.

Monologue-ஐ Omarchy மெனு (`Super + Space`) வழியாகத் தொடங்குவீர்கள்.

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) Omarchy-இன் [local models](32-ai.md#local-models) மூலம் உங்கள் சொந்த machine-இல் படங்கள், video clips மற்றும் பாடல்களை உருவாக்குகிறது. ஒரு படத்தை விவரித்து அது தோன்றுவதைப் பார்க்கவும், பின்னர் எது மாற வேண்டும் என்று சொல்லி அதை மாற்றவும்.

![உருவாக்கப்பட்ட படத்தைக் காட்டும் Fantasi, முந்தைய முடிவுகள் பக்கவாட்டில் கீழே](images/guis-fantasi.webp)

Fantasi-ஐ Omarchy மெனு (`Super + Space`) வழியாகத் தொடங்குவீர்கள்.

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) நீங்கள் தேர்ந்தெடுக்கும் genre-இல் முடிவற்ற இசையை இசைக்கிறது, உங்கள் சொந்த machine-இல் local music model மூலம் உருவாக்கப்பட்டது.

![Waveform மற்றும் playback controls உடன் lo-fi tune-ஐ இசைக்கும் Flowtunes](images/guis-flowtunes.webp)

Flowtunes-ஐ Omarchy மெனு (`Super + Space`) வழியாகத் தொடங்குவீர்கள்.

## பகிர்தல் மற்றும் செய்தியிடல்

### LocalSend

[LocalSend](https://localsend.org/) செயலியை இயக்கும் அதே network-இல் உள்ள பிற devices-க்கு கோப்புகளை அனுப்ப உங்களை அனுமதிக்கிறது, Apple-இன் AirDrop போல. இருப்பினும் இது cross-platform, எனவே Windows, macOS, Android, iOS மற்றும் நிச்சயமாக Linux-க்கு மற்றும் அவற்றிலிருந்து கோப்புகளை அனுப்பலாம்.

Share மெனுவை `Super + Ctrl + S` இல் அல்லது Omarchy மெனுவில் _Trigger > Share_ கீழ் திறக்கலாம். அது உங்களுக்கு நான்கு options தரும்:

- **Clipboard** நீங்கள் நகலெடுத்த எதையும் text கோப்பாக அனுப்பும். உங்களுக்கே email செய்யாமல் link அல்லது snippet-ஐ உங்கள் phone-க்குக் கொண்டு செல்ல சிறந்தது.
- **File** ஒரே நேரத்தில் பலவற்றைத் தேர்ந்தெடுக்கக்கூடிய file picker-ஐத் திறக்கும்.
- **Folder** முழு directory-ஐயும் அனுப்பும்.
- **Receive** வேறொரு device உங்களுக்கு எதையாவது அனுப்பும்படி LocalSend-ஐ முறையாகத் திறக்கும்.

அதே விஷயம் terminal-இலிருந்து `omarchy share clipboard`, `omarchy share file [path]` மற்றும் `omarchy share folder [path]` மூலம் செயல்படும். Path-ஐ விட்டுவிட்டால் picker கிடைக்கும்.

File manager-இலிருந்தும் நேரடியாக அனுப்பலாம்: Files-இல் எந்தத் தேர்வையும் right-click செய்து LocalSend மூலம் பகிரவும்.

Omarchy-இன் firewall இயல்பாகவே LocalSend-இன் port தவிர மூடப்பட்டிருக்கும், எனவே புதிய install-இல் இது out of the box செயல்படும். [பாதுகாப்பு](49-security.md) பார்க்கவும்.

### Signal

[Signal](https://signal.org/) என்பது end-to-end encrypted messaging-இன் முன்னோடி, பெரிய tech conglomerates ஒன்றின் வழியாகச் செல்ல விரும்பாத எவருக்கும் சிறந்த தொடர்பு option.

Signal-ஐ `Super + Shift + G` மூலம் தொடங்குவீர்கள். இது base install-இன் பகுதி அல்ல, எனவே முதல் முறை அதை அழுத்தும்போது, Omarchy அதை உங்களுக்காக install செய்ய முன்வரும் (இது Omarchy மெனுவில் _Install > Service_ கீழும் உள்ளது).

## பயன்பாடுகள் மற்றும் விளையாட்டுகள்

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) என்பது floating window-இல் திறக்கும் Omarchy-இன் சொந்த calculator.

Omacalc-ஐ `Super + Shift + Q` மூலம் தொடங்குவீர்கள் (அல்லது உங்கள் keyboard-இல் calculator விசை இருந்தால் அது).

### Aether

[Aether](https://github.com/bjarneo/aether) என்பது background படத்திலிருந்து வண்ணங்களைப் பிரித்தெடுத்து அவற்றை முழுமையான, ஒத்திசைவான theme ஆக மாற்றக்கூடிய theming செயலி. [உங்கள் சொந்த theme-ஐ உருவாக்க](43-making-your-own-theme.md) இதுதான் எளிதான வழி.

Aether-ஐ Omarchy மெனு (`Super + Space`) வழியாகத் தொடங்குவீர்கள்.

### Game Vibes

Omarchy மெனுவில் (`Super + Space`) உள்ள Game Vibes என்பது Omarchy-இன் சிறிய விளையாட்டுகள் வாழும் இடம். ஒவ்வொன்றும் உங்கள் theme-ஐப் பின்பற்றும் ஒற்றை web page:

![Cards தேர்ந்தெடுக்கப்பட்டு வலதுபுறம் மேலும் விளையாட்டுகளுடன் Game Vibes launcher](images/guis-game-vibes.webp)

- **Checkmate** என்பது நண்பருக்கு எதிராக அல்லது built-in opponent-க்கு எதிராக 3D chess விளையாட்டு.
- **Cards** என்பது Klondike solitaire.
- **Death Wish** என்பது spikes மற்றும் saws நிறைந்த பத்து அறைகளின் pixel-precise platformer.
- **Neon Swarm** என்பது arcade shooter.

Game Vibes full screen-இல் திறக்கும்: `Super + F` அதை window ஆக்கும், `Super + W` அதை மூடும்.

| விசை | செயல்பாடு |
| --- | --- |
| Arrows மற்றும் `Return` | விளையாட்டைத் தேர்ந்தெடுக்கவும் |
| விளையாட்டின் title screen-இலிருந்து `Esc`, அல்லது அது paused ஆக இருக்கும்போது `Q` | பட்டியலுக்குத் திரும்பவும் |
| பட்டியலில் `N` | உங்கள் [agent](32-ai.md) உடன் புதிய விளையாட்டைத் தொடங்கவும் |
| விளையாட்டில் `V` | Agent chat அருகில் இருக்க அதைத் திறந்து அதில் நேரடியாகத் தொடர்ந்து வேலை செய்யவும் |

Agent உடன் நீங்கள் உருவாக்கும் விளையாட்டுகளும் இங்கே தோன்றும்: agents panel-இல் _Make something cool > Game_ தேர்ந்தெடுத்து ஒன்றை விவரிக்கவும், அல்லது அதில் தொடர்ந்து வேலை செய்ய Game Vibes-இல் ஏற்கனவே உள்ள விளையாட்டைப் பெயரிடவும். Agent அதை `~/Games/vibes` -க்கு நகலெடுக்கும், அங்கு அது நீங்கள் மாற்றுவதற்கு உங்களுடையது, முடிந்ததும் அதைத் திறக்கும். `omarchy games vibes copy <game>` மூலம் அந்த நகலை நீங்களே உருவாக்கலாம்.

வேறொருவர் பகிரும் விளையாட்டு theme போல install ஆகும்: _Install > Gaming > Game Vibes_ தேர்ந்தெடுத்து அதன் git address-ஐ ஒட்டவும், அல்லது `omarchy games vibes install <git-repo-url>` இயக்கவும். _Remove > Gaming_ ஒன்றை மீண்டும் எடுத்துவிடும், _Update > Game Vibes Games_ புதிய பதிப்புகளைப் பெறும். விளையாட்டுகள் Omarchy உடன் வரும் three.js-இன் நகலைப் பயன்படுத்துகின்றன, எனவே connection இல்லாமல் அவை விளையாடும்.
