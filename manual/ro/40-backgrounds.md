# Fundaluri

Fiecare temă vine cu propriul set de fundaluri. Apasă `Super + Ctrl + W` ca să alegi dintre cele pentru tema ta curentă. O temă fără fundaluri proprii primește unul desenat din culorile ei: sigla Omarchy în culoarea de accent a temei, pe culoarea ei de fundal.

## Adăugarea propriilor fundaluri

Fundalurile suplimentare sunt păstrate per temă, așa că unul pe care îl adaugi apare doar împreună cu tema la care l-ai adăugat. Ca să adaugi unul:

1. Mergi la _Install > Style > Background_ în meniul Omarchy (`Super + Space`). Se deschide folderul în care sunt stocate fundalurile pentru tema ta curentă.
2. Apasă `Super + Shift + F` ca să pornești alt manager de fișiere, găsește fundalul tău și copiază-l acolo.
3. Apasă `Super + Ctrl + W` și va fi inclus între opțiuni.

Dacă adaugi un fundal propriu la o temă care nu avea niciunul, acesta înlocuiește fundalul desenat cu sigla.

Poți găsi o colecție uriașă de fundaluri grozave, alese cu grijă, în [dharmx/walls](https://github.com/dharmx/walls).

## Fundaluri video

Fundalurile pot fi și videoclipuri, nu doar imagini statice. Lasă un fișier `mp4`, `m4v`, `mov`, `webm`, `mkv` sau `avi` în același folder și va apărea alături de imagini.

Videoclipurile sunt redate de motorul de fundaluri OWE. Acesta decodează videoclipul o singură dată pentru toate monitoarele, redă sunetul prin ieșirea audio implicită și oprește redarea ori de câte ori nu îl poate vedea nimic. Un fundal video costă în continuare mult mai multă energie decât unul static.

Ecranul de blocare arată un cadru static dintr-un fundal video, la fel cum arată un cadru static dintr-un GIF animat.

## Intro-uri și bucle

O temă poate oferi unui fundal static două tipuri de videoclipuri însoțitoare. Niciunul nu apare în selectorul de fundaluri.

| | Intro | Buclă |
| --- | --- | --- |
| Ce este | Un videoclip scurt care se redă o singură dată, apoi revine la imaginea statică | O versiune discretă a aceleiași imagini, care se mișcă încontinuu, afișată în locul imaginii statice |
| Fișier pentru `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Când se redă | La pornire, când treci la o temă cu acel fundal selectat și când alegi acel fundal. Nu și când reîmprospătezi o temă. | Tot timpul, după intro, dacă există unul. Pe baterie, în schimb este afișată imaginea statică, iar bucla revine odată ce îl conectezi la priză. |

Alegerea opțiunii _Appearance > Animations Off_ dezactivează atât intro-urile, cât și buclele, iar Omarchy face acest lucru implicit într-o mașină virtuală. Ca să dezactivezi doar intro-urile, rulează `omarchy theme bg intro toggle`.
