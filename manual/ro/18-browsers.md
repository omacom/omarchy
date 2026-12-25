# Browsere

Omarchy vine cu [Google Chrome](https://www.google.com/chrome/) ca browser implicit. `Super + Shift + Return` (sau `Super + Shift + B`) îl deschide, iar `Super + Shift + Alt + B` deschide o fereastră privată. Are o temă care se potrivește cu restul sistemului tău și în el rulează fiecare [aplicație web](19-web-apps.md).

![Google Chrome în tema Omarchy, afișând omarchy.org](images/browsers-chrome.webp)

Chrome se deschide direct într-o fereastră de browser: nu există ecran de întâmpinare sau solicitare de autentificare, statisticile de utilizare și rapoartele de blocare nu sunt trimise către Google, iar solicitările privind confidențialitatea publicității sunt dezactivate. Te poți conecta în continuare la contul tău Google din butonul de profil oricând vrei sincronizare.

Dacă Chrome nu e pe gustul tău, nu ești blocat cu el. În meniul Omarchy, sub _Install > Browser_, găsești [Chromium](https://www.chromium.org/) (varianta open-source simplă din care este făcut Chrome), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) și [Ladybird](https://ladybird.org/) (Edge doar pe mașinile x86). Alege unul, iar Omarchy îl instalează, îl configurează cu setări implicite rezonabile și îi aplică tema ta curentă.

## Cum faci unul implicit

Instalarea unui browser nu îl promovează. Ca să schimbi, mergi la _Setup > Defaults > Browser_ și alege unul. Cel implicit curent este marcat cu o bifă, iar dacă alegi un browser pe care nu îl ai încă, îl instalează mai întâi.

Din terminal este:

```bash
omarchy default browser firefox
```

Rulează-l fără niciun argument și îți spune care este cel implicit curent. Asta setează browserul implicit pentru întregul sistem, așa că nu doar tastele rapide Omarchy țin cont de alegere. Orice deschide un link, de la o aplicație de chat la o comandă din terminal, ajunge în browserul pe care l-ai ales.

## Copy URL și Download Video

Browserele din familia Chromium (Chromium însuși, Chrome, Edge, Brave și Brave Origin) vin cu trei extensii Omarchy: două care ies din browser și ajung în restul sistemului tău și una care pune ordine în WhatsApp.

**Copy URL** pune adresa filei curente în clipboard cu `Alt + Shift + L`. Este mai rapid decât să dai clic în bara de adrese și să copiezi, iar pentru că trece prin clipboard-ul sistemului, nu prin cel al browserului, primești o notificare Omarchy care confirmă, iar URL-ul este disponibil imediat în [istoricul clipboard-ului](11-unified-clipboard-history.md) și în orice altă aplicație. Există și un buton în bara de instrumente, dacă preferi să dai clic.

**Download Video** preia videoclipul redat pe pagina la care te uiți cu `Alt + Shift + D`. Îi transmite URL-ul lui [yt-dlp](https://github.com/yt-dlp/yt-dlp), așa că funcționează pe mult mai multe decât YouTube, iar descărcarea ajunge în `~/Videos`. O notificare urmărește descărcarea cu numele și dimensiunea ei și redă videoclipul când dai clic pe ea la final. Dacă descărcarea eșuează, spune de ce și oferă să încerce din nou. Setează `OMARCHY_YTDLP_DIR` dacă ai prefera ca fișierele să ajungă în altă parte. Vezi [FAQ](51-faq.md) pentru unde se pun variabilele de mediu.

Ambele extensii vorbesc cu Omarchy printr-un mic ajutor care este instalat pentru tine odată cu browserul. Aceasta este piesa care permite ca videoclipul unei pagini web să ajungă în directorul tău personal și ca un URL să ajungă în istoricul clipboard-ului tău, lucru pe care o extensie normală nu îl poate face singură.

**WhatsApp Slim** face ca WhatsApp Web să urmeze tema sistemului tău și îi restrânge lista de conversații când fereastra este îngustă.

Acestea sunt doar pentru familia Chromium. Firefox și Zen nu le primesc.

## Firefox și Zen

Firefox și Zen sunt o familie diferită, așa că primesc un tratament diferit: Omarchy le configurează cu setări implicite rezonabile și le comută în modul nativ Wayland (Wayland este sistemul de afișare pe care rulează Omarchy), pe care îl vrei pentru scalarea fracționară și derularea lină cu trackpad-ul.

Nu primesc extensiile Chromium de mai sus și nu sunt tematizate de Omarchy, așa că acele părți ale experienței rămân să le configurezi tu.

## Ladybird

Ladybird este un browser scris de la zero, cu motorul său propriu, nu cu cel al Chromium sau Firefox. Este încă în alpha, așa că așteaptă-te la site-uri care nu funcționează încă, iar Omarchy îl instalează așa cum vine: fără extensii, fără temă, fără politici. Nu are nici fereastră privată, așa că `Super + Shift + Alt + B` îl deschide cu un profil temporar care este șters când îl închizi. [Aplicațiile web](19-web-apps.md) continuă să ruleze în Chrome sau Chromium.

## Cum elimini unul din nou

Oricare dintre aceste browsere, inclusiv Chrome, poate fi scos din nou de sub _Remove > Browser_. Linkurile ajung apoi în Chrome sau Chromium, dacă celălalt este încă instalat.
