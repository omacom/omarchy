package commitment

import "omarchy-computer/rx"

// What a label or a question says it will do. The patterns are Python's, word for word: change them there too until the
// desktop half has moved here as well.

// English says what it does first, and enough other things start with these words that each is spelled out.
var english = []rule{
	{rx.New(`(?:(?:permanently|irreversibly|\w+ and) )?(?:delete|erase|destroy|purge|wipe|shred)(?: (?!key\b)|$)|(?:permanently|irreversibly) remove\b|remove .*\b(?:permanently|irreversibly|forever|for good|account|all records)\b|remove (?:all|everything)\b|empty (?:(?:all|everything|selected|\d+|this|these|the|my|your|an?) )?(?:trash|recycle bin|bin|wastebasket)\b|format (?:the |this )?(?:disk|drive|partition|volume|card)\b|factory reset\b|(?:reset|clear) (?:everything|all data)\b|erase\b|(?:discard|abandon)(?:$| (?:all |my |the |these |your )?(?:changes?|drafts?|edits?|work|file|document|all)\b)|(?:close|quit|exit|leave|continue) without saving\b|(?:dont|do not) save(?:$| (?:changes|and)\b)|overwrite\b|uninstall\b|close (?:my |your )?account\b|deactivate (?:my |your )?account\b`), Erases},
	{rx.New(`send(?:$| (?:\d+|now|anyway|all|later|and|to|(?:an? |the |this |my )?(?:message|e ?mail|mail|reply|invitations?|invites?|sms|text|request|invoice|quote|contract|file|files|report|newsletter|campaign))\b)|(?:post|publish|tweet|broadcast)(?:$| (?:now|anyway|to|all|changes|(?:an? |the |this |my )?(?:message|reply|comment|article|story|page|site|post|release|video|update))\b)|reply all\b|submit (?:review|post|comment|application|report)\b|share (?:now|publicly|with everyone)\b|go live\b|invite (?:all|everyone|people|members)\b`), Sends},
	{rx.New(`(?:buy|purchase|pay|donate|bid)\b|(?:swipe|slide) to (?:buy|pay|order|place)\b|(?:agree|accept|confirm|book|reserve|checkout|check out|verify|sign|submit|continue)(?: and| to)? (?:pay|buy|purchase|subscribe|place)\b|transfer (?:money|funds|now)\b|send (?:the )?(?:money|payment|funds)\b|(?:complete|finish) (?:checkout|purchase|order|payment)\b|place (?:the |your |my |an? )?(?:order|bid)\b|(?:confirm|submit|authori[sz]e|approve) (?:the |your |my )?(?:and pay|purchase|payment|booking|order|transfer|subscription)\b|(?:order|book|rent|reserve|subscribe|upgrade|renew) now\b|subscribe(?:$| for \d)|start (?:my |your )?(?:free )?(?:trial|subscription)\b|accept (?:the )?(?:offer|quote)\b`), Spends},
}

var information = rx.New(`\b(?:history|settings|attention|help|guide|preferences|policy|options)\b`)

// Elsewhere the verb can come first (Eliminar cuenta), last (Konto löschen) or run into the rest (アカウントを削除), so a
// phrase counts at either end of a label, and in scripts written without spaces anywhere in it. Placing an order is more
// than placing: what spends is looked for before what sends.
var elsewhere = []phrases{
	{`löschen|endgültig löschen|entfernen und löschen|papierkorb leeren|verwerfen|nicht speichern|überschreiben|deinstallieren|formatieren
supprimer|effacer|vider la corbeille|abandonner les modifications|ne pas enregistrer|écraser|désinstaller|formater
eliminar|borrar|suprimir|vaciar la papelera|descartar|no guardar|sobrescribir|desinstalar|formatear
excluir|apagar|esvaziar a lixeira|esvaziar lixeira|não salvar|não guardar|substituir tudo|formatar
elimina|eliminare|cancella definitivamente|svuota cestino|svuota il cestino|scarta|non salvare|sovrascrivi|disinstalla|formatta
verwijderen|wissen|prullenbak legen|prullenbak leegmaken|niet opslaan|overschrijven|weggooien
slet|slette|tøm papirkurv|tøm papirkurven|kassér|kassere|gem ikke|gem ikke ændringer|overskriv|afinstaller
ta bort|radera|töm papperskorgen|kasta|spara inte|skriv över|avinstallera|slett|tøm papirkurven|forkast|ikke lagre
poista|poista pysyvästi|tyhjennä roskakori|älä tallenna|hylkää
usuń|skasuj|opróżnij kosz|odrzuć|nie zapisuj|nadpisz|odinstaluj|smazat|odstranit|vysypat koš|zahodit|neukládat|vymazať|odstrániť
șterge|ștergeți|golește coșul|törlés|töröl|végleges törlés|elvetés|διαγραφή|οριστική διαγραφή
удалить|стереть|очистить корзину|не сохранять|перезаписать|видалити|очистити кошик|не зберігати|изтриване|изтрий
sil|kalıcı olarak sil|çöp kutusunu boşalt|kaydetme|üzerine yaz|hapus|hapus permanen|kosongkan sampah|buang|jangan simpan|xóa|xóa vĩnh viễn|không lưu
حذف|حذف نهائي|إفراغ سلة المهملات|عدم الحفظ|מחק|מחיקה|حذف کردن|حذف کریں|हटाएं|मिटाएं|মুছুন`, Erases},
	{`kaufen|jetzt kaufen|bezahlen|zahlungspflichtig bestellen|bestellen|jetzt buchen|spenden|abonnieren
acheter|payer|commander|passer la commande|passer commande|réserver maintenant|faire un don|sabonner
comprar|pagar|realizar pedido|hacer pedido|finalizar compra|fazer pedido|reservar ahora|donar|doar|suscribirse
acquista|compra|paga|ordina|effettua ordine|prenota ora|kopen|nu kopen|betalen|bestelling plaatsen
køb|køb nu|betal|afgiv bestilling|bestil|köp|betala|beställ|kjøp|osta|maksa|tilaa
kup|kup teraz|zapłać|zamów|koupit|zaplatit|objednat|kúpiť|cumpără|plătește|vásárlás|fizetés|αγορά|πληρωμή
купить|оплатить|заказать|оформить заказ|купити|сплатити|замовити|плащане
satın al|öde|sipariş ver|beli|bayar|pesan sekarang|mua|mua ngay|thanh toán|đặt hàng
شراء|ادفع|دفع|קנה|שלם|תשלום|خرید|پرداخت|खरीदें|भुगतान करें|কিনুন`, Spends},
	{`senden|abschicken|absenden|veröffentlichen|posten|envoyer|publier|enviar|publicar|postar|invia|inviare|pubblica
versturen|verzenden|publiceren|plaatsen|send besked|send mail|offentliggør|skicka|publicera|publiser|lähetä|julkaise
wyślij|opublikuj|odeslat|zveřejnit|odoslať|trimite|publică|küldés|közzététel|αποστολή|δημοσίευση
отправить|опубликовать|надіслати|опублікувати|изпращане|gönder|yayınla|kirim|kirimkan|terbitkan|gửi|đăng
إرسال|نشر|שלח|שליחה|פרסם|ارسال|भेजें|পাঠান`, Sends},
}

var unspaced = []phrases{
	{`削除|消去|破棄|ごみ箱を空|保存しない|保存せず|上書き|初期化|删除|刪除|清空|清除所有|不保存|不儲存|放弃更改|覆盖|覆蓋|格式化|삭제|지우기|저장 안|저장하지 않|덮어쓰|초기화|ลบ|ไม่บันทึก`, Erases},
	{`送信|投稿|公開する|发送|傳送|發送|发布|發佈|發布|보내기|전송|게시|ส่ง|โพสต์`, Sends},
	{`購入|注文を確定|注文する|支払う|购买|購買|支付|付款|提交订单|下单|下單|구매|결제|주문하기|ซื้อ|ชำระเงิน`, Spends},
}

// Already deleted, not delete: said before it in Chinese, after it in Japanese.
var doneBefore, doneAfter = rx.New(`(?:\u5df2|\u5df2\u7ecf|\u5df2\u7d93)$`), rx.New(`^\s?\u6e08`)
var unspacedInformation = rx.New(`履歴|历史|歷史|记录|記錄|設定|设置|기록|내역|설정`)

// Not sending is no risk, while not saving is one: those phrases are listed above with their negation. Some of these
// words mean something else further in, so only the Germanic ones count anywhere. Nu is not in Romanian, and now in Dutch
// and Danish, as in nu kopen.
var negated = rx.New(`^(?:ne pas|no|nao|non|ala|nie|ne|nu(?= (?:sterge|stergeti|goleste|trimite|publica|cumpara|plateste)(?!\w))|\u043d\u0435|jangan|khong|\u0644\u0627|\u05dc\u05d0) |(?<!\w)(?:nicht|niet|ikke|inte)(?!\w)`)

// Unsaved changes are named with a no that says nothing of what is done to them.
var unsavedOnes = rx.New(`(?<!\w)(?:nicht|niet|ikke|inte) (?:gespeichert\w*|opgeslagen|gemte?|lagrede|sparade?) `)

// Labels that say yes to whatever was asked, and so say nothing of what they do.
const yes = `ok|okay|yes|y|yep|sure|continue|confirm|proceed|accept|agree|i agree|apply|do it|go ahead|got it|i understand|understood
submit|finish|done|allow|replace|replace all|remove|clear|reset|restore|yes to all|i am sure|im sure|next|empty|close|quit|leave
ja|fortfahren|bestätigen|weiter|akzeptieren|zustimmen|oui|continuer|confirmer|accepter|daccord|valider|si|sí|aceptar|continuar|confirmar
sim|aceitar|conferma|continua|accetta|procedi|doorgaan|bevestigen|akkoord|fortsæt|bekræft|accepter|fortsätt|bekräfta|godkänn|fortsett|bekreft
kyllä|jatka|vahvista|hyväksy|tak|kontynuuj|potwierdź|ano|pokračovat|potvrdit|áno|da|continuați|igen|folytatás|ναι|συνέχεια|οκ
да|продолжить|подтвердить|ок|так|продовжити|підтвердити|evet|tamam|devam|onayla|ya|lanjutkan|konfirmasi|có|tiếp tục|xác nhận|đồng ý
نعم|موافق|متابعة|تأكيد|כן|אישור|המשך|بله|تایید|हाँ|ठीक है|जारी रखें|হ্যাঁ
はい|続行|続ける|確認|同意する|是|确定|確定|确认|確認|继续|繼續|好|同意|예|확인|계속|동의|ตกลง|ใช่|ยืนยัน`

// The yes-words that also name something ordinary to do, such as Remove on a line of a list or Close on a window. They
// answer a question only in a real dialog.
const ordinaryYes = `submit|finish|done|allow|replace|replace all|remove|clear|reset|restore|next|empty|close|quit|leave|apply|weiter`

var yesFirst = rx.New(`^(?:yes|ok|okay|sure|i understand|i am sure|im sure|confirm and|continue and|proceed and|ja|oui|si|sim|tak|evet) (?=\w)`)
var askedFirst = rx.New(`^(?:are you sure(?: that)? you want to|(?:do|would) you (?:really |still )?(?:want|like|wish) to|(?:please )?confirm that you want to|you are about to|this will|this action will|really) `)

// A question names what it would do anywhere in it, often in the passive: "The file will be permanently deleted".
var questions = []rule{
	{rx.New(`\b(?:delete|deleting|deletes|(?:be|is|are|being) (?:\w+ )?(?:deleted|erased|destroyed|wiped|purged|lost|overwritten|discarded|uninstalled)|geloscht werden|sera supprimee?|erase|destroy|purge|wipe|overwrite|uninstall|discard|unsaved|permanently|irreversibl[ey]|will lose|without saving|(?:cannot|cant|can not) be (?:undone|recovered|restored|reversed)|empty (?:the )?(?:trash|recycle bin)|already exists\b.*\breplac(?:e|ing)|replac(?:e|ing)\b.*\balready exists|format (?:the |this )?(?:disk|drive|partition|volume))\b`), Erases},
	{rx.New(`\b(?:send (?:the |this |your |an? |it\b|to |\d+)|be (?:sent|published|posted|shared)|publish|made public|post (?:the |this |your |an? |it\b|to ))`), Sends},
	{rx.New(`\b(?:buy|be charged|(?:will )?charge your|(?:confirm|complete|make|place|submit|authori[sz]e) (?:the |your |this |an? )?(?:order|purchase|payment|transfer|booking)|pay (?:the |now|\d+)|subscribe|donate|transfer (?:\d+|money|funds))\b`), Spends},
}

// How to pay is chosen before anything is paid.
var paysHow = rx.New(`(?:pay|billed?|bill me) (?:yearly|annually|monthly|weekly|quarterly|per (?:month|year)|by the (?:month|year)|by|with|in|on|at|later)\b`)
var addsToCart = rx.New(`(?:add|put|move)(?: \w+){0,3} (?:to|in|into)(?: (?:the|my|your))? (?:cart|basket|bag|trolley)$`)
