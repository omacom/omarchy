# Riistvaraline autentimine

Sa ei pea iga kord oma parooli sisestama. Omarchy saab sind autentida sinu sülearvuti sõrmejäljesensori või FIDO2 turvavõtmega. Mõlemad seadistatakse Omarchy menüüst (`Super + Space`).

| | Sõrmejälg | FIDO2 võti |
| --- | --- | --- |
| Lukustuskuvalt avamine | Jah | Ei |
| `sudo` terminalis | Jah | Jah |
| Süsteemi autoriseerimisviibad | Jah | Jah |

### Sõrmejäljega autentimine

Käivita Omarchy menüüs _Setup > Security > Fingerprint_. See avab täisekraanil sõrmejälje, mis täitub sedamööda, kuidas sa sensorit puudutad. Taustal installib Omarchy sõrmejälje paketi, kogub sinu jälje ja kontrollib selle üle.

Edaspidi saad oma sõrmejälge kasutada lukustuskuvalt avamiseks (mille saad käivitada klahvidega `Super + Ctrl + L`), sudo-režiimi sisenemiseks ja süsteemiviipade autoriseerimiseks.

Mõned asjad, mida teada:

- Kui lukustuskuva on ekraani välja lülitanud, puhkab sensor energia säästmiseks, seega ärata ekraan enne selle puudutamist suvalise klahvi või puuteplaadiga.
- Kui sinu sülearvuti kaas on suletud, jäetakse sõrmejäljeviip automaatselt vahele, nii et liigud otse parooliviiba juurde, selle asemel et oodata sensori taga, milleni sa ei ulatu.
- Kui pead muidu töötama välise klaviatuuriga, millel sensorit pole, vajuta `Ctrl + C`, kui `sudo` küsib sinu sõrmejälge.

Eemalda sõrmejäljega autentimine valikuga _Remove > Security > Fingerprint_.

### FIDO2-ga autentimine

Kui kasutad FIDO2 seadet, seadista see valikuga _Setup > Security > Fido2_. See hõlmab `sudo`-t ja süsteemi autoriseerimisviipasid, kuid mitte arvuti avamist.

Eemalda see valikuga _Remove > Security > Fido2_.
