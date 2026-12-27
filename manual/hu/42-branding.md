# Márkajelzés

A képernyővédő és a Névjegy képernyő is az Omarchy logót mutatja, szöveges karakterekből rajzolva. Lecserélheted a céged logójára, a saját alkotásodra vagy néhány szóra. Mindkettő az Omarchy menü (`Super + Space`) _Megjelenés > Márkajelzés_ pontja alatt módosítható.

### Képernyővédő

A képernyővédő logóját a _Megjelenés > Márkajelzés > Képernyővédő_ alatt módosíthatod. Ez egy ASCII logó, tehát közvetlenül szerkesztheted a szöveget, de megadhatsz neki egy png vagy svg képet is, és az Omarchy átalakítja azt ASCII-vé. Elég menőn néz ki.

![A képernyővédő, ahogy szöveges karakterekkel animálja az Omarchy logót](images/branding-screensaver.webp)

Három bejegyzés található abban a menüben:

- **Szöveg szerkesztése** megnyitja a `~/.config/omarchy/branding/screensaver.txt` fájlt a szerkesztődben. Írj vagy illessz be, amit csak szeretnél: ASCII alkotást, a nevedet, egy csúnya szót. Ments és lépj ki, a képernyővédő pedig azonnal elindul, hogy megnézhesd.
- **Beállítás képből** megnyit egy fájlválasztót egy png vagy svg fájlhoz, átalakítja ASCII-vé, és megmutatja az eredményt. Az egyértelmű sziluettel rendelkező logók sokkal jobban működnek, mint a fotók.
- **Alapértelmezett visszaállítása** visszateszi az Omarchy logót.

### Névjegy képernyő

Ugyanez a három lehetőség érhető el a _Megjelenés > Márkajelzés > Névjegy_ alatt az Omarchy menüből megnyitható _Névjegy_ képernyőhöz, és pontosan ugyanúgy működnek. A fájl a `~/.config/omarchy/branding/about.txt`, és a Névjegy ablak minden módosítás után felugrik. A Névjegy grafikája kisebb méretre van átalakítva, mint a képernyővédőé, mivel egy ablakba kell beleférnie ahelyett, hogy kitöltené a kijelződet.

Amíg az ablak nyitva van, néhány másodpercenként egy élénk fehér fénysáv söpör végig a grafikán. A saját grafikád is megkapja ezt, feltéve, hogy minden karaktere egy oszlop széles, ami mindenre igaz, amit a _Beállítás képből_ hoz létre. Az emojikból vagy dupla szélességű karakterekből épülő grafika mozdulatlan marad, és a képernyő is az marad, ha saját fastfetch konfigurációt tartasz meg. Ez szándékos, nem hiba.

![A Névjegy képernyő az Omarchy logóval a hardver- és szoftveradatok mellett](images/branding-about.webp)

### Képek átalakítása saját kezűleg

Mindkét _Beállítás képből_ lehetőség egyszerűen az `omarchy transcode ascii` parancsot hívja meg, amelyet közvetlenül is futtathatsz, ha kézben akarod tartani az átalakítást:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Elfogad egy `--width` és egy `--height` értéket termináloszlopokban és -sorokban, egy `--mode` értéket, amely vagy `braille` (az alapértelmezett, és sokkal finomabb), vagy `block`, egy `--threshold` százalékot annak eldöntésére, hogy mely képpontok számítanak a logó részének, valamint egy `--invert` kapcsolót arra az esetre, ha a logód világos sötét háttéren. Ha egy átalakítás egy masszává válik, általában a küszöbérték az a tekerőgomb, amelyen állítani kell.

### Szavak logó helyett

Az `omarchy ascii` Delta Corps Priest 1 betűtípussal rajzol szöveget, azzal a FIGlet betűtípussal, amellyel maga az Omarchy szóvédjegy is készült, így a képernyővédő mondhat valamit ahelyett, hogy képet mutatna:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Argumentumként veszi át a szöveget, vagy csővezetékből olvassa be, ha nem adsz meg egyet sem. A betűtípus csak betűket és szóközöket tartalmaz, számjegyeket és írásjeleket nem, így minden más kimarad, és a parancs megmondja, mely karaktereket hagyta ki.
