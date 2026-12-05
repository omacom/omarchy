# Pääte

[Foot](https://codeberg.org/dnkl/foot) on Omarchyn oletuspääte. Se on nopea, kevyt ja toimii jopa vanhoilla tietokoneilla. Se ei kuitenkaan tue natiiveja välilehtiä tai jakoja.

Jos käytät Tmuxia, tämä ei ehkä haittaa, mutta jos et käytä, tuemme täysin myös _Alacrittya_, _Ghosttya_ ja _Kittyä_ vaihtoehtoina. Valitse suosikkisi Omarchy-valikon kohdasta _Install > Terminal_.

Uuden päätteen käynnistät näppäimillä `Super + Return`. (Tämä pikanäppäin osoittaa automaattisesti siihen päätteeseen, jonka olet asentanut kohdan _Install > Terminal_ kautta, ja voit vaihtaa asennettujen päätteiden välillä kohdassa _Setup > Defaults > Terminal_.)

## Tmux

Tmux tarjoaa yhdenmukaisen, ohjelmoitavan käyttöliittymän ruuduille, ikkunoille (eli välilehdille) ja jatkettaville istunnoille päätteestäsi riippumatta. Se toimii jopa etäisännillä, joten kun otat SSH-yhteyden palvelimeen, voit käyttää samaa lähestymistapaa.

`Super + Alt + Return` avaa Tmuxin uuteen päätteeseen. Ensimmäisellä kerralla se käynnistää istunnon nimeltä Work; koska Tmux on pysyvä prosessi, päätteen sulkeminen ei lopeta sitä, ja sama pikanäppäin vie sinut suoraan takaisin siihen. Paina `Ctrl + Space` (niin sanottu etuliitenäppäin) ja sitten `s` nähdäksesi kaikki aktiiviset istuntosi.

Omarchyn mukana tulee ergonomisesti optimoitu Tmux-määritys, jossa on paljon opeteltavia näppäinyhdistelmiä, joten pidä [lunttilappu käden ulottuvilla](07-hotkeys.md#tmux).

## Tmux-asettelufunktiot

Koska Tmux on ohjelmoitava, voimme luoda asetteluja funktioilla. Omarchyn mukana tulee neljä eri funktiota yleisiin kehittäjäasetteluihin.

`tdl [agent]` käynnistää kolmijakoisen, IDE:n kaltaisen käyttöliittymän, jossa editorisi on vasemmalla, valitsemasi tekoälyagentti oikealla (kuten `c` opencodelle tai `cx` Claudelle tai `codex` OpenAI:lle) ja sen jälkeen pääte alhaalla. Editori on se, mihin `$EDITOR` osoittaa, joten valitse ensin Neovim (tai toinen pääte-editori) kohdasta _Setup > Defaults > Editor_; Plain, uusien asennusten oletus, avautuu ruudun sijaan omaan ikkunaansa.

Joten `tdl c` käynnistäisi tämän (tai pelkkä `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Voit käynnistää myös toisen agentin komennolla `tdl c cx` (opencode + claude) (tai pelkällä `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Tarjolla on myös `tds`, joka käynnistää neljään osaan jaetun ruudun, jossa Neovim on vasemmalla ylhäällä, reaaliaikainen diff-seuranta oikealla ylhäällä, pääte vasemmalla alhaalla ja opencode oikealla alhaalla. Se vaatii Hunkin kohdasta _Install > CLI_ ja OpenCoden kohdasta _Install > AI > CLI_.

Voit myös käynnistää tämän asettelumäärityksen jokaiselle nykyisen hakemiston alihakemistolle komennolla `tdlm [agent]` ja siirtyä niiden välillä näppäimillä `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Lopuksi voit käynnistää agenttiparven komennolla `tsl [panes] [command]`. Joten `tsl 4 c` antaa sinulle neljään osaan jaetun ruudukon opencode-agentteja:

 ![tmux-tsl](images/tmux-tsl.webp)
