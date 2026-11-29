# Turvallisuus

Omarchy suhtautuu turvallisuuteen äärimmäisen vakavasti. Tämän on tarkoitus olla käyttöjärjestelmä, jolla voit tehdä _Oikeaa Työtä_ _Oikeassa Maailmassa_. Sellainen, jossa kannettavan tietokoneen katoaminen ei voi johtaa turvallisuushätään. Tässä siis, mitä teemme:

1. *Koko levyn salaus on oletuksena käytössä*: Tämä on tärkein askel tietojesi fyysisen suojauksen varmistamisessa. Jos tietokoneesi katoaa tai varastetaan, tiedot on salattu kokonaan tavallisella LUKS (Linux Unified Key Setup) -salauksella. Asennusohjelmassa voit jättää sen pois kertakäyttökoneissa (katso [Aloittaminen](02-getting-started.md)); salaamaton asennus ei sisällä tätä suojaa lainkaan, ja kuka tahansa, jolla levy on hallussaan, voi lukea sen.
2. *Palomuuri on oletuksena käytössä*: Kaikki saapuva liikenne on oletuksena estetty, muutamaa poikkeusta lukuun ottamatta: portti 53317 [LocalSend](https://localsend.org/) -palvelulle; DNS-kyselyt tietokoneen omaan nimipalvelimeen Docker bridge -osoitteessa (172.17.0.1), jotka hyväksytään niistä yksityisistä osoitealueista, jotka Docker antaa säiliöilleen; sekä multicast DNS (portti 5353), jonka avulla tulostimet ja muut verkkosi laitteet löytävät toisensa ja joka myös ilmoittaa tietokoneesi nimen siellä. Näiden lisäksi palomuuri säilyttää UFW:n vakiosallinnat ping-liikenteelle, osoitteen saamiselle reitittimeltäsi (DHCP) ja UPnP-etsinnälle. Jopa ssh on pois päältä, kunnes otat sen käyttöön kohdasta _Setup > Security > SSHD_, mikä valtuuttaa SSH-avaimesi, poistaa salasanakirjautumiset käytöstä ja vasta sitten avaa portin 22 (nopeusrajoitettuna raa'an voiman hyökkäyksiä vastaan). Lukitsemme jopa Docker-pääsyn [ufw-docker](https://github.com/chaifeng/ufw-docker) -määrityksellä, jotta säiliösi eivät vahingossa paljastu maailmalle.
3. *Archissa on aina uusimmat päivitykset*: Arch, taustalla oleva jakelu, jonka päälle Omarchy on rakennettu, on rolling-jakelu. Tämä tarkoittaa, että mikä tahansa missä tahansa paketissa havaittu ja korjattu tietoturvahaavoittuvuus on nopeasti asennettavissa komennolla `omarchy-update`. Siten käytät aina kaiken uusimpia ja turvallisimpia versioita.
4. *Omarchy ylläpitää omia pakettejaan ja peiliään*: Omarchy luottaa oletuksena vain paketteihin Archin omista core/extra/multilib-pakettivarastoista (ARM-koneissa Arch Linux ARM:n, plus Apple Siliconilla Asahi ALARM) ja omasta Omarchy Package Repository -pakettivarastostaan. Voit asentaa ohjelmistoja suoraan AUR:sta, mutta perusasennus ei tee niin — vain muutama valinnainen asennus, kuten kolmannen osapuolen selaimet, hakee AUR:sta.
5. *Cloudflare suojaa meitä DDoS-hyökkäyksiltä*: Omarchyn jakeluinfrastruktuuri — ISO:t, Omarchy-paketit, Arch-peili — on suojattu Cloudflaren mahtavan DDoS-suojan takana ja isännöity heidän CDN-verkossaan. Tämä takaa erinomaisen saatavuuden.

## Salasanojen vaihtaminen

Sinulla on salatussa asennuksessa kaksi salasanaa: se, joka avaa levyn lukituksen käynnistyksessä, ja se, jolla kirjaudut sisään ja käytät `sudo`-komentoa. Asennus tekee niistä samat. Omarchy-valikon _Update > Password_ vaihtaa molemmat kerralla, joten ne pysyvät samoina: se kysyy nykyisen levyn salasanan, sitten uuden, vaihtaa levyn salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä. Ilman levyn salausta se vaihtaa vain kirjautumissalasanasi. Jos vaihto keskeytyy, suorita _Update > Password_ uudelleen: se kysyy salasanaa, joka avaa levyn lukituksen nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanasi sen mukaiseksi. Vaihtaaksesi toisen salatun levyn salasanan suorita `omarchy-drive-password` päätteessä.

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle toiselle, sitä ei tarvitse asentaa uudelleen. Suorita Omarchy-valikosta _Remove > Factory Reset_, kirjoita vahvistukseksi `reset`, anna levyn salaus salasana, jos sitä kysytään, ja käynnistä uudelleen. Se pyyhkii jokaisen käyttäjätilin ja kaiken `/home`-hakemistossa, heittää pois kaikki asennuksen jälkeen tekemäsi paketit ja järjestelmämuutokset sekä tyhjentää koneen identiteetin — verkkoyhteydet, host-avaimet ja kaiken. Käynnistyksen jälkeen esiin tulee ensimmäisen käynnistyksen ohjattu asennus, valmiina uutta omistajaa varten syöttämään oman nimensä, salasanansa ja salaus salasanansa.

Se toimii palauttamalla asennusohjelman ottaman perustason tilannevedoksen, joten se on käytettävissä vain koneissa, jotka on asennettu Omarchy ISO:sta. Ja salaamattomalla levyllä palautus on poistoa eikä suojattua tyhjennystä, joten jos tiedot olivat arkaluonteisia, tee sen sijaan puhdas asennus.

## Salasanaton sudo

Joskus haluat `sudo`-komennon lopettavan kysymisen, useimmiten silloin, kun tekoälyagentti tekee puolestasi pitkän rupeaman järjestelmätyötä. _Setup > Security > Passwordless Sudo_ kysyy, kuinka kauan pääsy sallitaan: **15 minuuttia**, **1 tunti**, **1 päivä** tai **Pysyvästi**. Punainen varoituskuvake näkyy muiden valikkopalkin ilmaisimien vieressä, kun pääsy on aktiivinen. Napsauta sitä tai suorita komento uudelleen kytkeäksesi pääsyn pois päältä. Voit myös antaa oman minuuttimääräsi (1–1440) komennolla `omarchy-sudo-passwordless 30` tai käyttää komentoa `omarchy-sudo-passwordless permanent`.

Aikarajoitettu pääsy vanhenee automaattisesti, myös heti sen jälkeen, kun kone palautuu lepotilasta, joka ylitti määräajan. Tietokoneen uudelleenkäynnistys päättää sen etuajassa. Pysyvä pääsy säilyy uudelleenkäynnistysten yli ja pysyy käytössä, kunnes poistat sen käytöstä.

Omarchyn asetuspaketin päivittäminen tai poistaminen päättää kaikki väliaikaiset luvat ennen kuin niiden vanhenemistuki muuttuu. Jos komento ilmoittaa valtuutus- tai siivousvirheestä, korjaa se ennen kuin yrität ottaa käyttöön toista lupaa; virhe ei tarkoita, että salasanaton pääsy olisi pois käytöstä.

Ole tämän suhteen selvänäköinen: kun se on käytössä, mikä tahansa käyttäjänäsi ajettava voi tehdä mitä tahansa pääkäyttäjänä kysymättä. Se on koko idea, ja se on myös koko riski.

## Allekirjoitusavaimet

Kaikkien ISO-allekirjoitusten ja Omarchy-repon pakettien julkinen avain on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([vahvista osoitteessa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketti `omarchy/omarchy-keyring` sisältää tämän myös, ja sitä käytetään mahdollisten päivitysten saumattomaan käyttöönottoon.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä sen URL-osoitteeseen `.sig`, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
