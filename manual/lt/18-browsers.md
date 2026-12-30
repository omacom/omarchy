# Naršyklės

Omarchy pateikiama su [Google Chrome](https://www.google.com/chrome/) kaip numatytąja naršykle. `Super + Shift + Return` (arba `Super + Shift + B`) ją atidaro, o `Super + Shift + Alt + B` atidaro privatų langą. Ji pritaikyta tema taip, kad derėtų su likusia jūsų sistema, ir būtent joje veikia kiekviena [žiniatinklio programa](19-web-apps.md).

![Google Chrome su Omarchy tema, rodanti omarchy.org](images/browsers-chrome.webp)

Chrome atsidaro tiesiai į naršyklės langą: nėra jokio pasveikinimo ekrano ar prisijungimo raginimo, naudojimo statistika ir strigčių ataskaitos nesiunčiamos į Google, o reklamos privatumo raginimai išjungti. Vis tiek galite prisijungti prie savo Google paskyros naudodami profilio mygtuką, kai tik norite sinchronizavimo.

Jei Chrome ne pagal jūsų skonį, nesate prie jos pririšti. Omarchy meniu skiltyje _Diegti > Naršyklė_ rasite [Chromium](https://www.chromium.org/) (paprastą atvirojo kodo versiją, iš kurios pagaminta Chrome), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) ir [Ladybird](https://ladybird.org/) (Edge tik x86 kompiuteriuose). Pasirinkite vieną, ir Omarchy ją įdiegs, nustatys protingus numatytuosius parametrus ir pritaikys jai dabartinę jūsų temą.

## Kaip vieną padaryti numatytąja

Naršyklės įdiegimas jos nepaverčia numatytąja. Norėdami perjungti, eikite į _Sąranka > Numatytieji > Naršyklė_ ir pasirinkite vieną. Dabartinė numatytoji pažymėta varnele, o pasirinkus naršyklę, kurios dar neturite, ji pirmiausia įdiegiama.

Iš terminalo tai atliekama taip:

```bash
omarchy default browser firefox
```

Paleiskite ją be argumentų, ir ji pasakys dabartinę numatytąją. Taip nustatoma numatytoji visai sistemai, tad prisitaiko ne tik Omarchy spartieji klavišai. Viskas, kas atidaro nuorodą, nuo pokalbių programos iki terminalo komandos, keliauja į jūsų pasirinktą naršyklę.

## Copy URL ir Download Video

Chromium šeimos naršyklės (pati Chromium, Chrome, Edge, Brave ir Brave Origin) pateikiamos su trimis Omarchy plėtiniais: du iš jų išeina už naršyklės ribų į likusią jūsų sistemą, o vienas sutvarko WhatsApp.

**Copy URL** įdeda dabartinio skirtuko adresą į jūsų iškarpinę paspaudus `Alt + Shift + L`. Tai greičiau nei spustelėti adreso juostą ir kopijuoti, o kadangi tai vyksta per sistemos iškarpinę, o ne naršyklės, gaunate tai patvirtinantį Omarchy pranešimą, o URL iškart tampa pasiekiamas [iškarpinės istorijoje](11-unified-clipboard-history.md) ir kiekvienoje kitoje programoje. Yra ir įrankių juostos mygtukas, jei labiau mėgstate spustelėti.

**Download Video** paima vaizdo įrašą, rodomą puslapyje, kurį žiūrite, paspaudus `Alt + Shift + D`. Ji perduoda URL [yt-dlp](https://github.com/yt-dlp/yt-dlp), todėl veikia gerokai plačiau nei tik YouTube, o atsisiuntimas patenka į `~/Videos`. Pranešimas seka atsisiuntimą su jo pavadinimu ir dydžiu ir pabaigoje spustelėjus paleidžia vaizdo įrašą. Jei atsisiuntimas nepavyksta, pasakoma kodėl ir pasiūloma bandyti dar kartą. Nustatykite `OMARCHY_YTDLP_DIR`, jei norite, kad failai keliautų kitur. Kur dėti aplinkos kintamuosius, žr. [FAQ](51-faq.md).

Abu plėtiniai su Omarchy bendrauja per nedidelę pagalbinę programą, kuri jums įdiegiama kartu su naršykle. Būtent ji leidžia žiniatinklio puslapio vaizdo įrašui atsidurti jūsų namų kataloge, o URL — iškarpinės istorijoje, ko įprastas plėtinys pats vienas padaryti negali.

**WhatsApp Slim** priverčia WhatsApp Web sekti jūsų sistemos temą ir suskleidžia jos pokalbių sąrašą, kai langas siauras.

Jie skirti tik Chromium šeimai. Firefox ir Zen jų negauna.

## Firefox ir Zen

Firefox ir Zen priklauso kitai šeimai, todėl su jomis elgiamasi kitaip: Omarchy nustato joms protingus numatytuosius parametrus ir perjungia jas į natyvų Wayland režimą (Wayland yra vaizdavimo sistema, kurioje veikia Omarchy), kurio norite dėl trupmeninio mastelio keitimo ir sklandaus slinkimo jutikliniu kilimėliu.

Jos negauna aukščiau aprašytų Chromium plėtinių, ir Omarchy joms netaiko temos, tad tas patirties dalis turėsite susitvarkyti patys.

## Ladybird

Ladybird yra naršyklė, parašyta nuo nulio, su savo varikliu, o ne Chromium ar Firefox. Ji vis dar alfa versijos, todėl tikėkitės svetainių, kurios dar neveikia, o Omarchy ją įdiegia tokią, kokia ji yra: be plėtinių, be temos, be politikų. Ji neturi ir privataus lango, todėl `Super + Shift + Alt + B` atidaro ją su laikinu profiliu, kuris ištrinamas ją uždarius. [Žiniatinklio programos](19-web-apps.md) toliau veikia Chrome arba Chromium.

## Pašalinimas

Bet kurią iš šių naršyklių, įskaitant Chrome, galima vėl pašalinti skiltyje _Pašalinti > Naršyklė_. Tada nuorodos keliauja į Chrome arba Chromium, jei kita vis dar įdiegta.
