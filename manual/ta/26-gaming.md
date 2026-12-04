# கேமிங்

Omarchy என்பது வெறும் _pRoDUcTiVItY_ க்கு மட்டுமல்ல, அது மகிழ்ச்சிக்காகவும்தான், கேமிங்கை விட மகிழ்ச்சியானது வேறு என்ன? Omarchy முழு கேமிங் விருப்பங்களின் தொகுப்புடன் வருகிறது — நேட்டிவ் மற்றும் ரெட்ரோ விளையாட்டுக்கு Steam மற்றும் RetroArch, Steam அல்லாத ஸ்டோர்களுக்கு Epic Games Launcher, Battle.net, Lutris, மற்றும் Heroic, PC ஸ்ட்ரீமிங்கிற்கு Moonlight, கிளவுட்டுக்கு Xbox Cloud Gaming + NVIDIA GeForce NOW, மேலும் எப்போதும் பசுமையான Minecraft.

Valve இன் நம்பமுடியாத [proton இணக்கத்தன்மை அடுக்கு](https://en.wikipedia.org/wiki/Proton_(software)) பணிக்கு நன்றி, Linux இல் இப்போது பல்லாயிரக்கணக்கான விளையாடக்கூடிய நவீன கேம்கள் உள்ளன. ஓ, [Steam Deck](https://store.steampowered.com/steamdeck/) உண்மையில் Arch இல் இயங்குகிறது என்பது உங்களுக்குத் தெரியுமா!

அனைத்து கேமிங் நிறுவிகளும் Omarchy மெனுவில் (`Super + Space`) _நிறுவு > கேமிங்_ என்பதன் கீழ் உள்ளன. ஒன்றை எப்போதாவது செயல்தவிர்க்க விரும்பினால், _நீக்கு > கேமிங்_ என்பதைப் பயன்படுத்தவும். Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, மற்றும் Heroic ஆகியவை x86 கணினிகளில் மட்டுமே வழங்கப்படுகின்றன.

ஒரு கேம் கவனத்தில் இருக்கும்போது, mouse cursor வழியை விட்டு விலகிச் செல்கிறது: சில வினாடிகள் அசையாமல் இருந்த பிறகு அது மறைந்துவிடும், நீங்கள் mouse ஐ நகர்த்தும்போது திரும்பி வரும். நீங்கள் controller கொண்டு விளையாடும்போது வசதியாக இருக்கும்.

## Steam

Omarchy மெனுவில் (`Super + Space`) _நிறுவு > கேமிங் > Steam_ என்பதைத் தேர்ந்தெடுத்து [Steam](https://store.steampowered.com/) ஐ நிறுவவும்.

அதை நிறுவிய பிறகு, `Super + Space` கொண்டு Steam ஐத் தொடங்க முடியும்.

Steam தொடங்க 10-20 வினாடிகள் ஆகலாம் என்பதைக் கவனத்தில் கொள்ளவும், அது ஏற்றப்படுகிறது என்பதற்கான எந்தக் காட்சிக் குறிப்பையும் அது வழங்காது.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy மெனுவில் (`Super + Space`) _நிறுவு > கேமிங் > Epic Games_ என்பதைத் தேர்ந்தெடுத்து [Epic Games Launcher](https://launcher.epicgames.com/) ஐ நிறுவவும்.

### Fortnite

Secure Boot அமைக்கப்பட்ட Intel மற்றும் AMD PC களில், Epic இன் Linux beta இல் Fortnite Omarchy இல் இயங்குகிறது:

1. [Secure Boot](48-security.md#secure-boot) ஐ அமைக்கவும்.
2. Epic Games Launcher ஐ நிறுவி, உள்நுழைந்து, Fortnite ஐ நிறுவவும்.
3. Fortnite ஐத் தொடங்கி, ஏதேனும் Easy Anti-Cheat அறிவுறுத்தல்களைப் பின்பற்றவும்.

Linux beta இல் Tournaments இன்னும் கிடைக்கவில்லை. [Epic இன் Linux beta FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) ஐப் பார்க்கவும்.

## RetroArch

Omarchy மெனுவில் (`Super + Space`) _நிறுவு > கேமிங் > RetroArch_ என்பதைத் தேர்ந்தெடுத்து [RetroArch](https://www.retroarch.com/) ஐ நிறுவவும். இது libretro cores இன் முழுத் தொகுப்புடன் வருகிறது, எனவே அனைத்து கிளாசிக் சிஸ்டம்களும் உள்ளடக்கப்பட்டுள்ளன.

அந்தச் சரியான ரெட்ரோ தோற்றத்திற்காக அழகான CRT Royale shader கொண்டு RetroArch முழுமையாக முன்கூட்டியே கட்டமைக்கப்பட்டுள்ளது. அதன் மெனு என்பது உங்கள் தற்போதைய தீமின் வண்ணங்களில் வரையப்பட்ட, நியான் கட்டத்தின் மீது pixel-art சூரிய அஸ்தமனம் ஆகும், உங்கள் ROMs ஐ ஸ்கேன் செய்தவுடன் ஒவ்வொரு கேமுக்கு அருகிலும் box art இருக்கும். தீம்களை மாற்றவும், அடுத்த முறை நீங்கள் RetroArch ஐத் தொடங்கும்போது மெனு அதைப் பின்பற்றும்.

தொடங்குவதற்கு:

1. உங்கள் BIOS கோப்புகளை `~/Games/bios` இலும் உங்கள் ROMs ஐ `~/Games/roms` இலும் போடவும்.
2. `Super + Space` கொண்டு RetroArch ஐத் தொடங்கி `retro` என்று தட்டச்சு செய்யவும்.
3. `~/Games/roms` கோப்பகத்தை ஸ்கேன் செய்யவும், நீங்கள் விளையாடத் தயாராகிவிட்டீர்கள்.

_நிறுவு > கேமிங் > RetroArch Game Launcher_ கொண்டு உங்களுக்குப் பிடித்த கேமுக்கு app launcher இல் அதற்கென தனி நுழைவையும் கொடுக்கலாம், இது ஒரு core மற்றும் ஒரு ROM ஐத் தேர்ந்தெடுக்கவும், `Super + Space` இலிருந்து நேரடியாக கேமுக்குள் குதிக்கவும் உங்களை அனுமதிக்கிறது.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy மெனுவில் (`Super + Space`) _நிறுவு > கேமிங் > Xbox Cloud Gaming_ என்பதைத் தேர்ந்தெடுத்து Xbox Cloud Gaming web app ஐ நிறுவவும். இது சேவைக்கான “வெறும்” ஒரு web app தான், ஆனால் இது விரைவாகத் தொடங்கி 1080p இல் சிறப்பாக இயங்குகிறது.

சேவை கிடைக்கும் இடங்களில், Microsoft கணக்குடன் Fortnite இலவசமாக ஸ்ட்ரீம் செய்யப்படுகிறது, cloud play கொண்ட Game Pass திட்டங்கள் மீதமுள்ள பட்டியலைத் திறக்கின்றன.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy மெனுவில் (`Super + Space`) _நிறுவு > கேமிங் > NVIDIA GeForce NOW_ என்பதைத் தேர்ந்தெடுத்து cloud-gaming சேவையான [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ஐ நிறுவவும். Linux இல் நேட்டிவாகக் கிடைக்காத தலைப்புகளை விளையாட மற்றொரு சிறந்த வழி.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy மெனுவில் (`Super + Space`) _நிறுவு > கேமிங் > Minecraft_ என்பதைத் தேர்ந்தெடுத்து Minecraft ஐ நிறுவவும்.

Steam ஐப் போலவே, உள்நுழைந்த அல்லது தொடங்கிய பிறகு அடுத்த திரை தோன்ற சிறிது நேரம் ஆகலாம் என்பதைக் கவனத்தில் கொள்ளவும், நீங்கள் காத்திருக்கும்போது எந்தக் குறிப்பையும் பெறமாட்டீர்கள்.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Xbox controllers வெறுமனே வேலை செய்கின்றன. USB கேபிள் கொண்டு ஒன்றைச் செருகவும், அல்லது Bluetooth வழியாக (`Super + Ctrl + B`) அதை இணைக்கவும்.

இணைத்த பிறகு wireless controller தொடர்ந்து மின்னிக்கொண்டே இருந்தால், அது அங்கு இருந்தால் Omarchy மெனுவில் (`Super + Space`) _நிறுவு > கேமிங் > Xbox Controllers_ என்பதை இயக்கவும், பிறகு controller ஐ மறந்துவிட்டு மீண்டும் இணைக்கவும். மற்ற Bluetooth சாதனங்களையும் மீண்டும் இணைக்க வேண்டியிருக்கலாம்.

நீங்கள் மற்றொரு kernel ஐ நிறுவியிருந்தால் அல்லது Omarchy இன் kernel ஐப் புதுப்பிப்புகளிலிருந்து தடுத்து வைத்திருந்தால், Secure Boot அணைக்கப்பட்ட நிலையில் பயன்படுத்த _நிறுவு > கேமிங் > Xbox Controllers_ Bluetooth ஆதரவைச் சேர்க்கிறது. கையொப்பமிடப்பட்ட driver க்கு மாற, வெறும் Omarchy இன் kernel க்குத் திரும்பிச் சென்று, அதைப் புதுப்பிக்க விட்டு, பிறகு `omarchy install gaming xbox-controllers` என்பதை இயக்கவும்.

## Moonlight (PC இலிருந்து கேம் ஸ்ட்ரீமிங்)

Omarchy மெனுவில் (`Super + Space`) _நிறுவு > கேமிங் > Moonlight_ என்பதைத் தேர்ந்தெடுத்து [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) ஐ நிறுவவும், [Sunshine](https://app.lizardbyte.dev/Sunshine/) இயங்கும் Windows PC இலிருந்து கேம்களை ஸ்ட்ரீம் செய்யலாம்.

இரு கணினிகளும் wired ஆக இருந்தால், ஸ்ட்ரீம் உள்ளூராக இருப்பது போல உணரப்படும். Native resolution, 120Hz, மற்றும் maximum bitrate ஐ அமைக்கவும், உங்கள் Omarchy desktop இலிருந்து Valorant அல்லது Call of Duty போன்ற Windows-மட்டும் கேம்களை விளையாடலாம்.

`omarchy install service sunshine` என்பதை இயக்குவதன் மூலம் Omarchy கணினியை host ஆகவும் மாற்றலாம், இது Sunshine ஐ நிறுவி உங்கள் LAN மற்றும் Tailscale க்கு Moonlight ஸ்ட்ரீமிங் ports ஐத் திறக்கிறது.

## Battle.net

Omarchy மெனுவில் (`Super + Space`) _நிறுவு > கேமிங் > Battle.net_ என்பதைத் தேர்ந்தெடுத்து [Battle.net](https://eu.shop.battle.net/en-us) ஐ நிறுவவும். இது GE-Proton இன் கீழ் இயங்கும் தனித்த நிறுவலாக Diablo, Starcraft, மற்றும் World of Warcraft போன்ற தலைப்புகளை உங்களுக்கு வழங்குகிறது — Steam, Lutris, அல்லது Heroic தேவையில்லை.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows கேம்கள்)

Omarchy மெனுவில் (`Super + Space`) _நிறுவு > கேமிங் > Lutris_ என்பதைத் தேர்ந்தெடுத்து [Lutris](https://lutris.net/) ஐ நிறுவவும். மேலே தங்களுக்கென தனி நிறுவி இல்லாத EA மற்றும் Ubisoft Connect போன்ற ஸ்டோர்களிலிருந்து Windows கேம்களை விளையாடுவதற்கான வழி Lutris தான்.

நிறுவல் சற்று ஒழுங்கற்றது மற்றும் சில நேரங்களில் எதுவும் நடக்கவில்லை போலத் தோன்றும் — பொறுமையாக இருக்கவும், அது பின்னணியில் வேலை செய்கிறது.

## Heroic Launcher

Omarchy மெனுவில் (`Super + Space`) _நிறுவு > கேமிங் > Heroic Launcher_ என்பதைத் தேர்ந்தெடுத்து [Heroic Launcher](https://heroicgameslauncher.com/) ஐ நிறுவவும். Heroic என்பது GOG மற்றும் Amazon Prime Gaming இலிருந்து கேம்களுக்கான open-source launcher ஆகும், மேலும் இது உங்கள் Epic Games நூலகத்தையும் இயக்க முடியும்.

Lutris ஐப் போலவே, கேம்களை நிறுவும்போது இது மெதுவாகவும் ஒழுங்கற்றதாகவும் உணரப்படலாம். அதற்கு நேரம் கொடுக்கவும்.
