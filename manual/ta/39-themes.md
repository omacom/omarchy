# தீம்கள்

ஒரு தீம் முழு அமைப்பின் வண்ணங்களையும் பின்னணியையும் ஒரே நேரத்தில் அமைக்கிறது. Omarchy இருபத்து மூன்று அழகான தீம்களுடன் வருகிறது. Omarchy மெனுவில் (`Super + Space`) _Appearance > Theme > Choose_ வழியாக அவற்றுக்கிடையே நீங்கள் தேர்ந்தெடுக்கலாம் அல்லது `Super + Ctrl + T` ஐப் பயன்படுத்தி நேரடியாக தீம் தேர்வாளருக்குச் செல்லலாம்.

ஒவ்வொரு தீமும் டெஸ்க்டாப், டெர்மினல், Neovim, Activity Monitor (btop), உங்கள் உலாவி (Chrome, Chromium, Edge அல்லது Brave), மற்றும் முழு Omarchy ஷெல்லையும் வடிவமைக்கிறது: மேல் பட்டை, மெனு, அறிவிப்புகள், ஒலியளவு மற்றும் பிரகாச பாப்அப்கள், மற்றும் பூட்டுத் திரை. Obsidian-இற்கு, ஆப்பின் உள்ளே _Appearance > Themes_ வழியாக Omarchy தீமை நீங்கள் கைமுறையாகத் தேர்ந்தெடுக்க வேண்டும்.

தீம்களில் பின்னணிப் படங்களின் தொகுப்பு உள்ளது, அவற்றுக்கிடையே `Super + Ctrl + W` ஐப் பயன்படுத்தி நீங்கள் தேர்ந்தெடுக்கலாம். உங்கள் சொந்த பின்னணிகளைச் சேர்ப்பதற்கு [பின்னணிகளைப்](40-backgrounds.md) பார்க்கவும்.

மேலும் பல தீம்களை [கூடுதல் தீம்கள் பக்கத்தில்](https://omarchy.org/themes/) காணலாம் அல்லது [உங்கள் சொந்த தீமையே உருவாக்கலாம்](43-making-your-own-theme.md).

### மவுஸ் கர்சர்கள்

உங்கள் தற்போதைய வண்ணங்களில் தொகுப்புகளை முன்னோட்டம் காண _Appearance > Cursors > Choose_ ஐத் திறக்கவும். இயல்புநிலையான **Kite**-இல் மடிக்கப்பட்ட சுட்டியும் சுழலும் வளையமும் உள்ளன. **Arcade** படிநிலை விளிம்புகளையும் பிக்சல் மணற்கடிகாரத்தையும் Arcade ஐகான்களுடன் இணைக்கிறது. **Monolith** தான் நிதானமானது: வால் இல்லாத ஆப்பு, முழுவதும் நேரான விளிம்புகளும் கடினமான மூலைகளும், மற்றும் காத்திருப்பிற்கான தொகுதிகளின் வளையம். நீங்கள் தீம்களை மாற்றும்போது மூன்றுமே உங்கள் வண்ணங்களைப் பின்பற்றுகின்றன. நிலையான கர்சருக்குத் திரும்ப **Adwaita** ஐத் தேர்ந்தெடுக்கவும்.

நீங்களே நிறுவும் கர்சர் தீம்கள், ஒரு தொகுப்பிலிருந்தோ அல்லது `~/.local/share/icons` இற்குள்ளோ, அவற்றின் சொந்த முன்னோட்டத்துடன் அதே தேர்வாளரில் தோன்றும். அவை அவற்றின் சொந்த வண்ணங்களைத் தக்கவைத்துக் கொள்கின்றன.

நீங்கள் `omarchy cursors list`, `omarchy cursors current` மற்றும் `omarchy cursors set Kite` ஆகியவற்றையும் இயக்கலாம். _Appearance > Cursors > Install_ இன் கீழ் அல்லது `omarchy cursors install <git-url>` மூலம் ஒரு Git களஞ்சியத்திலிருந்து ஒரு தொகுப்பை நிறுவவும். ஒன்றை அகற்ற, _Appearance > Cursors > Remove_ அல்லது `omarchy cursors remove <name>` ஐப் பயன்படுத்தவும். செயலில் உள்ள தொகுப்பை அகற்றுவது Kite ஐ மீண்டும் கொண்டு வரும்.

டெஸ்க்டாப் சுட்டி உடனடியாக மாறும். ஒரு சாளரம் இன்னும் முந்தைய சுட்டியைக் காட்டினால், ஆப்பை மூடிவிட்டு லாஞ்சரிலிருந்து மீண்டும் திறக்கவும். Qt, Electron, XWayland மற்றும் Flatpak ஆப்கள் தொடக்கத்தில் ஏற்றிய கர்சரைத் தக்கவைத்துக் கொள்ளலாம். நீங்கள் ஏற்கனவே திறந்து வைத்திருந்த டெர்மினல் முந்தைய தேர்வை அதன் குழந்தைகளுக்கு அனுப்பலாம்.

### ஆப் ஐகான்கள்

ஆப் லாஞ்சரிலும் டாக்கிலும் உள்ள ஐகான்கள் உங்கள் தீமின் வண்ணங்களில் வரையப்படுகின்றன, எனவே அவை அதனுடன் சேர்ந்து மாறுகின்றன. அவை ஒரு ஐகான் தொகுப்பிலிருந்து வருகின்றன, அதை நீங்கள் தீமிலிருந்து தனியாக _Appearance > Icons > Choose_ இன் கீழ், ஒவ்வொரு தொகுப்பின் முன்னோட்டங்களிலிருந்து, நீங்கள் தீமைத் தேர்ந்தெடுக்கும் அதே வழியில் தேர்ந்தெடுக்கிறீர்கள்:

- _Papercraft_ தான் இயல்புநிலை: நிறுவப்பட்டு வரும் அனைத்தும், ஒரே பாணியில் வரையப்பட்டவை. Chrome, HEY, அல்லது YouTube போன்ற, அவற்றின் லோகோவால் அறியப்படும் ஆப்கள், அதன் வடிவத்தைத் தக்கவைத்து தீமின் வண்ணங்களை எடுத்துக் கொள்கின்றன.
- _Arcade_ அதே ஆப்களை 8-bit பிக்சல் கலையாக வரைகிறது, ஒரு பழைய கேம் கன்சோல் வரைவது போல.
- _Original_ ஒவ்வொரு ஆப்பையும் அதை உருவாக்கியவர் அதற்குக் கொடுத்த ஐகானுடன் காட்டுகிறது.

#### ஐகான் தொகுப்புகளை நிறுவுதல் மற்றும் உருவாக்குதல்

வேறொருவர் உருவாக்கிய ஐகான் தொகுப்பை _Appearance > Icons > Install_ (அல்லது `omarchy icons install <git url>`) மூலம் நிறுவலாம், மேலும் _Appearance > Icons > Remove_ இன் கீழ் அதை மீண்டும் அகற்றலாம். _Appearance > Icons > Update_ நீங்கள் நிறுவிய தொகுப்புகளின் சமீபத்திய பதிப்பைப் பெறுகிறது.

உங்கள் சொந்தத்தை உருவாக்க, உங்கள் ஐகான்களை `~/.config/omarchy/icons/<name>/` இல் வைக்கவும், ஆப்பிற்கு ஒரு கோப்பு, ஆப்பின் `.desktop` கோப்பின் (அதன் லாஞ்சர் உள்ளீடு) `Icon=` வரியின் பெயரிடப்பட்டது:

- `.svg` இல் முடியும் கோப்பு அப்படியே காட்டப்படும்.
- `.svg.tpl` இல் முடியும் கோப்பு தீமின் வண்ணங்களில் வரையப்படும்: ஒரு வண்ணம் செல்லும் இடத்தில் `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` அல்லது `{{ icon_orange }}` என எழுதவும்.
- உங்கள் தொகுப்பை தேர்வாளரில் காட்ட ஒரு `preview.png` ஐச் சேர்க்கவும். அது இல்லாமல், Omarchy உங்கள் ஐகான்களிலிருந்து ஒரு முன்னோட்டத்தை வரைகிறது.

`/usr/share/omarchy/icons/papercraft/` இல் உள்ள இயல்புநிலை தொகுப்பு தொடங்குவதற்கு நல்ல இடம். இயல்புநிலை தொகுப்பின் ஒற்றை ஐகானை மாற்ற, உங்கள் பதிப்பை `~/.config/omarchy/icons/papercraft/` இல் வைக்கவும்.

### துவக்கம் மற்றும் உள்நுழைவு

கணினி தொடங்கும்போது உங்கள் டிரைவ் கடவுச்சொல்லைக் கேட்கும் திரையும், உள்நுழைவுத் திரையும், தீமையும் பின்பற்றுகின்றன. நீங்கள் தீம்களை மாற்றும் ஒவ்வொரு முறையும், அவை அதன் பின்னணி, உரை, அழுத்தம் மற்றும் சிவப்பு வண்ணங்களையும், அதற்கு ஒன்று இருந்தால் Omarchy லோகோவிற்குப் பதிலாக அதன் சொந்தப் படத்தையும் எடுத்துக் கொள்கின்றன, எனவே தேர்ந்தெடுக்க தனியான திறப்பு வடிவமைப்பு எதுவும் இல்லை. ஒரு தீமில் பணிநிறுத்தத் திரைக்கான படமும் இருக்கலாம். Apple Silicon Macs இல், டிரைவ் கடவுச்சொல் திரை எந்த தீமாக இருந்தாலும் Omarchy-இன் இயல்புநிலை தோற்றத்தையே தக்கவைத்துக் கொள்கிறது.

![மூன்று தீம்களில் டிரைவ் கடவுச்சொல் திரை, ஒவ்வொன்றிலும் அந்த தீமின் வண்ணங்களில் Omarchy லோகோவும் கடவுச்சொல் புலமும்](images/themes-login.webp)

### தீம்கள்

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
