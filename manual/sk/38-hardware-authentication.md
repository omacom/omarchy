# Hardvérové overovanie

Nemusíte zakaždým zadávať heslo. Omarchy vás dokáže overiť pomocou snímača odtlačkov prstov vo vašom notebooku alebo bezpečnostného kľúča FIDO2. Oboje nastavíte z menu Omarchy (`Super + Space`).

| | Odtlačok prsta | Kľúč FIDO2 |
| --- | --- | --- |
| Odomknutie z uzamknutej obrazovky | Áno | Nie |
| `sudo` v termináli | Áno | Áno |
| Systémové výzvy na autorizáciu | Áno | Áno |

### Overovanie odtlačkom prsta

V menu Omarchy spustite _Nastavenie > Zabezpečenie > Odtlačok prsta_. Otvorí sa odtlačok prsta na celú obrazovku, ktorý sa postupne vypĺňa, ako sa dotýkate snímača. Na pozadí Omarchy nainštaluje balíček pre odtlačky prstov, zaznamená váš odtlačok a overí ho.

Odvtedy môžete odtlačok prsta používať na odomknutie z uzamknutej obrazovky (ktorú môžete vyvolať pomocou `Super + Ctrl + L`), na vstup do režimu sudo a na autorizáciu systémových výziev.

Zopár vecí, ktoré sa oplatí vedieť:

- Keď uzamknutá obrazovka vypne displej, snímač odpočíva, aby šetril energiu, takže pred dotykom snímača prebuďte obrazovku ľubovoľnou klávesou alebo touchpadom.
- Keď je veko notebooku zatvorené, výzva na odtlačok prsta sa automaticky preskočí, takže prejdete rovno na výzvu na zadanie hesla a nebudete čakať na snímač, na ktorý nedosiahnete.
- Ak inak potrebujete pracovať na externej klávesnici, ktorá snímač nemá, stlačte `Ctrl + C`, keď vás `sudo` vyzve na odtlačok prsta.

Overovanie odtlačkom prsta odstránite pomocou _Odstrániť > Zabezpečenie > Odtlačok prsta_.

### Overovanie pomocou FIDO2

Ak používate zariadenie FIDO2, nastavte ho pomocou _Nastavenie > Zabezpečenie > Bezpečnostný kľúč_. Pokrýva `sudo` a systémové výzvy na autorizáciu, ale nie odomykanie počítača.

Odstránite ho pomocou _Odstrániť > Zabezpečenie > Bezpečnostný kľúč_.
