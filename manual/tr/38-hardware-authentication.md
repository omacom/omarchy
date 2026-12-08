# Donanım Kimlik Doğrulaması

Her seferinde parolanızı yazmak zorunda değilsiniz. Omarchy, dizüstü bilgisayarınızın parmak izi sensörüyle veya bir FIDO2 güvenlik anahtarıyla kimliğinizi doğrulayabilir. İkisi de Omarchy menüsünden (`Super + Space`) kurulur.

| | Parmak İzi | FIDO2 anahtarı |
| --- | --- | --- |
| Kilit ekranından kilit açma | Evet | Hayır |
| Terminalde `sudo` | Evet | Evet |
| Sistem yetkilendirme istemleri | Evet | Evet |

### Parmak izi kimlik doğrulaması

Omarchy menüsünde _Kurulum > Güvenlik > Parmak İzi_ yolunu çalıştırın. Bu, sensöre dokundukça dolan tam ekran bir parmak izi açar. Arka planda Omarchy parmak izi paketini kurar, izinizi alır ve doğrular.

O andan itibaren parmak izinizi kilit ekranından kilidi açmak (bunu `Super + Ctrl + L` ile tetikleyebilirsiniz), sudo moduna girmek ve sistem istemlerini yetkilendirmek için kullanabilirsiniz.

Bilmeniz gereken birkaç şey:

- Kilit ekranı ekranı kapattıktan sonra sensör güç tasarrufu için dinlenme moduna geçer, bu yüzden dokunmadan önce herhangi bir tuşla veya dokunmatik yüzeyle ekranı uyandırın.
- Dizüstü bilgisayarınızın kapağı kapalıyken parmak izi istemi otomatik olarak atlanır, böylece ulaşamadığınız bir sensörü beklemek yerine doğrudan parola istemine gidersiniz.
- Bunun dışında sensörü olmayan harici bir klavyeyle çalışmanız gerekirse, `sudo` parmak izinizi istediğinde `Ctrl + C` tuşlarına basın.

Parmak izi kimlik doğrulamasını _Kaldır > Güvenlik > Parmak İzi_ ile kaldırın.

### FIDO2 kimlik doğrulaması

Bir FIDO2 cihazı kullanıyorsanız, onu _Kurulum > Güvenlik > Güvenlik Anahtarı_ ile kurun. `sudo` ve sistem yetkilendirme istemlerini kapsar, ancak bilgisayarınızın kilidini açmayı kapsamaz.

Onu _Kaldır > Güvenlik > Güvenlik Anahtarı_ ile kaldırın.
