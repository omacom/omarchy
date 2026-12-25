# Riistvaraline autentimine

Sa ei pea iga kord oma parooli sisestama. Omarchy saab sind autentida sinu sülearvuti sõrmejäljeanduriga või FIDO2 turvavõtmega. Mõlemad seadistatakse Omarchy menüüst (`Super + Space`).

| | Sõrmejälg | FIDO2-võti |
| --- | --- | --- |
| Lukustuskuvalt avamine | Jah | Ei |
| `sudo` terminalis | Jah | Jah |
| Süsteemi autoriseerimisviibad | Jah | Jah |

### Sõrmejäljega autentimine

Käivita Omarchy menüüs _Seadistamine > Turvalisus > Sõrmejälg_. Avaneb täisekraanil sõrmejälg, mis täitub andurit puudutades. Taustal installib Omarchy sõrmejäljepaketi, võtab sinu jälje ja kontrollib selle üle.

Edaspidi saad sõrmejälge kasutada lukustuskuvalt avamiseks (mille saad käivitada klahvikombinatsiooniga `Super + Ctrl + L`), sudo-režiimi sisenemiseks ja süsteemiviipade autoriseerimiseks.

Mõned asjad, mida teada:

- Kui lukustuskuva on ekraani välja lülitanud, puhkab andur energia säästmiseks, nii et ärata ekraan enne selle puudutamist suvalise klahvi või puuteplaadiga.
- Kui sülearvuti kaas on suletud, jäetakse sõrmejäljeviip automaatselt vahele, nii et jõuad otse parooliviibani, selle asemel et oodata anduri taga, milleni sa ei ulatu.
- Kui sul on hoopis vaja töötada välise klaviatuuriga, millel andurit pole, vajuta `Ctrl + C`, kui `sudo` küsib sinu sõrmejälge.

Eemalda sõrmejäljega autentimine valikuga _Eemalda > Turvalisus > Sõrmejälg_.

### FIDO2 autentimine

Kui kasutad FIDO2 seadet, seadista see valikuga _Seadistamine > Turvalisus > Turvavõti_. See katab `sudo` ja süsteemi autoriseerimisviibad, kuid mitte arvuti avamist.

Eemalda see valikuga _Eemalda > Turvalisus > Turvavõti_.
