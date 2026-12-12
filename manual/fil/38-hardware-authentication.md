# Pagpapatunay sa Hardware

Hindi mo kailangang i-type ang iyong password sa bawat pagkakataon. Maaaring patunayan ka ng Omarchy gamit ang fingerprint sensor ng iyong laptop o isang FIDO2 security key. Parehong naka-set up mula sa Omarchy menu (`Super + Space`).

| | Fingerprint | FIDO2 key |
| --- | --- | --- |
| I-unlock mula sa lock screen | Oo | Hindi |
| `sudo` sa terminal | Oo | Oo |
| Mga prompt ng pahintulot ng system | Oo | Oo |

### Pagpapatunay gamit ang fingerprint

Patakbuhin ang _Setup > Security > Fingerprint_ sa Omarchy menu. Nagbubukas iyon ng full-screen na fingerprint na napupuno habang hinahawakan mo ang sensor. Sa likod nito, ini-install ng Omarchy ang fingerprint package, kinukuha ang iyong print, at bini-verify ito.

Mula noon, maaari mong gamitin ang iyong fingerprint para mag-unlock mula sa lock screen (na maaari mong i-trigger gamit ang `Super + Ctrl + L`), pumasok sa sudo mode, at magpahintulot sa mga prompt ng system.

Ilang bagay na dapat malaman:

- Kapag pinatay na ng lock screen ang display, nagpapahinga ang sensor para makatipid sa kuryente, kaya gisingin ang screen gamit ang anumang key o ang touchpad bago ito hawakan.
- Kapag nakasara ang takip ng iyong laptop, awtomatikong nilalaktawan ang fingerprint prompt, kaya diretso ka sa password prompt sa halip na maghintay sa isang sensor na hindi mo maabot.
- Kung kailangan mong gumamit ng external keyboard na walang sensor, pindutin ang `Ctrl + C` kapag humihingi ang `sudo` ng iyong fingerprint.

Alisin ang pagpapatunay gamit ang fingerprint sa pamamagitan ng _Remove > Security > Fingerprint_.

### Pagpapatunay gamit ang FIDO2

Kung gumagamit ka ng FIDO2 device, i-set up ito gamit ang _Setup > Security > Security Key_. Sinasaklaw nito ang `sudo` at mga prompt ng pahintulot ng system, ngunit hindi ang pag-unlock ng iyong computer.

Alisin ito gamit ang _Remove > Security > Security Key_.
