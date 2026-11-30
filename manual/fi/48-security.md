# Turvallisuus

Omarchy suhtautuu turvallisuuteen äärimmäisen vakavasti. Tämän on tarkoitus olla käyttöjärjestelmä, jolla voit tehdä _oikeaa työtä_ _oikeassa maailmassa_. Jossa kannettavan kadottaminen ei voi johtaa turvallisuushätätilaan. Näin me sen hoidamme:

1. *Koko levyn salaus on aina päällä*: Tämä on tärkein askel tietojesi fyysisessä suojaamisessa. Jos tietokoneesi katoaa tai varastetaan, tiedot on salattu kokonaan tavallisella LUKS-salauksella (Linux Unified Key Setup).
2. *Palomuuri on oletuksena käytössä*: Kaikki saapuva liikenne on oletuksena estetty muutamaa poikkeusta lukuun ottamatta: portti 53317 [LocalSendille](https://localsend.org/); DNS-kyselyt tietokoneen omalle nimipalvelimelle Docker-sillan osoitteessa (172.17.0.1), jotka hyväksytään niistä yksityisistä osoitealueista, jotka Docker antaa säiliöilleen; sekä monilähetys-DNS (portti 5353), jonka avulla tulostimet ja muut verkkosi laitteet löytävät toisensa ja joka myös ilmoittaa tietokoneesi nimen siellä. Näiden lisäksi palomuuri säilyttää UFW:n tavalliset sallitut käytöt pingille, osoitteen saamiselle reitittimeltäsi (DHCP) ja UPnP-havainnoinnille. Jopa ssh on pois päältä, kunnes otat sen käyttöön kohdasta _Setup > Security > SSHD_, mikä valtuuttaa SSH-avaimesi, poistaa salasanakirjautumiset käytöstä ja vasta sitten avaa portin 22 (nopeusrajoitettuna raa'an voiman hyökkäyksiä vastaan). Lukitsemme jopa Docker-käytön [ufw-docker](https://github.com/chaifeng/ufw-docker)-asetuksilla, jotta säiliösi eivät vahingossa paljastu maailmalle.
3. *Archissa on aina uusimmat päivitykset*: Arch, jakelu, jolle Omarchy on rakennettu, on jatkuvasti päivittyvä jakelu. Tämä tarkoittaa, että jokainen löydetty ja korjattu tietoturva-aukko missä tahansa paketissa on nopeasti asennettavissa komennolla `omarchy-update`. Näin käytät aina kaiken uusimpia ja turvallisimpia versioita.
4. *Omarchy ylläpitää omia pakettejaan ja peiliään*: Omarchy turvautuu oletuksena vain paketteihin Archin omista core/extra/multilib-pakettivarastoista (ARM-koneissa Arch Linux ARM:n, sekä Apple Siliconilla Asahi ALARM) ja omasta Omarchy Package Repositorystaan. Voit asentaa ohjelmistoja suoraan AUR:sta, mutta perusasennus ei tee niin — vain muutama valinnainen asennus, kuten kolmannen osapuolen selaimet, hakee AUR:sta.
5. *Cloudflare suojaa meitä DDoS-hyökkäyksiltä*: Omarchyn jakeluinfrastruktuuri — ISO:t, Omarchy-paketit, Arch-peili — on suojattu Cloudflaren mahtavan DDoS-kilven takana ja isännöity heidän CDN:llään. Tämä takaa erinomaisen saatavuuden.

## Salasanojen vaihtaminen

Salatussa asennuksessa sinulla on kaksi salasanaa: se, joka avaa aseman lukituksen käynnistyksessä, ja se, jolla kirjaudut sisään ja käytät `sudoa`. Asennus tekee niistä samat. Omarchy-valikon _Update > Password_ vaihtaa molemmat kerralla, joten ne pysyvät samoina: se kysyy nykyistä aseman salasanaa, sitten uutta, vaihtaa aseman salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä. Ilman aseman salausta se vaihtaa vain kirjautumissalasanasi. Jos vaihto keskeytyy, suorita _Update > Password_ uudelleen: se kysyy salasanaa, joka avaa aseman nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanasi siksi. Vaihda toisen salatun aseman salasana suorittamalla päätteessä `omarchy-drive-password`.

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle muulle, sinun ei tarvitse asentaa sitä uudelleen. Suorita Omarchy-valikossa _Remove > Factory Reset_, kirjoita vahvistukseksi `reset`, syötä aseman salaus salasana, jos sitä kysytään, ja käynnistä uudelleen. Se pyyhkii jokaisen käyttäjätilin ja kaiken hakemistossa `/home`, heittää pois kaikki asennuksen jälkeen tekemäsi paketit ja järjestelmämuutokset sekä tyhjentää koneen identiteetin — verkkoyhteydet, isäntäavaimet ja kaiken. Käynnistyksen jälkeen esiin nousee ensimmäisen käynnistyksen ohjattu asennus, valmiina uutta omistajaansa varten syöttämään oman nimensä, salasanansa ja salaus salasanansa.

Se toimii palauttamalla asennusohjelman ottaman perusvedoksen, joten se on käytettävissä vain koneissa, jotka on asennettu Omarchy ISO:lta. Ja asemalla, joka on asennettu ilman salausta, kuten vanhemmat asennusohjelmat sallivat, nollaus on poistamista eikä turvallista pyyhintää, joten jos tiedot olivat arkaluonteisia, tee sen sijaan uusi asennus.

## Salasanaton sudo

Joskus haluat `sudon` lakkaavan kysymästä, useimmiten silloin, kun tekoälyagentti tekee puolestasi pitkän rupeaman järjestelmätyötä. _Setup > Security > Passwordless Sudo_ kysyy, kuinka kauan käyttöoikeus sallitaan: **15 minuuttia**, **1 tunti**, **1 päivä** tai **pysyvästi**. Punainen varoituskuvake näkyy muiden valikkopalkin ilmaisimien vieressä, kun käyttöoikeus on aktiivinen. Napsauta sitä tai suorita komento uudelleen kytkeäksesi käyttöoikeuden pois päältä. Voit myös antaa oman minuuttimääräsi (1–1440) komennolla `omarchy-sudo-passwordless 30` tai käyttää komentoa `omarchy-sudo-passwordless permanent`.

Ajastettu käyttöoikeus vanhenee automaattisesti, myös heti sen jälkeen, kun laite palautuu määräajan ylittäneestä keskeytystilasta. Tietokoneen uudelleenkäynnistys päättää sen ennenaikaisesti. Pysyvä käyttöoikeus säilyy uudelleenkäynnistysten yli ja pysyy käytössä, kunnes poistat sen käytöstä.

Omarchyn asetuspaketin päivittäminen tai poistaminen päättää kaikki väliaikaiset myönnöt ennen kuin niiden vanhenemistuki muuttuu. Jos komento ilmoittaa valtuutus- tai siivousvirheestä, korjaa se ennen kuin yrität ottaa käyttöön toista myöntöä; virhe ei tarkoita, että salasanaton käyttöoikeus olisi pois päältä.

Katso tätä silmät auki: kun se on päällä, kaikki käyttäjänäsi ajettava voi tehdä rootina mitä tahansa ilman, että sitä kysytään. Se on koko idea, ja se on myös koko riski.

## Salasanaton kirjautuminen

Joidenkin koneiden on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levyn salasanaa: etäkoneen, kotipalvelimen tai koneen, jonka olet luovuttanut agentille. _Setup > Security > Passwordless Login_ asettaa käynnistyskuvaan avaimen, joka avaa levyn lukituksen, joten kone käynnistyy suoraan työpöydällesi **seuraavan käynnistyksen**, **seuraavien 3 käynnistyksen** ajan tai **aina**. Herääminen lepotilasta lakkaa myös kysymästä salasanaasi. Suorita se uudelleen kytkeäksesi sen pois päältä, mikä poistaa avaimen levyltä.

Kun se on päällä, salaus ei enää suojaa konetta siltä, joka sen vie: avain kulkee sen mukana. Pidä se päällä vain niin kauan kuin tarvitset sitä.

## Allekirjoitusavaimet

Kaikkien ISO-allekirjoitusten ja Omarchy-pakettivarastopakettien julkinen avain on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([tarkista osoitteessa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketti `omarchy/omarchy-keyring` sisältää tämän myös, ja sitä käytetään mahdollisten päivitysten saumattomaan käyttöönottoon.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä sen URL-osoitteeseen `.sig`, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
