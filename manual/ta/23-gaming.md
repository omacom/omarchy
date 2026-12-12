# கேமிங்

Omarchy என்பது _pRoDUcTiVItY_ க்கு மட்டுமல்ல, அது மகிழ்ச்சியாக நேரம் செலவிடுவதற்கும் தான், கேமிங்கை விட மகிழ்ச்சியானது வேறு என்ன? Windows கேம்களை Linux இல் இயங்க வைக்கும் [Proton இணக்கத்தன்மை அடுக்கில்](https://en.wikipedia.org/wiki/Proton_(software)) Valve செய்த நம்பமுடியாத பணிக்கு நன்றி, இப்போது இங்கே விளையாடக்கூடிய பல்லாயிரக்கணக்கான நவீன கேம்கள் உள்ளன. ஓ, [Steam Deck](https://store.steampowered.com/steamdeck/) உண்மையில் Arch இல் தான் இயங்குகிறது என்பது உங்களுக்குத் தெரியுமா!

ஒவ்வொரு கேமிங் நிறுவியும் Omarchy மெனுவில் (`Super + Space`) _Install > Gaming_ கீழ் உள்ளது, _Remove > Gaming_ அவற்றில் எதையும் செயல்நீக்கும். நிறுவிய பிறகு, மற்ற எந்த ஆப்பையும் போலவே, அதன் பெயரை அங்கே தட்டச்சு செய்வதன் மூலம் ஒவ்வொன்றையும் தொடங்கலாம்.

| நிறுவி | இது எதற்காக | கணினிகள் |
| --- | --- | --- |
| [Steam](#steam) | Proton வழியாக இயங்கும் Windows கேம்களுடன், உங்கள் Steam நூலகம் | அனைத்தும் |
| [Epic Games](#epic-games) | Fortnite உட்பட Epic Games Launcher | x86 மட்டும் |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | x86 மட்டும் |
| [Lutris](#lutris-windows-games) | EA மற்றும் Ubisoft Connect போன்ற ஸ்டோர்களிலிருந்து Windows கேம்கள் | x86 மட்டும் |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming மற்றும் உங்கள் Epic நூலகம் | x86 மட்டும் |
| [RetroArch](#retroarch) | பாரம்பரிய சிஸ்டம்களின் எமுலேஷன் | அனைத்தும் |
| [Minecraft](#minecraft) | Minecraft | x86 மட்டும் |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Microsoft இலிருந்து கிளவுட் ஸ்ட்ரீமிங் | அனைத்தும் |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | NVIDIA இலிருந்து கிளவுட் ஸ்ட்ரீமிங் | x86 மட்டும் |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | உங்கள் சொந்த கேமிங் PC இலிருந்து ஸ்ட்ரீமிங் | அனைத்தும் |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope மற்றும் GameMode | அனைத்தும் |
| [Xbox Controllers](#xbox-controllers) | இணைக்கப்படாத வயர்லெஸ் கன்ட்ரோலர்களுக்கான தீர்வு | அனைத்தும் |

ஒரு கேம் கவனத்தில் இருக்கும்போது, மவுஸ் கர்சர் வழியிலிருந்து விலகிவிடும்: சில வினாடிகள் அசையாமல் இருந்த பிறகு அது மறைந்துவிடும், நீங்கள் மவுஸை நகர்த்தும்போது திரும்பி வரும். நீங்கள் ஒரு கன்ட்ரோலருடன் விளையாடும்போது இது வசதியாக இருக்கும்.

## Steam

_Install > Gaming > Steam_ மூலம் [Steam](https://store.steampowered.com/) ஐ நிறுவவும்.

Steam தொடங்க 10-20 வினாடிகள் ஆகலாம் என்பதைக் கவனத்தில் கொள்ளவும், அது ஏற்றப்படுகிறது என்பதற்கான எந்தக் காட்சிப் பின்னூட்டத்தையும் அது வழங்காது.

![Omarchy இல் இயங்கும் Steam ஸ்டோர்](images/gaming-steam.webp)

## Epic Games

_Install > Gaming > Epic Games_ மூலம் [Epic Games Launcher](https://launcher.epicgames.com/) ஐ நிறுவவும்.

### Fortnite

Fortnite, Secure Boot அமைக்கப்பட்ட Intel மற்றும் AMD PCகளில், Epic இன் Linux பீட்டாவில் Omarchy இல் இயங்குகிறது:

1. [Secure Boot](49-security.md#secure-boot) ஐ அமைக்கவும்.
2. Epic Games Launcher ஐ நிறுவி, உள்நுழைந்து, Fortnite ஐ நிறுவவும்.
3. Fortnite ஐத் தொடங்கி, ஏதேனும் Easy Anti-Cheat அறிவுறுத்தல்களைப் பின்பற்றவும்.

Linux பீட்டாவில் இன்னும் போட்டிகள் கிடைக்கவில்லை. [Epic இன் Linux பீட்டா FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) ஐப் பார்க்கவும்.

## Battle.net

_Install > Gaming > Battle.net_ மூலம் [Battle.net](https://eu.shop.battle.net/en-us) ஐ நிறுவவும். இது Diablo, Starcraft மற்றும் World of Warcraft போன்ற தலைப்புகளை, GE-Proton (Proton இன் சமூகக் கட்டமைப்பு) கீழ் இயங்கும் தனித்த நிறுவலாக உங்களுக்கு வழங்குகிறது, எனவே Steam, Lutris அல்லது Heroic தேவையில்லை.

![Battle.net வழியாக இயங்கும் StarCraft](images/gaming-starcraft.webp)

## Lutris (Windows கேம்கள்)

_Install > Gaming > Lutris_ மூலம் [Lutris](https://lutris.net/) ஐ நிறுவவும். இங்கே தனக்கென நிறுவி இல்லாத EA மற்றும் Ubisoft Connect போன்ற ஸ்டோர்களிலிருந்து Windows கேம்களை விளையாடுவதற்கான வழி Lutris தான்.

நிறுவல் சற்று ஒழுங்கற்றது, சில நேரங்களில் எதுவும் நடக்கவில்லை போல் தோன்றும். பொறுமையாக இருங்கள், அது பின்னணியில் வேலை செய்து கொண்டிருக்கிறது.

## Heroic Launcher

_Install > Gaming > Heroic Launcher_ மூலம் [Heroic Launcher](https://heroicgameslauncher.com/) ஐ நிறுவவும். Heroic என்பது GOG மற்றும் Amazon Prime Gaming இலிருந்து கேம்களுக்கான திறந்த மூல லாஞ்சர் ஆகும், இது உங்கள் Epic Games நூலகத்தையும் இயக்க முடியும்.

Lutris ஐப் போலவே, கேம்களை நிறுவும்போது இது மெதுவாகவும் ஒழுங்கற்றதாகவும் உணரலாம். அதற்கு நேரம் கொடுங்கள்.

## RetroArch

_Install > Gaming > RetroArch_ மூலம் [RetroArch](https://www.retroarch.com/) ஐ நிறுவவும். இது libretro கோர்களின் முழுத் தொகுப்புடன் (எமுலேட்டர்களே) வருகிறது, எனவே அனைத்துப் பாரம்பரிய சிஸ்டம்களும் உள்ளடக்கப்பட்டுள்ளன.

அந்தச் சரியான ரெட்ரோ தோற்றத்திற்காக அழகான CRT Royale ஷேடருடன் RetroArch முழுமையாக முன்கட்டமைக்கப்பட்டுள்ளது. அதன் மெனு, உங்கள் தற்போதைய தீமின் வண்ணங்களில் வரையப்பட்ட, நியான் கட்டத்தின் மீது பிக்சல்-ஆர்ட் சூரிய அஸ்தமனம் ஆகும், உங்கள் ROMகளை நீங்கள் ஸ்கேன் செய்த பிறகு ஒவ்வொரு கேமுக்கு அருகிலும் பாக்ஸ் ஆர்ட் இருக்கும். தீம்களை மாற்றுங்கள், அடுத்த முறை நீங்கள் RetroArch ஐத் தொடங்கும்போது மெனு அதைப் பின்தொடரும்.

தொடங்குவதற்கு:

1. உங்கள் BIOS கோப்புகளை `~/Games/bios` இலும் உங்கள் ROMகளை `~/Games/roms` இலும் விடவும்.
2. `Super + Space` ஐ அழுத்தி `retro` எனத் தட்டச்சு செய்வதன் மூலம் RetroArch ஐத் தொடங்கவும்.
3. `~/Games/roms` கோப்பகத்தை ஸ்கேன் செய்யுங்கள், நீங்கள் விளையாடத் தயாராகிவிட்டீர்கள்.

_Install > Gaming > RetroArch Game Launcher_ மூலம் உங்களுக்குப் பிடித்த கேமுக்கு Omarchy மெனுவில் அதற்கெனத் தனி உள்ளீட்டையும் வழங்கலாம், இது ஒரு கோர் மற்றும் ஒரு ROM ஐத் தேர்ந்தெடுக்கவும், `Super + Space` இலிருந்து நேரடியாகக் கேமுக்குள் செல்லவும் உங்களை அனுமதிக்கிறது.

![CRT வடிப்பானுடன் RetroArch இல் இயங்கும் ஒரு ஆர்கேட் கேம்](images/gaming-retroarch.webp)

## Minecraft

_Install > Gaming > Minecraft_ மூலம் Minecraft ஐ நிறுவவும்.

Steam ஐப் போலவே, உள்நுழைந்த பிறகு அல்லது தொடங்கிய பிறகு அடுத்த திரை தோன்றுவதற்குச் சிறிது நேரம் ஆகலாம், நீங்கள் காத்திருக்கும்போது உங்களுக்கு எந்தப் பின்னூட்டமும் கிடைக்காது.

![Minecraft லாஞ்சர்](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

_Install > Gaming > Xbox Cloud Gaming_ மூலம் Xbox Cloud Gaming வலை ஆப்பை நிறுவவும். இது சேவைக்கான ஒரு வலை ஆப் மட்டுமே, ஆனால் இது விரைவாகத் தொடங்குகிறது மற்றும் 1080p இல் சிறப்பாக இயங்குகிறது.

சேவை கிடைக்கும் இடங்களில், Microsoft கணக்குடன் Fortnite இலவசமாக ஸ்ட்ரீம் செய்கிறது, கிளவுட் விளையாட்டுடன் கூடிய Game Pass திட்டங்கள் மீதமுள்ள பட்டியலைத் திறக்கின்றன.

![Xbox Cloud Gaming நூலகம்](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

_Install > Gaming > NVIDIA GeForce NOW_ மூலம் கிளவுட்-கேமிங் சேவையான [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ஐ நிறுவவும். Linux இல் சொந்தமாகக் கிடைக்காத தலைப்புகளை விளையாட மற்றொரு சிறந்த வழி.

![NVIDIA GeForce NOW கேம் நூலகம்](images/gaming-geforce-now.webp)

## Moonlight (ஒரு PC இலிருந்து கேம் ஸ்ட்ரீமிங்)

_Install > Gaming > Moonlight_ மூலம் [Moonlight கிளையண்டை](https://github.com/moonlight-stream/moonlight-qt) நிறுவவும், [Sunshine](https://app.lizardbyte.dev/Sunshine/) ஐ இயக்கும் Windows PC இலிருந்து கேம்களை ஸ்ட்ரீம் செய்யலாம்.

இரண்டு கணினிகளும் கம்பி மூலம் இணைக்கப்பட்டிருந்தால், ஸ்ட்ரீம் உள்ளூரில் இருப்பது போல் உணரும். சொந்த ரெசல்யூஷன், 120Hz மற்றும் அதிகபட்ச பிட்ரேட்டை அமைத்து, Valorant அல்லது Call of Duty போன்ற Windows-மட்டும் கேம்களை உங்கள் Omarchy டெஸ்க்டாப்பிலிருந்து விளையாடலாம்.

`omarchy install service sunshine` ஐ இயக்குவதன் மூலம் ஒரு Omarchy கணினியை ஹோஸ்டாகவும் மாற்றலாம், இது Sunshine ஐ நிறுவி, உங்கள் LAN மற்றும் Tailscale க்காக Moonlight ஸ்ட்ரீமிங் போர்ட்களைத் திறக்கிறது.

## Gaming Tools

_Install > Gaming > Gaming Tools_ மூலம் MangoHud, Gamescope மற்றும் GameMode ஐ ஒரே முறையில் நிறுவவும். Steam அல்லது மற்றொரு லாஞ்சரில் ஒரு கேமின் தொடக்க விருப்பங்களிலிருந்து அவற்றைப் பயன்படுத்துகிறீர்கள்:

| தொடக்க விருப்பம் | இது என்ன செய்கிறது |
| --- | --- |
| `MANGOHUD=1 %command%` | FPS மற்றும் பிரேம் நேரங்களுடன் ஒரு மேலடுக்கைக் காட்டுகிறது |
| `gamemoderun %command%` | கேமுக்கு CPU முன்னுரிமை வழங்குகிறது |
| `gamescope -f -- %command%` | டெஸ்க்டாப்பிலிருந்து தனிமைப்படுத்தப்பட்ட, அதற்கெனத் தனியான சிறிய கம்போசிட்டரில் கேமை முழுத் திரையில் இயக்குகிறது |

GameMode அதன் முன்னுரிமை ஊக்கங்களைப் பயன்படுத்த, நிறுவிய பிறகு வெளியேறி மீண்டும் உள்நுழையவும்.

## இரண்டு GPUகளைக் கொண்ட மடிக்கணினிகள்

ASUS ROG Zephyrus G14 போன்ற சில கேமிங் மடிக்கணினிகளில், மின்சாரத்தைச் சிக்கனமாகப் பயன்படுத்தும் ஒருங்கிணைந்த GPU மற்றும் கேம்களுக்கான பிரத்யேக GPU ஆகிய இரண்டும் உள்ளன. அவற்றில், Omarchy மெனுவில் _Trigger > Hardware_ (`Super + Ctrl + H`) கீழ் ஒரு சுவிட்ச் உள்ளது:

- _Switch to iGPU_ ஒருங்கிணைந்த GPU ஐ மட்டும் பயன்படுத்துகிறது, பிரத்யேக GPU ஐ அணைத்தே வைத்திருக்கிறது. அது பேட்டரி ஆயுளுக்கானது.
- _Switch to dGPU_ கலப்பினப் பயன்முறைக்குத் திரும்புகிறது, அங்கு பிரத்யேக GPU கேம்களுக்குக் கிடைக்கும்.

நீங்கள் தற்போது இல்லாத ஒன்று மட்டுமே காட்டப்படும். அதைத் தேர்ந்தெடுப்பது உறுதிப்படுத்த உங்களைக் கேட்கும், பின்னர் மீண்டும் தொடங்கும், ஏனெனில் மாற்றம் புதிய தொடக்கத்தில்தான் நடைமுறைக்கு வரும். முதல் முறை, மாற்றத்தைச் செய்யும் `supergfxctl` கருவியையும் இது நிறுவுகிறது.

ஒரு டெர்மினலிலிருந்து, `omarchy device gpu hybrid` அதையே செய்கிறது. ஒரு GPU கொண்ட கணினியில், இந்த உள்ளீடு மெனுவில் இருக்கவே இருக்காது.

## Xbox Controllers

Xbox கன்ட்ரோலர்கள் அப்படியே வேலை செய்யும். USB கேபிள் மூலம் ஒன்றை இணைக்கவும், அல்லது Bluetooth (`Super + Ctrl + B`) வழியாக அதை இணைக்கவும்.

இணைத்த பிறகும் ஒரு வயர்லெஸ் கன்ட்ரோலர் தொடர்ந்து ஒளிர்ந்தால், அது இருந்தால் _Install > Gaming > Xbox Controllers_ ஐ இயக்கவும், பின்னர் கன்ட்ரோலரை மறந்துவிட்டு அதை மீண்டும் இணைக்கவும். மற்ற Bluetooth சாதனங்களையும் மீண்டும் இணைக்க வேண்டியிருக்கலாம்.

நீங்கள் மற்றொரு கர்னலை நிறுவியிருந்தால் அல்லது Omarchy இன் கர்னலைப் புதுப்பிப்புகளிலிருந்து தடுத்து வைத்திருந்தால், _Install > Gaming > Xbox Controllers_ [Secure Boot](49-security.md#secure-boot) அணைக்கப்பட்டிருந்தால் மட்டுமே வேலை செய்யும் Bluetooth ஆதரவைச் சேர்க்கிறது. கையொப்பமிடப்பட்ட டிரைவருக்கு மாற, Omarchy இன் கர்னலுக்கு மட்டும் திரும்பிச் சென்று, அதைப் புதுப்பிக்க விட்டு, பின்னர் `omarchy install gaming xbox-controllers` ஐ இயக்கவும்.
