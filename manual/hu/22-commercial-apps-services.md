# Kereskedelmi alkalmazások és szolgáltatások

Az Omarchy többnyire ingyenes, nyílt forráskódú szoftverek biztosítására összpontosít, de nem vallásos ebben a kérdésben. Néha a legjobb megoldás egy kereskedelmi ajánlat, és ez teljesen rendben van. Íme néhány lehetőség, amelyekhez az Omarchy egyszerű telepítést biztosít. A legtöbb az Omarchy menüben (`Super + Space`) az _Install > Service_ alatt található.

## 1Password

A jelszavaid jelszókezelőben tartása bevált gyakorlat. Duplán igaz ez, ha csapatban dolgozol. A [1Password](https://1password.com/) pedig nagyszerű megoldás, amely parancssori eszközzel is érkezik a kulcsok lekérdezésének szkriptekbe integrálásához.

A 1Passwordot a `Super + Shift + /` billentyűkombinációval indítod. Ha még nincs telepítve, ez a gyorsbillentyű először elindítja a telepítést (használhatod az Omarchy menü _Install > Service > 1Password_ pontját is). A telepítő a 1Password parancssori eszközét is feltelepíti, és beállítja a 1Password bővítményt a Chrome-hoz és a Chromiumhoz; indítsd újra a böngészőt a betöltéséhez.

## Bitwarden

A [Bitwarden](https://bitwarden.com/) a nyílt forráskódú alternatíva a jelszókezelők világában, ingyenes csomaggal, amely a legtöbb személyes felhasználást lefedi. Telepítsd az Omarchy menü _Install > Service > Bitwarden_ pontjával, amely a Bitwarden parancssori eszközét is feltelepíti.

## Spotify

A [Spotify](https://spotify.com/) a világ legnépszerűbb zenei streaming szolgáltatása. Az Omarchy [webalkalmazásként](19-web-apps.md) szállítja, amely a teljes lejátszót, a médiabillentyűket és a Spotify Connectet biztosítja, de offline letöltéseket nem. A `Super + Shift + M` billentyűkombinációval indítod.

## Slack

A [Slack](https://slack.com/) az a hely, ahol sok csapat cseveg, cégen belül és külső együttműködőkkel egyaránt. Telepítsd az Omarchy menü _Install > Service > Slack_ pontjával, és amint készen áll, meg is nyílik.

## Notion

A [Notion](https://www.notion.com/) jegyzetek, dokumentumok és projektek munkaterülete. Telepítsd az asztali alkalmazását az Omarchy menü _Install > Service > Notion_ pontjával.

## WeChat

A [WeChat](https://www.wechat.com/) az üzenetküldő alkalmazás, amelyen Kína nagy része fut, csevegéshez, hívásokhoz és kapcsolattartáshoz bárkivel, aki ott él. Telepítsd a Tencent hivatalos Linux kliensét az Omarchy menü _Install > Service > WeChat_ pontjával, és amint készen áll, meg is nyílik. Csak x86 számítógépeken érhető el.

## Dropbox

A [Dropbox](https://www.dropbox.com/) nagyszerű módja a fájlok gépek közötti szinkronizálásának, miközben biztonsági másolatot tartasz a felhőben. A beállításához válaszd az Omarchy menü _Install > Service > Dropbox_ pontját. Dropbox ikont ad a felső sávhoz: kattints rá a bejelentkezéshez, majd ugyanazon a panelen ellenőrizheted a tárhelyedet és megnyithatod a nemrég szinkronizált fájlokat.

## Tailscale

A [Tailscale](https://tailscale.com/) egy mesh VPN: az összes számítógépedet és szerveredet egyetlen privát hálózatba, a tailnetedbe kapcsolja, így biztonságosan elérhetik egymást az interneten keresztül. A beállításához válaszd az Omarchy menü _Install > Service > Tailscale_ pontját.

Kap egy [panelt a felső sávban](09-the-top-bar.md#tailscale-and-dropbox), egy webalkalmazást az adminisztrációs konzolhoz, és a Taildropot a fájlok gépeid közötti küldéséhez. Lásd: [hálózatkezelés](36-networking.md).

## ONCE

Az [ONCE](https://once.com/) a 37signals szoftvercsaládja, amelyet egyszer veszel meg és a saját szervereden futtatsz, mint például a Campfire csevegőrendszer. A telepítéshez válaszd az Omarchy menü _Install > Service > ONCE_ pontját, amely engedélyezi a háttérszolgáltatását, és az ONCE terminálfelületére visz, ahonnan folytathatod.

## NordVPN

A [NordVPN](https://nordvpn.com/) egy szabványos VPN-szolgáltatás, amely lehetővé teszi, hogy internetes forgalmad a világ legtöbb régiójában lépjen ki. A beállításához válaszd az Omarchy menü _Install > Service > NordVPN_ pontját. Az általa kért újraindítás után futtasd a `nordvpn login` parancsot a hitelesítéshez.
