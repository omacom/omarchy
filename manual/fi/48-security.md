# Turvallisuus

Omarchy suhtautuu turvallisuuteen erittäin vakavasti. Tämän on tarkoitus olla käyttöjärjestelmä, jolla voit tehdä _Oikeaa Työtä_ _Oikeassa Maailmassa_. Jossa kannettavan tietokoneen menettäminen ei voi johtaa turvallisuushätätilanteeseen. Tässä on siis, mitä teemme:

1. *Koko levyn salaus on aina käytössä*: Tämä on tärkein askel tietojesi fyysisen suojauksen turvaamisessa. Jos tietokoneesi katoaa tai varastetaan, tiedot on täysin salattu tavallisella LUKS (Linux Unified Key Setup) -salauksella.
2. *Palomuuri on oletusarvoisesti käytössä*: Kaikki sisään tuleva liikenne estetään oletusarvoisesti, muutamin poikkeuksin: portti 53317 [LocalSend](https://localsend.org/)-sovellukselle; DNS-kyselyt tietokoneen omalle nimenselvittäjälle Docker-sillan osoitteessa (172.17.0.1), jotka hyväksytään yksityisiltä osoitealueilta, jotka Docker antaa säiliöilleen; ja multicast DNS (portti 5353), jonka avulla tulostimet ja muut verkkosi laitteet löytävät toisensa ja joka myös ilmoittaa tietokoneesi nimen siellä. Näiden lisäksi palomuuri säilyttää UFW:n vakio-oikeudet pingille, osoitteen saamiselle reitittimeltäsi (DHCP) ja UPnP-havainnoinnille. Jopa ssh on pois päältä, kunnes otat sen käyttöön kohdassa _Setup > Security > SSHD_, mikä valtuuttaa SSH-avaimesi, poistaa salasanakirjautumiset käytöstä ja vasta sitten avaa portin 22 (nopeusrajoitettu raakaa voimaa käyttävien hyökkäysten varalta). Lukitsemme jopa Dockerin käytön [ufw-docker](https://github.com/chaifeng/ufw-docker) -määrityksellä estääksemme säiliöitäsi paljastumasta vahingossa maailmalle.
3. *Archissa on aina uusimmat päivitykset*: Arch, taustalla oleva jakelu, jonka päälle Omarchy on rakennettu, on rolling-jakelu. Tämä tarkoittaa, että mikä tahansa tietoturva-aukko, joka löydetään ja korjataan missä tahansa paketissa, on nopeasti asennettavissa komennolla `omarchy-update`. Näin käytät aina kaiken uusimpia, turvallisimpia versioita.
4. *Omarchy ylläpitää omia pakettejaan ja peiliään*: Omarchy luottaa oletusarvoisesti vain Archin omien core/extra/multilib-pakettivarastojen paketteihin (ARM-koneissa Arch Linux ARM:n paketteihin) ja omaan Omarchy-pakettivarastoonsa. Voit asentaa ohjelmistoja suoraan AUR:sta, mutta perusasennus ei sitä tee — vain muutamat valinnaiset asennukset, kuten kolmannen osapuolen selaimet, hakevat AUR:sta.
5. *Cloudflare suojaa meitä DDoS-hyökkäyksiltä*: Omarchyn jakeluinfrastruktuuri — ISO:t, Omarchy-paketit, Arch-peili — on suojattu Cloudflaren mahtavan DDoS-kilven takana ja isännöity heidän CDN:llään. Tämä tarjoaa erinomaisen saatavuuden.

## Salasanojesi vaihtaminen

Salatussa asennuksessa sinulla on kaksi salasanaa: se, joka avaa aseman lukituksen käynnistyksessä, ja se, jolla kirjaudut sisään ja käytät `sudo`a. Määritys tekee niistä samat. _Update > Password_ Omarchy-valikossa vaihtaa molemmat kerralla, joten ne pysyvät samoina: se kysyy nykyistä aseman salasanaa, sitten uutta salasanaa, vaihtaa aseman salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä. Ilman aseman salausta se vaihtaa vain kirjautumissalasanasi. Jos vaihto keskeytyy, suorita _Update > Password_ uudelleen: se kysyy salasanaa, joka avaa aseman lukituksen nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanasi siihen. Vaihtaaksesi toisen salatun aseman salasanan, suorita `omarchy-drive-password` terminaalissa.

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle toiselle, sinun ei tarvitse asentaa sitä uudelleen. Suorita Omarchy-valikossa _Remove > Factory Reset_, kirjoita vahvistukseksi `reset`, syötä aseman salaus salasana, jos sitä pyydetään, ja käynnistä uudelleen. Se pyyhkii jokaisen käyttäjätilin ja kaiken hakemistossa `/home`, heittää pois kaikki asennuksen jälkeen tekemäsi paketit ja järjestelmämuutokset ja tyhjentää koneen identiteetin — verkkoyhteydet, isäntäavaimet ja kaiken. Käynnistyksen jälkeen esiin tulee ensimmäisen käynnistyksen ohjattu asennus, valmiina uutta omistajaa varten syöttämään oman nimensä ja salasanan, joka myös avaa aseman lukituksen, jos se on salattu.

Se toimii palauttamalla asennusohjelman ottaman perusvedoksen, joten se on käytettävissä vain koneissa, jotka on asennettu Omarchy ISO:sta. Ja ilman salausta asennetulla asemalla, kuten vanhemmat asennusohjelmat sallivat, palautus on poistoa eikä turvallista tyhjennystä, joten jos tiedot olivat arkaluonteisia, tee sen sijaan uusi asennus.

## Salasanaton sudo

Joskus haluat `sudo`n lakkaavan kysymästä, useimmiten silloin, kun tekoälyagentti tekee pitkän pätkän järjestelmätyötä puolestasi. _Setup > Security > Passwordless Sudo_ kysyy, kuinka pitkäksi aikaa käyttöoikeus sallitaan: **15 minuuttia**, **1 tunti**, **1 päivä** tai **pysyvästi**. Punainen varoituskuvake näkyy muiden valikkopalkin ilmaisimien vieressä, kun käyttöoikeus on aktiivinen. Napsauta sitä tai suorita komento uudelleen kytkeäksesi käyttöoikeuden pois päältä. Voit myös antaa oman minuuttimääräsi (1–1440) komennolla `omarchy-sudo-passwordless 30` tai käyttää komentoa `omarchy-sudo-passwordless permanent`.

Aikarajoitettu käyttöoikeus vanhenee automaattisesti, myös heti sen jälkeen, kun laite palautuu lepotilasta, joka ylitti määräajan. Tietokoneen uudelleenkäynnistys päättää sen ennenaikaisesti. Pysyvä käyttöoikeus säilyy uudelleenkäynnistysten yli ja pysyy käytössä, kunnes poistat sen käytöstä.

Omarchyn asetuspaketin päivittäminen tai poistaminen päättää minkä tahansa väliaikaisen käyttöoikeuden ennen kuin sen vanhenemistuki muuttuu. Jos komento ilmoittaa valtuutus- tai siivousvirheestä, korjaa se ennen kuin yrität ottaa käyttöön toista käyttöoikeutta; virhe ei tarkoita, että salasanaton käyttöoikeus olisi pois käytöstä.

Ole tästä selvillä: kun se on päällä, mikä tahansa käyttäjänäsi käynnissä oleva voi tehdä mitä tahansa root-käyttäjänä ilman, että sitä kysytään. Se on koko tarkoitus, ja se on myös koko riski.

## Salasanaton kirjautuminen

Joidenkin koneiden on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levyn salasanaa: etäkone, kotipalvelin tai kone, jonka olet luovuttanut agentille. _Setup > Security > Passwordless Login_ asettaa käynnistyskuvaan avaimen, joka avaa levyn lukituksen, joten kone käynnistyy suoraan työpöydällesi **seuraavan käynnistyksen**, **seuraavien 3 käynnistyksen** ajaksi tai **aina**. Herääminen lepotilasta lakkaa myös kysymästä salasanaasi. Suorita se uudelleen kytkeäksesi sen pois päältä, mikä poistaa avaimen levyltä.

Kun se on päällä, salaus ei enää suojaa konetta siltä, joka sen vie: avain kulkee sen mukana. Pidä sitä päällä vain niin kauan kuin tarvitset sitä.

## Allekirjoitusavaimet

Kaikkien ISO-allekirjoitusten ja Omarchy-pakettivaraston pakettien julkinen avain on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([tarkista osoitteessa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring`-paketti sisältää tämän myös, ja sitä käytetään mahdollisten päivitysten saumattomaan käyttöönottoon.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä sen URL-osoitteeseen `.sig`, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
