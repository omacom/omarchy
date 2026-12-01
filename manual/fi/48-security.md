# Turvallisuus

Omarchy ottaa turvallisuuden erittäin vakavasti. Tämän on tarkoitus olla käyttöjärjestelmä, jota voit käyttää _Oikean Työn_ tekemiseen _Oikeassa Maailmassa_. Sellainen, jossa kannettavan tietokoneen katoaminen ei voi johtaa turvallisuuskriisiin. Teemme siis näin:

1. *Koko levyn salaus on aina käytössä*: Tämä on tärkein askel tietojesi fyysisessä suojaamisessa. Jos tietokoneesi katoaa tai varastetaan, tiedot ovat täysin salattuja tavallisella LUKS (Linux Unified Key Setup) -salauksella.
2. *Palomuuri on oletuksena käytössä*: Kaikki sisään tuleva liikenne estetään oletuksena, muutamia poikkeuksia lukuun ottamatta: portti 53317 [LocalSend](https://localsend.org/)-palvelulle; DNS-kyselyt tietokoneen omaan nimipalvelimeen Docker bridge -osoitteessa (172.17.0.1), jotka hyväksytään niiltä yksityisiltä osoitealueilta, jotka Docker antaa konteilleen; ja multicast DNS (portti 5353), jonka avulla tulostimet ja muut verkkosi laitteet löytävät toisensa ja joka myös ilmoittaa tietokoneesi nimen siellä. Näiden lisäksi palomuuri säilyttää UFW:n tavanomaiset sallivuudet pingille, osoitteen saamiselle reitittimeltäsi (DHCP) ja UPnP-havaitsemiselle. Jopa ssh on pois päältä, kunnes otat sen käyttöön kohdasta _Setup > Security > SSHD_, joka valtuuttaa SSH-avaimesi, poistaa salasanakirjautumiset käytöstä ja vasta sitten avaa portin 22 (nopeusrajoitettuna raakaa voimaa käyttäviä hyökkäyksiä vastaan). Lukitsemme jopa Docker-käytön [ufw-docker](https://github.com/chaifeng/ufw-docker)-asetuksilla, jotta konttisi eivät vahingossa paljastu maailmalle.
3. *Archissa on aina uusimmat päivitykset*: Arch, perusjakelu, jolle Omarchy on rakennettu, on jatkuvasti päivittyvä jakelu. Se tarkoittaa, että jokainen tietoturva-aukko, joka löydetään ja korjataan missä tahansa paketissa, on nopeasti asennettavissa komennolla `omarchy-update`. Siten käytät aina kaikesta uusimpia, turvallisimpia versioita.
4. *Omarchy ylläpitää omia pakettejaan ja peiliään*: Omarchy luottaa oletuksena vain paketteihin Archin omista core/extra/multilib-ohjelmistovarastoista (ARM-koneilla Arch Linux ARM:n ohjelmistovarastoista) ja omasta Omarchy Package Repository -pakettivarastostaan. Voit asentaa ohjelmistoja suoraan AUR:sta, mutta perusasennus ei tee niin — vain muutamat valinnaiset asennukset, kuten kolmannen osapuolen selaimet, hakevat paketteja AUR:sta.
5. *Cloudflare suojaa meitä DDoS-hyökkäyksiltä*: Omarchyn jakeluinfrastruktuuri — ISO-levykuvat, Omarchy-paketit, Arch-peili — on suojattu Cloudflaren mahtavan DDoS-kilven takana ja ylläpidetty heidän CDN-verkossaan. Tämä tarjoaa erinomaisen saatavuuden.

## Salasanojesi vaihtaminen

Salatulla asennuksella sinulla on kaksi salasanaa: se, joka avaa levyn salauksen käynnistyksessä, ja se, jolla kirjaudut sisään ja käytät `sudo`-komentoa. Asennus tekee niistä samat. Omarchy-valikon _Update > Password_ vaihtaa molemmat kerralla, joten ne pysyvät samoina: se kysyy nykyistä levyn salasanaa, sitten uutta salasanaa, vaihtaa levyn salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä. Ilman levyn salausta se vaihtaa vain kirjautumissalasanasi. Jos vaihto keskeytyy, suorita _Update > Password_ uudelleen: se kysyy salasanaa, joka avaa levyn salauksen nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanasi siksi. Jos haluat vaihtaa toisen salatun levyn salasanan, suorita päätteessä `omarchy-drive-password`.

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle muulle, sinun ei tarvitse asentaa sitä uudelleen. Suorita Omarchy-valikosta _Remove > Factory Reset_, kirjoita `reset` vahvistaaksesi, syötä levyn salaus salasana, jos sitä kysytään, ja käynnistä kone uudelleen. Se pyyhkii jokaisen käyttäjätilin ja kaiken hakemistossa `/home`, heittää pois kaikki asennuksen jälkeen tekemäsi paketit ja järjestelmämuutokset ja tyhjentää koneen identiteetin — verkkoyhteydet, isäntäavaimet ja kaiken. Käynnistyksen jälkeen esiin tulee ensimmäisen käynnistyksen asennusvelho, valmiina uutta omistajaa varten syöttämään oman nimensä, salasanansa ja salaus salasanansa.

Se toimii palauttamalla asennusohjelman ottaman perusvedoksen, joten se on käytettävissä vain koneilla, jotka on asennettu Omarchy ISO -levykuvasta. Ja levyllä, joka on asennettu ilman salausta, kuten vanhemmat asennusohjelmat sallivat, nollaus on poistamista eikä turvallista tyhjennystä, joten jos tiedot olivat arkaluonteisia, tee sen sijaan puhdas asennus.

## Salasanaton sudo

Joskus haluat `sudo`-komennon lopettavan kysymisen, useimmiten silloin, kun AI-agentti tekee puolestasi pitkän rupeaman järjestelmätyötä. _Setup > Security > Passwordless Sudo_ kysyy, kuinka pitkäksi aikaa käyttö sallitaan: **15 minuuttia**, **1 tunti**, **1 päivä** tai **Pysyvästi**. Punainen varoituskuvake näkyy muiden valikkopalkin ilmaisimien vieressä, kun käyttö on aktiivinen. Napsauta sitä tai suorita komento uudelleen kytkeäksesi käytön pois päältä. Voit myös antaa oman minuuttimääräsi (1–1440) komennolla `omarchy-sudo-passwordless 30` tai käyttää komentoa `omarchy-sudo-passwordless permanent`.

Ajastettu käyttö vanhenee automaattisesti, myös heti sen jälkeen, kun kone palaa keskeytystilasta, joka ylitti määräajan. Tietokoneen uudelleenkäynnistys päättää sen ennenaikaisesti. Pysyvä käyttö säilyy uudelleenkäynnistysten yli ja pysyy käytössä, kunnes poistat sen käytöstä.

Omarchyn asetuspaketin päivittäminen tai poistaminen päättää jokaisen tilapäisen myönnön ennen kuin sen vanhenemistuki muuttuu. Jos komento ilmoittaa valtuutus- tai siivousvirheestä, korjaa se ennen kuin yrität ottaa käyttöön toista myöntöä; virhe ei tarkoita, että salasanaton käyttö olisi pois päältä.

Ole tämän suhteen selvänäköinen: kun se on päällä, mikä tahansa käyttäjänäsi käynnissä oleva voi tehdä mitä tahansa root-käyttäjänä ilman, että kysytään. Se on koko tarkoitus, ja se on myös koko riski.

## Salasanaton kirjautuminen

Joissakin koneissa on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levyn salasanaa: etäkone, kotipalvelin tai kone, jonka olet luovuttanut agentille. _Setup > Security > Passwordless Login_ sijoittaa levyn salauksen avaavan avaimen käynnistyskuvaan, joten kone käynnistyy suoraan työpöydällesi, **Seuraavaksi käynnistykseksi**, **Seuraaviksi 3 käynnistykseksi** tai **Aina**. Myös unesta herääminen lakkaa kysymästä salasanaasi. Suorita se uudelleen kytkeäksesi sen pois päältä, mikä poistaa avaimen levyltä.

Kun se on päällä, salaus ei enää suojaa konetta siltä, joka sen vie: avain kulkee sen mukana. Pidä sitä päällä vain niin kauan kuin tarvitset sitä.

## Allekirjoitusavaimet

Kaikkien ISO-allekirjoitusten ja Omarchy repo -paketin julkinen avain on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([tarkista openpgp.orgissa](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Myös paketti `omarchy/omarchy-keyring` sisältää tämän, ja sitä käytetään mahdollisten päivitysten saumattomaan käyttöönottoon.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä sen URL-osoitteeseen `.sig`, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
