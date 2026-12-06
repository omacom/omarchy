# Pagpapatunay sa Hardware

Hindi mo kailangang i-type ang iyong password sa bawat pagkakataon. Maaaring patunayan ng Omarchy ang iyong pagkakakilanlan gamit ang fingerprint sensor ng iyong laptop o isang FIDO2 security key. Parehong naka-set up mula sa menu ng Omarchy (`Super + Space`).

| | Fingerprint | FIDO2 key |
| --- | --- | --- |
| I-unlock mula sa lock screen | Oo | Hindi |
| `sudo` sa terminal | Oo | Oo |
| Mga prompt ng pahintulot ng sistema | Oo | Oo |

### Pagpapatunay gamit ang fingerprint

Patakbuhin ang _Setup > Security > Fingerprint_ sa menu ng Omarchy. Magbubukas iyon ng isang full-screen na fingerprint na mapupuno habang hinahawakan mo ang sensor. Sa likod nito, ini-install ng Omarchy ang fingerprint package, kinukuha ang iyong print, at bineberipika ito.

Mula noon, maaari mong gamitin ang iyong fingerprint upang mag-unlock mula sa lock screen (na maaari mong buksan gamit ang `Super + Ctrl + L`), pumasok sa sudo mode, at magpahintulot sa mga prompt ng sistema.

Ilang bagay na dapat malaman:

- Kapag pinatay na ng lock screen ang display, nagpapahinga ang sensor upang makatipid sa kuryente, kaya gisingin muna ang screen gamit ang anumang key o ang touchpad bago mo ito hawakan.
- Kapag nakasara ang takip ng iyong laptop, awtomatikong nilalaktawan ang fingerprint prompt, kaya deretso kang mapupunta sa password prompt sa halip na maghintay sa isang sensor na hindi mo maabot.
- Kung kailangan mong magtrabaho sa isang external keyboard na walang sensor, pindutin ang `Ctrl + C` kapag humingi ang `sudo` ng iyong fingerprint.

Alisin ang pagpapatunay gamit ang fingerprint sa pamamagitan ng _Remove > Security > Fingerprint_.

### Pagpapatunay gamit ang FIDO2

Kung gumagamit ka ng FIDO2 device, i-set up ito gamit ang _Setup > Security > Fido2_. Saklaw nito ang `sudo` at mga prompt ng pahintulot ng sistema, ngunit hindi ang pag-unlock ng iyong computer.

Alisin ito gamit ang _Remove > Security > Fido2_.
