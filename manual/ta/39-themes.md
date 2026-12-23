# தீம்கள்

ஒரு தீம் முழு அமைப்பின் வண்ணங்களையும் பின்னணியையும் ஒரே நேரத்தில் அமைக்கிறது. Omarchy இருபத்து மூன்று அழகான தீம்களுடன் வருகிறது. Omarchy மெனுவில் (`Super + Space`) _Appearance > Theme_ வழியாக அவற்றுக்கு இடையே நீங்கள் தேர்ந்தெடுக்கலாம் அல்லது `Super + Ctrl + T` ஐப் பயன்படுத்தி நேரடியாக தீம் தேர்வாளருக்குச் செல்லலாம்.

ஒவ்வொரு தீமும் டெஸ்க்டாப், டெர்மினல், Neovim, Activity Monitor (btop), உங்கள் உலாவி (Chrome, Chromium, Edge அல்லது Brave), மற்றும் முழு Omarchy ஷெல்லையும் பாணிப்படுத்துகிறது: மேல் பட்டை, மெனு, அறிவிப்புகள், ஒலியளவு மற்றும் பிரகாசம் பாப்அப்கள், மற்றும் பூட்டுத் திரை. Obsidian க்கு, செயலிக்குள் _Appearance > Themes_ வழியாக Omarchy தீமை நீங்கள் கைமுறையாகத் தேர்ந்தெடுக்க வேண்டும்.

தீம்களில் பின்னணிப் படங்களின் தொகுப்பு உள்ளது, அவற்றுக்கு இடையே `Super + Ctrl + W` ஐப் பயன்படுத்தி நீங்கள் தேர்ந்தெடுக்கலாம். உங்கள் சொந்தத்தைச் சேர்ப்பதற்கு [பின்னணிகள்](40-backgrounds.md) ஐப் பார்க்கவும்.

மேலும் பல தீம்களை [கூடுதல் தீம்கள் பக்கத்தில்](https://omarchy.org/themes/) காணலாம் அல்லது [உங்கள் சொந்த தீமை உருவாக்கலாம்](43-making-your-own-theme.md).

### செயலி ஐகான்கள்

செயலி துவக்கி மற்றும் டாக்கில் உள்ள ஐகான்கள் உங்கள் தீமின் வண்ணங்களில் வரையப்படுகின்றன, எனவே அவை அதனுடன் சேர்ந்து மாறுகின்றன. அவை ஒரு ஐகான் தொகுப்பிலிருந்து வருகின்றன, அதை நீங்கள் தீமிலிருந்து தனியாக _Appearance > Icons_ கீழ், ஒவ்வொரு தொகுப்பின் முன்னோட்டங்களிலிருந்தும், நீங்கள் ஒரு தீமைத் தேர்ந்தெடுப்பது போலவே தேர்ந்தெடுக்கிறீர்கள்:

- _Papercraft_ இயல்புநிலையானது: நிறுவப்பட்டு வரும் அனைத்தும், ஒரே பாணியில் வரையப்பட்டவை. Chrome, HEY, அல்லது YouTube போன்ற தங்கள் லோகோவால் அறியப்படும் செயலிகள், அதன் வடிவத்தைத் தக்கவைத்து, தீமின் வண்ணங்களை ஏற்றுக்கொள்கின்றன.
- _Arcade_ அதே செயலிகளை 8-bit பிக்சல் கலையாக, ஒரு பழைய விளையாட்டு கன்சோல் வரைவது போல வரைகிறது.
- _Original_ ஒவ்வொரு செயலியையும் அதன் உருவாக்குநர் அதற்குக் கொடுத்த ஐகானுடன் காட்டுகிறது.

#### ஐகான் தொகுப்புகளை நிறுவுதல் மற்றும் உருவாக்குதல்

வேறொருவர் உருவாக்கிய ஐகான் தொகுப்பை _Install > Style > Icons_ மூலம் (அல்லது `omarchy icons install <git url>`) நீங்கள் நிறுவலாம், மேலும் அதை _Remove > Icons_ கீழ் மீண்டும் அகற்றலாம். _Update > Extra Icons_ நீங்கள் நிறுவிய தொகுப்புகளின் சமீபத்திய பதிப்பைப் பெறுகிறது.

உங்கள் சொந்தத்தை உருவாக்க, உங்கள் ஐகான்களை `~/.config/omarchy/icons/<name>/` இல் வைக்கவும், ஒரு செயலிக்கு ஒரு கோப்பு, செயலியின் `.desktop` கோப்பின் (அதன் துவக்கி உள்ளீடு) `Icon=` வரியின் பெயரில் பெயரிடப்பட்டது:

- `.svg` இல் முடியும் கோப்பு அப்படியே காட்டப்படும்.
- `.svg.tpl` இல் முடியும் கோப்பு தீமின் வண்ணங்களில் வரையப்படும்: ஒரு வண்ணம் செல்லும் இடத்தில் `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` அல்லது `{{ icon_orange }}` என எழுதவும்.
- உங்கள் தொகுப்பைத் தேர்வாளரில் காட்ட `preview.png` ஐச் சேர்க்கவும். அது இல்லாமல், Omarchy உங்கள் ஐகான்களிலிருந்து ஒரு முன்னோட்டத்தை வரைகிறது.

`/usr/share/omarchy/icons/papercraft/` இல் உள்ள இயல்புநிலைத் தொகுப்பு தொடங்குவதற்கு நல்ல இடம். இயல்புநிலைத் தொகுப்பின் ஒரு தனி ஐகானை மாற்ற, உங்கள் பதிப்பை `~/.config/omarchy/icons/papercraft/` இல் வைக்கவும்.

### துவக்கம் மற்றும் உள்நுழைவு

கணினி தொடங்கும் போது உங்கள் டிரைவ் கடவுச்சொல்லைக் கேட்கும் திரையும், உள்நுழைவுத் திரையும் கூட தீமைப் பின்பற்றுகின்றன. நீங்கள் ஒவ்வொரு முறை தீம்களை மாற்றும் போதும், அவை அதன் பின்னணி, உரை, அக்சென்ட் மற்றும் சிவப்பு வண்ணங்களை ஏற்றுக்கொள்கின்றன, எனவே தேர்ந்தெடுக்கத் தனியான அன்லாக் வடிவமைப்பு எதுவும் இல்லை. Apple Silicon Mac களில், டிரைவ் கடவுச்சொல் திரை தீம் எதுவாக இருந்தாலும் Omarchy இன் இயல்புநிலைத் தோற்றத்தையே தக்கவைக்கிறது.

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
