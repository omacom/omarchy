# Tarkvara paigaldamine ja eemaldamine

Omarchy põhineb Archil, millel on hämmastavalt palju tarkvara pakendatud ja paigaldamiseks valmis. Allikaid on kaks: ametlikud Archi hoidlad ja Arch User Repository (AUR), kuhu kogukond pakendab peaaegu kõik muu.

Kõik käib Omarchy menüü kaudu (`Super + Space`):

| Soovid | Menüü | Terminal |
| --- | --- | --- |
| Paigalda ametlik pakett | _Paigalda > Pakett_ | `omarchy pkg add [package]` |
| Paigalda AUR-ist | _Paigalda > AUR_ | |
| Eemalda pakett | _Eemalda > Pakett_ | `omarchy pkg drop [package]` |

Iga menüüpunkt avab pakettide loendi ja filtreerib seda hägusalt samal ajal, kui tipid. Rakenduse, mida näed rakenduste ruudustikus, eemaldamiseks on kiirem viis: vt [rakenduse desinstallimine](#uninstalling-an-app). Paketi eemaldamine eemaldab ka selle paigaldatud kogu süsteemi hõlmavad konfiguratsioonifailid ja kõik automaatselt paigaldatud sõltuvused, mida ükski teine pakett ei vaja. Sinu enda seaded selle jaoks, sinu kodukataloogis, jäävad alles.

Pea lihtsalt meeles, et Archi meeskond ei kontrolli AUR-i. See on nagu RubyGems või npm. Igaüks võib üles laadida.

_Paigalda_ menüüs on ka ühe klõpsuga paigaldajad tavaliste valikute jaoks, seadistatud Omarchyga sobima: vt [brauserid](18-browsers.md), [arendustööriistad](31-development-tools.md), [AI](32-ai.md), [kommertsrakendused ja -teenused](22-commercial-apps-services.md), [veebirakendused](19-web-apps.md) ja [mängimine](23-gaming.md). Omarchyga kaasa tulnud tarkvara eemaldamiseks vt [KKK](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy ei seadista Flatpakit vaikimisi, sest peaaegu kõik on juba Archi või AUR-i pakett ja neid hoiab ajakohasena sama värskendus nagu ülejäänud süsteemigi. Aga mõned rakendused tulevad ainult Flatpakina ja selle lisamiseks kulub üks käsk:

```
omarchy install flatpak
```

Seejärel töötab `flatpak install` nagu igal pool mujal ja rakendused ilmuvad Omarchy menüüsse ja rakenduste ruudustikku kõige muu kõrvale. Omarchy enda värskendused neid ei puuduta, seega käivita aeg-ajalt ise `flatpak update`. NVIDIA GeForce NOW, mis asub _Paigalda > Mängud_ all, tuleb Flatpakina ja seadistab selle sinu eest.

## AppImages

AppImage on üks fail, mis ongi kogu rakendus. Midagi pole paigaldada: tee see käivitatavaks ja käivita see.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Kui see kurdab FUSE üle, käivita see lisatud valikuga `--appimage-extract-and-run` või paigalda puuduv tükk käsuga `omarchy pkg add fuse2`.

Seda ei ole Omarchy menüüs ega rakenduste ruudustikus ja see värskendab end ise või ei värskenda üldse. Kui sama rakendus on AUR-is, on see tavaliselt parem tee.

## Rakenduse desinstallimine

Kiireim viis rakenduse eemaldamiseks on rakenduste ruudustikust (`Super + Alt + Space`): tee rakendusel paremklõps või vali see ja vajuta `Delete`. See töötab olenemata sellest, kas see tuli paketist, Flatpakist või on üks sinu [veebirakendustest](19-web-apps.md).

Enamikul sellest, mida paigaldad _Paigalda_ menüü kaudu, on vastav kirje _Eemalda_ all ja _Eemalda > Pakett_ tegeleb kõige muuga.
