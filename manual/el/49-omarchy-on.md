# Omarchy σε...

### Mac με Apple Silicon

Το Omarchy για Apple Silicon τρέχει σε Mac με M1, M2 και M3 και στο MacBook Neo, και εγκαθίσταται δίπλα στο macOS. Δείτε το [Omarchy για Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) στο κεφάλαιο υποστήριξης Mac.

### Δοκιμάστε το Omarchy σε Mac

Το [Try Omarchy](https://github.com/omacom/try-omarchy) τρέχει το Omarchy σε μια εικονική μηχανή σε οποιοδήποτε Mac με Apple Silicon με macOS 15 ή νεότερο, χωρίς να χρειάζεται να κάνετε διαμέριση ή εγκατάσταση δίπλα στο macOS.

### Φορητοί υπολογιστές NVIDIA RTX Spark

Τα ASUS ProArt P14 και Dell XPS 16 Creator Edition υποστηρίζονται πλήρως. Εγκαταστήστε το με το ARM ISO, όπως περιγράφεται στο [Ξεκινώντας](02-getting-started.md). Ενημερώστε πρώτα το firmware του φορητού υπολογιστή: με pre-release firmware η NVIDIA GPU δεν μπορεί να ξεκινήσει, και η επιφάνεια εργασίας σχεδιάζεται από τον επεξεργαστή.

### NVIDIA DGX Spark

Το DGX Spark τρέχει την πλήρη επιφάνεια εργασίας Omarchy, οπότε μπορεί να είναι ο καθημερινός σας υπολογιστής καθώς και ένα κουτί για [τοπικά μοντέλα](17-ai.md#local-models). Εγκαταστήστε το με το ARM ISO.

### Φορητοί υπολογιστές Snapdragon

Εγκαταστήστε το με το Snapdragon ISO. Τα ASUS Zenbook A14 και Zenbook A16 υποστηρίζονται καλύτερα, με το Lenovo Yoga Slim 7x αμέσως μετά. Λειτουργούν και αυτά: τα ASUS Zenbook 14, Vivobook S 15 και S 16, και ProArt PZ13· τα Lenovo IdeaPad Slim 5x και IdeaCentre Mini· τα Microsoft Surface Laptop 7, Surface Laptop 8, και Surface Pro 11· τα HP OmniBook X 14 και OmniBook 3· το Acer Aspire 16 AI· το Samsung Galaxy Book4 Edge 14· και το Anduril BlueChip. Δείτε το [Are We ARM Yet?](https://arewearmyet.com/) για περισσότερα.

Το Omarchy εγκαθιστά το firmware ήχου, μπαταρίας και γραφικών για το μοντέλο σας, οπότε λειτουργεί ακόμη και σε ένα μηχάνημα που δεν είχε ποτέ Windows.

### Raspberry Pi 4

Το Raspberry Pi 4 Model B τρέχει το Omarchy από το ARM ISO, με Bluetooth και οθόνες έως 1440p.

### VirtualBox

Το VirtualBox είναι ένας δημοφιλής VM runner. [Μπορείτε να τρέξετε το Omarchy και μέσα σε αυτό](https://github.com/omacom/omarchy/discussions/176). Αλλά η απόδοση μάλλον δεν θα είναι σπουδαία.

### VMware Workstation σε Windows 11

Ένας άλλος δημοφιλής VM runner για Windows. [Το Omarchy έχει εγκατασταθεί και μέσα σε αυτό](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Το Steam Deck τρέχει σε Arch, πράγμα που σημαίνει ότι μπορείτε να τρέξετε το Omarchy στο Steam Deck σας. Ο Altynbek Orumbayev έχει [ένα πλήρες script εγκατάστασης και μια εξήγηση για το πώς να το κάνετε](https://github.com/aorumbayev/deckarchy). Πόσο ωραίο είναι αυτό!

### NixOS

Το Omarchy είναι στην πραγματικότητα Arch + Hyprland, αλλά ο Henry Sipp έχει [μεταφέρει την ουσία της εγκατάστασης στο NixOS](https://github.com/henrysipp/omarchy-nix). Οπότε, αν έχετε πάρει το χάπι του nix, ιδού ένα καλό σημείο εκκίνησης. Μπορεί να παραμένει ή να μην παραμένει ενημερωμένο με τις τελευταίες αλλαγές του Omarchy, αλλά είναι πολύ ωραίο παρ' όλα αυτά!

### Κάτι άλλο!

Αν προσπαθείτε να βάλετε το Omarchy να τρέξει σε μια διαμόρφωση που δεν είναι η προεπιλεγμένη, θα πρέπει να μπείτε στο κανάλι #omarchy-on-other στο [Discord της κοινότητάς μας](https://discord.gg/tXFUdasqhY).
