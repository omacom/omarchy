# Tarkvara paigaldamine ja eemaldamine

Omarchy põhineb Archil, millel on hämmastav hulk tarkvara, mis on pakendatud ja paigaldamiseks valmis. Allikaid on kaks: ametlikud Archi hoidlad ja Arch User Repository (AUR), kuhu kogukond pakendab peaaegu kõik muu.

Kõik käib Omarchy menüü kaudu (`Super + Space`):

| Mida sa soovid | Menüü | Terminal |
| --- | --- | --- |
| Paigalda ametlik pakett | _Paigalda > Pakett_ | `omarchy pkg add [package]` |
| Paigalda AUR-ist | _Paigalda > AUR_ | |
| Eemalda pakett | _Eemalda > Pakett_ | `omarchy pkg drop [package]` |

Iga menüüpunkt avab pakettide loendi ja filtreerib seda hägusotsinguga samal ajal, kui sa tipid. Et eemaldada rakendus, mida sa rakenduste ruudustikus näed, on olemas kiirem viis: vaata [rakenduse desinstallimine](#uninstalling-an-app). Paketi eemaldamine eemaldab ka selle paigaldatud kogu süsteemi hõlmavad seadistusfailid ja kõik automaatselt paigaldatud sõltuvused, mida ükski teine pakett ei vaja. Sinu enda sellekohased seaded sinu kodukataloogis jäävad alles.

Pea lihtsalt meeles, et Archi meeskond ei kontrolli AUR-i. See on nagu RubyGems või npm. Igaüks saab sinna üles laadida.

Menüüs _Paigalda_ on ka ühe klõpsuga paigaldajad levinud valikute jaoks, mis on seadistatud Omarchyga sobima: vaata [brauserid](18-browsers.md), [arendustööriistad](31-development-tools.md), [AI](32-ai.md), [ärirakendused ja teenused](22-commercial-apps-services.md), [veebirakendused](19-web-apps.md) ja [mängimine](23-gaming.md). Et puhastada välja tarkvara, millega Omarchy kaasa tuli, vaata [KKK-d](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy ei seadista Flatpaki kohe karbist võttes, sest peaaegu kõik on juba Archi või AUR-i pakett ja neid hoiab ajakohasena sama värskendus nagu ülejäänud süsteemigi. Kuid mõned rakendused tulevad ainult Flatpakina ja selle lisamiseks kulub üks käsk:

```
omarchy install flatpak
```

Pärast seda töötab `flatpak install` nagu igal pool mujal ning rakendused ilmuvad Omarchy menüüsse ja rakenduste ruudustikku kõigi teiste kõrvale. Omarchy enda värskendused neid ei puuduta, seega käivita aeg-ajalt ise `flatpak update`. NVIDIA GeForce NOW, mis asub jaotises _Paigalda > Mängud_, tuleb Flatpakina ja seadistab selle sinu eest.

## AppImages

AppImage on üks fail, mis ongi kogu rakendus. Midagi paigaldada pole: tee see käivitatavaks ja käivita see.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Kui see kurdab FUSE üle, käivita see lisatud valikuga `--appimage-extract-and-run` või paigalda puuduv osa käsuga `omarchy pkg add fuse2`.

Seda ei ole Omarchy menüüs ega rakenduste ruudustikus ning see värskendab ennast ise või ei värskenda üldse. Kui sama rakendus on AUR-is, on see tavaliselt parem tee.

## Rakenduse desinstallimine

Rakenduse eemaldamiseks on kiireim viis rakenduste ruudustik (`Super + Alt + Space`): tee rakendusel paremklõps või vali see ja vajuta `Delete`. See töötab olenemata sellest, kas see tuli paketist, Flatpakist või on üks sinu [veebirakendustest](19-web-apps.md).

Enamikul sellest, mida sa menüü _Paigalda_ kaudu paigaldad, on jaotises _Eemalda_ vastav kirje ning _Eemalda > Pakett_ tegeleb kõigega muuga. Rakenduse desinstallimine küsib sinu parooli ja annab sulle teada, kui see on eemaldatud.
