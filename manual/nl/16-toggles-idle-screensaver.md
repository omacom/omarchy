# Schakelaars, inactiviteit & de schermbeveiliging

Veel van wat je dagelijks verandert, is eigenlijk geen instelling. Het is een modus die je voor een uur aanzet en daarna weer uitzet: nachtlicht terwijl je laat doorwerkt, niet storen terwijl je presenteert, wakker blijven terwijl je ergens naar kijkt. Omarchy noemt die dingen toggles, en ze werken allemaal op dezelfde manier: een sneltoets, een menu-item en een commando, die allemaal dezelfde schakelaar bedienen.

Dit hoofdstuk behandelt ook wat er gebeurt als je wegloopt: de schermbeveiliging, de vergrendeling bij inactiviteit en het vergrendelscherm.

### Het toggle-menu

`Super + Ctrl + O` opent _Trigger > Toggle_ rechtstreeks, of je kunt ernaartoe navigeren vanuit het Omarchy-menu (`Super + Space`). Schakelaars voor hoe het bureaublad eruitziet, staan ernaast, onder _Appearance_.

Vanuit de terminal zijn dezelfde schakelaars `omarchy toggle <thing>`. Voer `omarchy toggle` op zichzelf uit om de hele groep te zien.

| Schakelaar | Sneltoets | Commando |
| ------ | ------ | ------- |
| Nachtlicht | — | `omarchy toggle nightlight` |
| Meldingen dempen | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Wakker blijven (geen vergrendeling bij inactiviteit) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Crashvastlegging | — | `omarchy toggle crash-capture` |
| Schermbeveiliging | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) thema-synchronisatie | — | `omarchy toggle theme sync` |
| Bovenbalk | `Super + Shift + Space` | `omarchy toggle bar` |
| Bureaublad in volledig scherm (geen balk, geen tussenruimtes) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animaties, vervaging en schaduwen | — | `omarchy toggle animations` |
| Touchpad | `Touchpad Toggle`-toets | `omarchy device touchpad` |
| Touchscreen | — | `omarchy device touchscreen` |
| Slaapstand | — | `omarchy toggle suspend` |
| Hybride GPU | — | `omarchy device gpu hybrid` |

De schakelaars voor touchpad, touchscreen en hybride GPU staan onder _Trigger > Hardware_ (`Super + Ctrl + H`) in plaats van onder Toggle, omdat ze alleen verschijnen als je die hardware ook echt hebt. Een touchpad of touchscreen dat je uitzet, blijft uit na een herstart.

_Appearance_ bevat de bovenbalk (onder _Menu Bar_) en animaties, plus een paar dingen die geen `omarchy toggle`-commando's zijn maar zich hetzelfde gedragen: batterijpercentage in de bovenbalk, de standaardindeling van werkruimtes, en onder _Windows_, tussenruimtes tussen vensters (`Super + Shift + Backspace`) en de vierkante beeldverhouding bij 1 venster (`Super + Ctrl + Backspace`).

Wanneer het bureaublad geen GPU heeft om mee te tekenen en in plaats daarvan op de CPU moet tekenen, zoals op Macs waarvan de GPU nog niet wordt ondersteund, in de meeste virtuele machines, of wanneer een grafisch stuurprogramma niet laadt, zet Omarchy animaties, vervaging en schaduwen voor die sessie uit en laat het je dat één keer weten met een melding. _Appearance > Animations On_ zet ze weer aan, en Omarchy onthoudt dat ook voor latere sessies.

Om een toggle vanuit een script te controleren, gebruik je `omarchy toggle enabled`, dat antwoordt met zijn exitcode:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

De meeste toggles zijn een vlagbestand onder `~/.local/state/omarchy/toggles/`. De vlaggen zijn genoemd naar de uit-stand (`screensaver-off`, `suspend-off`, `bar-off`), dus hun aanwezigheid betekent dat de functie is uitgeschakeld.

### Indicatoren in de bovenbalk

Wanneer een modus aanstaat, krijg je een klein pictogram in het midden van de bovenbalk naast de klok. Klik erop om de modus weer uit te zetten. Zie [indicatoren](09-the-top-bar.md#indicators) voor wat elk pictogram betekent en hoe je ze altijd zichtbaar houdt.

### Nachtlicht

Nachtlicht verwarmt het scherm naar 4000K, en als je het opnieuw schakelt, gaat het terug naar 6500K. Zet het om vanuit het toggle-menu (`Super + Ctrl + O`) of met `omarchy toggle nightlight`. Het wordt aangestuurd door een programma genaamd hyprsunset, dat de toggle voor je start als het nog niet draait.

Standaard blijft het scherm onaangeroerd tot je om warmte vraagt. Als je liever hebt dat het op de klok schakelt, open je _Setup > Config > Hyprsunset_ en vervang je het profiel door een tijdprofiel:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Start hyprsunset vervolgens bij het inloggen door `o.launch_on_start("hyprsunset")` toe te voegen aan `~/.config/hypr/autostart.lua`. Het paar 4000K/6500K dat de toggle gebruikt, ligt vast, dus _Setup > Config > Hyprsunset_ is ook waar je naartoe gaat als je een andere temperatuur wilt.

### Niet storen

`Super + Ctrl + Alt + ,` dempt meldingen, en de indicator met de doorgestreepte bel staat in de bovenbalk zolang het aanstaat. Er gaat niets verloren: gedempte meldingen worden tegengehouden, en `Super + Shift + Alt + ,` zet de laatste paar weer op het scherm. Zie [meldingen dempen](12-notices.md#silencing-notifications) voor wat er nog wel doorheen komt.

### Inactiviteit

Wanneer je de machine niet meer gebruikt, start de schermbeveiliging na tweeënhalve minuut en vergrendelt het scherm na vijf minuten. De tijden staan als een `idle`-blok op het hoogste niveau in `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Beide getallen zijn seconden geteld vanaf het moment dat je inactief werd, niet vanaf elkaar. Dus met de standaardwaarden neemt het vergrendelscherm het na vijf minuten over, of de schermbeveiliging nu heeft gedraaid of niet. Sla het bestand op en de shell pikt de nieuwe tijden meteen op.

Als je de schermbeveiliging wegdrukt vóór de vergrendelingsdeadline, telt dat als activiteit en wordt de geplande vergrendeling geannuleerd. Je wordt niet buitengesloten omdat je even naar je machine kijkt.

Om vergrendeling bij inactiviteit helemaal te stoppen, zet `Super + Ctrl + I` (of `omarchy toggle idle`) wakker blijven aan, en verschijnt de indicator met het koffiekopje in de bovenbalk. Dat is degene die je moet indrukken vóór een lange presentatie of een build die je wilt bekijken. Druk er opnieuw op om terug te gaan naar normaal. `omarchy toggle idle status` print de huidige status als JSON als je die vanuit een script nodig hebt.

Dit gaat over vergrendeling en de schermbeveiliging, niet over stroom. Slaapstand en winterslaap hebben hun eigen instellingen in [slaapstand van het systeem](37-system-sleep.md).

### De schermbeveiliging

Omarchy's schermbeveiliging is ASCII-art die door willekeurige teksteffecten loopt, één exemplaar per monitor. Elke toets, klik, scroll of muisbeweging sluit hem.

Je kunt hem op verzoek starten vanuit _System > Screensaver_ (`Super + Esc` opent het System-menu), wat hem forceert ook als je de schermbeveiliging bij inactiviteit hebt uitgezet. Hij heeft standaard geen eigen sneltoets.

`omarchy toggle screensaver` is wat de schermbeveiliging bij inactiviteit uitzet, als je liever rechtstreeks van werken naar vergrendeld gaat.

Het logo dat hij tekent, kun je zelf veranderen, onder _Appearance > Branding > Screensaver_. Upload een png of svg en Omarchy zet het om naar ASCII. Zie [branding](42-branding.md).

Die heet Terminal Effects, en het is de standaard, maar het is niet de enige. Kies _Medusa_ onder _Appearance > Screensaver_ voor doorschijnende kwallen die naar het licht zwemmen, in de kleuren van je thema. Als je er een kiest, wordt hij meteen getoond.

_Install_ onder de lijst voegt er een toe vanuit een git-repository (`omarchy screensaver install <url>`), en _Update_ en _Remove_ verschijnen zodra je er zelf een paar hebt. Of laat je agent er een vanaf nul maken: vraag om vliegende broodroosters, een sterrenveld, of wat je je ook maar met weemoed herinnert, en de omarchy-make-screensaver skill neemt het vanaf daar over. Een schermbeveiliging die iemand anders heeft gemaakt, is code die op je machine draait, net als een [plugin](46-shell-plugins.md), dus installeer alleen van mensen die je vertrouwt. Op een machine zonder GPU om mee te tekenen, zoals de meeste virtuele machines, toont Omarchy Terminal Effects, wat je ook hebt gekozen.

### Het vergrendelscherm

`Super + Ctrl + L` vergrendelt de machine. Dat voert het vergrendelscherm van de Omarchy-shell uit, zet het beeldscherm op zwart, zet je toetsenbordindeling terug naar de eerste zodat je je wachtwoord niet in het verkeerde alfabet typt, en vergrendelt onderweg ook 1Password, als je dat hebt draaien.

Het vergrendelscherm accepteert een wachtwoord, en het accepteert ook een vingerafdruk zodra je er een hebt ingesteld. Dat, en de andere manieren om te authenticeren, worden behandeld in [hardware-authenticatie](38-hardware-authentication.md).

`omarchy lock screen layout` kiest hoe het eruitziet: `field` voor alleen het wachtwoordveld, `clock` voor een grote klok erboven, `corner` voor een kleine klok in de hoek, of `splash` voor hetzelfde scherm dat je schijf ontgrendelt. `omarchy lock screen blur off` laat de achtergrond scherp, en `omarchy-shell lock preview` toont het resultaat zonder te vergrendelen. Sommige thema's brengen hun eigen vergrendelscherm mee, en dat van jou is terug wanneer je naar het volgende thema schakelt.
