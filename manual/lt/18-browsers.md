# Naršyklės

Omarchy pateikiama su [Google Chrome](https://www.google.com/chrome/) kaip numatytąja naršykle. `Super + Shift + Return` (arba `Super + Shift + B`) ją atidaro, o `Super + Shift + Alt + B` atidaro privatų langą. Ji pritaikyta prie likusios jūsų sistemos temos ir būtent joje veikia kiekviena [žiniatinklio programėlė](19-web-apps.md).

![Google Chrome Omarchy temoje, rodanti omarchy.org](images/browsers-chrome.webp)

Chrome atsidaro tiesiai į naršyklės langą: nėra pasveikinimo ekrano ar raginimo prisijungti, naudojimo statistika ir strigčių ataskaitos nesiunčiamos Google, o reklamos privatumo raginimai išjungti. Vis tiek galite bet kada prisijungti prie savo Google paskyros naudodami profilio mygtuką, jei norite sinchronizavimo.

Jei Chrome ne pagal jūsų skonį, nesate prie jos prirakinti. Omarchy meniu skiltyje _Install > Browser_ rasite [Chromium](https://www.chromium.org/) (paprastą atvirojo kodo versiją, iš kurios sukurtas Chrome), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) ir [Ladybird](https://ladybird.org/) (Edge tik x86 kompiuteriuose). Pasirinkite vieną ir Omarchy ją įdiegs, nustatys su protingais numatytaisiais nustatymais ir pritaikys jai jūsų dabartinę temą.

## Kaip vieną padaryti numatytąja

Naršyklės įdiegimas jos nepakelia į numatytąją. Norėdami pakeisti, eikite į _Setup > Defaults > Browser_ ir pasirinkite vieną. Dabartinė numatytoji pažymėta varnele, o pasirinkus naršyklę, kurios dar neturite, ji pirmiausia įdiegiama.

Iš terminalo tai daroma taip:

```bash
omarchy default browser firefox
```

Paleiskite be argumento ir ji pasakys dabartinę numatytąją. Tai nustato numatytąją visai sistemai, todėl prisitaiko ne tik Omarchy spartieji klavišai. Viskas, kas atidaro nuorodą, nuo pokalbių programėlės iki terminalo komandos, nukreipiama į jūsų pasirinktą naršyklę.

## Copy URL ir Download Video

Chromium šeimos naršyklės (pati Chromium, Chrome, Edge, Brave ir Brave Origin) pateikiamos su trimis Omarchy plėtiniais: du iš jų išplečia naršyklę į likusią jūsų sistemą, o vienas sutvarko WhatsApp.

**Copy URL** nukopijuoja dabartinio skirtuko adresą į jūsų iškarpinę su `Alt + Shift + L`. Tai greičiau nei spustelėti adreso juostą ir kopijuoti, o kadangi tai vyksta per sistemos iškarpinę, o ne naršyklės, gaunate Omarchy pranešimą, tai patvirtinantį, ir URL iškart pasiekiamas [iškarpinės istorijoje](11-unified-clipboard-history.md) ir kiekvienoje kitoje programėlėje. Yra ir įrankių juostos mygtukas, jei mieliau spustelėjate.

**Download Video** paima vaizdo įrašą, rodomą puslapyje, kurį žiūrite, su `Alt + Shift + D`. Ji perduoda URL [yt-dlp](https://github.com/yt-dlp/yt-dlp), todėl veikia su kur kas daugiau nei vien YouTube, o atsisiuntimas atsiduria `~/Videos`. Eiga rodoma tame pačiame ekrano rodinyje, kurį naudoja garsumas ir ryškumas, atnaujinama vietoje, o ne kaupiama pranešimuose. Nustatykite `OMARCHY_YTDLP_DIR`, jei norėtumėte, kad failai keliautų kur nors kitur. Žr. [DUK](51-faq.md), kur dėti aplinkos kintamuosius.

Abu plėtiniai bendrauja su Omarchy per mažą pagalbininką, kuris įdiegiamas kartu su naršykle. Tai ta dalis, kuri leidžia tinklalapio vaizdo įrašui atsidurti jūsų namų kataloge, o URL – jūsų iškarpinės istorijoje, ko įprastas plėtinys pats vienas padaryti negali.

**WhatsApp Slim** priverčia WhatsApp Web sekti jūsų sistemos temą ir suskleidžia jos pokalbių sąrašą, kai langas siauras.

Šie plėtiniai skirti tik Chromium šeimai. Firefox ir Zen jų negauna.

## Firefox ir Zen

Firefox ir Zen yra kita šeima, todėl su jomis elgiamasi kitaip: Omarchy jas nustato su protingais numatytaisiais nustatymais ir perjungia į savąjį Wayland režimą (Wayland yra rodymo sistema, kurioje veikia Omarchy), kurio norite trupmeniniam mastelio keitimui ir sklandžiam slinkimui jutikliniu kilimėliu.

Jos negauna aukščiau aprašytų Chromium plėtinių ir Omarchy joms netaiko temos, todėl tas patirties dalis turėsite susitvarkyti patys.

## Ladybird

Ladybird yra naršyklė, parašyta nuo nulio, su savo varikliu, o ne Chromium ar Firefox. Ji vis dar alfa versijoje, todėl tikėkitės svetainių, kurios dar neveikia, ir Omarchy ją įdiegia tokią, kokia ji yra: be plėtinių, be temos, be politikų. Ji taip pat neturi privataus lango, todėl `Super + Shift + Alt + B` ją atidaro su laikinu profiliu, kuris ištrinamas, kai ją uždarote. [Žiniatinklio programėlės](19-web-apps.md) toliau veikia Chrome arba Chromium.

## Kaip vėl vieną pašalinti

Bet kurią iš šių naršyklių, įskaitant Chrome, vėl galima pašalinti skiltyje _Remove > Browser_. Tada nuorodos keliauja į Chrome arba Chromium, jei kita vis dar įdiegta.
