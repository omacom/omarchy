# தீம்கள்

ஒரு தீம் முழு அமைப்பின் வண்ணங்களையும் பின்னணியையும் ஒரே நேரத்தில் அமைக்கிறது. Omarchy இருபத்து மூன்று அழகான தீம்களுடன் வருகிறது. Omarchy மெனுவில் (`Super + Space`) _Appearance > Theme_ வழியாக அவற்றில் இருந்து நீங்கள் தேர்ந்தெடுக்கலாம் அல்லது `Super + Ctrl + T` ஐப் பயன்படுத்தி நேரடியாக தீம் தேர்வுக்குச் செல்லலாம்.

ஒவ்வொரு தீமும் டெஸ்க்டாப், டெர்மினல், Neovim, Activity Monitor (btop), உங்கள் உலாவி (Chrome, Chromium, Edge அல்லது Brave) மற்றும் முழு Omarchy ஷெல்லையும் வடிவமைக்கிறது: மேல் பட்டை, மெனு, அறிவிப்புகள், ஒலியளவு மற்றும் பிரகாச பாப்அப்கள், மற்றும் பூட்டுத் திரை. Obsidian க்கு, ஆப்பிற்குள் _Appearance > Themes_ வழியாக Omarchy தீமை நீங்கள் கைமுறையாகத் தேர்ந்தெடுக்க வேண்டும்.

தீம்களில் பின்னணிப் படங்களின் தொகுப்பு உள்ளது, அவற்றில் இருந்து `Super + Ctrl + W` ஐப் பயன்படுத்தி நீங்கள் தேர்ந்தெடுக்கலாம். உங்கள் சொந்த படங்களைச் சேர்ப்பதற்கு [backgrounds](40-backgrounds.md) ஐப் பார்க்கவும்.

[the extra themes page](https://omarchy.org/themes/) இல் இன்னும் பல தீம்களை நீங்கள் காணலாம் அல்லது [make your own theme](43-making-your-own-theme.md) கூட செய்யலாம்.

### ஆப் ஐகான்கள்

ஆப் லாஞ்சரிலும் டாக்கிலும் உள்ள ஐகான்கள் உங்கள் தீமின் வண்ணங்களில் வரையப்பட்டிருக்கும், எனவே அவை அதனுடன் சேர்ந்து மாறுகின்றன. அவை ஒரு ஐகான் தொகுப்பில் இருந்து வருகின்றன, அதை நீங்கள் ஒரு தீமைத் தேர்ந்தெடுக்கும் அதே வழியில் ஒவ்வொரு தொகுப்பின் முன்னோட்டங்களில் இருந்து _Appearance > Icons_ இன் கீழ் தீமிலிருந்து தனியாகத் தேர்ந்தெடுக்கிறீர்கள்:

- _Papercraft_ தான் இயல்புநிலை: நிறுவப்பட்டுள்ள அனைத்தும் ஒரே பாணியில் வரையப்பட்டிருக்கும். Chrome, HEY அல்லது YouTube போல தங்கள் லோகோவால் அறியப்படும் ஆப்கள், அதன் வடிவத்தைத் தக்கவைத்துக் கொண்டு தீமின் வண்ணங்களைப் பெறுகின்றன.
- _Arcade_ அதே ஆப்களை ஒரு பழைய கேம் கன்சோல் வரைவது போல 8-bit பிக்சல் ஆர்ட்டாக வரைகிறது.
- _Original_ ஒவ்வொரு ஆப்பையும் அதை உருவாக்கியவர் அதற்குக் கொடுத்த ஐகானுடன் காட்டுகிறது.

#### ஐகான் தொகுப்புகளை நிறுவுதல் மற்றும் உருவாக்குதல்

வேறு யாரோ உருவாக்கிய ஒரு ஐகான் தொகுப்பை _Install > Style > Icons_ (அல்லது `omarchy icons install <git url>`) கொண்டு நீங்கள் நிறுவலாம், மேலும் _Remove > Icons_ இன் கீழ் அதை மீண்டும் அகற்றலாம். _Update > Extra Icons_ நீங்கள் நிறுவியுள்ள தொகுப்புகளின் சமீபத்திய பதிப்பைப் பெறுகிறது.

உங்கள் சொந்த தொகுப்பை உருவாக்க, உங்கள் ஐகான்களை `~/.config/omarchy/icons/<name>/` இல் வைக்கவும், ஒவ்வொரு ஆப்பிற்கும் ஒரு கோப்பு, ஆப்பின் `.desktop` கோப்பின் (அதன் லாஞ்சர் உள்ளீடு) `Icon=` வரியின் பெயரில் பெயரிடப்பட்டது:

- `.svg` இல் முடியும் ஒரு கோப்பு, அது இருக்கும் வடிவிலேயே காட்டப்படும்.
- `.svg.tpl` இல் முடியும் ஒரு கோப்பு தீமின் வண்ணங்களில் வரையப்படும்: ஒரு வண்ணம் செல்லும் இடத்தில் `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` அல்லது `{{ icon_orange }}` என்று எழுதவும்.
- உங்கள் தொகுப்பைத் தேர்வில் காட்ட ஒரு `preview.png` ஐச் சேர்க்கவும். அது இல்லாமல், Omarchy உங்கள் ஐகான்களில் இருந்து ஒரு முன்னோட்டத்தை வரைகிறது.

`/usr/share/omarchy/icons/papercraft/` இல் உள்ள இயல்புநிலை தொகுப்பு தொடங்குவதற்கு ஒரு நல்ல இடம். இயல்புநிலை தொகுப்பின் ஒரே ஒரு ஐகானை மாற்ற, உங்கள் பதிப்பை `~/.config/omarchy/icons/papercraft/` இல் வைக்கவும்.

### துவக்கம் மற்றும் உள்நுழைவு

உங்கள் கணினி தொடங்கும்போது உங்கள் டிரைவ் கடவுச்சொல்லைக் கேட்கும் திரையும், உள்நுழைவுத் திரையும் கூட தீமைப் பின்பற்றுகின்றன. நீங்கள் ஒவ்வொரு முறை தீம்களை மாற்றும்போதும், அவை அதன் பின்னணி, உரை, அழுத்த மற்றும் சிவப்பு வண்ணங்களைப் பெறுகின்றன, எனவே தேர்ந்தெடுக்க தனியான திறப்பு வடிவமைப்பு எதுவும் இல்லை. Apple Silicon Macகளில், தீம் எதுவாக இருந்தாலும் டிரைவ் கடவுச்சொல் திரை Omarchyயின் இயல்புநிலை தோற்றத்தையே தக்கவைத்துக் கொள்ளும்.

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
