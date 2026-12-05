# Hardvérové overovanie

Nemusíte zakaždým zadávať heslo. Omarchy vás dokáže overiť pomocou snímača odtlačkov prstov vo vašom notebooku alebo bezpečnostného kľúča FIDO2. Oboje nastavíte z menu Omarchy (`Super + Space`).

| | Odtlačok prsta | Kľúč FIDO2 |
| --- | --- | --- |
| Odomknutie zo zamknutej obrazovky | Áno | Nie |
| `sudo` v termináli | Áno | Áno |
| Systémové výzvy na autorizáciu | Áno | Áno |

### Overovanie odtlačkom prsta

Spustite _Nastavenie > Zabezpečenie > Odtlačok prsta_ v menu Omarchy. Otvorí sa odtlačok prsta na celú obrazovku, ktorý sa zapĺňa, keď sa dotýkate snímača. Na pozadí Omarchy nainštaluje balík pre odtlačky prstov, zaznamená váš odtlačok a overí ho.

Odvtedy môžete odtlačok prsta používať na odomknutie zo zamknutej obrazovky (ktorú vyvoláte pomocou `Super + Ctrl + L`), na vstup do režimu sudo a na autorizáciu systémových výziev.

Zopár vecí, ktoré sa oplatí vedieť:

- Keď zamknutá obrazovka vypne displej, snímač odpočíva, aby šetril energiu, takže pred dotykom prebuďte obrazovku ľubovoľnou klávesou alebo touchpadom.
- Keď je veko notebooku zatvorené, výzva na odtlačok prsta sa automaticky preskočí, takže prejdete rovno na výzvu na zadanie hesla namiesto čakania na snímač, na ktorý nedosiahnete.
- Ak inak potrebujete pracovať na externej klávesnici, ktorá snímač nemá, stlačte `Ctrl + C`, keď vás `sudo` vyzve na odtlačok prsta.

Overovanie odtlačkom prsta odstránite pomocou _Odstrániť > Zabezpečenie > Odtlačok prsta_.

### Overovanie cez FIDO2

Ak používate zariadenie FIDO2, nastavte ho pomocou _Nastavenie > Zabezpečenie > Fido2_. Pokrýva `sudo` a systémové výzvy na autorizáciu, ale nie odomykanie počítača.

Odstránite ho pomocou _Odstrániť > Zabezpečenie > Fido2_.
