# Topeltkäivituse paigaldus

Saad paigaldada Omarchy ühele partitsioonile Windowsi või muude paigalduste kõrvale.

See paigaldusviis sisaldab partitsiooni jaoks vaikimisi ikkagi LUKS-krüptimist, nii et see ei erine tegelikult kogu ketta paigaldusest ja nõuab lihtsalt, et kettal oleks vaba ruumi.

## Ruumi tegemine Windowsis

Windowsi kõrvale paigaldamiseks kirjuta Start-menüüsse `disk management` ja vali suvand **Kõvaketta partitsioonide loomine ja vormindamine**.

 ![dual-boot-1](images/dual-boot-1.webp)

Leia sobiv partitsioon, tee sellel paremklõps ja vali **Kahanda köidet**.

![dual-boot-2](images/dual-boot-2.webp)

 Sisesta maht, mille võrra soovid köidet kahandada. Pane tähele, et see jääb sinu tulevase Omarchy paigalduse suuruseks koos alglaadimispartitsiooniga.

 ![dual-boot-3](images/dual-boot-3.webp)

Kui oled valmis, peaksid nägema midagi sellist, kus 50GB osa on koht, kuhu me selles näites Omarchy paigaldame.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy paigaldamine

Omarchy paigaldusprotsess on tegelikult sama mis tavaliselt. Pärast ketta valimist pakutakse sulle suvandit **Paigaldus vabale ruumile**. Vali see suvand, et vältida kogu ketta puhtaks pühkimist.

 ![dual-boot-5](images/dual-boot-5.webp)

Kinnita, et kõik näeb hea välja, ja oota nagu tavaliselt, kuni paigaldus lõpeb.
 ![dual-boot-6](images/dual-boot-6.webp)

## Muude paigalduste lisamine alglaadurisse

Kui Omarchy paigalduse lõpetad, märkad, et nüüd on vaikimisi alglaadur Limine. Selle abil saad Limine'ile lisada ka suvandeid oma muude paigalduste, näiteks Windowsi jaoks.

Muude operatsioonisüsteemide lisamiseks käivita `limine-scan` ja järgi juhiseid, et lisada soovitud kanded oma Limine'i konfiguratsiooni. Alglaadimismenüü jääb vaikimisi peidetuks ja käivitab Omarchy ühe sekundi pärast. Windowsi või mõne muu kande valimiseks vajuta kohe, kui Limine käivitub, suvalist klahvi; kui menüü ilmub, vali nooleklahvide abil kanne ja vajuta Enter. Kui Omarchy käivitub enne, kui jõuad klahvi vajutada, tee taaskäivitus ja proovi uuesti.

## Bitlocker

Oluline on märkida, et see paigaldusviis ei ühildu Bitlockeriga, kuna see krüptib kogu ketta, mitte ainult partitsiooni. Kui näed veateadet, et Bitlocker on lubatud, käivita Windows, mine **Seaded -> Privaatsus ja turvalisus -> Seadme krüptimine** ja lülita Bitlocker välja. Ketta dekrüptimine võib võtta veidi aega.

 ![dual-boot-7](images/dual-boot-7.webp)

## Windowsi uuesti paigaldamine

Kui see arvuti tarniti koos Windowsiga, on selle tootevõti salvestatud püsivarasse. Käivita selle kuvamiseks `omarchy windows key`, et saaksid Windowsi uuesti aktiveerida, kui selle kunagi sellesse masinasse uuesti paigaldad.
