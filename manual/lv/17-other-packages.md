# Programmatūras instalēšana un noņemšana

Omarchy ir balstīts uz Arch, kuram ir apbrīnojami daudz programmatūras, kas ir sapakota un gatava instalēšanai. Ir divi avoti: oficiālie Arch repozitoriji un Arch User Repository (AUR), kur kopiena sapako gandrīz visu pārējo.

Viss notiek caur Omarchy izvēlni (`Super + Space`):

| Ko vēlaties | Izvēlne | Terminālis |
| --- | --- | --- |
| Instalēt oficiālu pakotni | _Instalēt > Pakotne_ | `omarchy pkg add [package]` |
| Instalēt no AUR | _Instalēt > AUR_ | |
| Noņemt pakotni | _Noņemt > Pakotne_ | `omarchy pkg drop [package]` |

Katra izvēlnes ieraksts atver pakotņu sarakstu un, jums rakstot, to izplūduši filtrē. Lai noņemtu programmu, ko redzat programmu režģī, ir ātrāks veids: skatiet [programmas atinstalēšana](#uninstalling-an-app). Pakotnes noņemšana noņem arī visas sistēmas konfigurācijas datnes, ko tā instalēja, un visas automātiski instalētās atkarības, kas nevienai citai pakotnei vairs nav vajadzīgas. Jūsu pašu iestatījumi tai, jūsu mājas direktorijā, paliek.

Vienkārši atcerieties, ka AUR nepārbauda Arch komanda. Tas ir kā RubyGems vai npm. Ikviens var augšupielādēt.

_Instalēt_ izvēlnē ir arī viena klikšķa instalētāji izplatītākajām izvēlēm, kas iestatīti tā, lai atbilstu Omarchy: skatiet [pārlūkprogrammas](18-browsers.md), [izstrādes rīki](31-development-tools.md), [AI](32-ai.md), [komerciālās programmas un pakalpojumi](22-commercial-apps-services.md), [tīmekļa programmas](19-web-apps.md) un [spēles](23-gaming.md). Lai iztīrītu programmatūru, ar ko Omarchy nāca, skatiet [BUJ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy pēc noklusējuma neiestata Flatpak, jo gandrīz viss jau ir Arch vai AUR pakotne, un tās tiek uzturētas aktuālas ar to pašu atjauninājumu kā pārējā sistēma. Bet dažas programmas ir pieejamas tikai kā Flatpak, un tās pievienošana prasa vienu komandu:

```
omarchy install flatpak
```

Pēc tam `flatpak install` darbojas tāpat kā jebkur citur, un programmas parādās Omarchy izvēlnē un programmu režģī blakus visam pārējam. Tās neskar Omarchy paša atjauninājumi, tāpēc laiku pa laikam pašam palaidiet `flatpak update`. NVIDIA GeForce NOW, sadaļā _Instalēt > Spēles_, nāk kā Flatpak un iestata to jūsu vietā.

## AppImages

AppImage ir viena datne, kas ir visa programma. Nav nekā instalējama: padariet to izpildāmu un palaidiet to.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Ja tā sūdzas par FUSE, palaidiet to ar pievienotu `--appimage-extract-and-run` vai instalējiet trūkstošo daļu ar `omarchy pkg add fuse2`.

Tā nebūs Omarchy izvēlnē vai programmu režģī, un tā atjauninās pati vai neatjaunināsies nemaz. Ja tā pati programma ir AUR, tas parasti ir labākais ceļš.

## Programmas atinstalēšana

Ātrākais veids, kā noņemt programmu, ir no programmu režģa (`Super + Alt + Space`): ar peles labo pogu noklikšķiniet uz programmas vai atlasiet to un nospiediet `Delete`. Tas darbojas neatkarīgi no tā, vai tā nāca no pakotnes, Flatpak, vai ir viena no jūsu [tīmekļa programmām](19-web-apps.md).

Lielākajai daļai no tā, ko instalējat caur _Instalēt_ izvēlni, ir atbilstošs ieraksts sadaļā _Noņemt_, un _Noņemt > Pakotne_ tiek galā ar visu pārējo. Programmas atinstalēšana prasa jūsu paroli un paziņo, kad tā ir prom.
