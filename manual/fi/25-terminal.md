# Pääte

Pääte on paikka, johon kirjoitat komennot, ja Omarchyssä käytät sitä paljon. Käynnistät uuden päätteen näppäimillä `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) on Omarchyn oletuspääte. Se on nopea, kevyt ja yhteensopiva vanhojenkin tietokoneiden kanssa. Se ei kuitenkaan tue natiiveja välilehtiä tai jakoja.

Jos käytät [Tmuxia](#tmux), tämä ei välttämättä haittaa, mutta jos et käytä, Omarchy tukee täysin myös vaihtoehtoina _Alacrittyä_, _Ghosttyä_ ja _Kittyä_. Valitse mieleisesi Omarchy-valikon kohdasta _Install > Terminal_. `Super + Return` osoittaa automaattisesti siihen päätteeseen, jonka olet asentanut tätä kautta, ja voit vaihtaa asennettujen päätteiden välillä kohdasta _Setup > Defaults > Terminal_.

## Tmux

Tmux jakaa yhden päätteen ruutuihin ja ikkunoihin (eli välilehtiin) ja pitää ne käynnissä istunnossa senkin jälkeen, kun suljet päätteen. Se toimii samalla tavalla päätteestä riippumatta ja myös etäisänteillä, joten kun otat SSH-yhteyden palvelimeen, voit käyttää samaa lähestymistapaa.

`Super + Alt + Return` avaa Tmuxin uuteen päätteeseen. Ensimmäisellä kerralla se käynnistää istunnon nimeltä Work. Tuon päätteen sulkeminen ei lopeta istuntoa, ja sama pikanäppäin pudottaa sinut suoraan takaisin siihen.

Useimmat Tmux-pikanäppäimet alkavat etuliitenäppäimellä: paina `Ctrl + Space`, päästä irti ja paina sitten seuraavaa näppäintä. Esimerkiksi `Ctrl + Space` ja sitten `s` näyttää kaikki aktiiviset istuntosi.

Omarchyn mukana tulee ergonomisesti optimoitu Tmux-määritys, jossa on paljon opeteltavia pikanäppäimiä, joten pidä [pikalista käden ulottuvilla](10-hotkeys.md#tmux) (`Super + Alt + K` näyttää sen näytöllä).

## Tmux-asettelufunktiot

Koska Tmux on ohjelmoitavissa, yksi komento voi rakentaa kokonaisen asettelun. Omarchyn mukana tulee neljä funktiota yleisille kehittäjäasetteluille. Aja ne Tmux-istunnon sisällä. Lyhyt luettelo on kohdassa [shell-funktiot](28-shell-functions.md#dev-layouts).

`tdl [agent]` käynnistää kolmijakoisen, IDE:n kaltaisen käyttöliittymän, jossa editorisi on vasemmalla, valitsemasi [AI-agentti](32-ai.md) on oikealla (kuten `c` opencodelle tai `cx` Claudelle tai `codex` OpenAI:lle) ja sitten pääte alhaalla.

Editori on se, mihin `$EDITOR` osoittaa, joten valitse ensin Neovim (tai toinen pääte-editori) kohdasta _Setup > Defaults > Editor_. Plain, uusien asennusten oletus, avautuu omaan ikkunaansa ruudun sijaan.

Esimerkiksi `tdl c` käynnistäisi tämän (tai pelkkä `ic`):

![tdl-asettelu: editori vasemmalla, agentti oikealla ja pääte alareunassa](images/tmux-tdl.webp)

Voit myös käynnistää toisen agentin komennolla `tdl c cx` (opencode + claude) (tai pelkkä `icx`):

![tdl-asettelu kahdella agentilla pinottuna oikealla](images/tmux-tdl2.webp)

Tarjolla on myös `tds`, joka käynnistää neljän ruudun neliön Neovimin kanssa ylhäällä vasemmalla, live-diff-seuraajan ylhäällä oikealla, päätteen alhaalla vasemmalla ja opencoden alhaalla oikealla. Se vaatii Hunkin kohdasta _Install > CLI_ ja OpenCoden kohdasta _Install > AI > CLI_.

Voit myös käynnistää tämän asettelumäärityksen jokaiselle nykyisen hakemiston alihakemistolle komennolla `tdlm [agent]` ja siirtyä niiden välillä näppäimillä `Alt + 1/2/3/4/5/...`:

![tdlm-asettelu yhdellä tmux-ikkunalla per projektikansio](images/tmux-tdlm.webp)

Lopuksi voit käynnistää agenttiparven komennolla `tsl [panes] [command]`. Esimerkiksi `tsl 4 c` antaa sinulle neljän opencode-agentin ruudukon:

![tsl-asettelu neljällä agentilla ruudukossa](images/tmux-tsl.webp)
