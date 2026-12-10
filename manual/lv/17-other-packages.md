# Programmatūras instalēšana un noņemšana

Omarchy ir būvēts uz Arch, kam ir apbrīnojami daudz programmatūras, kas jau ir sapakota un gatava instalēšanai. Ir divi avoti: oficiālās Arch repozitoriji un Arch User Repository (AUR), kur kopiena sapako gandrīz visu pārējo.

Viss notiek caur Omarchy izvēlni (`Super + Space`):

| Tu vēlies | Izvēlne | Terminālis |
| --- | --- | --- |
| Instalēt oficiālu pakotni | _Install > Package_ | `omarchy pkg add [package]` |
| Instalēt no AUR | _Install > AUR_ | |
| Noņemt pakotni | _Remove > Package_ | `omarchy pkg drop [package]` |

Katrs izvēlnes ieraksts atver pakotņu sarakstu un neskaidri to filtrē, kamēr tu raksti. Lai noņemtu lietotni, ko redzi lietotņu režģī, ir ātrāks veids: skatīt [lietotnes atinstalēšana](#uninstalling-an-app). Noņemot pakotni, tiek noņemti arī sistēmas mēroga konfigurācijas faili, ko tā instalēja, un visas automātiski instalētās atkarības, kas nevienai citai pakotnei vairs nav vajadzīgas. Tavi paša iestatījumi tai, tavā mājas direktorijā, paliek.

Tikai atceries, ka AUR nav pārbaudījusi Arch komanda. Tas ir kā RubyGems vai npm. Augšupielādēt var ikviens.

_Install_ izvēlnē ir arī viena klikšķa instalētāji biežākajiem izvēles variantiem, kas iestatīti tā, lai derētu Omarchy: skatīt [pārlūkprogrammas](18-browsers.md), [izstrādes rīki](31-development-tools.md), [AI](32-ai.md), [komerciālās lietotnes un pakalpojumi](22-commercial-apps-services.md), [tīmekļa lietotnes](19-web-apps.md) un [spēles](23-gaming.md). Lai iztīrītu programmatūru, kas nāca līdzi Omarchy, skatīt [BUJ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy pēc noklusējuma neuzstāda Flatpak, jo gandrīz viss jau ir pieejams kā Arch vai AUR pakotne, un tās tiek uzturētas aktuālas ar to pašu atjauninājumu kā pārējā sistēma. Bet dažas lietotnes ir pieejamas tikai kā Flatpak, un tā pievienošanai vajag vienu komandu:

```
omarchy install flatpak
```

Pēc tam `flatpak install` darbojas tāpat kā jebkur citur, un lietotnes parādās Omarchy izvēlnē un lietotņu režģī blakus visam pārējam. Omarchy paša atjauninājumi tās neaiztiek, tāpēc laiku pa laikam pats palaid `flatpak update`. NVIDIA GeForce NOW, sadaļā _Install > Gaming_, nāk kā Flatpak un iestata to tavā vietā.

## AppImages

AppImage ir viens fails, kas ir visa lietotne. Nav nekā, ko instalēt: padari to izpildāmu un palaid to.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Ja tas sūdzas par FUSE, palaid to ar pievienotu `--appimage-extract-and-run` vai instalē trūkstošo daļu ar `omarchy pkg add fuse2`.

Tā nebūs Omarchy izvēlnē vai lietotņu režģī, un tā atjauninās sevi pati vai neatjaunināsies vispār. Ja tā pati lietotne ir AUR, tas parasti ir labākais ceļš.

## Lietotnes atinstalēšana

Ātrākais veids, kā noņemt lietotni, ir no lietotņu režģa (`Super + Alt + Space`): ar labo pogu noklikšķini uz lietotnes vai atlasi to un nospied `Delete`. Tas darbojas neatkarīgi no tā, vai tā nākusi no pakotnes, Flatpak vai ir viena no tavām [tīmekļa lietotnēm](19-web-apps.md).

Lielākajai daļai no tā, ko instalē caur _Install_ izvēlni, ir atbilstošs ieraksts sadaļā _Remove_, un _Remove > Package_ tiek galā ar visu pārējo.
