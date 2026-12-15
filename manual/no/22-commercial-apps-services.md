# Kommersielle apper og tjenester

Omarchy er stort sett fokusert på å tilby gratis programvare med åpen kildekode, men det er ikke religiøst om det. Noen ganger er den beste løsningen et kommersielt tilbud, og det er helt greit. Her er noen av alternativene Omarchy tilbyr enkel installasjon for. De fleste ligger under _Install > Service_ i Omarchy-menyen (`Super + Space`).

## 1Password

Å oppbevare passordene dine i en passordbehandler er beste praksis. Dobbelt så viktig hvis du jobber med et team. Og [1Password](https://1password.com/) er en flott løsning, som også kommer med et kommandolinjeverktøy for å integrere nøkkeloppslag i skript.

Du starter 1Password med `Super + Shift + /`. Hvis den ikke er installert ennå, starter den hurtigtasten installasjonen først (du kan også bruke _Install > Service > 1Password_ fra Omarchy-menyen). Installasjonsprogrammet tar også med 1Password-verktøyet for kommandolinjen og setter opp 1Password-utvidelsen for Chrome og Chromium; start nettleseren på nytt for å laste den inn.

## Bitwarden

[Bitwarden](https://bitwarden.com/) er alternativet med åpen kildekode innen passordbehandlere, med et gratisnivå som dekker det meste av personlig bruk. Installer det med _Install > Service > Bitwarden_ fra Omarchy-menyen, som også tar med Bitwarden-verktøyet for kommandolinjen.

## Spotify

[Spotify](https://spotify.com/) er verdens mest populære strømmetjeneste for musikk. Omarchy leverer den som en [webapp](19-web-apps.md), som gir deg full spiller, medietaster og Spotify Connect, men ikke nedlastinger for frakoblet bruk. Start den med `Super + Shift + M`.

## Slack

[Slack](https://slack.com/) er der mange team gjør chattinga si, både internt i selskapet og med eksterne samarbeidspartnere. Installer det med _Install > Service > Slack_ fra Omarchy-menyen, så åpner det seg så snart det er klart.

## Notion

[Notion](https://www.notion.com/) er et arbeidsområde for notater, dokumenter og prosjekter. Installer skrivebordsappen med _Install > Service > Notion_ fra Omarchy-menyen.

## WeChat

[WeChat](https://www.wechat.com/) er meldingsappen det meste av Kina kjører på, for chatting, samtaler og å holde kontakten med alle som bor der. Installer Tencents offisielle Linux-klient med _Install > Service > WeChat_ fra Omarchy-menyen, så åpner den seg så snart den er klar. Den er bare tilgjengelig på x86-maskiner.

## Dropbox

[Dropbox](https://www.dropbox.com/) er en flott måte å synkronisere filer mellom maskiner på, samtidig som du tar vare på en sikkerhetskopi i skyen. For å sette det opp velger du _Install > Service > Dropbox_ fra Omarchy-menyen. Det legger til et Dropbox-ikon i topplinjen: klikk på det for å logge inn, og bruk deretter samme panel for å sjekke lagringsplassen din og åpne nylig synkroniserte filer.

## Tailscale

[Tailscale](https://tailscale.com/) er et mesh-VPN: det kobler alle datamaskinene og serverne dine sammen i ett privat nettverk, ditt tailnet, slik at de kan nå hverandre sikkert over internett. For å sette det opp velger du _Install > Service > Tailscale_ fra Omarchy-menyen.

Det får et [panel i topplinjen](09-the-top-bar.md#tailscale-and-dropbox), en webapp for administrasjonskonsollen og Taildrop for å sende filer mellom maskinene dine. Se [nettverk](36-networking.md).

## ONCE

[ONCE](https://once.com/) er 37signals' serie med programvare du kjøper én gang og kjører på din egen server, som Campfire-chattesystemet. Velg _Install > Service > ONCE_ fra Omarchy-menyen for å installere det, noe som aktiverer bakgrunnstjenesten og slipper deg inn i ONCE-terminalgrensesnittet for å ta det derfra.

## NordVPN

[NordVPN](https://nordvpn.com/) er en standard VPN-tjeneste som lar internettrafikken din komme ut i de fleste regioner rundt om i verden. For å sette det opp velger du _Install > Service > NordVPN_ fra Omarchy-menyen. Etter omstarten den ber om, kjører du `nordvpn login` for å autentisere deg.
