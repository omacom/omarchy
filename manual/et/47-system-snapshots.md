# Süsteemi hetktõmmised

Loome hetktõmmised automaatselt iga Omarchy värskenduse korral, kuid kui tahad luua oma, saad kasutada käsku `omarchy-snapshot create`.

Kuidas hetktõmmis käivitada ja taastada, sõltub alglaadurist, millega sinu masin käivitub. Uued UEFI installid kasutavad systemd-booti; vanemad installid, BIOS-iga masinad ja Inteli Macid kasutavad Limine'i. `omarchy-boot-backend` ütleb sulle, kumb sul on. Vanem install läheb systemd-bootile üle, kui käivitad _Setup > Security > Secure Boot_ (vt [Turvaline alglaadimine](48-security.md#secure-boot)). Seda üleminekut ei saa tagasi pöörata ja see kustutab enne seda tehtud hetktõmmised, seega veendu esmalt, et sul pole ühtegi neist vaja.

## systemd-bootiga

Vali Omarchy menüüst _System > Snapshots_ ja vali hetktõmmis, millesse tahad käivituda. Masin taaskäivitub sellesse üheks korraks. Või hoia masina käivitumise ajal all klahvi Space, et näha alglaadimismenüüd, kus iga hetktõmmis on loetletud uusimast alustades koos selle Omarchy versiooni ja kuupäevaga.

Hetktõmmis käivitub peal oleva ajutise kihiga, nii et saad seda tavapäraselt kasutada, kuid kõik, mida muudad, on järgmisel taaskäivitamisel kadunud. Selle säilitamiseks tee see oma süsteemiks: klõpsa teavitust, mis ilmub sisselogimisel, vali _System > Snapshots > Restore This Snapshot_ või käivita `omarchy-snapshot restore`. Taastamine toimub masina taaskäivitumise ajal. Süsteem, nagu see enne oli, jääb alglaadimismenüüsse kirjena _Before restore_ ja `omarchy-snapshot restore backup` paneb selle tagasi.

Terminalist:

- `omarchy-snapshot list` loetleb hetktõmmised, millesse saad käivituda;
- `omarchy-snapshot boot 12` taaskäivitub üheks korraks hetktõmmisesse 12;
- `omarchy-snapshot restore 12` teeb hetktõmmisest 12 järgmisel taaskäivitamisel süsteemi ja `omarchy-snapshot restore --cancel` lubab sul enne seda taaskäivitust meelt muuta.

## Limine'iga

Hetktõmmise käivitamiseks ja taastamiseks valid selle Limine'i alglaadurist. Alglaadimismenüü jääb vaikimisi peidetuks, seega vajuta selle kuvamiseks kohe, kui Limine käivitub, ükskõik millist klahvi.

Vali sellelt ekraanilt kuupäeva ja versiooni põhjal hetktõmmis, millesse tahad käivituda. Hetktõmmise tegemise ajal kehtinud Omarchy versiooni näeb vasakus alanurgas.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Kui oled sisse jõudnud, ilmub teavitus, mis annab sulle teada, et oled käivitatavas hetktõmmises, ja kui sellel klõpsad, algab taastamisprotsess. Teise võimalusena saad kasutada käsku `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## Mida taastamine hõlmab

Taastamine toob tagasi sinu juurfailisüsteemi, kuid mitte sinu `/home`. Nii sobib see katkise süsteemivärskenduse tagasipööramiseks, kuid mitte kaotatud isiklike failide taastamiseks.

See tähendab ka, et sinu kataloog `~/.config` jääb samaks, nagu on. Nii et kui lähed tagasi teegi või rakenduse varasemale versioonile, mis salvestab konfiguratsioonifaile uues vormingus, pead selle käsitsi korda ajama.

Sama kehtib Omarchy enda arvestuse kohta, millised migratsioonid on juba käivitatud: see asub sinu kodukataloogis, nii et see elab taastamise üle. Migratsioonid, mis käivitati pärast hetktõmmise tegemist, jäävad tehtuks märgituks, kuigi nende juurfailisüsteemis tehtud muudatused on tagasi pööratud, ja järgmine `omarchy update` ei käivita neid uuesti. Nii et kui värskendad pärast taastamist uuesti ja miski, mille varasem värskendus oli seadistanud, on endiselt puudu, on see tõenäoline põhjus.
