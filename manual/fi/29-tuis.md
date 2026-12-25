# Päätesovellukset

TUI (terminal user interface) on koko näytön sovellus, joka toimii päätteessä ja jota käytetään näppäimistöltä. Omarchy nojaa niihin, koska ne ovat nopeita, ne noudattavat teemaasi ja ne toimivat samalla tavalla SSH:n yli. Nämä tulevat asennettuina.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) on hurmaava vaihtoehto esimerkiksi GitHub Desktop -sovellukselle, ja se toimii päätteen sisällä.

Voit käynnistää sen suoraan menemällä mihin tahansa Gitin hallinnoimaan hakemistoon ja suorittamalla `lazygit`. Tai voit käynnistää sen [Neovimin](30-neovim.md) sisällä, jossa se käynnistetään näppäimillä `Space G G`.

Hypit eri paneelien välillä näppäimellä `Tab`. Files-paneelissa valitset tiedostoja valmisteluun näppäimellä `Space`, ja sitten voit luoda uuden commitin näppäimellä `c`. Näet kaikki käytettävissä olevat komennot näppäimellä `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) on kaunis resurssienhallinta, joka näyttää muistin, CPU:n, levyn ja verkon käytön. Se myös luettelee kaikki aktiiviset prosessit ja antaa sinun hallita niitä.

Omarchy kutsuu sitä nimellä Activity Monitor (Task Manager, jos tulet Windowsista), ja käynnistät sen sovelluskäynnistimestä tai painamalla `Super + Shift + T`. Se avautuu kelluvana ikkunana, jonka voit laatoittaa näppäimillä `Super + T`.

## Herdr

[Herdr](https://herdr.dev) on päätteen työtilojen hallinta, joka on tehty koodaus[agenttien](32-ai.md) ajamiseen. Se tarjoaa työtiloja, välilehtiä ja paneeleja ja pitää ne kaikki käynnissä pysyvässä istunnossa, josta voit irrottautua ja johon voit palata myöhemmin, aivan kuten [Tmux](25-terminal.md#tmux).

Käynnistät sen (tai liityt uudelleen olemassa olevaan istuntoosi) sovelluskäynnistimestä tai näppäimillä `Super + Ctrl + Return`. Omarchy toimittaa Herdr-kokoonpanon, joka peilaa sen Tmux-kokoonpanoa, joten prefix-näppäin on täälläkin `Ctrl + Space`. Voit selata kaikkia pikanäppäimiä näppäimillä `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) näyttää järjestelmätiedot, kuten kernelin version, käyttöajan, teeman, CPU:n, muistin ja paljon muuta. Se on suositun neofetch-työkalun seuraaja.

Omarchy on pakannut tämän Omarchy-valikon kohtaan _Järjestelmä > Tietoja_ (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) on retro päätemusiikkisoitin, joka on saanut inspiraationsa Winamp 2.x:stä, täydennettynä sisäänrakennetuilla radiokanavilla lo-fi-biittejä varten. Käynnistä se näppäimillä `Super + Shift + Alt + M` tai Omarchy-valikosta kohdasta _Sovellukset_. Paina `?` nähdäksesi täydellisen näppäinluettelon.

## Entä Wi-Fi ja Bluetooth?

Et löydä TUI:ita Wi-Fille ja Bluetoothille. Ne työt kuuluvat [yläpalkin](09-the-top-bar.md#the-panels) paneeleille. Napsauta Wi-Fi-kuvaketta yläpalkissa (tai paina `Super + Ctrl + N`) nähdäksesi verkot ja yhdistääksesi niihin, ja napsauta Bluetooth-kuvaketta (tai paina `Super + Ctrl + B`) laitteiden parittamista ja yhdistämistä varten. Katso lisätietoja kohdasta [verkko](36-networking.md).

## Omien lisääminen

Mikä tahansa pääteohjelma voi saada täyden sovelluskohtelun. Siirry Omarchy-valikossa (`Super + Space`) kohtaan _Asenna > TUI_, anna sille nimi, käynnistyskomento, ikkunatyyli ja kuvake, ja se näkyy sovelluskäynnistimessä kuten mikä tahansa muu sovellus. Voit poistaa sen uudelleen kohdasta _Poista > TUI_.
