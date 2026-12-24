# Aplicații din terminal

O TUI (terminal user interface) este o aplicație pe tot ecranul care rulează în terminal și este controlată de la tastatură. Omarchy se bazează pe ele pentru că sunt rapide, urmează tema ta și funcționează la fel și prin SSH. Iată cele care vin instalate.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) este o alternativă încântătoare la ceva precum aplicația GitHub Desktop și rulează în terminal.

Îl poți rula direct, mergând în orice director gestionat de Git și rulând `lazygit`. Sau îl poți rula în [Neovim](30-neovim.md), unde poate fi pornit cu `Space G G`.

Treci de la un panou la altul folosind `Tab`. În panoul Files, selectezi fișierele pentru staging folosind `Space`, apoi poți crea un commit nou folosind `c`. Poți vedea toate comenzile disponibile folosind `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) este un manager de resurse frumos, care arată utilizarea memoriei, a CPU, a discului și a rețelei. Listează, de asemenea, toate procesele active și îți permite să le gestionezi.

Omarchy îi spune Activity Monitor (Task Manager, dacă vii de pe Windows), iar îl pornești din lansatorul de aplicații sau apăsând `Super + Shift + T`. Se deschide ca o fereastră plutitoare, pe care o poți aranja în mozaic cu `Super + T`.

## Herdr

[Herdr](https://herdr.dev) este un manager de spații de lucru în terminal, creat pentru rularea [agenților](32-ai.md) de programare. Îți oferă spații de lucru, file și panouri și le menține pe toate în funcțiune într-o sesiune persistentă de care te poți detașa și la care poți reveni mai târziu, cam ca [Tmux](25-terminal.md#tmux).

Îl pornești (sau te reatașezi la sesiunea existentă) din lansatorul de aplicații sau cu `Super + Ctrl + Return`. Omarchy livrează o configurație Herdr care o reflectă pe cea pentru Tmux, așa că și aici tasta prefix este `Ctrl + Space`. Poți răsfoi toate comenzile rapide cu `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) arată informații despre sistem, precum versiunea kernelului, timpul de funcționare, tema, CPU, memoria și multe altele. Este un succesor al popularului instrument neofetch.

Omarchy l-a integrat ca _System > About_ în meniul Omarchy (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) este un player muzical retro pentru terminal, inspirat de Winamp 2.x, completat cu posturi de radio încorporate pentru lo-fi beats. Lansează-l cu `Super + Shift + Alt + M` sau din meniul Omarchy, la _Apps_. Apasă `?` pentru lista completă de taste.

## Dar Wi-Fi și Bluetooth?

Nu vei găsi TUI-uri pentru Wi-Fi și Bluetooth. Sarcinile acestea aparțin panourilor din [bara de sus](09-the-top-bar.md#the-panels). Dă clic pe pictograma Wi-Fi din bara de sus (sau apasă `Super + Ctrl + N`) pentru a vedea rețelele și a te conecta, și dă clic pe pictograma Bluetooth (sau apasă `Super + Ctrl + B`) pentru a împerechea și conecta dispozitive. Vezi [lucrul în rețea](36-networking.md) pentru mai multe.

## Adăugarea uneia proprii

Orice program de terminal poate primi tratamentul complet de aplicație. Mergi la _Install > TUI_ în meniul Omarchy (`Super + Space`), dă-i un nume, o comandă de lansare, un stil de fereastră și o pictogramă, și va apărea în lansatorul de aplicații ca orice altă aplicație. Îl poți elimina din nou la _Remove > TUI_.
