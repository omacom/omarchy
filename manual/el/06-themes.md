# Θέματα

Το Omarchy έρχεται με είκοσι τρία όμορφα θέματα. Μπορείτε να επιλέξετε ανάμεσά τους μέσω _Appearance > Theme_ στο Omarchy Menu (`Super + Space`) ή να μεταβείτε απευθείας στον επιλογέα θέματος χρησιμοποιώντας `Super + Ctrl + T`.

Κάθε θέμα διαμορφώνει την επιφάνεια εργασίας, το τερματικό, το neovim, την οθόνη δραστηριότητας (btop), το πρόγραμμα περιήγησής σας (Chrome, Chromium, Edge ή Brave) και ολόκληρο το κέλυφος του Omarchy: την επάνω γραμμή, το μενού, τις ειδοποιήσεις, το OSD και την οθόνη κλειδώματος. (Για το Obsidian, πρέπει να επιλέξετε χειροκίνητα το θέμα του Omarchy μέσω _Appearance > Themes_ μέσα στην εφαρμογή).

Τα θέματα διαθέτουν ένα σύνολο εικόνων φόντου, από τις οποίες μπορείτε να επιλέξετε χρησιμοποιώντας `Super + Ctrl + W`.

Μπορείτε να βρείτε ακόμη περισσότερα θέματα στη [σελίδα με επιπλέον θέματα](https://omarchy.org/themes/) ή ακόμη και να [δημιουργήσετε το δικό σας θέμα](43-making-your-own-theme.md).

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![retro-82](../themes/retro-82/preview.png)
_Retro 82_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_

### Εικονίδια εφαρμογών

Τα εικονίδια στον εκκινητή εφαρμογών και στο dock σχεδιάζονται στα χρώματα του θέματός σας, οπότε αλλάζουν μαζί με αυτό. Προέρχονται από ένα σύνολο εικονιδίων, το οποίο επιλέγετε ξεχωριστά από το θέμα στο _Appearance > Icons_, από προεπισκοπήσεις κάθε συνόλου, με τον ίδιο τρόπο που επιλέγετε ένα θέμα:

- Το _Papercraft_ είναι το προεπιλεγμένο: όλα όσα έρχονται εγκατεστημένα, σχεδιασμένα σε ένα στυλ. Οι εφαρμογές που είναι γνωστές από το λογότυπό τους, όπως το Chrome, το HEY ή το YouTube, διατηρούν το σχήμα του και παίρνουν τα χρώματα του θέματος.
- Το _Arcade_ σχεδιάζει τις ίδιες εφαρμογές ως pixel art 8-bit, όπως θα έκανε μια παλιά παιχνιδοκονσόλα.
- Το _Original_ εμφανίζει κάθε εφαρμογή με το εικονίδιο που της έδωσε ο δημιουργός της.

Μπορείτε να εγκαταστήσετε ένα σύνολο εικονιδίων που έχει φτιάξει κάποιος άλλος μέσω _Install > Style > Icons_ (ή `omarchy icons install <git url>`) και να το αφαιρέσετε ξανά στο _Remove > Icons_. Το _Update > Extra Icons_ λαμβάνει την τελευταία έκδοση των συνόλων που έχετε εγκαταστήσει.

Για να φτιάξετε το δικό σας, τοποθετήστε τα εικονίδιά σας στο `~/.config/omarchy/icons/<name>/`, ένα αρχείο ανά εφαρμογή, με όνομα από τη γραμμή `Icon=` του αρχείου `.desktop` της εφαρμογής. Ένα αρχείο που τελειώνει σε `.svg` εμφανίζεται ως έχει. Ένα αρχείο που τελειώνει σε `.svg.tpl` σχεδιάζεται στα χρώματα του θέματος: γράψτε `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ή `{{ icon_orange }}` όπου μπαίνει ένα χρώμα. Το προεπιλεγμένο σύνολο στο `/usr/share/omarchy/icons/papercraft/` είναι ένα καλό σημείο για να ξεκινήσετε. Προσθέστε ένα `preview.png` για να εμφανίζεται το σύνολό σας στον επιλογέα· χωρίς αυτό, το Omarchy σχεδιάζει μια προεπισκόπηση από τα εικονίδιά σας. Για να αλλάξετε ένα μόνο εικονίδιο του προεπιλεγμένου συνόλου, τοποθετήστε τη δική σας έκδοση στο `~/.config/omarchy/icons/papercraft/`.

### Εκκίνηση και σύνδεση

Η οθόνη που ζητά τον κωδικό πρόσβασης του δίσκου σας όταν ξεκινά ο υπολογιστής και η οθόνη σύνδεσης ακολουθούν και αυτές το θέμα. Κάθε φορά που αλλάζετε θέματα, παίρνουν το φόντο, το κείμενο, το χρώμα έμφασης και τα κόκκινα χρώματά του, οπότε δεν υπάρχει ξεχωριστός σχεδιασμός ξεκλειδώματος για να επιλέξετε. Σε Mac με Apple Silicon, η οθόνη κωδικού πρόσβασης του δίσκου διατηρεί την προεπιλεγμένη εμφάνιση του Omarchy όποιο κι αν είναι το θέμα.
