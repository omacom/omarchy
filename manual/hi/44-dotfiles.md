# कॉन्फ़िगरेशन फ़ाइलें (Dotfiles)

Omarchy के बारे में लगभग सब कुछ plain text फ़ाइलों में set होता है, और अपना setup बदलने का मतलब है उनमें से किसी एक को edit करना। Linux पर इन्हें dotfiles कहा जाता है, क्योंकि ये छिपे हुए folders में रहती हैं जिनके नाम dot से शुरू होते हैं। जानने के लिए दो जगहें हैं:

- `~/.config` में आपकी फ़ाइलें रहती हैं, आपके बदलावों के लिए। Updates इन्हें छेड़ती नहीं हैं, सिवाय उस दुर्लभ मौके के जब किसी update को किसी config को उसके मूल रूप में restore करना पड़ता है, और तब आपका version उसके पास `.bak.<timestamp>` फ़ाइल के रूप में रखा जाता है।
- `/usr/share/omarchy` में Omarchy के अपने defaults रहते हैं। इन्हें edit न करें: ये Omarchy package के हैं, इसलिए आपके बदलाव अगले update पर बस overwrite हो जाएंगे। किसी default को बदलने के लिए, इसके बजाय `~/.config` में उसका value override करें।

अंदर जाने का सबसे आसान तरीका Omarchy menu (`Super + Space`) है: _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_, और _Setup > Config > [file]_ प्रमुख configs को आपके editor में खोलते हैं (नए installs पर Plain, 4.6 से पहले install की गई machines पर Neovim; इसे _Setup > Defaults > Editor_ के अंतर्गत बदलें)। जब आप इस तरह किसी फ़ाइल को edit करते हैं, तो editor बंद करने पर जिस भी चीज़ को restart करने की ज़रूरत होती है, वह आपके लिए restart हो जाती है।

### प्रमुख फ़ाइलें

| फ़ाइल                  | उद्देश्य              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | मुख्य Hyprland config। Omarchy defaults के साथ नीचे दी गई आपकी override फ़ाइलों को load करती है। [Hyprland configs के बारे में और जानें](https://wiki.hypr.land/Configuring/)।  |
| `~/.config/hypr/bindings.lua` | आपकी अपनी hotkeys और defaults के overrides। |
| `~/.config/hypr/monitors.lua` | Monitor settings जिन्हें monitor panel cover नहीं करता, जैसे rotation, extra modes, या किसी monitor को बंद रखना। |
| `~/.config/hypr/input.lua` | आपके keyboard layout, mouse और trackpad settings को control करती है। |
| `~/.config/hypr/looknfeel.lua` | gaps, borders, animations और बाकी look को control करती है। |
| `~/.config/hypr/autostart.lua` | session के साथ शुरू होने वाली extra processes को control करती है। |
| `~/.config/omarchy/shell.json` | Omarchy shell को control करती है: bar position, layout और widgets, साथ ही screensaver, lock और idle timings। |
| `~/.config/foot/foot.ini` | आपके terminal को control करती है (foot default है)। |
| `~/.XCompose` | आपके quick-access emoji और name/email autocomplete को define करती है। बदलाव करने के बाद `omarchy restart xcompose` चलाना न भूलें। |

अगर आप अपने setup को tweak करने के लिए बहुत सारे बदलाव करने लगते हैं, तो इन सभी dotfiles का backup लेना एक अच्छा विचार है। [Stow ऐसा करने का एक बढ़िया तरीका है](https://www.youtube.com/watch?v=NoFiYOqnC4o)।

### Defaults पर reset करना

अगर आप अपने configuration की गड़बड़ कर देते हैं, तो undo के तीन स्तर हैं, हल्के से लेकर कठोर तक:

| क्या | कैसे | यह क्या करता है |
| --- | --- | --- |
| एक config | Omarchy menu में _Update > Config_ | आपके द्वारा चुनी गई config को Omarchy के default पर reset करती है |
| सभी configs | `omarchy reinstall configs` | हर config को default पर reset करती है |
| Configs और packages | `omarchy reinstall` | सभी default Omarchy packages को reinstall करती है, आपको stable channel पर डालती है (Apple Silicon पर edge), जो भी packages बहुत नए हैं उन्हें downgrade करती है, और सभी configuration फ़ाइलों को reset करती है |

ये तीनों उन configs में किए गए आपके अपने बदलावों को overwrite कर देती हैं जिन्हें ये reset करती हैं, इसलिए जो कुछ भी आप रखना चाहते हैं उसे पहले copy कर लें।

अगर समस्या आपके अपने edits के बजाय किसी update से आई थी, तो इसके बजाय [किसी snapshot पर roll back करें](48-system-snapshots.md)।

### Hotkey बदलना

आप `~/.config` से लगभग हर default बदल सकते हैं, जैसे default hotkeys। उदाहरण के लिए, [Obsidian](https://obsidian.md/) को [Joplin](https://joplinapp.org/) से बदलने के लिए `~/.config/hypr/bindings.lua` को edit करें (`omarchy pkg add joplin-bin` से install करें):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` अपनी replacement जोड़ने से पहले मौजूदा binding को हटा देता है। यह `o.bind` के समान ही arguments लेता है, जिनमें launch helpers और binding options शामिल हैं। Binding जोड़ने के लिए `o.bind` का उपयोग करें, या उसे बदले बिना हटाने के लिए `hl.unbind` का उपयोग करें।

### Session के साथ अपने apps शुरू करना

अगर आप चाहते हैं कि हर बार log in करने पर कुछ चले, जैसे कोई sync daemon, कोई chat app, या आपकी अपनी script, तो उसे `~/.config/hypr/autostart.lua` में डालें:

```lua
o.launch_on_start("my-service")
```

यह command को session के हिस्से के रूप में शुरू करता है, इसलिए जब आप फिर से log out करते हैं तो यह ठीक से clean up हो जाती है।

### अपने shell exports, functions और aliases जोड़ना

Omarchy कई ergonomic aliases और मददगार functions के साथ आता है, लेकिन अपने खुद के जोड़ना चाहना बहुत आम है। `~/.bashrc` में aliases, functions और exports जोड़ें। यह फ़ाइल updates पर overwrite नहीं होगी। अगर आप Omarchy defaults में से किसी को भी बदलना चाहते हैं, तो आप यहाँ भी सुरक्षित रूप से ऐसा कर सकते हैं।

### Desktop के लिए environment variables set करना

वे variables जिन्हें पूरे desktop को, graphical apps समेत, देखना चाहिए, वे `~/.config/uwsm/env.d/` के अंतर्गत फ़ाइलों में रहते हैं। Omarchy session helper Hyprland शुरू करने से पहले इन Bash फ़ाइलों को पढ़ता है। इन्हें edit करते समय एक काम करता हुआ terminal खुला रखें। किसी override को disable करने के लिए, उसे `env.d` से बाहर ले जाएं। अगर कोई बदलाव login को रोकता है तो [लॉगिन रिकवरी](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) देखें।

### अपनी menu entries जोड़ना

Omarchy menu (`Super + Space`) को `~/.config/omarchy/extensions/omarchy-menu.jsonc` को edit करके आपकी अपनी rows के साथ बढ़ाया जा सकता है। Entries एक dotted id द्वारा keyed होती हैं, और id ही उन्हें tree में रखती है, इसलिए `personal` root menu पर दिखाई देती है और `personal.notes` उसके अंदर दिखाई देती है:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

किसी मौजूदा id का फिर से उपयोग करें और आप नई row जोड़ने के बजाय उस row को override कर देते हैं। यह फ़ाइल सभी उपलब्ध fields के comments के रूप में दस्तावेज़ के साथ आती है।

### System events पर scripts चलाना

Omarchy कुछ चुनिंदा मौकों पर hooks fire करता है, और आप उन पर अपनी scripts लटका सकते हैं। ये `~/.config/omarchy/hooks/<event>.d/` में रहती हैं, हर event के लिए एक directory, और वहाँ मौजूद हर फ़ाइल जो `.sample` पर समाप्त नहीं होती, event होने पर bash के साथ, आपके user के रूप में चलती है:

| Event | यह कब चलती है |
| ----- | ------------ |
| `post-boot` | Desktop शुरू होने के ठीक बाद |
| `post-update` | `omarchy update` के अंत के आसपास, packages, migrations और service restarts के बाद, mise tools update होने से पहले |
| `pre-refresh-pacman` | `omarchy refresh pacman` द्वारा package config को फिर से sync करने के बाद, उसके packages update करने से पहले; channel switch उसी refresh step के दौरान इसे चलाती है |
| `theme-set` | Theme बदलने के बाद (theme का नाम `$1` में) |
| `font-set` | Font बदलने के बाद (font का नाम `$1` में) |
| `battery-low` | जब battery कम हो जाती है (percentage `$1` में) |

उनमें से हर directory में पहले से ही एक `.sample` फ़ाइल है जो hook का आकार दिखाती है। इसे काम पर लगाने के लिए नाम से `.sample` हटा दें। कहीं और लिखी गई किसी script को install करने के लिए, `omarchy hook install post-boot ~/my-hook` का उपयोग करें, जो उसे अंदर copy करती है और executable बनाती है।

Package hooks के लिए दो notes:

- `pre-refresh-pacman` वह जगह है जहाँ custom repositories या `IgnorePkg` lines होनी चाहिए, क्योंकि यह package transaction से पहले चलती है।
- `sudo` का उपयोग करने वाली hook फिर से आपका password नहीं मांगेगी: `post-update` तब चलती है जब `omarchy update` की sudo authorization अभी भी fresh होती है, और `pre-refresh-pacman` `omarchy refresh pacman` द्वारा खुद sudo का उपयोग किए जाने के ठीक बाद चलती है।

### खुद Omarchy पर hacking करना

देखिए, यह आपका computer है। आप इसके साथ जो चाहें कर सकते हैं। लेकिन अगर आप आंतरिक Omarchy फ़ाइलों को बदलने पर ज़िद करते हैं, तो `/usr/share/omarchy` को edit न करें। इसके बजाय _Update > Channel > Dev_ के ज़रिए dev channel पर switch करें। यह Omarchy को `~/omarchy` में source code के git checkout से link करती है, जिसे आप जी भरकर बदलने के लिए स्वतंत्र हैं। यहाँ आपको यह बताने वाला कोई नहीं है कि क्या करना है!
