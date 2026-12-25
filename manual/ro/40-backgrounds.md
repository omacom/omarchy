# Fundaluri

Fiecare temă vine cu propriul set de fundaluri. Apasă `Super + Ctrl + W` ca să alegi dintre cele pentru tema ta curentă. O temă care nu are fundaluri proprii primește unul desenat din culorile ei: sigla Omarchy în culoarea de accent a temei, pe culoarea ei de fundal.

## Adăugarea propriilor fundaluri

Fundalurile suplimentare sunt păstrate pentru fiecare temă în parte, așa că unul adăugat de tine apare doar împreună cu tema la care l-ai adăugat. Ca să adaugi unul:

1. Accesează _Aspect > Fundal > Instalare_ în meniul Omarchy (`Super + Space`). Astfel se deschide folderul în care sunt stocate fundalurile pentru tema ta curentă.
2. Apasă `Super + Shift + F` ca să pornești un alt manager de fișiere, găsește-ți fundalul și copiază-l acolo.
3. Apasă `Super + Ctrl + W`, iar el va fi inclus printre opțiuni.

Adăugarea unui fundal propriu la o temă care nu avea niciunul înlocuiește fundalul desenat cu sigla.

Poți găsi o colecție uriașă de fundaluri tari, alese cu grijă, în [dharmx/walls](https://github.com/dharmx/walls).

## Fundaluri video

Fundalurile pot fi și videoclipuri, nu doar imagini statice. Pune un fișier `mp4`, `m4v`, `mov`, `webm`, `mkv` sau `avi` în același folder și va apărea alături de imagini.

Videoclipurile sunt redate de motorul de fundaluri OWE. Acesta decodează videoclipul o singură dată pentru toate monitoarele, îi redă sunetul prin ieșirea audio implicită și oprește redarea ori de câte ori nimeni nu îl poate vedea. Un fundal video consumă totuși mult mai multă energie decât unul static.

Ecranul de blocare afișează un cadru static al unui fundal video, la fel cum afișează un cadru static al unui GIF animat.

## Introduceri și bucle

O temă îi poate oferi unui fundal static două tipuri de videoclip însoțitor. Niciunul dintre ele nu apare în selectorul de fundaluri.

| | Introducere | Buclă |
| --- | --- | --- |
| Ce este | Un videoclip scurt care se redă o singură dată, apoi revine la imaginea statică | O versiune discretă a aceleiași imagini, care continuă să se miște și este afișată în locul celei statice |
| Fișier pentru `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Când se redă | La pornire, când treci la o temă cu acel fundal selectat și când alegi acel fundal. Nu și când reîmprospătezi o temă. | Tot timpul, după introducere, dacă există una. Pe baterie, în locul ei se afișează imaginea statică, iar bucla revine imediat ce conectezi alimentarea. |

Alegerea opțiunii _Aspect > Animații dezactivate_ oprește atât introducerile, cât și buclele, iar Omarchy face asta în mod implicit într-o mașină virtuală. Ca să oprești doar introducerile, rulează `omarchy theme bg intro toggle`.
