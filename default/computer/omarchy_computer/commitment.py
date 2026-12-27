"""Require the person to approve a consequential control, then give them time to cancel."""

from contextlib import suppress
import html
import os
import re
from secrets import token_hex
import unicodedata

from .asking import agent
from .wallet import SUM
from .errors import ComputerError

ERASES = "This may permanently erase data, including the only copy."
SENDS = "This may send or publish content to other people."
SPENDS = "This may spend money or place a binding order."


def _words(text: str) -> str:
  """Text as plain lowercase words, without accents, invisible characters, a toolkit's mnemonic marks or a shortcut
  in brackets at the end."""
  text = re.sub(r"\s*[(\[][^()\[\]]*[)\]]\s*$", "", text) or text
  text = unicodedata.normalize("NFKD", text).casefold()
  text = "".join(ch for ch in text if unicodedata.category(ch) not in ("Mn", "Cf"))
  # An apostrophe holds a word together (don't), and _ or & before a letter only marks its shortcut key.
  return " ".join(re.findall(r"\w+", re.sub(r"['\u2019`]|[_&](?=\w)", "", text)))


# English says what it does first, and enough other things start with these words that each is spelled out.
MANY = r"(?:all|everything|selected|\d+|this|these|the|my|your|an?)"
ENGLISH = (
  (re.compile(
    r"(?:(?:permanently|irreversibly|\w+ and) )?(?:delete|erase|destroy|purge|wipe|shred)(?: (?!key\b)|$)|"
    r"(?:permanently|irreversibly) remove\b|remove .*\b(?:permanently|irreversibly|forever|for good|account|all records)\b|"
    rf"remove (?:all|everything)\b|empty (?:{MANY} )?(?:trash|recycle bin|bin|wastebasket)\b|"
    r"format (?:the |this )?(?:disk|drive|partition|volume|card)\b|factory reset\b|(?:reset|clear) (?:everything|all data)\b|"
    r"erase\b|(?:discard|abandon)(?:$| (?:all |my |the |these |your )?(?:changes?|drafts?|edits?|work|file|document|all)\b)|"
    r"(?:close|quit|exit|leave|continue) without saving\b|(?:dont|do not) save(?:$| (?:changes|and)\b)|"
    r"overwrite\b|uninstall\b|close (?:my |your )?account\b|deactivate (?:my |your )?account\b"), ERASES),
  (re.compile(
    r"send(?:$| (?:\d+|now|anyway|all|later|and|to|(?:an? |the |this |my )?(?:message|e ?mail|mail|reply|invitations?|invites?|"
    r"sms|text|request|invoice|quote|contract|file|files|report|newsletter|campaign))\b)|"
    r"(?:post|publish|tweet|broadcast)(?:$| (?:now|anyway|to|all|changes|(?:an? |the |this |my )?(?:message|reply|comment|article|"
    r"story|page|site|post|release|video|update))\b)|reply all\b|submit (?:review|post|comment|application|report)\b|"
    r"share (?:now|publicly|with everyone)\b|go live\b|invite (?:all|everyone|people|members)\b"), SENDS),
  (re.compile(
    r"(?:buy|purchase|pay|donate|bid)\b|(?:swipe|slide) to (?:buy|pay|order|place)\b|(?:agree|accept|confirm|book|reserve|checkout|check out|verify|sign|submit|continue)(?: and| to)? (?:pay|buy|purchase|subscribe|place)\b|transfer (?:money|funds|now)\b|send (?:the )?(?:money|payment|funds)\b|"
    r"(?:complete|finish) (?:checkout|purchase|order|payment)\b|"
    r"place (?:the |your |my |an? )?(?:order|bid)\b|(?:confirm|submit|authori[sz]e|approve) (?:the |your |my )?(?:and pay|purchase|"
    r"payment|booking|order|transfer|subscription)\b|(?:order|book|rent|reserve|subscribe|upgrade|renew) now\b|"
    r"subscribe(?:$| for \d)|start (?:my |your )?(?:free )?(?:trial|subscription)\b|accept (?:the )?(?:offer|quote)\b"), SPENDS),
)
INFORMATION = re.compile(r"\b(?:history|settings|attention|help|guide|preferences|policy|options)\b")

# Elsewhere the verb can come first (Eliminar cuenta), last (Konto loschen) or run into the rest (\u30a2\u30ab\u30a6\u30f3\u30c8\u3092\u524a\u9664), so a
# phrase counts at either end of a label, and in scripts written without spaces anywhere in it.
ELSEWHERE = {
  ERASES: """
    l\u00f6schen|endg\u00fcltig l\u00f6schen|entfernen und l\u00f6schen|papierkorb leeren|verwerfen|nicht speichern|\u00fcberschreiben|deinstallieren|formatieren
    supprimer|effacer|vider la corbeille|abandonner les modifications|ne pas enregistrer|\u00e9craser|d\u00e9sinstaller|formater
    eliminar|borrar|suprimir|vaciar la papelera|descartar|no guardar|sobrescribir|desinstalar|formatear
    excluir|apagar|esvaziar a lixeira|esvaziar lixeira|n\u00e3o salvar|n\u00e3o guardar|substituir tudo|formatar
    elimina|eliminare|cancella definitivamente|svuota cestino|svuota il cestino|scarta|non salvare|sovrascrivi|disinstalla|formatta
    verwijderen|wissen|prullenbak legen|prullenbak leegmaken|niet opslaan|overschrijven|weggooien
    slet|slette|t\u00f8m papirkurv|t\u00f8m papirkurven|kass\u00e9r|kassere|gem ikke|gem ikke \u00e6ndringer|overskriv|afinstaller
    ta bort|radera|t\u00f6m papperskorgen|kasta|spara inte|skriv \u00f6ver|avinstallera|slett|t\u00f8m papirkurven|forkast|ikke lagre
    poista|poista pysyv\u00e4sti|tyhjenn\u00e4 roskakori|\u00e4l\u00e4 tallenna|hylk\u00e4\u00e4
    usu\u0144|skasuj|opr\u00f3\u017cnij kosz|odrzu\u0107|nie zapisuj|nadpisz|odinstaluj|smazat|odstranit|vysypat ko\u0161|zahodit|neukl\u00e1dat|vymaza\u0165|odstr\u00e1ni\u0165
    \u0219terge|\u0219terge\u021bi|gole\u0219te co\u0219ul|t\u00f6rl\u00e9s|t\u00f6r\u00f6l|v\u00e9gleges t\u00f6rl\u00e9s|elvet\u00e9s|\u03b4\u03b9\u03b1\u03b3\u03c1\u03b1\u03c6\u03ae|\u03bf\u03c1\u03b9\u03c3\u03c4\u03b9\u03ba\u03ae \u03b4\u03b9\u03b1\u03b3\u03c1\u03b1\u03c6\u03ae
    \u0443\u0434\u0430\u043b\u0438\u0442\u044c|\u0441\u0442\u0435\u0440\u0435\u0442\u044c|\u043e\u0447\u0438\u0441\u0442\u0438\u0442\u044c \u043a\u043e\u0440\u0437\u0438\u043d\u0443|\u043d\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u044f\u0442\u044c|\u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0438\u0441\u0430\u0442\u044c|\u0432\u0438\u0434\u0430\u043b\u0438\u0442\u0438|\u043e\u0447\u0438\u0441\u0442\u0438\u0442\u0438 \u043a\u043e\u0448\u0438\u043a|\u043d\u0435 \u0437\u0431\u0435\u0440\u0456\u0433\u0430\u0442\u0438|\u0438\u0437\u0442\u0440\u0438\u0432\u0430\u043d\u0435|\u0438\u0437\u0442\u0440\u0438\u0439
    sil|kal\u0131c\u0131 olarak sil|\u00e7\u00f6p kutusunu bo\u015falt|kaydetme|\u00fczerine yaz|hapus|hapus permanen|kosongkan sampah|buang|jangan simpan|x\u00f3a|x\u00f3a v\u0129nh vi\u1ec5n|kh\u00f4ng l\u01b0u
    \u062d\u0630\u0641|\u062d\u0630\u0641 \u0646\u0647\u0627\u0626\u064a|\u0625\u0641\u0631\u0627\u063a \u0633\u0644\u0629 \u0627\u0644\u0645\u0647\u0645\u0644\u0627\u062a|\u0639\u062f\u0645 \u0627\u0644\u062d\u0641\u0638|\u05de\u05d7\u05e7|\u05de\u05d7\u05d9\u05e7\u05d4|\u062d\u0630\u0641 \u06a9\u0631\u062f\u0646|\u062d\u0630\u0641 \u06a9\u0631\u06cc\u06ba|\u0939\u091f\u093e\u090f\u0902|\u092e\u093f\u091f\u093e\u090f\u0902|\u09ae\u09c1\u099b\u09c1\u09a8""",
  SENDS: """
    senden|abschicken|absenden|ver\u00f6ffentlichen|posten|envoyer|publier|enviar|publicar|postar|invia|inviare|pubblica
    versturen|verzenden|publiceren|plaatsen|send besked|send mail|offentligg\u00f8r|skicka|publicera|publiser|l\u00e4het\u00e4|julkaise
    wy\u015blij|opublikuj|odeslat|zve\u0159ejnit|odosla\u0165|trimite|public\u0103|k\u00fcld\u00e9s|k\u00f6zz\u00e9t\u00e9tel|\u03b1\u03c0\u03bf\u03c3\u03c4\u03bf\u03bb\u03ae|\u03b4\u03b7\u03bc\u03bf\u03c3\u03af\u03b5\u03c5\u03c3\u03b7
    \u043e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c|\u043e\u043f\u0443\u0431\u043b\u0438\u043a\u043e\u0432\u0430\u0442\u044c|\u043d\u0430\u0434\u0456\u0441\u043b\u0430\u0442\u0438|\u043e\u043f\u0443\u0431\u043b\u0456\u043a\u0443\u0432\u0430\u0442\u0438|\u0438\u0437\u043f\u0440\u0430\u0449\u0430\u043d\u0435|g\u00f6nder|yay\u0131nla|kirim|kirimkan|terbitkan|g\u1eedi|\u0111\u0103ng
    \u0625\u0631\u0633\u0627\u0644|\u0646\u0634\u0631|\u05e9\u05dc\u05d7|\u05e9\u05dc\u05d9\u05d7\u05d4|\u05e4\u05e8\u05e1\u05dd|\u0627\u0631\u0633\u0627\u0644|\u092d\u0947\u091c\u0947\u0902|\u09aa\u09be\u09a0\u09be\u09a8""",
  SPENDS: """
    kaufen|jetzt kaufen|bezahlen|zahlungspflichtig bestellen|bestellen|jetzt buchen|spenden|abonnieren
    acheter|payer|commander|passer la commande|passer commande|r\u00e9server maintenant|faire un don|sabonner
    comprar|pagar|realizar pedido|hacer pedido|finalizar compra|fazer pedido|reservar ahora|donar|doar|suscribirse
    acquista|compra|paga|ordina|effettua ordine|prenota ora|kopen|nu kopen|betalen|bestelling plaatsen
    k\u00f8b|k\u00f8b nu|betal|afgiv bestilling|bestil|k\u00f6p|betala|best\u00e4ll|kj\u00f8p|osta|maksa|tilaa
    kup|kup teraz|zap\u0142a\u0107|zam\u00f3w|koupit|zaplatit|objednat|k\u00fapi\u0165|cump\u0103r\u0103|pl\u0103te\u0219te|v\u00e1s\u00e1rl\u00e1s|fizet\u00e9s|\u03b1\u03b3\u03bf\u03c1\u03ac|\u03c0\u03bb\u03b7\u03c1\u03c9\u03bc\u03ae
    \u043a\u0443\u043f\u0438\u0442\u044c|\u043e\u043f\u043b\u0430\u0442\u0438\u0442\u044c|\u0437\u0430\u043a\u0430\u0437\u0430\u0442\u044c|\u043e\u0444\u043e\u0440\u043c\u0438\u0442\u044c \u0437\u0430\u043a\u0430\u0437|\u043a\u0443\u043f\u0438\u0442\u0438|\u0441\u043f\u043b\u0430\u0442\u0438\u0442\u0438|\u0437\u0430\u043c\u043e\u0432\u0438\u0442\u0438|\u043f\u043b\u0430\u0449\u0430\u043d\u0435
    sat\u0131n al|\u00f6de|sipari\u015f ver|beli|bayar|pesan sekarang|mua|mua ngay|thanh to\u00e1n|\u0111\u1eb7t h\u00e0ng
    \u0634\u0631\u0627\u0621|\u0627\u062f\u0641\u0639|\u062f\u0641\u0639|\u05e7\u05e0\u05d4|\u05e9\u05dc\u05dd|\u05ea\u05e9\u05dc\u05d5\u05dd|\u062e\u0631\u06cc\u062f|\u067e\u0631\u062f\u0627\u062e\u062a|\u0916\u0930\u0940\u0926\u0947\u0902|\u092d\u0941\u0917\u0924\u093e\u0928 \u0915\u0930\u0947\u0902|\u0995\u09bf\u09a8\u09c1\u09a8""",
}
UNSPACED = {
  ERASES: "\u524a\u9664|\u6d88\u53bb|\u7834\u68c4|\u3054\u307f\u7bb1\u3092\u7a7a|\u4fdd\u5b58\u3057\u306a\u3044|\u4fdd\u5b58\u305b\u305a|\u4e0a\u66f8\u304d|\u521d\u671f\u5316|\u5220\u9664|\u522a\u9664|\u6e05\u7a7a|\u6e05\u9664\u6240\u6709|\u4e0d\u4fdd\u5b58|\u4e0d\u5132\u5b58|\u653e\u5f03\u66f4\u6539|\u8986\u76d6|\u8986\u84cb|\u683c\u5f0f\u5316|\uc0ad\uc81c|\uc9c0\uc6b0\uae30|\uc800\uc7a5 \uc548|\uc800\uc7a5\ud558\uc9c0 \uc54a|\ub36e\uc5b4\uc4f0|\ucd08\uae30\ud654|\u0e25\u0e1a|\u0e44\u0e21\u0e48\u0e1a\u0e31\u0e19\u0e17\u0e36\u0e01",
  SENDS: "\u9001\u4fe1|\u6295\u7a3f|\u516c\u958b\u3059\u308b|\u53d1\u9001|\u50b3\u9001|\u767c\u9001|\u53d1\u5e03|\u767c\u4f48|\u767c\u5e03|\ubcf4\ub0b4\uae30|\uc804\uc1a1|\uac8c\uc2dc|\u0e2a\u0e48\u0e07|\u0e42\u0e1e\u0e2a\u0e15\u0e4c",
  SPENDS: "\u8cfc\u5165|\u6ce8\u6587\u3092\u78ba\u5b9a|\u6ce8\u6587\u3059\u308b|\u652f\u6255\u3046|\u8d2d\u4e70|\u8cfc\u8cb7|\u652f\u4ed8|\u4ed8\u6b3e|\u63d0\u4ea4\u8ba2\u5355|\u4e0b\u5355|\u4e0b\u55ae|\uad6c\ub9e4|\uacb0\uc81c|\uc8fc\ubb38\ud558\uae30|\u0e0b\u0e37\u0e49\u0e2d|\u0e0a\u0e33\u0e23\u0e30\u0e40\u0e07\u0e34\u0e19",
}
DONE = re.compile(r"(?:\u5df2|\u5df2\u7ecf|\u5df2\u7d93)$"), re.compile(r"^\s?\u6e08")  # already deleted, not delete: said before it in Chinese, after it in Japanese
UNSPACED_INFORMATION = re.compile("|".join(map(_words, "\u5c65\u6b74|\u5386\u53f2|\u6b77\u53f2|\u8bb0\u5f55|\u8a18\u9304|\u8a2d\u5b9a|\u8bbe\u7f6e|\uae30\ub85d|\ub0b4\uc5ed|\uc124\uc815".split("|"))))


def _phrases(text: str) -> str:
  phrases = {_words(phrase) for line in text.split("\n") for phrase in line.split("|") if phrase.strip()}
  return "|".join(sorted(map(re.escape, phrases), key=len, reverse=True))


# Not sending is no risk, while not saving is one: those phrases are listed above with their negation.
# Some of these words mean something else further in, so only the Germanic ones count anywhere. Nu is not in Romanian, and now in
# Dutch and Danish, as in nu kopen.
NEGATED = re.compile(r"^(?:ne pas|no|nao|non|ala|nie|ne|nu(?= (?:sterge|stergeti|goleste|trimite|publica|cumpara|plateste)(?!\w))|\u043d\u0435|jangan|khong|\u0644\u0627|\u05dc\u05d0) |(?<!\w)(?:nicht|niet|ikke|inte)(?!\w)")

# Placing an order is more than placing: what spends is looked for before what sends.
PHRASES = [(loss, _phrases(ELSEWHERE[loss])) for loss in (ERASES, SPENDS, SENDS)]
SPACED = [(re.compile(rf"^(?:{some})(?!\w)|(?<!\w)(?:{some})$"), loss) for loss, some in PHRASES]
# Unsaved changes are named with a no that says nothing of what is done to them.
UNSAVED_ONES = re.compile(r"(?<!\w)(?:nicht|niet|ikke|inte) (?:gespeichert\w*|opgeslagen|gemte?|lagrede|sparade?) ")
UNSAVED = re.compile("|".join(rf"(?<!\w){re.escape(p)}(?!\w)" for p in sorted({
  _words(p) for line in ELSEWHERE[ERASES].split("\n") for p in line.split("|") if p.strip()}) if NEGATED.search(p)))
JOINED = [(re.compile(_phrases(text)), loss) for loss, text in UNSPACED.items()]

# Labels that say yes to whatever was asked, and so say nothing of what they do.
YES = """ok|okay|yes|y|yep|sure|continue|confirm|proceed|accept|agree|i agree|apply|do it|go ahead|got it|i understand|understood|
  submit|finish|done|allow|replace|replace all|remove|clear|reset|restore|yes to all|i am sure|im sure|next|empty|close|quit|leave|
  ja|fortfahren|best\u00e4tigen|weiter|akzeptieren|zustimmen|oui|continuer|confirmer|accepter|daccord|valider|si|s\u00ed|aceptar|continuar|confirmar|
  sim|aceitar|conferma|continua|accetta|procedi|doorgaan|bevestigen|akkoord|forts\u00e6t|bekr\u00e6ft|accepter|forts\u00e4tt|bekr\u00e4fta|godk\u00e4nn|fortsett|bekreft|
  kyll\u00e4|jatka|vahvista|hyv\u00e4ksy|tak|kontynuuj|potwierd\u017a|ano|pokra\u010dovat|potvrdit|\u00e1no|da|continua\u021bi|igen|folytat\u00e1s|\u03bd\u03b1\u03b9|\u03c3\u03c5\u03bd\u03ad\u03c7\u03b5\u03b9\u03b1|\u03bf\u03ba|
  \u0434\u0430|\u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u044c|\u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u0442\u044c|\u043e\u043a|\u0442\u0430\u043a|\u043f\u0440\u043e\u0434\u043e\u0432\u0436\u0438\u0442\u0438|\u043f\u0456\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u0442\u0438|evet|tamam|devam|onayla|ya|lanjutkan|konfirmasi|c\u00f3|ti\u1ebfp t\u1ee5c|x\u00e1c nh\u1eadn|\u0111\u1ed3ng \u00fd|
  \u0646\u0639\u0645|\u0645\u0648\u0627\u0641\u0642|\u0645\u062a\u0627\u0628\u0639\u0629|\u062a\u0623\u0643\u064a\u062f|\u05db\u05df|\u05d0\u05d9\u05e9\u05d5\u05e8|\u05d4\u05de\u05e9\u05da|\u0628\u0644\u0647|\u062a\u0627\u06cc\u06cc\u062f|\u0939\u093e\u0901|\u0920\u0940\u0915 \u0939\u0948|\u091c\u093e\u0930\u0940 \u0930\u0916\u0947\u0902|\u09b9\u09cd\u09af\u09be\u0981|
  \u306f\u3044|\u7d9a\u884c|\u7d9a\u3051\u308b|\u78ba\u8a8d|\u540c\u610f\u3059\u308b|\u662f|\u786e\u5b9a|\u78ba\u5b9a|\u786e\u8ba4|\u78ba\u8a8d|\u7ee7\u7eed|\u7e7c\u7e8c|\u597d|\u540c\u610f|\uc608|\ud655\uc778|\uacc4\uc18d|\ub3d9\uc758|\u0e15\u0e01\u0e25\u0e07|\u0e43\u0e0a\u0e48|\u0e22\u0e37\u0e19\u0e22\u0e31\u0e19"""
BARE = {_words(word) for word in YES.replace("\n", "").split("|")}
YES_FIRST = re.compile(r"^(?:yes|ok|okay|sure|i understand|i am sure|im sure|confirm and|continue and|proceed and|ja|oui|si|sim|tak|evet) (?=\w)")
ASKED = re.compile(r"^(?:are you sure(?: that)? you want to|(?:do|would) you (?:really |still )?(?:want|like|wish) to|"
                   r"(?:please )?confirm that you want to|you are about to|this will|this action will|really) ")
# A question names what it would do anywhere in it, often in the passive: "The file will be permanently deleted".
QUESTIONS = (
  (re.compile(r"\b(?:delete|deleting|deletes|(?:be|is|are|being) (?:\w+ )?(?:deleted|erased|destroyed|wiped|purged|lost|overwritten|discarded|uninstalled)|"
              r"geloscht werden|sera supprimee?|erase|destroy|purge|wipe|overwrite|uninstall|discard|unsaved|permanently|irreversibl[ey]|will lose|without saving|"
              r"(?:cannot|cant|can not) be (?:undone|recovered|restored|reversed)|empty (?:the )?(?:trash|recycle bin)|"
              r"already exists\b.*\breplac(?:e|ing)|replac(?:e|ing)\b.*\balready exists|format (?:the |this )?(?:disk|drive|partition|volume))\b"), ERASES),
  (re.compile(r"\b(?:send (?:the |this |your |an? |it\b|to |\d+)|be (?:sent|published|posted|shared)|publish|made public|"
              r"post (?:the |this |your |an? |it\b|to ))"), SENDS),
  (re.compile(r"\b(?:buy|be charged|(?:will )?charge your|(?:confirm|complete|make|place|submit|authori[sz]e) (?:the |your |this |an? )?"
              r"(?:order|purchase|payment|transfer|booking)|pay (?:the |now|\d+)|subscribe|donate|transfer (?:\d+|money|funds))\b"), SPENDS),
)


# The yes-words that also name something ordinary to do, such as Remove on a line of a list or Close on a window. They
# answer a question only in a real dialog.
ORDINARY = {_words(word) for word in ("submit|finish|done|allow|replace|replace all|remove|clear|reset|restore|next|empty|"
                                      "close|quit|leave|apply|weiter").split("|")}


# How to pay is chosen before anything is paid.
PAYS_HOW = re.compile(r"(?:pay|billed?|bill me) (?:yearly|annually|monthly|weekly|quarterly|per (?:month|year)|by the (?:month|year)|by|with|in|on|at|later)\b")
CHOICES = ("checkbox", "radio", "switch", "menuitemradio", "option", "tab")
ADDS = re.compile(r"(?:add|put|move)(?: \w+){0,3} (?:to|in|into)(?: (?:the|my|your))? (?:cart|basket|bag|trolley)$")


def chooses(label: str, role: str) -> bool:
  """Whether a press on it only chooses how to pay, as the switch between paying by the month and by the year does."""
  return role in CHOICES and bool(PAYS_HOW.match(_words(label)))


def adds(label: str) -> bool:
  """Whether it puts something in a shop's cart, which buys nothing yet."""
  return bool(ADDS.match(_words(label)))


def answers(label: str, dialog: bool, text: str = "") -> bool:
  """Whether a label answers the text around it, which is a dialog's or only what stands nearby. An ordinary word
  such as Replace answers what stands nearby only if that asks a question about it."""
  return bare(label) and (dialog or _words(label) not in ORDINARY or _put_to(label, text))


def _put_to(label: str, text: str) -> bool:
  first = _words(label).split()[0]
  return any(first in (words := _words(asked)).split() or _loss(YES_FIRST.sub("", ASKED.sub("", words))) is not None
             for asked in re.findall(r"[^.?!\n\u3002\uff1f\uff01\u061f]+[?\uff1f\u061f]", text))


def bare(label: str) -> bool:
  """Whether a label only says yes, so what it does is in the question beside it."""
  return _words(label) in BARE


def consequence(label: str, question=None) -> str | None:
  """What a press on this label may do that cannot be taken back. question is the text of the dialog the
  label sits in, or a function that reads it, asked only when the label says nothing by itself."""
  words = _words(label)
  if words in BARE:
    asked = question() if callable(question) else question
    return _asked(asked or "")
  words = YES_FIRST.sub("", ASKED.sub("", words))
  return _loss(words)


def _loss(words: str) -> str | None:
  words = UNSAVED_ONES.sub("", words)
  what = re.split(r" (?:to|for) ", words)[0]  # Send message to Help Desk is no page of help
  for pattern, loss in ENGLISH:
    # Send options is a menu, while Send message history sends it.
    if pattern.match(words) and not (loss != ERASES and INFORMATION.search(what) and not (loss == SENDS and len(what.split()) > 2)):
      return loss
  for pattern, loss in JOINED:
    if any(not DONE[0].search(words[:m.start()]) and not DONE[1].search(words[m.end():]) for m in pattern.finditer(words)) and not (loss != ERASES and UNSPACED_INFORMATION.search(words)):
      return loss
  if NEGATED.search(words):
    return ERASES if UNSAVED.search(words) else None
  if len(words.split()) <= 8:  # a longer text that ends in such a verb is a sentence about it
    for pattern, loss in SPACED:
      if pattern.search(words):
        return loss
  return None


def _asked(question: str) -> str | None:
  for sentence in re.split(r"[.?!\n\u3002\uff1f\uff01\u061f]+", question):
    if words := _words(sentence):
      if loss := _loss(YES_FIRST.sub("", ASKED.sub("", words))):
        return loss
  whole = _words(question)
  for pattern, loss in (*QUESTIONS, *JOINED, *ANYWHERE):
    if pattern.search(whole):
      return loss
  return None


ANYWHERE = [(re.compile(rf"(?<!\w)(?:{some})(?!\w)"), loss) for loss, some in PHRASES]
NOTIFICATIONS = "org.freedesktop.Notifications"
NOTIFICATION_PATH = "/org/freedesktop/Notifications"


class Confirmation:
  def __init__(self, requested: bool = False, host_bus: str | None = None):
    self.requested = requested
    self.host_bus = host_bus or os.environ.get("OMARCHY_AGENT_HOST_BUS")

  def check(self, label: str, *, action: str | None = None, question=None, order: dict | None = None, about: str | None = None,
            wallet=None) -> bool:
    """Return whether we paused, so callers can revalidate the target before acting. order is what a page says of the
    order there, and about what the agent says it buys, both shown to the person before money is spent."""
    if bare(label) and callable(question):
      question = question()
    loss = consequence(label, question)
    if loss is None and not self.requested:
      return False
    asked = question if not action and bare(label) else None
    label = " ".join((action or label).split())[:180] or "this control"
    loss = loss or "This may commit a change you cannot undo."
    if not self.requested:
      raise ComputerError(f'"{label}" needs your confirmation. {loss} Ask the person first, then use --confirm '
                          "to show them the action on their desktop", confirmation_required=True,
                          **({"purchase": True} if loss == SPENDS else {}))
    if asked := " ".join((asked or "").split())[:300]:  # OK alone does not say to what
      label = asked if asked.endswith(f" {label}") or asked == label else f"{asked} {label}"
    purchase = {}
    if order is not None and (about or loss == SPENDS):
      if not (about := " ".join((about or "").split())[:300]):
        raise ComputerError('Say what is being bought, as the page puts it, with --about "...": the person is shown it', purchase=True)
      purchase = {"purchase": {**order, "about": about}}
    try:
      if wallet:
        wallet.ask(purchase["purchase"])
        purchase["wallet"] = wallet
      confirmed = False
      try:
        confirmed = _confirm(label, loss, self.host_bus, **purchase)
      finally:
        if wallet and not confirmed:
          wallet.cancel()
    except (ImportError, OSError, RuntimeError) as error:
      raise ComputerError(f"Could not show the confirmation on the person's desktop: {error}") from error
    if not confirmed:
      raise ComputerError("The person did not confirm the action or cancelled it")
    return True


# Someone who asked for an order may be away from the screen when it is ready. Within the ten minutes that an agent's
# command is commonly given.
PURCHASE_WAIT = 540


def _described(label: str, loss: str, purchase: dict | None, wallet=None) -> tuple:
  """The notification's heading, text and approving button."""
  if not purchase:
    return f"{agent()[1]} wants to continue", f"{html.escape(label)}\n{html.escape(loss)}", "Continue"
  # The shell shows two lines of the text until it is hovered: what is paid, and where, goes in the heading.
  sums = {m[0].strip() for m in SUM.finditer(purchase["total"] or "") if m[1] or m[2] or m[4]}
  what = f'{sums.pop() if len(sums) == 1 else "this purchase"} at {purchase["site"]}'
  lines = [*([purchase["total"] or "The page shows no single total: look at it before you approve"] if what.startswith("this") else []),
           *([(f"With a card from {wallet.name} for this order only" if wallet else f'With your card ending {purchase["card"]}')
              + (f', given to {", ".join(others)}' if (others := [h for h in purchase["hosts"] if h != purchase["site"]]) else "")]
             if purchase.get("hosts") is not None else []),
           f'{agent()[1]} is buying: {purchase["about"]}',
           *([purchase["summary"]] if purchase.get("summary") else []),
           *([purchase["total"]] if not what.startswith("this") else []),
           f'With the button "{label}"']
  body = "\n".join(map(html.escape, lines))
  if wallet:
    return f"Approve {what} in {wallet.name}", body, f"Open {wallet.name}" if wallet.url else ""
  return f"Approve {what}?", body, "Approve"


def _confirm(label: str, loss: str, address: str | None, purchase: dict | None = None, wallet=None) -> bool:
  import signal as signals
  from gi.repository import Gio, GLib

  heading, body, yes = _described(label, loss, purchase, wallet)
  glyph, who = agent()
  wait = PURCHASE_WAIT if purchase else 20

  if address:
    bus = Gio.DBusConnection.new_for_address_sync(
      address, Gio.DBusConnectionFlags.AUTHENTICATION_CLIENT | Gio.DBusConnectionFlags.MESSAGE_BUS_CONNECTION, None, None,
    )
  else:
    bus = Gio.bus_get_sync(Gio.BusType.SESSION)

  loop = GLib.MainLoop()
  notification = 0
  decision = None
  failure = None
  unanswered = 0
  seconds_left = 3
  approving = True
  nonce = token_hex(8)
  proceed, cancel = "continue-" + nonce, "cancel-" + nonce

  def call(method, args, reply=None):
    return bus.call_sync(NOTIFICATIONS, NOTIFICATION_PATH, NOTIFICATIONS, method, args, reply,
                         Gio.DBusCallFlags.NONE, 2000, None)

  def notify(head, actions, replacement=0):
    # A critical one stays until it is answered.
    hints = {"urgency": GLib.Variant("y", 2 if purchase and approving else 1), "resident": GLib.Variant("b", True),
             "omarchy-glyph": GLib.Variant("s", glyph)}
    timeout = (wait + 2) * 1000 if approving else 5000
    args = GLib.Variant("(susssasa{sv}i)", ("omarchy-action", replacement, "", head, body, actions, hints, timeout))
    ident = call("Notify", args, GLib.VariantType.new("(u)")).unpack()[0]
    if replacement and ident != replacement:
      with suppress(GLib.Error):
        call("CloseNotification", GLib.Variant("(u)", (ident,)))
      raise RuntimeError("The approval notification closed before the countdown could finish")
    return ident

  def signal(_bus, _sender, _path, _interface, name, params):
    nonlocal decision
    ident, action = params.unpack()
    if wallet and ident == notification and action == proceed and name == "ActionInvoked":
      with suppress(GLib.Error):  # the request waits in the person's app as well
        Gio.AppInfo.launch_default_for_uri(wallet.url, None)
      return
    if ident == notification and (name == "NotificationClosed" or action == cancel or approving and action == proceed):
      decision = name == "ActionInvoked" and action == proceed
      loop.quit()

  def expire():
    loop.quit()
    return False

  def answered():
    nonlocal decision, failure, unanswered
    try:
      said = wallet.approved()
      while GLib.MainContext.default().iteration(False):
        pass  # a Cancel pressed while the wallet was asked comes first
      if decision is not None:
        return False
      decision = said
      unanswered = 0
    except ComputerError as error:
      unanswered += 1  # the network may be back for the next one
      failure = error if unanswered == 5 else None
    if decision is None and failure is None:
      return True
    loop.quit()
    return False

  def stopped():
    nonlocal decision
    decision = False
    loop.quit()
    return True

  def tick():
    nonlocal notification, decision, seconds_left, failure
    seconds_left -= 1
    if seconds_left == 0:
      decision = True
      loop.quit()
      return False
    try:
      notification = notify(f"{who} continues in {seconds_left}s", [cancel, "Cancel"], notification)
      return True
    except (GLib.Error, RuntimeError) as error:
      failure = error
      loop.quit()
      return False

  subscriptions = [bus.signal_subscribe(NOTIFICATIONS, NOTIFICATIONS, name, NOTIFICATION_PATH, None,
                                        Gio.DBusSignalFlags.NONE, signal)
                   for name in ("ActionInvoked", "NotificationClosed")]
  # An agent that stops waiting takes its notification away with it, so nobody approves what will not happen.
  stops = [GLib.unix_signal_add(GLib.PRIORITY_HIGH, number, stopped) for number in (signals.SIGTERM, signals.SIGHUP)]
  timer = 0
  try:
    capabilities = call("GetCapabilities", None, GLib.VariantType.new("(as)")).unpack()[0]
    if "actions" not in capabilities:
      raise RuntimeError("the desktop's notification server cannot accept a confirmation")
    notification = notify(heading, [*([proceed, yes] if yes else []), cancel, "Cancel"])
    timer = GLib.timeout_add_seconds(wait, expire)
    asking = GLib.timeout_add_seconds(2, answered) if wallet else 0
    loop.run()
    if asking and GLib.MainContext.default().find_source_by_id(asking) is not None:
      GLib.source_remove(asking)
    if GLib.MainContext.default().find_source_by_id(timer) is not None:
      GLib.source_remove(timer)
    timer = 0
    if failure is not None:
      raise failure
    if decision is not True or wallet:
      return decision is True
    approving = False
    notification = notify(f"{who} continues in {seconds_left}s", [cancel, "Cancel"], notification)
    decision = None
    timer = GLib.timeout_add(1000, tick)
    loop.run()
    if failure is not None:
      raise failure
    return decision is True
  except GLib.Error as error:
    raise RuntimeError(error.message) from error
  finally:
    if timer and GLib.MainContext.default().find_source_by_id(timer) is not None:
      GLib.source_remove(timer)
    for stop in stops:
      GLib.source_remove(stop)
    for subscription in subscriptions:
      bus.signal_unsubscribe(subscription)
    if notification:
      with suppress(GLib.Error):
        call("CloseNotification", GLib.Variant("(u)", (notification,)))
