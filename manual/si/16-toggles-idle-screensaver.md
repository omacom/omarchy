# ටොගල්, නිෂ්ක්‍රීයතාව සහ තිර සුරකනය

දිනෙන් දින ඔබ වෙනස් කරන බොහෝ දේ ඇත්තටම සැකසුමක් නොවේ. එය පැයක් ක්‍රියාත්මක කර නැවත අක්‍රිය කරන ආකාරයකි: රෑ ප්‍රමාද වී වැඩ කරන විට night light එක, ඉදිරිපත් කරන විට බාධා නොකරන්න යන්න, යමක් නරඹන විට අවදියෙන් සිටීම. Omarchy ඒවාට toggles යැයි කියයි, ඒ සියල්ලම ක්‍රියා කරන්නේ එකම විදියටයි: hotkey එකක්, menu ඇතුළත් කිරීමක් සහ විධානයක්, ඒ සියල්ලම එකම switch එකටම සම්බන්ධ වේ.

මෙම පරිච්ඡේදය ඔබ ඉවත්ව ගිය විට සිදුවන දේ ද ආවරණය කරයි: තිර සුරකනය, නිෂ්ක්‍රීය අගුල සහ අගුළු තිරය.

### ටොගල් menu එක

`Super + Ctrl + O` මගින් _Trigger > Toggle_ කෙලින්ම විවෘත වේ, නැතහොත් ඔබට Omarchy menu එකෙන් (`Super + Space`) එහි යා හැකිය. Desktop එක පෙනෙන ආකාරය පිළිබඳ switches ඊට යාබදව, _Appearance_ යටතේ ඇත.

Terminal එකෙන්, එම switches ම වන්නේ `omarchy toggle <thing>` ය. සමස්ත කණ්ඩායමම බැලීමට `omarchy toggle` තනිවම ධාවනය කරන්න.

| ටොගලය | Hotkey | විධානය |
| ------ | ------ | ------- |
| Night light | — | `omarchy toggle nightlight` |
| දැනුම්දීම් නිහඬ කිරීම | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| අවදියෙන් සිටීම (නිෂ්ක්‍රීය අගුල නැත) | `Super + Ctrl + I` | `omarchy toggle idle` |
| බිඳවැටීම් අල්ලාගැනීම | — | `omarchy toggle crash-capture` |
| තිර සුරකනය | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) තේමා සමමුහුර්තය | — | `omarchy toggle theme sync` |
| ඉහළ තීරුව | `Super + Shift + Space` | `omarchy toggle bar` |
| සම්පූර්ණ තිර desktop එක (තීරුව නැත, හිඩැස් නැත) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| සජීවිකරණ, බොඳවීම සහ සෙවනැලි | — | `omarchy toggle animations` |
| Touchpad | `Touchpad Toggle` key | `omarchy device touchpad` |
| ස්පර්ශ තිරය | — | `omarchy device touchscreen` |
| අත්හිටුවීම | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

Touchpad, ස්පර්ශ තිරය සහ Hybrid GPU switches තිබෙන්නේ Toggle යටතේ නොව _Trigger > Hardware_ (`Super + Ctrl + H`) යටතේය, මන්ද ඒවා පෙන්වන්නේ ඔබට ඇත්තටම එම hardware එක තිබෙන විට පමණි. ඔබ අක්‍රිය කරන touchpad එකක් හෝ ස්පර්ශ තිරයක් නැවත ආරම්භ කිරීමෙන් පසුව ද අක්‍රියවම පවතී.

_Appearance_ තුළ ඉහළ තීරුව (_Menu Bar_ යටතේ) සහ සජීවිකරණ ද, `omarchy toggle` විධාන නොවූවත් එකම ආකාරයට හැසිරෙන තවත් දේ කිහිපයක් ද ඇත: ඉහළ තීරුවේ බැටරි ප්‍රතිශතය, පෙරනිමි workspace සැකැස්ම, සහ _Windows_ යටතේ, window හිඩැස් (`Super + Shift + Backspace`) සහ 1-window චතුරස්‍ර ආකාරය (`Super + Ctrl + Backspace`).

Desktop එකට ඇඳීමට GPU එකක් නොමැතිව ඒ වෙනුවට CPU එකෙන් ඇඳීමට සිදුවන විට, තවමත් GPU එක සහය නොදක්වන Macs වල මෙන්, බොහෝ virtual machines වල, හෝ graphics driver එකක් load වීමට අපොහොසත් වූ විට, Omarchy එම session එක සඳහා සජීවිකරණ, බොඳවීම සහ සෙවනැලි අක්‍රිය කර දැනුම්දීමකින් ඒ බව ඔබට එක් වරක් කියයි. _Appearance > Animations On_ මගින් ඒවා නැවත ගෙන එයි, පසුකාලීන sessions සඳහා ද Omarchy එය මතක තබා ගනියි.

Script එකකින් ටොගලයක් පරීක්ෂා කිරීමට, එහි exit code එකෙන් පිළිතුරු දෙන `omarchy toggle enabled` භාවිතා කරන්න:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

බොහෝ toggles වන්නේ `~/.local/state/omarchy/toggles/` යටතේ ඇති flag file එකකි. Flags නම් කර ඇත්තේ අක්‍රිය තත්ත්වය සඳහාය (`screensaver-off`, `suspend-off`, `bar-off`), එබැවින් ඒවා තිබීම යනු අංගය අක්‍රිය කර ඇති බවයි.

### ඉහළ තීරුවේ දර්ශක

ආකාරයක් ක්‍රියාත්මක වූ විට, ඔරලෝසුව අසල ඉහළ තීරුවේ මැද කුඩා glyph එකක් ඔබට ලැබේ. ආකාරය නැවත අක්‍රිය කිරීමට එය ක්ලික් කරන්න. එක් එක් දර්ශකය අදහස් කරන්නේ කුමක්ද සහ ඒවා සැමවිටම දෘශ්‍යමානව තබා ගන්නේ කෙසේද යන්න සඳහා [දර්ශක](09-the-top-bar.md#indicators) බලන්න.

### Night light

Night light මගින් තිරය 4000K දක්වා උණුසුම් කරයි, එය නැවත ටොගල් කළ විට එය 6500K වෙත ආපසු ගෙන යයි. ටොගල් menu එකෙන් (`Super + Ctrl + O`) හෝ `omarchy toggle nightlight` මගින් එය වෙනස් කරන්න. එය ධාවනය කරනු ලබන්නේ hyprsunset නම් වැඩසටහනකිනි, එය දැනටමත් ධාවනය නොවන්නේ නම් ටොගලය ඔබට එය ආරම්භ කරයි.

පෙරනිමියෙන්, ඔබ උණුසුම ඉල්ලන තුරු තිරය ස්පර්ශ නොවී පවතී. ඒ වෙනුවට ඔරලෝසුව අනුව එය මාරු වීමට ඔබ කැමති නම්, _Setup > Config > Hyprsunset_ විවෘත කර profile එක time profile එකකින් ප්‍රතිස්ථාපනය කරන්න:

```
profile {
    time = 20:00
    temperature = 4000
}
```

ඉන්පසු `~/.config/hypr/autostart.lua` වෙත `o.launch_on_start("hyprsunset")` එක් කිරීමෙන් පිවිසීමේදී hyprsunset ආරම්භ කරන්න. ටොගලය භාවිතා කරන 4000K/6500K යුගලය ස්ථාවරය, එබැවින් ඔබට වෙනත් උෂ්ණත්වයක් අවශ්‍ය නම් යා යුත්තේ ද _Setup > Config > Hyprsunset_ වෙතමය.

### බාධා නොකරන්න

`Super + Ctrl + Alt + ,` මගින් දැනුම්දීම් නිහඬ කරයි, එය ක්‍රියාත්මකව තිබෙන අතරතුර හරහා ඉරක් ඇඳි සීනු දර්ශකය ඉහළ තීරුවේ තිබේ. කිසිවක් නැති නොවේ: නිහඬ කළ දැනුම්දීම් රඳවා තබනු ලැබේ, `Super + Shift + Alt + ,` මගින් අවසන් දැනුම්දීම් කිහිපය නැවත තිරයට ගෙන එයි. තවමත් ඇතුළු වන දේ සඳහා [දැනුම්දීම් නිහඬ කිරීම](12-notices.md#silencing-notifications) බලන්න.

### නිෂ්ක්‍රීයතාව

ඔබ machine එක භාවිතා කිරීම නැවැත්වූ විට, විනාඩි දෙකහමාරකට පසු තිර සුරකනය ආරම්භ වන අතර විනාඩි පහකට පසු තිරය අගුළු වැටේ. වේලාවන් ඇත්තේ `~/.config/omarchy/shell.json` හි ඉහළ මට්ටමේ `idle` block එකකයි:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

අංක දෙකම ගණන් කරනු ලබන්නේ ඔබ නිෂ්ක්‍රීය වූ මොහොතේ සිට තත්පර වශයෙනි, එකිනෙකින් නොවේ. එබැවින් පෙරනිමි සමඟ, තිර සුරකනය ධාවනය වුවත් නැතත්, විනාඩි පහේදී අගුළු තිරය භාර ගනියි. File එක save කරන්න, shell එක නව වේලාවන් වහාම ලබා ගනියි.

අගුල සඳහා වන අවසන් වේලාවට පෙර ඔබ තිර සුරකනය ඉවත් කළහොත්, එය ක්‍රියාකාරකමක් ලෙස ගණන් ගනු ලබන අතර බලාපොරොත්තු වන අගුල අවලංගු වේ. ඔබේ machine එක දෙස බැලූ පමණින් ඔබ අගුළු වැටෙන්නේ නැත.

නිෂ්ක්‍රීයතාව මත අගුළු දැමීම සම්පූර්ණයෙන්ම නැවැත්වීමට, `Super + Ctrl + I` (හෝ `omarchy toggle idle`) මගින් අවදියෙන් සිටීම ක්‍රියාත්මක කරයි, කෝපි කෝප්ප දර්ශකය ඉහළ තීරුවේ දිස් වේ. දිගු ඉදිරිපත් කිරීමකට පෙර හෝ ඔබට නැරඹීමට අවශ්‍ය build එකකට පෙර එබිය යුත්තේ එයයි. සාමාන්‍ය තත්ත්වයට ආපසු යාමට එය නැවත ඔබන්න. Script එකකින් ඔබට එය අවශ්‍ය නම් `omarchy toggle idle status` මගින් වත්මන් තත්ත්වය JSON ලෙස මුද්‍රණය කරයි.

මෙය අදාළ වන්නේ අගුළු දැමීම සහ තිර සුරකනය පිළිබඳව මිස බලය පිළිබඳව නොවේ. අත්හිටුවීම සහ hibernation සඳහා ඒවාටම ආවේණික සැකසුම [system sleep](37-system-sleep.md) හි ඇත.

### තිර සුරකනය

Omarchy හි තිර සුරකනය යනු monitor එකකට එක බැගින් අහඹු text effects හරහා ධාවනය වන ASCII art එකකි. ඕනෑම යතුරක්, ක්ලික් කිරීමක්, scroll කිරීමක් හෝ මූසික චලනයක් එය වසා දමයි.

ඔබට එය _System > Screensaver_ වෙතින් අවශ්‍ය විට ආරම්භ කළ හැකිය (`Super + Esc` මගින් System menu එක විවෘත වේ), ඔබ නිෂ්ක්‍රීය තිර සුරකනය අක්‍රිය කර තිබුණත් එය බලහත්කාරයෙන් ඉදිරිපත් කරයි. පෙරනිමියෙන් එයටම ආවේණික hotkey එකක් එයට නැත.

ඔබට වැඩ කිරීමේ සිට කෙලින්ම අගුළු වැටුණු තත්ත්වයට යාමට අවශ්‍ය නම්, නිෂ්ක්‍රීය එක අක්‍රිය කරන්නේ `omarchy toggle screensaver` ය.

එය අඳින logo එක වෙනස් කිරීම ඔබ සතුය, _Appearance > Branding > Screensaver_ යටතේ. png හෝ svg එකක් upload කරන්න, Omarchy එය ASCII බවට පරිවර්තනය කරයි. [branding](42-branding.md) බලන්න.

### අගුළු තිරය

`Super + Ctrl + L` මගින් machine එක අගුළු දමයි. එය Omarchy shell එකෙන් අගුළු තිරය ධාවනය කරයි, display එක හිස් කරයි, ඔබේ මුරපදය වැරදි හෝඩියකින් ටයිප් නොකිරීමට ඔබේ keyboard layout එක පළමු එක වෙත යළි සකසයි, සහ, ඔබ එය ධාවනය කරන්නේ නම්, පිටත් වන විට 1Password අගුළු දමයි.

අගුළු තිරය මුරපදයක් ලබා ගනියි, ඔබ එකක් සකසා ගත් පසු ඇඟිලි සලකුණක් ද එය ලබා ගනියි. එය සහ සත්‍යාපනය සඳහා වන අනෙකුත් ක්‍රම [hardware authentication](38-hardware-authentication.md) හි ආවරණය කෙරේ.
