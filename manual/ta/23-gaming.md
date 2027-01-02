# கேமிங்

Omarchy என்பது _pRoDUcTiVItY_ க்கு மட்டுமல்ல, அது வேடிக்கைக்கானதும் கூட, கேமிங்கை விட வேடிக்கையானது வேறு என்ன இருக்க முடியும்? Windows கேம்களை Linux இல் இயக்க அனுமதிக்கும் [Proton இணக்க அடுக்கில்](https://en.wikipedia.org/wiki/Proton_(software)) Valve செய்த நம்பமுடியாத பணிக்கு நன்றி, இப்போது இங்கு விளையாடக்கூடிய பல்லாயிரக்கணக்கான நவீன கேம்கள் உள்ளன. ஓ, [Steam Deck](https://store.steampowered.com/steamdeck/) உண்மையில் Arch இல் இயங்குகிறது என்பது உங்களுக்குத் தெரியுமா!

ஒவ்வொரு கேமிங் நிறுவியும் Omarchy மெனுவில் (`Super + Space`) உள்ள _Install > Gaming_ இன் கீழ் உள்ளது, மேலும் _Remove > Gaming_ அவற்றில் எதையும் செயல்தவிர்க்கும். நிறுவிய பிறகு, மற்ற எந்த செயலியையும் போலவே, அதன் பெயரை அங்கு தட்டச்சு செய்வதன் மூலம் ஒவ்வொன்றையும் நீங்கள் தொடங்கலாம்.

| நிறுவி | இது எதற்கானது | கணினிகள் |
| --- | --- | --- |
| [Steam](#steam) | Proton வழியாக இயங்கும் Windows கேம்களுடன், உங்கள் Steam நூலகம் | அனைத்தும் |
| [Epic Games](#epic-games) | Fortnite உள்ளிட்ட Epic Games Launcher | x86 மட்டும் |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | x86 மட்டும் |
| [Lutris](#lutris-windows-games) | EA மற்றும் Ubisoft Connect போன்ற கடைகளிலிருந்து Windows கேம்கள் | x86 மட்டும் |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming, மற்றும் உங்கள் Epic நூலகம் | x86 மட்டும் |
| [RetroArch](#retroarch) | பாரம்பரிய அமைப்புகளின் எமுலேஷன் | அனைத்தும் |
| [Minecraft](#minecraft) | Minecraft | x86 மட்டும் |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Microsoft இலிருந்து கிளவுட் ஸ்ட்ரீமிங் | அனைத்தும் |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | NVIDIA இலிருந்து கிளவுட் ஸ்ட்ரீமிங் | x86 மட்டும் |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | உங்கள் சொந்த கேமிங் PC இலிருந்து ஸ்ட்ரீமிங் | அனைத்தும் |
| [Xbox Controllers](#xbox-controllers) | இணைக்க மறுக்கும் வயர்லெஸ் கன்ட்ரோலர்களுக்கான ஒரு சரிசெய்தல் | அனைத்தும் |

ஒரு கேம் கவனத்தில் இருக்கும்போது, மவுஸ் கர்சர் வழியிலிருந்து விலகிவிடும்: அது சில வினாடிகள் அசையாமல் இருந்த பிறகு மறைந்துவிடும், நீங்கள் மவுஸை நகர்த்தும்போது மீண்டும் வரும். நீங்கள் கன்ட்ரோலரைக் கொண்டு விளையாடும்போது இது பயனுள்ளதாக இருக்கும்.

## Steam

_Install > Gaming > Steam_ மூலம் [Steam](https://store.steampowered.com/) ஐ நிறுவவும்.

Steam தொடங்க 10-20 வினாடிகள் ஆகலாம் என்பதை கவனத்தில் கொள்ளவும், மேலும் அது ஏற்றப்படுகிறது என்பதற்கான எந்த காட்சி கருத்தையும் அது வழங்காது.

![Omarchy இல் இயங்கும் Steam கடை](images/gaming-steam.webp)

## Epic Games

_Install > Gaming > Epic Games_ மூலம் [Epic Games Launcher](https://launcher.epicgames.com/) ஐ நிறுவவும்.

### Fortnite

Secure Boot அமைக்கப்பட்ட Intel மற்றும் AMD PC களில், Epic இன் Linux பீட்டாவில் Fortnite Omarchy இல் இயங்குகிறது:

1. [Secure Boot](49-security.md#secure-boot) ஐ அமைக்கவும்.
2. Epic Games Launcher ஐ நிறுவி, உள்நுழைந்து, Fortnite ஐ நிறுவவும்.
3. Fortnite ஐத் தொடங்கி, Easy Anti-Cheat தூண்டுதல்கள் ஏதேனும் இருந்தால் அவற்றைப் பின்பற்றவும்.

போட்டிகள் இன்னும் Linux பீட்டாவில் கிடைக்கவில்லை. [Epic இன் Linux பீட்டா FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) ஐப் பார்க்கவும்.

## Battle.net

_Install > Gaming > Battle.net_ மூலம் [Battle.net](https://eu.shop.battle.net/en-us) ஐ நிறுவவும். இது Diablo, Starcraft, மற்றும் World of Warcraft போன்ற தலைப்புகளை GE-Proton இன் கீழ் (Proton இன் சமூக உருவாக்கம்) இயங்கும் தனித்த நிறுவலாக உங்களுக்கு வழங்குகிறது, எனவே Steam, Lutris, அல்லது Heroic தேவையில்லை.

![Battle.net வழியாக இயங்கும் StarCraft](images/gaming-starcraft.webp)

## Lutris (Windows கேம்கள்)

_Install > Gaming > Lutris_ மூலம் [Lutris](https://lutris.net/) ஐ நிறுவவும். இங்கு தங்களுக்கான சொந்த நிறுவி இல்லாத EA மற்றும் Ubisoft Connect போன்ற கடைகளிலிருந்து Windows கேம்களை விளையாட Lutris தான் வழி.

நிறுவல் சற்று குழப்பமாக இருக்கும், சில நேரங்களில் எதுவும் நடக்காதது போல் தோன்றும். பொறுமையாக இருங்கள், அது பின்னணியில் வேலை செய்கிறது.

## Heroic Launcher

_Install > Gaming > Heroic Launcher_ மூலம் [Heroic Launcher](https://heroicgameslauncher.com/) ஐ நிறுவவும். Heroic என்பது GOG மற்றும் Amazon Prime Gaming இலிருந்து கேம்களுக்கான திறந்த மூல லாஞ்சர், மேலும் இது உங்கள் Epic Games நூலகத்தையும் இயக்க முடியும்.

Lutris ஐப் போலவே, கேம்களை நிறுவும்போது இது மெதுவாகவும் குழப்பமாகவும் உணரலாம். அதற்கு நேரம் கொடுங்கள்.

## RetroArch

_Install > Gaming > RetroArch_ மூலம் [RetroArch](https://www.retroarch.com/) ஐ நிறுவவும். இது libretro கோர்களின் முழு தொகுப்புடன் (எமுலேட்டர்கள் அவையே) வருகிறது, எனவே அனைத்து பாரம்பரிய அமைப்புகளும் உள்ளடக்கப்பட்டுள்ளன.

அந்த சரியான ரெட்ரோ தோற்றத்திற்காக அழகான CRT Royale ஷேடருடன் RetroArch முழுமையாக முன்கூட்டியே கட்டமைக்கப்பட்டுள்ளது. அதன் மெனு என்பது நியான் கட்டத்தின் மீது வரையப்பட்ட பிக்சல்-ஆர்ட் சூரிய அஸ்தமனம், உங்கள் தற்போதைய தீமின் வண்ணங்களில் வரையப்பட்டது, உங்கள் ROM களை ஸ்கேன் செய்த பிறகு ஒவ்வொரு கேமுக்கும் அருகில் பாக்ஸ் ஆர்ட்டுடன். தீம்களை மாற்றவும், அடுத்த முறை நீங்கள் RetroArch ஐத் தொடங்கும்போது மெனு அதைப் பின்பற்றும்.

தொடங்குவதற்கு:

1. உங்கள் BIOS கோப்புகளை `~/Games/bios` இலும், உங்கள் ROM களை `~/Games/roms` இலும் விடவும்.
2. `Super + Space` ஐ அழுத்தி `retro` என தட்டச்சு செய்வதன் மூலம் RetroArch ஐத் தொடங்கவும்.
3. `~/Games/roms` கோப்பகத்தை ஸ்கேன் செய்யவும், நீங்கள் விளையாடத் தயாராகிவிடுவீர்கள்.

_Install > Gaming > RetroArch Game Launcher_ மூலம் உங்களுக்குப் பிடித்த கேமுக்கு Omarchy மெனுவில் அதற்கான சொந்த உள்ளீட்டையும் நீங்கள் வழங்கலாம், இது ஒரு கோர் மற்றும் ஒரு ROM ஐத் தேர்ந்தெடுக்கவும், `Super + Space` இலிருந்து நேரடியாக கேமுக்குள் செல்லவும் உங்களை அனுமதிக்கிறது.

![CRT வடிப்பானுடன் RetroArch இல் இயங்கும் ஒரு ஆர்கேட் கேம்](images/gaming-retroarch.webp)

## Minecraft

_Install > Gaming > Minecraft_ மூலம் Minecraft ஐ நிறுவவும்.

Steam ஐப் போலவே, உள்நுழைந்த பிறகு அல்லது தொடங்கிய பிறகு அடுத்த திரை தோன்றுவதற்கு சிறிது நேரம் ஆகலாம், மேலும் நீங்கள் காத்திருக்கும்போது எந்த கருத்தையும் பெறமாட்டீர்கள்.

![Minecraft லாஞ்சர்](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

_Install > Gaming > Xbox Cloud Gaming_ மூலம் Xbox Cloud Gaming வலை செயலியை நிறுவவும். இது சேவைக்கான "வெறும்" ஒரு வலை செயலி, ஆனால் இது விரைவாகத் தொடங்கும் மற்றும் 1080p இல் சிறப்பாக இயங்கும்.

சேவை கிடைக்கும் இடங்களில், Microsoft கணக்குடன் Fortnite இலவசமாக ஸ்ட்ரீம் செய்கிறது, மேலும் கிளவுட் விளையாட்டுடன் கூடிய Game Pass திட்டங்கள் மீதமுள்ள பட்டியலைத் திறக்கின்றன.

![Xbox Cloud Gaming நூலகம்](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

_Install > Gaming > NVIDIA GeForce NOW_ மூலம் கிளவுட்-கேமிங் சேவையான [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ஐ நிறுவவும். Linux இல் இயல்பாகக் கிடைக்காத தலைப்புகளை விளையாட இன்னொரு சிறந்த வழி.

![NVIDIA GeForce NOW கேம் நூலகம்](images/gaming-geforce-now.webp)

## Moonlight (PC இலிருந்து கேம் ஸ்ட்ரீமிங்)

_Install > Gaming > Moonlight_ மூலம் [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) ஐ நிறுவவும், மேலும் [Sunshine](https://app.lizardbyte.dev/Sunshine/) ஐ இயக்கும் Windows PC இலிருந்து கேம்களை ஸ்ட்ரீம் செய்யலாம்.

இரண்டு கணினிகளும் கம்பி மூலம் இணைக்கப்பட்டிருந்தால், ஸ்ட்ரீம் உள்ளூராக உணரப்படும். சொந்த தெளிவுத்திறன், 120Hz, மற்றும் அதிகபட்ச பிட்ரேட்டை அமைக்கவும், மேலும் உங்கள் Omarchy டெஸ்க்டாப்பிலிருந்து Valorant அல்லது Call of Duty போன்ற Windows-மட்டும் கேம்களை நீங்கள் விளையாடலாம்.

`omarchy install service sunshine` ஐ இயக்குவதன் மூலம் Omarchy கணினியை ஹோஸ்டாகவும் மாற்றலாம், இது Sunshine ஐ நிறுவுகிறது மற்றும் உங்கள் LAN மற்றும் Tailscale க்காக Moonlight ஸ்ட்ரீமிங் போர்ட்களைத் திறக்கிறது.

## இரண்டு GPU கள் கொண்ட மடிக்கணினிகள்

ASUS ROG Zephyrus G14 போன்ற சில கேமிங் மடிக்கணினிகளில், மின்சாரத்தைச் சிக்கனமாகப் பயன்படுத்தும் ஒருங்கிணைந்த GPU மற்றும் கேம்களுக்கான பிரத்யேக GPU ஆகிய இரண்டும் உள்ளன. அவற்றில், Omarchy மெனுவில் _Trigger > Hardware_ (`Super + Ctrl + H`) இன் கீழ் ஒரு சுவிட்ச் உள்ளது:

- _Switch to iGPU_ ஒருங்கிணைந்த GPU ஐ மட்டும் பயன்படுத்துகிறது, மேலும் பிரத்யேக GPU ஐ அணைத்து வைத்திருக்கிறது. அது பேட்டரி ஆயுளுக்கானது.
- _Switch to dGPU_ கலப்பின பயன்முறைக்குத் திரும்பச் செல்கிறது, அங்கு பிரத்யேக GPU கேம்களுக்குக் கிடைக்கும்.

நீங்கள் இல்லாத ஒன்று மட்டுமே காட்டப்படும். அதைத் தேர்ந்தெடுப்பது உறுதிப்படுத்த உங்களைக் கேட்கும், பின்னர் மீண்டும் தொடங்கும், ஏனெனில் மாற்றம் புதிய தொடக்கத்தில் மட்டுமே செயல்படும். முதல் முறை, இது மாற்றத்தைச் செய்யும் `supergfxctl` கருவியையும் நிறுவுகிறது.

முனையத்திலிருந்து, `omarchy device gpu hybrid` அதையே செய்கிறது. ஒரு GPU கொண்ட கணினியில், இந்த உள்ளீடு மெனுவில் இருக்கவே இருக்காது.

## Xbox Controllers

Xbox கன்ட்ரோலர்கள் வெறுமனே வேலை செய்யும். USB கேபிள் மூலம் ஒன்றை இணைக்கவும், அல்லது Bluetooth (`Super + Ctrl + B`) வழியாக அதை இணைக்கவும்.

இணைத்த பிறகும் வயர்லெஸ் கன்ட்ரோலர் தொடர்ந்து ஒளிர்ந்தால், அது அங்கு இருந்தால் _Install > Gaming > Xbox Controllers_ ஐ இயக்கவும், பின்னர் கன்ட்ரோலரை மறந்துவிட்டு அதை மீண்டும் இணைக்கவும். மற்ற Bluetooth சாதனங்களையும் மீண்டும் இணைக்க வேண்டியிருக்கலாம்.

நீங்கள் வேறொரு கர்னலை நிறுவியிருந்தால் அல்லது Omarchy இன் கர்னலைப் புதுப்பிப்புகளிலிருந்து தடுத்து வைத்திருந்தால், _Install > Gaming > Xbox Controllers_ [Secure Boot](49-security.md#secure-boot) அணைக்கப்பட்டிருந்தால் மட்டுமே வேலை செய்யும் Bluetooth ஆதரவைச் சேர்க்கிறது. கையொப்பமிடப்பட்ட இயக்கிக்கு மாற, Omarchy இன் கர்னலுக்கு மட்டும் திரும்பச் செல்லவும், அதைப் புதுப்பிக்க அனுமதிக்கவும், பின்னர் `omarchy install gaming xbox-controllers` ஐ இயக்கவும்.
