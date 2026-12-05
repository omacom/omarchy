# Omarchy இவற்றில்...

### Apple Silicon Macs

Apple Silicon-க்கான Omarchy, M1, M2 மற்றும் M3 Macs மற்றும் MacBook Neo ஆகியவற்றில் இயங்கும், மேலும் macOS-க்கு அருகிலேயே நிறுவப்படும். Mac ஆதரவு அத்தியாயத்தில் உள்ள [Apple Silicon-க்கான Omarchy](44-mac-support.md#omarchy-for-apple-silicon) என்பதைப் பார்க்கவும்.

### Mac-இல் Omarchy-ஐ முயற்சிக்கவும்

[Omarchy-ஐ முயற்சிக்கவும்](https://github.com/omacom/try-omarchy) என்பது macOS 15 அல்லது அதற்குப் பிந்தைய பதிப்பைக் கொண்ட எந்த Apple Silicon Mac-இலும் Omarchy-ஐ ஒரு மெய்நிகர் இயந்திரத்தில் இயக்கும்; macOS-க்கு அருகில் எதையும் பிரிக்கவோ நிறுவவோ தேவையில்லை.

### NVIDIA RTX Spark மடிக்கணினிகள்

ASUS ProArt P14 மற்றும் Dell XPS 16 Creator Edition ஆகியவை முழுமையாக ஆதரிக்கப்படுகின்றன. [தொடங்குதல்](02-getting-started.md) என்பதில் உள்ளது போல, ARM ISO கொண்டு நிறுவவும். முதலில் மடிக்கணினியின் firmware-ஐப் புதுப்பிக்கவும்: வெளியீட்டுக்கு முந்தைய firmware-இல் NVIDIA GPU தொடங்க முடியாது, அதற்குப் பதிலாக desktop-ஐ processor வரையும்.

### NVIDIA DGX Spark

DGX Spark முழு Omarchy desktop-ஐயும் இயக்கும், எனவே அது உங்கள் அன்றாடக் கணினியாகவும், [உள்ளூர் மாடல்கள்](17-ai.md#local-models)க்கான ஒரு பெட்டியாகவும் இருக்க முடியும். ARM ISO கொண்டு நிறுவவும்.

### Snapdragon மடிக்கணினிகள்

Snapdragon ISO கொண்டு நிறுவவும். ASUS Zenbook A14 மற்றும் Zenbook A16 ஆகியவை மிகச் சிறப்பாக ஆதரிக்கப்படுகின்றன, அவற்றுக்கு அடுத்தபடியாக Lenovo Yoga Slim 7x உள்ளது. இவையும் வேலை செய்யும்: ASUS Zenbook 14, Vivobook S 15 மற்றும் S 16, மற்றும் ProArt PZ13; Lenovo IdeaPad Slim 5x மற்றும் IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, மற்றும் Surface Pro 11; HP OmniBook X 14 மற்றும் OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; மற்றும் Anduril BlueChip. மேலும் விவரங்களுக்கு [Are We ARM Yet?](https://arewearmyet.com/) என்பதைப் பார்க்கவும்.

Omarchy உங்கள் மாடலுக்கான ஒலி, பேட்டரி மற்றும் கிராபிக்ஸ் firmware-ஐ நிறுவும், எனவே Windows ஒருபோதும் இல்லாத ஒரு இயந்திரத்திலும் கூட அது வேலை செய்யும்.

### Raspberry Pi 4

Raspberry Pi 4 Model B, ARM ISO-விலிருந்து Omarchy-ஐ இயக்கும்; Bluetooth மற்றும் 1440p வரையிலான திரைகளுடன்.

### VirtualBox

VirtualBox ஒரு பிரபலமான VM இயக்கி. [அதற்குள்ளும் நீங்கள் Omarchy-ஐ இயக்கலாம்](https://github.com/omacom/omarchy/discussions/176). ஆனால் செயல்திறன் அநேகமாகச் சிறப்பாக இருக்காது.

### VMware Workstation Windows 11-இல்

Windows-க்கான மற்றொரு பிரபலமான VM இயக்கி. [அதற்குள்ளும் Omarchy அமைக்கப்பட்டுள்ளது](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck, Arch-இல் இயங்குகிறது, அதாவது உங்கள் Steam Deck-இல் நீங்கள் Omarchy-ஐ இயக்கலாம். Altynbek Orumbayev-இடம் [அதை எப்படிச் செய்வது என்பதற்கான முழு அமைப்பு script மற்றும் விளக்கம்](https://github.com/aorumbayev/deckarchy) உள்ளது. அது எவ்வளவு அருமை!

### NixOS

Omarchy உண்மையில் Arch + Hyprland தான், ஆனால் Henry Sipp [அந்த அமைப்பின் சாரத்தை NixOS-க்குக் கொண்டு சென்றுள்ளார்](https://github.com/henrysipp/omarchy-nix). எனவே நீங்கள் nix-இன் பிடியில் சிக்கியிருந்தால், இது ஒரு நல்ல தொடக்கப் புள்ளி. அது சமீபத்திய Omarchy மாற்றங்களுடன் புதுப்பித்த நிலையில் இருக்கலாம் அல்லது இல்லாமலும் போகலாம், ஆனால் இருப்பினும் அது மிகவும் அருமை!

### வேறு ஏதாவது!

இயல்புநிலை அல்லாத ஒரு உள்ளமைவில் Omarchy-ஐ இயக்க நீங்கள் முயற்சிக்கிறீர்கள் என்றால், [எங்கள் சமூக Discord](https://discord.gg/tXFUdasqhY) இல் உள்ள #omarchy-on-other சேனலில் நீங்கள் சேர வேண்டும்.
