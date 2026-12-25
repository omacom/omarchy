# Schakelaars, inactiviteit en de schermbeveiliging

Veel van wat je dagelijks verandert, is eigenlijk geen instelling. Het is een modus die je voor een uur aanzet en daarna weer uit: nachtlicht als je laat doorwerkt, niet storen als je presenteert, wakker blijven als je iets kijkt. Omarchy noemt die dingen schakelaars, en ze werken allemaal op dezelfde manier: een sneltoets, een menu-item en een opdracht, die allemaal dezelfde schakelaar omzetten.

Dit hoofdstuk behandelt ook wat er gebeurt als je wegloopt: de schermbeveiliging, de vergrendeling bij inactiviteit en het vergrendelscherm.

### Het schakelaarsmenu

`Super + Ctrl + O` opent rechtstreeks _Trigger > Toggle_, of je loopt ernaartoe vanuit het Omarchy-menu (`Super + Space`). Schakelaars voor hoe de desktop eruitziet, zitten ernaast, onder _Appearance_.

In de terminal zijn diezelfde schakelaars `omarchy toggle <thing>`. Voer `omarchy toggle` op zichzelf uit om de hele groep te zien.

| Schakelaar | Sneltoets | Opdracht |
| ------ | ------ | ------- |
| Nachtlicht | — | `omarchy toggle nightlight` |
| Meldingen dempen | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Wakker blijven (geen vergrendeling bij inactiviteit) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Crashvastlegging | — | `omarchy toggle crash-capture` |
| Schermbeveiliging | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) themasynchronisatie | — | `omarchy toggle theme sync` |
| Bovenbalk | `Super + Shift + Space` | `omarchy toggle bar` |
| Volledig scherm desktop (geen balk, geen tussenruimtes) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animaties, vervaging en schaduwen | — | `omarchy toggle animations` |
| Touchpad | `Touchpad Toggle` key | `omarchy device touchpad` |
| Aanraakscherm | — | `omarchy device touchscreen` |
| Pauzeren | — | `omarchy toggle suspend` |
| Hybride GPU | — | `omarchy device gpu hybrid` |

De schakelaars voor touchpad, aanraakscherm en hybride GPU staan onder _Trigger > Hardware_ (`Super + Ctrl + H`) en niet onder Toggle, omdat ze alleen verschijnen als je die hardware ook echt hebt. Een touchpad of aanraakscherm dat je uitzet, blijft uit na een herstart.

_Appearance_ bevat de bovenbalk (onder _Menu Bar_) en animaties, plus een paar dingen die geen `omarchy toggle`-opdrachten zijn maar zich hetzelfde gedragen: het batterijpercentage in de bovenbalk, de standaardindeling van werkruimtes, en onder _Windows_ de tussenruimtes tussen vensters (`Super + Shift + Backspace`) en de vierkante verhouding voor 1 venster (`Super + Ctrl + Backspace`).

Als de desktop geen GPU heeft om mee te tekenen en in plaats daarvan op de CPU moet tekenen, zoals op Macs waarvan de GPU nog niet wordt ondersteund, in de meeste virtuele machines, of als een grafisch stuurprogramma niet laadt, zet Omarchy animaties, vervaging en schaduwen voor die sessie uit en laat je dat één keer weten met een melding. Met _Appearance > Animations On_ haal je ze terug, en Omarchy onthoudt dat ook voor latere sessies.

Om een schakelaar vanuit een script te controleren, gebruik je `omarchy toggle enabled`, dat antwoordt met zijn exitcode:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

De meeste schakelaars zijn een vlagbestand onder `~/.local/state/omarchy/toggles/`. De vlaggen zijn genoemd naar de uit-stand (`screensaver-off`, `suspend-off`, `bar-off`), dus als ze aanwezig zijn, betekent dat dat de functie is uitgeschakeld.

### Indicatoren in de bovenbalk

Als een modus aanstaat, krijg je een klein symbool in het midden van de bovenbalk naast de klok. Klik erop om de modus weer uit te zetten. Zie [indicatoren](09-the-top-bar.md#indicators) voor wat elk symbool betekent en hoe je ze altijd zichtbaar houdt.

### Nachtlicht

Nachtlicht verwarmt het scherm tot 4000K, en als je het opnieuw omzet, gaat het terug naar 6500K. Zet het om vanuit het schakelaarsmenu (`Super + Ctrl + O`) of met `omarchy toggle nightlight`. Het wordt aangestuurd door een programma genaamd hyprsunset, dat de schakelaar voor je start als het nog niet draait.

Standaard blijft het scherm onaangeroerd tot je om warmte vraagt. Als je liever hebt dat het op de klok schakelt, open je _Setup > Config > Hyprsunset_ en vervang je het profiel door een tijdprofiel:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Start hyprsunset vervolgens bij het inloggen door `o.launch_on_start("hyprsunset")` toe te voegen aan `~/.config/hypr/autostart.lua`. Het paar 4000K/6500K dat de schakelaar gebruikt, ligt vast, dus _Setup > Config > Hyprsunset_ is ook de plek waar je moet zijn als je een andere temperatuur wilt.

### Niet storen

`Super + Ctrl + Alt + ,` dempt meldingen, en de indicator met de doorgestreepte bel staat in de bovenbalk zolang het aanstaat. Er gaat niets verloren: gedempte meldingen worden achtergehouden, en `Super + Shift + Alt + ,` zet de laatste paar weer op het scherm. Zie [meldingen dempen](12-notices.md#silencing-notifications) voor wat er nog wel doorheen komt.

### Inactiviteit

Als je de machine niet meer gebruikt, start de schermbeveiliging na tweeënhalve minuut en vergrendelt het scherm na vijf minuten. De tijden staan in een `idle`-blok op het hoogste niveau in `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Beide getallen zijn seconden geteld vanaf het moment dat je inactief werd, niet vanaf elkaar. Met de standaardwaarden neemt het vergrendelscherm het dus na vijf minuten over, of de schermbeveiliging nu heeft gedraaid of niet. Sla het bestand op en de shell pikt de nieuwe tijden meteen op.

Als je de schermbeveiliging wegdoet vóór de vergrendelingsdeadline, telt dat als activiteit en wordt de wachtende vergrendeling geannuleerd. Je wordt niet buitengesloten omdat je even naar je machine kijkt.

Om vergrendelen bij inactiviteit helemaal te stoppen, zet `Super + Ctrl + I` (of `omarchy toggle idle`) wakker blijven aan, en verschijnt de indicator met het koffiekopje in de bovenbalk. Die moet je hebben vóór een lange presentatie of een build die je wilt volgen. Druk er nog een keer op om terug te gaan naar normaal. `omarchy toggle idle status` print de huidige status als JSON als je die vanuit een script nodig hebt.

Dit gaat over vergrendelen en de schermbeveiliging, niet over energie. Pauzeren en winterslaap hebben hun eigen instellingen in [systeemslaap](37-system-sleep.md).

### De schermbeveiliging

De schermbeveiliging van Omarchy is ASCII-art die door willekeurige teksteffecten loopt, één exemplaar per monitor. Elke toets, klik, scroll of muisbeweging sluit hem.

Je kunt hem op verzoek starten vanuit _System > Screensaver_ (`Super + Esc` opent het System-menu), wat hem forceert zelfs als je de schermbeveiliging bij inactiviteit hebt uitgezet. Standaard heeft hij geen eigen sneltoets.

`omarchy toggle screensaver` is wat die bij inactiviteit uitzet, als je liever rechtstreeks van werken naar vergrendeld gaat.

Het logo dat hij tekent, kun je zelf veranderen, onder _Appearance > Branding > Screensaver_. Upload een png of svg en Omarchy zet die om naar ASCII. Zie [huisstijl](42-branding.md).

Die heet Terminal Effects, en het is de standaard, maar het is niet de enige. Kies _Medusa_ onder _Appearance > Screensaver_ voor doorschijnende kwallen die naar het licht zwemmen, in de kleuren van je thema. Als je er een kiest, zie je hem meteen.

_Install_ onder de lijst voegt er een toe vanuit een git-repository (`omarchy screensaver install <url>`), en _Update_ en _Remove_ verschijnen zodra je er zelf een paar hebt. Of laat je agent er een vanaf nul maken: vraag om vliegende broodroosters, een sterrenveld, of wat je je ook maar met plezier herinnert, en de omarchy-make-screensaver skill neemt het vanaf daar over. Een schermbeveiliging die iemand anders heeft gemaakt, is code die op jouw machine draait, zoals een [plugin](46-shell-plugins.md), dus installeer alleen van mensen die je vertrouwt. Op een machine zonder GPU om mee te tekenen, zoals de meeste virtuele machines, toont Omarchy Terminal Effects, wat je ook hebt gekozen.

### Het vergrendelscherm

`Super + Ctrl + L` vergrendelt de machine. Dat start het vergrendelscherm vanuit de Omarchy-shell, maakt het scherm leeg, zet je toetsenbordindeling terug naar de eerste zodat je je wachtwoord niet in het verkeerde alfabet typt, en vergrendelt, als je het hebt draaien, onderweg 1Password.

Het vergrendelscherm accepteert een wachtwoord, en het accepteert ook een vingerafdruk zodra je er een hebt ingesteld. Dat, en de andere manieren om te authenticeren, worden behandeld in [hardware-authenticatie](38-hardware-authentication.md).
