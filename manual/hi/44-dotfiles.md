# कॉन्फ़िगरेशन फ़ाइलें (Dotfiles)

Omarchy की लगभग हर चीज़ सादी टेक्स्ट फ़ाइलों में सेट होती है, और आपका सेटअप बदलने का मतलब है उनमें से किसी एक को संपादित करना। Linux पर इन्हें dotfiles कहा जाता है, क्योंकि ये छिपे हुए फ़ोल्डरों में रहती हैं जिनके नाम dot से शुरू होते हैं। जानने लायक दो जगहें हैं:

- `~/.config` में आपकी फ़ाइलें रहती हैं, आपके बदलावों के लिए। अपडेट्स उन्हें हाथ नहीं लगाते, सिवाय उस दुर्लभ मौके के जब किसी अपडेट को किसी config को उसके मूल रूप में बहाल करना पड़ता है, और तब आपका संस्करण उसके बगल में `.bak.<timestamp>` फ़ाइल के रूप में रखा जाता है।
- `/usr/share/omarchy` में Omarchy के अपने defaults रहते हैं। इन्हें संपादित न करें: ये Omarchy पैकेज के हैं, इसलिए अगले अपडेट पर आपके बदलाव बस अधिलेखित कर दिए जाएँगे। किसी default को बदलने के लिए, इसके बजाय उसकी value को `~/.config` में override करें।

अंदर जाने का सबसे आसान रास्ता Omarchy मेनू (`Super + Space`) है: _Setup > Keyboard > Keybindings_, _Setup > Input_, और _Setup > Config > [file]_ मुख्य configs को आपके एडिटर में खोलते हैं (नए installs पर Plain, 4.6 से पहले install की गई मशीनों पर Neovim; इसे _Setup > Defaults > Editor_ के तहत बदलें)। जब आप किसी फ़ाइल को इस तरह संपादित करते हैं, तो जिसे भी restart करने की ज़रूरत होती है, वह आपके एडिटर बंद करते ही आपके लिए restart कर दिया जाता है।

### मुख्य फ़ाइलें

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | मुख्य Hyprland config। Omarchy के defaults के साथ नीचे दी गई आपकी override फ़ाइलें लोड करता है। [Hyprland configs के बारे में और जानें](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | आपकी अपनी hotkeys और defaults के overrides। |
| `~/.config/hypr/monitors.lua` | वे monitor सेटिंग्स जिन्हें monitor पैनल कवर नहीं करता, जैसे rotation, अतिरिक्त modes, या किसी monitor को बंद रखना। |
| `~/.config/hypr/input.lua` | आपके keyboard layout, mouse, और trackpad सेटिंग्स को नियंत्रित करता है। |
| `~/.config/hypr/looknfeel.lua` | gaps, borders, animations, और बाकी पूरे look को नियंत्रित करता है। |
| `~/.config/hypr/autostart.lua` | session के साथ शुरू की जाने वाली अतिरिक्त processes को नियंत्रित करता है। |
| `~/.config/omarchy/shell.json` | Omarchy shell को नियंत्रित करता है: bar की स्थिति, layout, और widgets, साथ ही screensaver, lock, और idle के समय। |
| `~/.config/foot/foot.ini` | आपके terminal को नियंत्रित करता है (foot default है)। |
| `~/.XCompose` | आपके quick-access emoji और नाम/email autocomplete को परिभाषित करता है। बदलाव करने के बाद `omarchy restart xcompose` चलाना न भूलें। |

अगर आप अपने सेटअप को ठीक करने के लिए बहुत सारे बदलाव करने लगते हैं, तो इन सभी dotfiles का बैकअप लेना एक अच्छा विचार है। [Stow ऐसा करने का एक बेहतरीन तरीका है](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Defaults पर वापस ले जाना

अगर आप अपने कॉन्फ़िगरेशन का कबाड़ा कर देते हैं, तो undo के तीन स्तर हैं, हल्के से लेकर कठोर तक:

| What | How | What it does |
| --- | --- | --- |
| एक config | Omarchy मेनू में _Update > Config_ | आपके द्वारा चुनी गई config को Omarchy के default पर reset करता है |
| सभी configs | `omarchy reinstall configs` | हर config को default पर reset करता है |
| Configs और पैकेज | `omarchy reinstall` | सभी default Omarchy पैकेजों को reinstall करता है, आपको stable channel पर रखता है (Apple Silicon पर edge), जो भी पैकेज बहुत नए हैं उन्हें downgrade करता है, और सभी कॉन्फ़िगरेशन फ़ाइलों को reset करता है |

ये तीनों जिन configs को reset करते हैं, उनमें किए गए आपके अपने बदलावों को अधिलेखित कर देते हैं, इसलिए जो कुछ भी आप रखना चाहते हैं उसे पहले कॉपी कर लें।

अगर समस्या आपके अपने संपादनों के बजाय किसी अपडेट से आई है, तो इसके बजाय [snapshot पर वापस जाएँ](48-system-snapshots.md)।

### Hotkey बदलना

आप `~/.config` से लगभग हर default बदल सकते हैं, जैसे default hotkeys। मान लीजिए, [Obsidian](https://obsidian.md/) को [Joplin](https://joplinapp.org/) से बदलने के लिए `~/.config/hypr/bindings.lua` को संपादित करें (`omarchy pkg add joplin-bin` से install करें):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` अपनी प्रतिस्थापन binding जोड़ने से पहले मौजूदा binding को हटा देता है। यह `o.bind` जैसे ही arguments लेता है, जिनमें launch helpers और binding options शामिल हैं। Binding जोड़ने के लिए `o.bind` का उपयोग करें, या उसे बदले बिना हटाने के लिए `hl.unbind` का उपयोग करें।

### Session के साथ अपने apps शुरू करना

अगर आप चाहते हैं कि हर बार login करने पर कुछ चले, जैसे कोई sync daemon, कोई chat app, या आपकी अपनी script, तो उसे `~/.config/hypr/autostart.lua` में डालें:

```lua
o.launch_on_start("my-service")
```

यह उस command को session के हिस्से के रूप में शुरू करता है, इसलिए जब आप फिर से log out करते हैं तो यह ठीक से साफ़ हो जाता है।

### अपने shell exports, functions, और aliases जोड़ना

Omarchy कई एर्गोनोमिक aliases और मददगार functions के साथ आता है, लेकिन अपने खुद के जोड़ना चाहना बहुत आम बात है। Aliases, functions, और exports को `~/.bashrc` में जोड़ें। यह फ़ाइल अपडेट्स पर अधिलेखित नहीं होगी। अगर आप Omarchy के किसी भी default को बदलना चाहते हैं, तो आप यह काम यहाँ भी सुरक्षित रूप से कर सकते हैं।

### Desktop के लिए environment variables सेट करना

जिन variables को पूरे desktop को देखना चाहिए, जिनमें graphical apps भी शामिल हैं, वे `~/.config/uwsm/env.d/` के तहत फ़ाइलों में gehören करते हैं। Omarchy session helper Hyprland शुरू करने से पहले इन Bash फ़ाइलों को पढ़ता है। इन्हें संपादित करते समय एक चालू terminal खुला रखें। किसी override को अक्षम करने के लिए, उसे `env.d` से बाहर ले जाएँ। अगर कोई बदलाव login को रोकता है, तो [login recovery](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) देखें।

### अपनी मेनू प्रविष्टियाँ जोड़ना

Omarchy मेनू (`Super + Space`) को `~/.config/omarchy/extensions/omarchy-menu.jsonc` संपादित करके अपनी पंक्तियों के साथ बढ़ाया जा सकता है। प्रविष्टियाँ dotted id से कुंजीबद्ध होती हैं, और id ही उन्हें tree में रखता है, इसलिए `personal` मूल मेनू पर दिखता है और `personal.notes` उसके अंदर दिखता है:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

मौजूदा id का फिर से उपयोग करें और आप नई पंक्ति जोड़ने के बजाय उस पंक्ति को override कर देंगे। फ़ाइल सभी उपलब्ध fields को comments के रूप में दस्तावेज़ित करके साथ आती है।

### System events पर scripts चलाना

Omarchy कुछ चुनिंदा पलों पर hooks चलाता है, और आप उनसे अपनी scripts जोड़ सकते हैं। वे `~/.config/omarchy/hooks/<event>.d/` में रहते हैं, हर event के लिए एक directory, और उसमें मौजूद हर फ़ाइल जो `.sample` पर खत्म नहीं होती, event होने पर bash के साथ, आपके user के रूप में चलती है:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Desktop शुरू होने के ठीक बाद |
| `post-update` | `omarchy update` के अंत के करीब, पैकेजों, migrations, और service restarts के बाद, mise tools अपडेट होने से पहले |
| `pre-refresh-pacman` | `omarchy refresh pacman` के पैकेज config को फिर से sync करने के बाद, उसके पैकेज अपडेट करने से पहले; channel बदलने पर यह उसी refresh चरण के दौरान चलता है |
| `theme-set` | Theme बदलने के बाद (theme का नाम `$1` में) |
| `font-set` | Font बदलने के बाद (font का नाम `$1` में) |
| `battery-low` | जब battery कम हो जाती है (प्रतिशत `$1` में) |

उन directories में से हर एक में पहले से ही एक `.sample` फ़ाइल है जो hook का आकार दिखाती है। इसे काम पर लगाने के लिए नाम से `.sample` हटा दें। कहीं और लिखी गई script को install करने के लिए, `omarchy hook install post-boot ~/my-hook` का उपयोग करें, जो उसे अंदर कॉपी करता है और उसे executable बनाता है।

पैकेज hooks के लिए दो नोट:

- `pre-refresh-pacman` वह जगह है जहाँ custom repositories या `IgnorePkg` पंक्तियाँ gehören करती हैं, क्योंकि यह पैकेज transaction से पहले चलता है।
- `sudo` का उपयोग करने वाला hook आपसे फिर से आपका पासवर्ड नहीं माँगेगा: `post-update` तब चलता है जब `omarchy update` का sudo authorization अभी भी ताज़ा होता है, और `pre-refresh-pacman` `omarchy refresh pacman` के खुद sudo का उपयोग करने के ठीक बाद चलता है।

### खुद Omarchy पर hacking करना

देखो, यह आपका कंप्यूटर है। आप इसके साथ जो चाहें कर सकते हैं। लेकिन अगर आप आंतरिक Omarchy फ़ाइलों को बदलने पर अड़े ही हैं, तो `/usr/share/omarchy` को संपादित न करें। इसके बजाय _Update > Channel > Dev_ के ज़रिए dev channel पर जाएँ। यह Omarchy को `~/omarchy` में source code के git checkout से जोड़ देता है, जिसे आप अपने दिल की संतुष्टि तक बदलने के लिए स्वतंत्र हैं। यहाँ कोई आपको यह बताने के लिए नहीं है कि आपको क्या करना है!
