# ஆதரிக்கப்படும் வன்பொருள் மற்றும் மெய்நிகர் இயந்திரங்கள்

Intel அல்லது AMD செயலி கொண்ட PC-இல், [Omarchy-ஐ நிறுவுதல்](02-getting-started.md) இல் விவரிக்கப்பட்டுள்ளபடி x86 ISO-வைக் கொண்டு Omarchy-ஐ நிறுவுவீர்கள். இந்த அத்தியாயம் மற்ற அனைத்தையும் உள்ளடக்குகிறது: Omarchy ஆதரிக்கும் ARM இயந்திரங்கள் மற்றும் Mac-கள், அதை மெய்நிகர் இயந்திரத்தில் எப்படி முயற்சிப்பது, மற்றும் அதை மேலும் எடுத்துச் செல்லும் சமூகத் திட்டங்கள்.

## ஆதரிக்கப்படும் இயந்திரங்கள்

| இயந்திரம் | எப்படி நிறுவுவது | குறிப்புகள் |
| --- | --- | --- |
| Apple Silicon Mac-கள் (M1, M2, M3, மற்றும் MacBook Neo) | macOS-இலிருந்து, macOS-க்கு அருகில் | [Apple Silicon-க்கான Omarchy](05-mac-support.md#omarchy-for-apple-silicon) ஐப் பார்க்கவும் |
| Intel Mac-கள் | x86 ISO | macOS-ஐ மாற்றுகிறது. [Intel Mac-கள்](05-mac-support.md#intel-macs) ஐப் பார்க்கவும் |
| NVIDIA RTX Spark மடிக்கணினிகள் | ARM ISO | [கீழே](#nvidia-rtx-spark-laptops) பார்க்கவும் |
| NVIDIA DGX Spark | ARM ISO | [கீழே](#nvidia-dgx-spark) பார்க்கவும் |
| Snapdragon மடிக்கணினிகள் | Snapdragon ISO | [கீழே](#snapdragon-laptops) பார்க்கவும் |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth மற்றும் 1440p வரையிலான திரைகள் |

### NVIDIA RTX Spark மடிக்கணினிகள்

ASUS ProArt P14 மற்றும் Dell XPS 16 Creator Edition முழுமையாக ஆதரிக்கப்படுகின்றன. [Omarchy-ஐ நிறுவுதல்](02-getting-started.md) இல் உள்ளது போல, ARM ISO-வைக் கொண்டு நிறுவவும்.

முதலில் மடிக்கணினியின் firmware-ஐப் புதுப்பிக்கவும்: வெளியீட்டுக்கு முந்தைய firmware-இல் NVIDIA GPU தொடங்க முடியாது, அதற்குப் பதிலாக desktop செயலியால் வரையப்படும்.

### NVIDIA DGX Spark

DGX Spark முழு Omarchy desktop-ஐயும் இயக்குகிறது, எனவே அது [உள்ளூர் மாதிரிகள்](32-ai.md#local-models) க்கான box-ஆக மட்டுமல்லாமல், உங்கள் அன்றாடக் கணினியாகவும் இருக்க முடியும். ARM ISO-வைக் கொண்டு நிறுவவும். இந்த இயந்திரத்தில் suspend மற்றும் hibernation அணைக்கப்பட்டுள்ளன, [மின்சாரம், தூக்கம் மற்றும் உறக்கநிலை](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines) ஐப் பார்க்கவும்.

### Snapdragon மடிக்கணினிகள்

Snapdragon ISO-வைக் கொண்டு நிறுவவும். Omarchy உங்கள் மாதிரிக்கான ஒலி, battery, மற்றும் graphics firmware-ஐ நிறுவுகிறது, எனவே Windows ஒருபோதும் இல்லாத இயந்திரத்திலும் கூட அது வேலை செய்யும்.

| எந்த அளவுக்கு நன்றாக | மாதிரிகள் |
| --- | --- |
| சிறப்பாக ஆதரிக்கப்படுபவை | ASUS Zenbook A14 மற்றும் Zenbook A16 |
| அதற்கு அடுத்தபடியாக | Lenovo Yoga Slim 7x |
| இவையும் வேலை செய்கின்றன | ASUS Zenbook 14, Vivobook S 15 மற்றும் S 16, மற்றும் ProArt PZ13; Lenovo IdeaPad Slim 5x மற்றும் IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, மற்றும் Surface Pro 11; HP OmniBook X 14 மற்றும் OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

மேலும் விவரங்களுக்கு [Are We ARM Yet?](https://arewearmyet.com/) ஐப் பார்க்கவும்.

### Raspberry Pi 4

Raspberry Pi 4 Model B, Bluetooth மற்றும் 1440p வரையிலான திரைகளுடன், ARM ISO-விலிருந்து Omarchy-ஐ இயக்குகிறது.

## மெய்நிகர் இயந்திரங்கள்

மெய்நிகர் இயந்திரம் (VM) உங்கள் disk-இல் எதையும் நிறுவாமல், நீங்கள் ஏற்கனவே இயக்கும் operating system-க்குள் Omarchy-ஐ முயற்சிக்க உங்களை அனுமதிக்கிறது.

| எங்கே | எப்படி |
| --- | --- |
| Apple Silicon Mac | [Omarchy-ஐ முயற்சிக்கவும்](https://github.com/omacom/try-omarchy) macOS 15 அல்லது அதற்குப் பிந்தைய பதிப்பு கொண்ட எந்த Apple Silicon Mac-இலும், macOS-க்கு அருகில் எதையும் partition செய்யவோ நிறுவவோ தேவையில்லாமல், Omarchy-ஐ மெய்நிகர் இயந்திரத்தில் இயக்குகிறது |
| VirtualBox | [அதற்குள்ளும் Omarchy-ஐ இயக்க முடியும்](https://github.com/omacom/omarchy/discussions/176), ஆனால் செயல்திறன் பெரும்பாலும் சிறப்பாக இருக்காது |
| Windows 11-இல் VMware Workstation | [அதற்குள்ளும் Omarchy அமைக்கப்பட்டுள்ளது](https://github.com/omacom/omarchy/discussions/572) |

நிறுவாமல் உண்மையான PC-இலும் Omarchy-ஐ முயற்சிக்கலாம்: [Omarchy-ஐ நிறுவுதல்](02-getting-started.md) இல் விவரிக்கப்பட்டுள்ளபடி, installer-இன் வரவேற்புத் திரையில் `Space` ஐ அழுத்தவும்.

## சமூகத் திட்டங்கள்

இவை சமூக உறுப்பினர்களால் உருவாக்கப்பட்டவை, Omarchy-ஆல் அல்ல.

### Steam Deck

Steam Deck Arch-இல் இயங்குகிறது, அதாவது உங்கள் Steam Deck-இல் Omarchy-ஐ இயக்க முடியும். Altynbek Orumbayev-இடம் [அதை எப்படிச் செய்வது என்பதற்கான முழு setup script மற்றும் விளக்கம்](https://github.com/aorumbayev/deckarchy) உள்ளது. எவ்வளவு அருமை!

### NixOS

Omarchy உண்மையில் Arch + Hyprland, ஆனால் Henry Sipp [இந்த அமைப்பின் சாரத்தை NixOS-க்கு மாற்றியுள்ளார்](https://github.com/henrysipp/omarchy-nix). எனவே நீங்கள் nix-pilled ஆகியிருந்தால், இது ஒரு நல்ல தொடக்கப் புள்ளி. அது சமீபத்திய Omarchy மாற்றங்களுடன் புதுப்பித்த நிலையில் இருக்கலாம் அல்லது இல்லாமலும் போகலாம், ஆனால் எப்படியிருந்தாலும் அது மிகவும் அருமை!

## வேறு ஏதாவது!

இங்கே உள்ளடக்கப்படாத configuration-இல் Omarchy-ஐ இயக்க முயற்சிக்கிறீர்கள் என்றால், [சமூக Discord](https://discord.gg/tXFUdasqhY) இல் உள்ள #omarchy-on-other channel-இல் சேரவும்.
