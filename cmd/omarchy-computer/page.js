// Runs in an isolated world of its own on each page, out of the page's reach: numbers the page's controls,
// lists them, and finds, aims at and fills them for `omarchy agent browser`. Numbers live on the elements, so a
// control keeps its number for as long as the page keeps it, and a new one gets the next.
(() => {
  // A page Back restores from the cache keeps its script, and carries on from the tab's latest number too.
  if (window.__omarchy?.of === window.__omarchyOf) return window.__omarchy.after(window.__omarchyBase || 0)
  const joins = text => /\b(sign[- ]?up|join(?! (?:the |a )?(?:meeting|call|room))|register|create (an? |my |your )?(\w+ )?account)\b/i.test(text), signs = text => /\b(log|sign)[- ]?in\b/i.test(text)
  // A page can check validity on every edit, even on Space or a newline in a textarea.
  const editing = () => { state.editing = true }
  const acting = () => { state.editing = false }
  const invalid = event => { if (!state.editing) state.invalid = event.target.form }
  const state = { top: window.__omarchyBase || 0, elements: new Map() }
  const CONTROLS = [
    "a[href]", "button", "input:not([type=hidden])", "select", "textarea", "summary", "[contenteditable='']",
    "[contenteditable=true]", "[tabindex]:not([tabindex='-1'])", ".pac-item",  // an address that Google Places offers
    ...["button", "link", "checkbox", "radio", "tab", "menuitem", "menuitemcheckbox", "menuitemradio", "option",
        "switch", "combobox", "textbox", "searchbox", "slider", "spinbutton", "treeitem"].map(r => `[role=${r}]`),
  ].join(",")
  const INPUT_ROLES = { checkbox: "checkbox", radio: "radio", button: "button", submit: "button", reset: "button",
                        image: "button", range: "slider", number: "spinbutton", search: "searchbox", file: "file",
                        color: "color" }
  const SECRET_FILL = /(^|\s)(current-password|new-password|one-time-code|cc-number|cc-csc|cc-exp\S*)(\s|$)/
  // As omarchy computer tells a secret field by its label: the page's markup alone often does not say.
  const SECRET_WORDS = /pass(word|wd|phrase|code|key)|\bpin\b|secret|\botp\b|one.time|verification code|auth\w* code|card number|security code|\bcvc\b|\bcvv\b|\bcsc\b|\bccn(um)?\b/i

  // The page in a frame of the same site, which is worked in as part of the one around it. Another site's is out of reach.
  const inside = el => {
    if (!/^i?frame$/i.test(el.tagName)) return null
    try { return el.contentDocument?.body ? el.contentDocument : null } catch { return null }
  }
  // Where a frame's own corner stands on the page.
  const corner = doc => {
    let x = 0, y = 0
    for (let frame = doc.defaultView?.frameElement; frame; frame = frame.ownerDocument.defaultView?.frameElement) {
      const r = frame.getBoundingClientRect()
      x += r.left + frame.clientLeft
      y += r.top + frame.clientTop
    }
    return { x, y }
  }

  const clean = text => (text || "").replace(/[\s\u200b\ufeff]+/g, " ").trim()
  const cut = (text, n = 80) => text.length > n ? text.slice(0, n - 1) + "…" : text
  const tag = el => el.tagName.toLowerCase()

  const role = el => {
    const r = el.getAttribute("role")
    if (r) return r.split(" ")[0]
    const t = tag(el)
    if (t === "a") return "link"
    if (t === "button" || t === "summary") return "button"
    if (t === "select") return el.multiple ? "listbox" : "combobox"
    if (t === "textarea") return "textbox"
    if (t === "input") return INPUT_ROLES[(el.type || "text").toLowerCase()] || "textbox"
    if (el.isContentEditable) return "textbox"
    return "control"
  }

  // How a field with a picker of the browser's own is written, whatever it looks like on the page.
  const WRITTEN = { date: "yyyy-mm-dd", time: "hh:mm", month: "yyyy-mm", week: "yyyy-Www", "datetime-local": "yyyy-mm-ddThh:mm" }

  // Takes typed text: not a checkbox, a slider, a file or a button, however it is styled.
  const NOT_TYPED = ["checkbox", "radio", "range", "color", "file", "submit", "button", "reset", "image", "hidden"]
  const typed = el => (tag(el) === "input" && !NOT_TYPED.includes((el.type || "text").toLowerCase())) ||
    tag(el) === "textarea" || el.isContentEditable || ["textbox", "searchbox", "spinbutton"].includes(el.getAttribute("role"))

  // Every word the page uses for a field, not only the one shown as its name, and ids split at their capitals.
  const secret = (el, marked = true) => {
    if (!typed(el) && tag(el) !== "select") return false
    if (marked && el.__omarchySecret || el.type === "password" || SECRET_FILL.test(el.getAttribute("autocomplete") || "")) return true
    const said = [el.getAttribute("aria-label"), labelledBy(el), el.labels && [...el.labels].map(labelText).join(" "), beside(el), led(el),
                  el.getAttribute("name"), el.id, el.getAttribute("placeholder"), el.getAttribute("title")]
      .join(" ").replace(/([a-z])([A-Z])/g, "$1 $2").replace(/[_-]+/g, " ")
    return SECRET_WORDS.test(said)
  }

  // Ids are looked up where the field lives, so a label inside a shadow root is found.
  const labelledBy = el => (el.getAttribute("aria-labelledby") || "").split(/\s+/).filter(Boolean)
    .map(id => (el.getRootNode().getElementById?.(id) || document.getElementById(id)))
    .map(e => e ? e.innerText || e.textContent : "").join(" ")  // a hidden label still names the field

  // A label's words without those of the fields inside it, such as a select's options.
  const labelText = label => [...label.childNodes].map(n => n.nodeType !== 1 ? n.textContent
    : n.matches("input, select, textarea, button") ? "" : n.innerText).join(" ")

  // The label drawn beside a field that its page has not tied to it, where there is no other field it could be for.
  const beside = el => {
    if (!el.matches("input, select, textarea, [contenteditable], [role=combobox], [role=textbox]") || el.labels?.length) return ""
    for (let up = el.parentElement, n = 0; up && n < 5; up = up.parentElement, n++) {
      if (up.querySelectorAll("input:not([type=hidden]), select, textarea, [contenteditable=true]").length > 1) return ""
      const labels = [...up.querySelectorAll("label")]
      if (labels.length) return labels.length === 1 && !labels[0].htmlFor ? labelText(labels[0]) : ""
    }
    return ""
  }

  // The short words right before a field, or the term it is the answer to: they say more than an example of what goes in it.
  const led = el => {
    if (!el.matches("select, textarea, input:not([type=checkbox], [type=radio], [type=submit], [type=button], [type=reset], [type=image])")) return ""
    let last = el.previousSibling
    while (last?.nodeType === 3 && !clean(last.data)) last = last.previousSibling
    const text = last?.nodeType === 3 ? clean(last.data) : ""
    if (/[\p{L}\p{N}]/u.test(text)) return text.length <= 30 ? text.replace(/\s*[:\uff1a]$/, "") : ""
    const answer = el.closest("dd"), term = answer?.previousElementSibling
    return term?.matches("dt") && answer.querySelector("input:not([type=hidden]), select, textarea") === el && clean(term.innerText).length <= 40 ? clean(term.innerText) : ""
  }

  // The words a page puts into a component's own button or box, which stand in the page and not in the component.
  const slotted = el => {
    if (!(el.getRootNode() instanceof ShadowRoot)) return ""
    const slots = [el, ...(el.labels || [])].flatMap(e => [...e.querySelectorAll("slot")])
    return slots.flatMap(slot => slot.assignedNodes({ flatten: true })).map(n => n.nodeType === 3 ? n.textContent : n.innerText || "").join(" ")
  }

  const name = el => {
    const tried = [
      () => el.getAttribute("aria-label"),
      () => labelledBy(el),
      () => el.labels && [...el.labels].map(labelText).join(" "),
      () => tag(el) === "input" && ["submit", "button", "reset"].includes(el.type) ? el.value : "",
      () => ["input", "textarea", "select"].includes(tag(el)) || el.isContentEditable ? "" : el.innerText ?? (el.matches("text") ? el : el.querySelector("text"))?.textContent,
      () => slotted(el),
      () => el.querySelector?.("img[alt]")?.alt,
      () => beside(el),
      () => led(el),
      () => el.getAttribute("placeholder") || el.getAttribute("title") || el.getAttribute("alt"),
      () => el.matches("input[type=checkbox], input[type=radio]") && el.nextSibling?.nodeType === 3 ? el.nextSibling.textContent : "",
      () => el.matches("input, select, textarea") && el.closest("td, [role=gridcell], [role=cell]")?.querySelectorAll("input:not([type=hidden]), select, textarea").length === 1 ? cell(el).join(", ") : "",
      () => el.getAttribute("name"),
    ]
    let sign = ""
    for (const get of tried) {
      const text = clean(get())
      if (/[\p{L}\p{N}]/u.test(text)) return cut(text)
      sign = sign || text  // a mere ✎, where nothing says it in words
    }
    return cut(clean(unlabelled(el)) || sign)
  }

  // What a control is called that its page gives no name to: an icon's own title, a field's id, and of a box to tick,
  // the words it stands beside.
  const unlabelled = el => {
    const title = el.querySelector?.("svg title")?.textContent
    if (clean(title)) return title
    if (el.matches("select, textarea, input:not([type=checkbox], [type=radio])")) return el.id.replace(/[_-]+/g, " ")
    if (!el.matches("input, [role=checkbox], [role=radio], [role=switch]")) return ""
    for (let up = el.parentElement, n = 0; up && n < 4; up = up.parentElement, n++) {
      if (up.querySelectorAll("input:not([type=hidden]), [role=checkbox], [role=radio], [role=switch]").length > 1) return ""
      const said = clean(up.innerText)
      if (said) return said.length <= 80 ? said : ""
    }
    return ""
  }

  // Where a cell of a table stands: its row's first words and its column's.
  const cell = el => {
    const at = el.closest("td, [role=gridcell], [role=cell]"), line = at?.closest("tr, [role=row]"), table = line?.closest("table, [role=grid], [role=table]")
    if (!table) return []
    const index = [...line.children].indexOf(at), top = table.querySelector("tr, [role=row]")
    return [index > 0 && line.children[0].innerText, top !== line && top.children.length === line.children.length && top.children[index]?.innerText]
      .map(text => clean(text || "")).filter(text => text && text.length <= 40)
  }

  // Which row a control is of, where others have its name: the most of the page around it that holds none of them, by its
  // heading, its link or its first words. The twins before and after it in the page are the nearest.
  const row = (el, twins, common, more = 1) => {
    if (twins.some(twin => twin.closest("tr, [role=row]") === el.closest("tr, [role=row]"))) {
      const stands = cell(el)
      if (stands.length) return cut(stands.join(", "), 60).replace(/\|/g, "/")
    }
    let around = null
    for (let up = el.parentElement; up && up !== el.ownerDocument.body && !twins.some(twin => up.contains(twin)); up = up.parentElement) around = up
    if (!around) return ""
    const own = name(el), first = [...around.querySelectorAll("h1, h2, h3, h4, h5, h6, [role=heading], th, a[href]")].map(e => clean(e.innerText))
    const said = [...first, ...(around.innerText || "").split(/[\n\t]/).map(clean)].filter(text => text && text !== own && !(own.endsWith("…") && text.startsWith(own.slice(0, -1))) && !common.has(text) && /[\p{L}\p{N}]/u.test(text))
    return cut([...new Set(said)].slice(0, more).join(", "), 60 * more).replace(/\|/g, "/")
  }

  // The short words right before a control, as the Estimate that a value reading None stands for.
  const before = el => {
    for (let at = el; at && at !== el.ownerDocument.body; at = at.parentElement) {
      let last = at.previousElementSibling
      while (last && !clean(last.innerText)) last = last.previousElementSibling
      if (last) return clean(last.innerText).length <= 40 && !last.matches(CONTROLS) && !last.querySelector(CONTROLS) ? clean(last.innerText).replace(/\|/g, "/") : ""
    }
    return ""
  }

  const value = el => {
    const t = tag(el)
    if (t === "select") return secret(el) ? (el.value ? "••••" : "") : cut(clean([...el.selectedOptions].map(o => o.label).join(", ")), 200)
    if (t === "input" && ["checkbox", "radio", "submit", "button", "reset", "image"].includes(el.type)) return undefined
    if (t === "input" || t === "textarea") return secret(el) ? (el.value ? "••••" : "") : cut(el.value, 200)
    if (el.isContentEditable) {
      if (secret(el)) return clean(el.innerText) ? "••••" : ""
      // With its line breaks, or a small model writes a file or a letter back as one line.
      return cut(el.innerText.split("\n").map(line => line.replace(/[\s\u200b\ufeff]+$/, "").replace(/[\u00a0\u200b\ufeff]/g, " ")).join("\n").replace(/\n{3,}/g, "\n\n").trim(), 400)
    }
    const now = el.getAttribute("aria-valuenow")
    return now === null ? undefined : secret(el) ? "••••" : now
  }

  const active = () => {
    let a = document.activeElement
    for (let next = a; next; next = a?.shadowRoot?.activeElement || a && inside(a)?.activeElement) a = next
    return a
  }

  // A form that takes an email address and nothing else, and says of itself or right around it that it is for a
  // newsletter. It stands at the foot of many a page, where it is easily taken for the way to an account.
  const newsletter = el => {
    const form = el.closest("form")
    if (!form || !(el.matches("input[type=email]") || el.matches("button, input[type=submit]"))) return false
    const fields = [...form.querySelectorAll("input, textarea, select")]
      .filter(f => !["hidden", "submit", "button", "checkbox", "radio"].includes(f.type) && !f.closest("[aria-hidden=true]"))
    if (fields.length !== 1 || fields[0].type !== "email") return false
    const said = [form, form.parentElement].flatMap(e => [e.id, e.getAttribute("class"), e.getAttribute("action"), e.getAttribute("aria-label")])
    return /newsletter|mailing.?list|list-manage\.com/i.test([...said, form.innerText].join(" "))
  }

  const states = el => {
    const s = []
    const disabled = el.matches(":disabled") || el.getAttribute("aria-disabled") === "true"
    if (el === active()) s.push("focused")
    if (disabled) s.push("disabled")
    if (el.checked || el.getAttribute("aria-checked") === "true") s.push("checked")
    const expanded = el.getAttribute("aria-expanded")
    if (expanded === "true") s.push("expanded")
    if (expanded === "false") s.push("collapsed")
    if (el.getAttribute("aria-selected") === "true") s.push("selected")
    if (typed(el) && !el.readOnly && !disabled) s.push("editable")
    if (tag(el) === "input" && WRITTEN[el.type]) s.push(WRITTEN[el.type])
    if (secret(el)) s.push("secret")
    if (newsletter(el)) s.push("newsletter")
    if (!typed(el) && carries(el)) s.push("draggable")
    return s
  }

  // Whether a control is what its page lets one drag: it says so, or has the hand that does. Of a card that holds several
  // controls, the first.
  const grabs = el => el.getAttribute("draggable") === "true" || /drag|sort/i.test(el.getAttribute("aria-roledescription") || "") || /^(-webkit-)?(grab|move)$/.test(getComputedStyle(el).cursor) || /(^|[\s-])draggable(\s|$)/.test(el.getAttribute("class"))
  const carries = el => {
    if (grabs(el)) return true
    const card = el.closest("[draggable=true]")
    return !!card && card.querySelector(CONTROLS) === el
  }

  // Where a site checks that a person is there: a puzzle laid over the page, or a box to tick. It is another site's, and says
  // nothing here: of one kind only the frame can be seen, of the other only the place it stands in and the field for its answer.
  const personal = () => {
    const seen = el => el && el.offsetWidth >= 250 && el.offsetHeight >= 50 && el.checkVisibility({ opacityProperty: true, visibilityProperty: true }) && box(el) && el.getBoundingClientRect().bottom > 0
    const frames = [...every(document)].filter(el => el.matches("iframe") && /(hcaptcha|recaptcha|arkoselabs|funcaptcha|challenges\.cloudflare)/i.test(`${el.src} ${el.title}`) && !el.closest(".grecaptcha-badge"))
    return [...frames, ...[...document.getElementsByName("cf-turnstile-response")].map(el => el.parentElement)].filter(seen)
  }
  const answered = () => ["h-captcha-response", "g-recaptcha-response", "cf-turnstile-response"].some(name => [...document.getElementsByName(name)].some(el => el.value))
  // Whether nothing goes on without it. A box beside fields still to fill in can wait, and may tick itself meanwhile.
  const puzzle = () => {
    const there = personal()
    return there.some(el => el.offsetHeight >= 250) || there.length > 0 && !answered()
      && ![...every(document)].some(el => el.matches("input:not([type=hidden], [type=checkbox], [type=radio], [type=submit], [type=button]), textarea") && !el.value && !/-response$/.test(el.name) && box(el))
  }
  const box = el => {
    const r = el.getBoundingClientRect()
    if (r.width < 1 || r.height < 1) return null
    const style = getComputedStyle(el)
    if (style.visibility === "hidden" || style.display === "none") return null
    // In a part that is faded out until its turn comes, and is said to be hidden.
    if (el.closest("[aria-hidden=true]") && !el.parentElement?.checkVisibility({ opacityProperty: true })) return null
    // A box to tick is often drawn by something else under it, and is itself see-through but there to press.
    if (Number(style.opacity) === 0 && !el.matches("input[role=combobox]") && !(r.width > 7 && r.height > 7 && el.matches("input[type=checkbox], input[type=radio]") && !el.labels.length)) return null
    if (el.ownerDocument === document) return r
    const { x, y } = corner(el.ownerDocument)
    return new DOMRect(r.x + x, r.y + y, r.width, r.height)
  }

  // What stands on the page for a control: itself, or the label drawn in place of a check box or radio button that is
  // kept invisible, as most styled ones are. Pressing the label presses it.
  const stand = el => {
    const r = box(el)
    if (!el.matches("input[type=checkbox], input[type=radio]") || r && r.width > 3 && r.height > 3) return el
    return [...el.labels].find(box) || el
  }

  // Everything on a page, with what its components and frames hold.
  function* every(root) {
    for (const el of root.querySelectorAll("*")) {
      yield el
      if (el.shadowRoot) yield* every(el.shadowRoot)
      else if (inside(el) && box(el)) yield* every(inside(el))
    }
  }

  function* controls(root) {
    for (const el of root.querySelectorAll("*")) {
      if (el.matches(CONTROLS) || pressable(el)) yield el
      if (el.shadowRoot) yield* controls(el.shadowRoot)
      else if (inside(el) && box(el)) yield* controls(inside(el))
    }
  }

  // Something its page made to be pressed without saying so, as many a ✕ is: it takes the press by itself, or turns the
  // pointer into a hand where what is around it does not. Not what only holds controls, or is held by one.
  const pressable = el => {
    if (/^(html|body|main|form|label|svg|script|style|option|iframe)$/i.test(el.tagName) || el.childElementCount > 8) return false
    // A picture, or a part of a drawing such as the pin on a map, only where it can be dragged.
    if (el.matches("img[alt]") || el.ownerSVGElement) return /^(grab|move)$/.test(getComputedStyle(el).cursor) && getComputedStyle(el.parentElement).cursor !== getComputedStyle(el).cursor && !el.parentElement.closest(CONTROLS) && !!name(el)
    if (el.getAttribute("role") === "gridcell") return !el.querySelector(CONTROLS) && !!clean(el.innerText)
    const own = el.hasAttribute("onclick") || el.getAttribute("draggable") === "true", hand = getComputedStyle(el).cursor
    if (!own && (!/^(pointer|grab|move)$/.test(hand) || el.parentElement && getComputedStyle(el.parentElement).cursor === hand)) return false
    const said = clean(el.innerText)
    return said.length > 0 && said.length <= 120 && !el.closest(`${CONTROLS}, label`) && !el.querySelector(CONTROLS)
  }

  const number = el => {
    if (!el.__omarchyN) el.__omarchyN = ++state.top
    if (!state.elements.has(el.__omarchyN)) {
      state.elements.set(el.__omarchyN, new WeakRef(el))
    }
    return el.__omarchyN
  }

  // listed: the agent has now seen it so, and a press later refuses it if it no longer reads the same.
  const describe = (el, listed = false) => {
    const e = { n: number(el), role: role(el), name: name(el) }
    if (listed) el.__omarchySaid = `${e.role}\n${e.name}`
    const v = value(el)
    if (v !== undefined) e.value = v
    const s = states(el)
    if (s.length) e.states = s
    if (s.includes("editable") && (el.hasAttribute("aria-autocomplete") || el.getAttribute("autocomplete") === "off")) e.suggests = true
    return e
  }

  const element = n => {
    const el = state.elements.get(n)?.deref()
    return el && el.isConnected ? el : null
  }

  const at = (x, y, doc = document) => {
    let hit = doc.elementFromPoint(x, y)
    while (hit && hit.shadowRoot) {
      const inner = hit.shadowRoot.elementFromPoint(x, y)
      if (!inner || inner === hit) break
      hit = inner
    }
    if (!hit || !inside(hit)) return hit
    const r = hit.getBoundingClientRect()
    return at(x - r.left - hit.clientLeft, y - r.top - hit.clientTop, inside(hit)) || hit
  }

  // Where the page is empty, to press as a person does to put away a calendar or a menu that floats over it. Not for a
  // dialog or a banner, which wants an answer.
  const aside = hit => {
    let float = hit
    while (float && getComputedStyle(float).position !== "absolute") float = float.parentElement
    if (!float || hit.closest(DIALOG) || hit.ownerDocument !== document) return null
    for (let y = 4; y < innerHeight; y += 24)
      for (const x of [4, innerWidth - 24, innerWidth / 2]) {
        const under = document.elementFromPoint(x, y)
        if (under === document.body || under === document.documentElement) return { x, y }
      }
    return null
  }

  // Scroll to a control, but not what the page keeps from scrolling, unless that is the only way: in one that shows its
  // parts one at a time, another would come to stand over it.
  const bring = el => {
    const kept = []
    for (let up = el.parentElement; up && up !== up.ownerDocument.body; up = up.parentElement)
      if (up.scrollHeight > up.clientHeight && getComputedStyle(up).overflowY === "hidden") kept.push([up, up.scrollTop])
    el.scrollIntoView({ block: "center", inline: "center", behavior: "instant" })
    // What stands still in a frame is not brought along by the page around the frame.
    const r = el.ownerDocument !== document && box(el), y = r && r.top + r.height / 2
    if (r && (y < 0 || y >= innerHeight)) scrollBy({ top: y - innerHeight / 2, behavior: "instant" })
    for (const [up, was] of kept) {
      const now = up.scrollTop
      if (now === was) continue
      up.scrollTop = was
      const r = el.getBoundingClientRect(), around = up.getBoundingClientRect(), y = r.top + r.height / 2
      if (y < around.top || y > around.bottom) up.scrollTop = now
    }
  }

  const within = (node, el) => {
    for (let n = node; n; n = n.parentElement || n.getRootNode()?.host || (n.ownerDocument !== document && n.ownerDocument.defaultView?.frameElement)) if (n === el) return true
    return false
  }

  const DIALOG = "dialog, [role=dialog], [role=alertdialog]"
  // What the dialog around a control says or, as many a dialog has no role, the most of the page around it that is
  // short enough to be a question.
  const question = el => {
    const dialog = el.closest(DIALOG)
    if (dialog) return cut(clean(dialog.innerText), 2000)
    let text = ""
    for (let at = el.parentElement; at; at = at.parentElement) {
      let wider = clean(at.innerText)
      // What stands around every page, such as Subscribe under a newsletter, asks nothing of this.
      for (const aside of at.querySelectorAll("nav, footer, form")) if (!within(el, aside) && (!aside.matches("form") || [...aside.querySelectorAll("input")].some(newsletter))) wider = clean(wider.replace(clean(aside.innerText), ""))
      if (wider.length > 500) break
      text = wider
    }
    return text
  }

  const commitment = el => {
    const form = el.form || el.closest("form")
    const container = el.closest(`${DIALOG}, form, tr, [role=row]`)
    const fields = new Set([...(form?.elements || []), ...(container ? controls(container) : [el])])
    const values = []
    for (const field of fields) {
      const was = field.__omarchyWas  // before the person's card was filled in
      if (secret(field, was === undefined) || field.matches("input[type=hidden], input[type=file]")) continue
      if (field.matches("input[type=checkbox], input[type=radio]")) {
        values.push([number(field), field.value, field.checked])
      } else if (tag(field) === "select") {
        values.push([number(field), was === undefined ? [...field.selectedOptions].map(o => o.value) : [field.options[was]?.value].filter(v => v !== undefined)])
      } else if (typed(field)) {
        values.push([number(field), was ?? field.value ?? field.getAttribute("aria-valuenow") ?? field.textContent])
      }
    }
    const action = (el.hasAttribute("formaction") ? el.formAction : form?.action) || el.closest("a[href]")?.href || ""
    return { name: name(el), role: role(el), question: question(el), dialog: !!el.closest(DIALOG), scope: container ? number(container) : null, action, values,
             text: cut(clean(container?.innerText), 2000), url: location.href, title: document.title }
  }

  const MONEY = /(?:US\$|[$\u20ac\u00a3\u00a5\u20b9]|\b(?:USD|EUR|GBP|DKK|SEK|NOK|CHF|CAD|AUD|JPY|INR|PLN|kr\.?))\s?\d(?:[\d.,\u00a0' ]*\d)?|\d(?:[\d.,\u00a0' ]*\d)?\s?(?:\u20ac|\u00a3|\u5186|\u5143|z\u0142|(?:kr|USD|EUR|GBP|DKK|SEK|NOK|CHF|PLN)\b)/gi
  const PART = /sub-?\s?total|before tax|savings?|saved|items? total|points|zwischensumme|sous-total|subtotale/i
  const WHOLE = /\b(?:order|grand) total\b|\btotal (?:to pay|due|amount due|for this order)\b|\bamount due\b|\bto pay (?:now|today)\b/i
  const SUM = /\btotal(?:e|t|sum)?\b|\bgesamt(?:summe|betrag|preis)?\b|\btotaal\b|\bi alt\b|\b(?:at|att|\u00e5) betal[ae]\b|\byhteens\u00e4\b|\brazem\b|\u5408\u8a08|\u603b\u8ba1|\u7e3d\u8a08/i

  // What the page says an order comes to: every total it shows, as a deposit due today beside the full price. Empty when
  // it shows none, or more than a person would make sense of.
  const orderTotal = () => {
    const found = new Map()
    const walk = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT)
    for (let at = walk.nextNode(); at; at = walk.nextNode()) {
      if (at.data.length > 200 || !(WHOLE.test(at.data) || SUM.test(at.data)) || PART.test(at.data)) continue
      let el = at.parentElement
      if (!el || !box(el)) continue
      for (let up = 0; el && up < 5; up++, el = el.parentElement) {
        const line = clean(el.innerText)
        if (line.length > 120 || PART.test(line)) break
        const sums = line.match(MONEY) || []
        if (!sums.length) continue
        if (sums.length === 1) found.set(clean(sums[0]), found.get(clean(sums[0])) || line)
        break
      }
    }
    return found.size <= 3 ? [...found.values()].join(" \u00b7 ") : ""
  }

  const first = el => cut(clean((el.innerText || "").split("\n").map(clean).find(line => /[\p{L}\p{N}]/u.test(line)) || name(el)).replace(/^[^\p{L}\p{N}]+(?=[\p{L}\p{N}])/u, ""), 60)
  // What holds it: at the top of what a component draws by itself, that component's own page.
  const holder = el => el.parentElement || el.parentNode
  const kin = (a, b) => {
    if (a === b || a.tagName !== b.tagName) return false
    const [p, q] = [a, b].map(e => (e.getAttribute("class") || "").split(/\s+/)), role = a.getAttribute("role")
    return p[0] === q[0] || a.parentElement === b.parentElement && p.filter(c => q.includes(c)).length * 2 >= Math.max(p.length, q.length) || a.parentElement === b.parentElement && !!role && role !== "presentation" && role === b.getAttribute("role")
  }
  // What stands beside one another in it, in the order it is seen: some pages draw their lines wherever there is room in the page.
  const parted = el => [...el.children].filter(box).map(e => [e, box(e)]).sort(([, p], [, q]) => across(p, q) ? p.left - q.left : p.top - q.top).map(([e]) => e)
  const CELL = "td, [role=gridcell], [role=cell]"

  // The days over a calendar and the hours beside it, or the headings of any table: words that stand in one line, by where
  // that is.
  const scales = () => {
    const over = new Map(), beside = new Map(), add = (to, key, e) => to.set(key, [...(to.get(key) || []), e])
    for (const el of document.querySelectorAll("main *, body *")) {
      if (el.childElementCount > 2 || el.closest("nav, header, footer") || el.matches(CONTROLS) || grabs(el)) continue
      const said = clean(el.innerText), r = said && said.length <= 24 && box(el)
      if (!r || clean(el.parentElement.innerText) === said) continue
      add(over, Math.round(r.top), { said, r })
      add(beside, Math.round(r.left), { said, r })
    }
    const lines = all => [...all.values()].filter(line => line.length > 3 && new Set(line.map(e => e.said)).size === line.length)
    return { over: lines(over), beside: lines(beside) }
  }
  // Which of them a thing lies at that was put there by its place alone: where it starts.
  const placed = (el, { over, beside }) => {
    const r = box(el), x = r.left + Math.min(8, r.width / 2), y = r.top + Math.min(8, r.height / 2)
    // The nearest before it in each line, no further off than they are from one another.
    const last = (lines, start, at, clear) => lines.map(line => {
      const own = line.filter(e => clear(e.r)).sort((a, b) => a.r[start] - b.r[start]), apart = Math.max(...own.slice(1).map((e, n) => e.r[start] - own[n].r[start]))
      return own.length > 3 && own.findLast(e => e.r[start] <= at && at - e.r[start] <= apart)
    }).find(e => e && e.said !== clean(el.innerText))
    const day = last(over, "left", x, s => s.top < r.top), hour = last(beside, "top", y, s => s.right <= r.left + 4)
    return [day, hour].filter(Boolean).map(e => e.said)
  }
  // Where each thing that can be dragged lies: its row and column, or the list it is in.
  const lying = things => {
    const found = new Map(), own = new Map(things.map(el => [el, item(el)]))
    let all
    for (const [el, it] of own) {
      const line = it.closest("tr, [role=row]")
      let said = it === line ? [] : getComputedStyle(it).position === "absolute" ? placed(it, all ||= scales()) : cell(it)
      if (!said.length && it !== line) for (let up = it.parentElement; up && up !== document.body; up = up.parentElement) {
        const heads = [...up.querySelectorAll("h2, h3, h4, h5, h6, [role=heading], header")].filter(h => box(h) && !things.some(e => within(h, own.get(e))) && !within(it, h))
        if (heads.length) { said = heads.length === 1 && things.some(e => !within(e, up)) ? [first(heads[0])] : []; break }
      }
      if (said.length) found.set(el, cut(said.join(", "), 60).replace(/\|/g, "/"))
    }
    return new Set(found.values()).size > 1 ? found : new Map()
  }

  // What on the page goes by some words, or by a control's number: a control, a heading with its count behind it, a part
  // that is labelled so, or plain words.
  const called = (said, but) => {
    if (typeof said === "number") return [element(said)].filter(Boolean)
    const wanted = clean(said).toLowerCase(), found = [[], [], []]
    for (const el of every(document)) {
      if (/^(script|style|option|html|body|title)$/i.test(el.tagName) || but && within(el, but)) continue
      if ((el.matches("img[alt]") || el.ownerSVGElement) && name(el).toLowerCase() === wanted && box(el)) found[2].push(el)  // a picture, where no words say it
      const label = clean(el.getAttribute("aria-label")), text = label || (el.textContent.length < 400 ? clean(el.innerText ?? "") : "")
      const holds = el.childElementCount && [...el.childNodes].some(n => n.nodeType === 3 && clean(n.textContent))  // words of its own, and other things too
      if (!holds && (!text || text.length > wanted.length + 12)) continue
      const own = holds ? clean([...el.childNodes].map(n => n.nodeType === 3 ? n.textContent : "").join(" ")) : ""  // beside a handle, say
      const words = text.toLowerCase().replace(/^[^\p{L}\p{N}]+(?=[\p{L}\p{N}])/u, clean(wanted)[0]?.match(/[\p{L}\p{N}]/u) ? "" : "$&"), reads = words === wanted || own.toLowerCase() === wanted || clean(el.innerText).toLowerCase() === wanted
      if (!reads && !(words.startsWith(wanted) && /^[\s\d()/·:.,-]+$/.test(words.slice(wanted.length)))) continue
      if (box(el)) found[reads ? 0 : 1].push(el)
    }
    const hits = found.find(some => some.length) || []
    return hits.filter(el => !hits.some(other => other !== el && within(other, el)))
  }

  // Two names in one, such as "Tue, 14:00", "Omar / Done" or "2027 > June".
  const halves = said => [...clean(said).matchAll(/\s*[,/|>\u203a\u2192\u00b7]\s*|\s+(?:on|at|in|for|under|and|x|\u00d7|-|\u2013)\s+|\s+/gi)].map(m => [said.slice(0, m.index), said.slice(m.index + m[0].length)])
    .filter(two => two.every(Boolean)).sort((a, b) => (b.join("").length < a.join("").length ? 1 : 0) - (b.join("").length > a.join("").length ? 1 : 0))
  // The place where the row of one name and the column of another cross.
  const crossed = (said, but) => {
    if (typeof said === "number") return null
    for (const two of halves(clean(said))) {
      const [some, others] = two.map(half => called(half, but))
      const found = new Map()
      for (const a of some.slice(0, 6)) for (const b of others.slice(0, 6)) for (const [col, row] of [[a, b], [b, a]]) {
        const c = box(col), r = box(row)
        if (!(c.bottom <= r.top + 6 && r.right <= c.left + c.width / 2) || col.ownerDocument !== document || row.ownerDocument !== document) continue
        const line = row.closest("tr, [role=row]"), head = col.closest("tr, [role=row]")
        if (line && head && line.children.length === head.children.length && line.closest("table, [role=grid], [role=table]") === head.closest("table, [role=grid], [role=table]")) {
          found.set(line.children[[...head.children].findIndex(e => within(col, e))], { row, col })
          continue
        }
        bring(row)
        const x = box(col).left + box(col).width / 2, y = box(row).top + Math.min(box(row).height / 2 + 6, box(row).height - 1)
        const under = document.elementsFromPoint(x, y), to = under.find(e => e.matches(CELL) || !clean(e.innerText)) || under[0]
        if (to && to !== document.body && to !== document.documentElement) found.set(to, { row, col })
      }
      if (found.size === 1) return [...found].map(([to, by]) => ({ to, ...by }))[0]
    }
    return null
  }
  // The one empty box in a line of words, as in an exercise to fill in.
  const blank = el => {
    const empty = clean(el.innerText) ? [...el.querySelectorAll("*")].filter(e => !e.childElementCount && !clean(e.innerText) && !e.matches("img, svg, svg *, input, select, textarea, button, br, hr, i") && box(e)?.width >= 24 && box(e).height >= 14) : []
    return empty.length === 1 ? empty[0] : el
  }

  // The card or line of a list that a thing on it stands for: what is dragged as one.
  const item = (el, but) => {
    const own = el.closest("[draggable=true], [data-rbd-draggable-id], [data-rfd-draggable-id], [class*=draggable]")
    if (own && (own.getAttribute("draggable") === "true" || !own.hasAttribute("class") || /(^|\s)\S*draggable(\s|$)/.test(own.getAttribute("class")) || own.matches("[data-rbd-draggable-id], [data-rfd-draggable-id]")) && !(but && within(but, own))) return own
    if (grabs(el) && /[\p{L}\p{N}]/u.test(el.innerText || "")) return el
    let at = el
    // In a table it is the whole line, unless its cells hold things of their own, as the days of a calendar do.
    const cell = el.closest(CELL), row = cell?.closest("tr, [role=row]")
    if (row && !(but && within(but, row)) && (clean(cell.innerText) === clean(el.innerText) || !clean(el.innerText)) && ([row, ...row.querySelectorAll("*")].some(handle) || !row.querySelector(`:scope > ${CELL.split(", ").join(":empty, :scope > ")}:empty`))) return row
    if (cell) while (at.parentElement !== cell && at !== cell && clean(at.parentElement.innerText) === clean(el.innerText)) at = at.parentElement
    if (cell && at !== cell) return at
    for (; at.parentElement && at.parentElement !== at.ownerDocument.body; at = at.parentElement) {
      const up = at.parentElement
      if (at.matches("li, tr, [role=listitem], [role=row]") || [...up.children].some(other => kin(other, at) && box(other) && clean(other.innerText))) break
      if (but && within(but, up) || [...up.querySelectorAll("h1, h2, h3, h4, h5, h6, [role=heading]")].some(h => !within(h, at) && !within(at, h))) break
    }
    return at
  }

  // The part around a place that the thing dragged is not in, such as one list of a board, or a line of the same list.
  const part = (place, from, how) => {
    let at = place
    if (how === "to" && !place.childElementCount && !clean(place.innerText) && !place.matches("img, svg, svg *")) return place  // an empty box, by itself
    const cell = how === "to" && !from.matches("tr, [role=row]") && place.closest(CELL)
    if (cell && !within(from, cell)) return cell
    while (at.parentElement && !within(from, at.parentElement)) at = at.parentElement
    return at
  }

  // Whether a thing is in the list of a heading already: nothing around the two of them has another heading like it.
  const under = (it, to) => {
    if (within(it, to)) return true
    if (!to.matches("h1, h2, h3, h4, h5, h6, [role=heading]")) return false
    let up = it.parentElement
    while (up && !within(to, up)) up = up.parentElement
    if (!up || up === up.ownerDocument.body) return false
    const cards = parted(holder(it)).filter(e => e === it || kin(e, it))
    return ![...up.querySelectorAll(to.tagName)].some(e => e !== to && box(e) && !cards.some(card => within(e, card)))
  }

  // A line that can be dragged, where no control says so: many have only a mark to hold them by.
  const loose = () => {
    for (const el of every(document.body)) {
      if (!handle(el) || !box(el) || box(el).width > innerWidth / 2) continue
      const it = item(el)
      if (/[\p{L}\p{N}]/u.test(it.innerText || "") && [...it.parentElement.children].some(other => kin(other, it) && box(other))) return first(it)
    }
  }
  // Most say nothing of it at all, but something in or around the things of a list listens for being pressed and held:
  // which parts of the page do is for the browser to say.
  const pulled = holders => {
    const lists = new Set(), found = [], held = new Set(holders), holds = el => held.has(el)
    for (const el of every(document.body)) {
      if (lists.size > 80) break
      const list = el.parentElement
      if (!list || lists.has(list) || el.childElementCount > 12 || el.matches(CONTROLS) && role(el) !== "control" || el.closest("nav, footer, svg, form, [role=navigation], [role=menu], [role=menubar], [role=tablist], [role=toolbar], [role=listbox]")) continue
      const said = clean(el.innerText)
      if (!/[\p{L}\p{N}]/u.test(said) || said.length > 160 || !box(el) || ![...list.children].some(other => kin(other, el) && box(other) && clean(other.innerText))) continue
      lists.add(list)
      let up = list
      while (up && up !== document.body && !holds(up)) up = up.parentNode || up.host
      if (up && up !== document.body && up !== document || [el, ...el.querySelectorAll("*")].some(holds)) found.push(el)
    }
    const card = found.find(el => !found.some(other => other !== el && within(other, el)))  // rather than the list it is in
    return card ? first(card) : lists.size ? "" : null
  }
  const handle = el => grabs(el) || /(^|[-_ ])(handle|grip)/i.test(el.getAttribute("class") || "") && !/resiz/i.test(el.getAttribute("class"))

  const middle = r => ({ x: r.left + r.width / 2, y: r.top + r.height / 2 })
  // Whether a list runs across rather than down.
  const across = (a, b) => !!a && !!b && Math.abs(a.top - b.top) < Math.min(a.height, b.height) / 2

  // What lies over a thing, by whatever it says of itself.
  const cover = (over, it) => {
    let above = over.closest(CONTROLS) || over
    for (let up = above; up && !within(it, up) && !name(above) && !clean(above.innerText); up = up.parentElement) above = up
    return name(above) || first(above) || tag(above)
  }
  // Whether it has little yet but what stands around every page of the site.
  const bare = () => {
    let said = 0
    const walk = document.createTreeWalker(document.body || document, NodeFilter.SHOW_TEXT)
    while (said < 60 && walk.nextNode()) if (!walk.currentNode.parentElement?.closest("nav, header, footer, script, style, noscript, [role=navigation]")) said += clean(walk.currentNode.textContent).length
    return said < 60
  }
  const SIDES = { above: "before", below: "after", left: "before", right: "after" }

  // A script update keeps the numbers on the elements. A press may use one before the next listing.
  if (window.__omarchy) {
    state.top = Math.max(state.top, window.__omarchy.top())
    for (const el of every(document)) if (el.__omarchyN) number(el)
  }

  window.__omarchy = {
    // Take hold of a thing to drag it "to" a place, "before" or "after" another, or "above", "below", "left" or "right" of it: which it is, or why it cannot be.
    // later: whether a place that is not on the page may show once it is held.
    take: (said, place, how, later = false) => {
      const from = called(said)
      const which = hits => hits.slice(0, 20).map(el => describe(el, true))
      if (from.length !== 1) return { error: from.length ? "several" : "none", what: said, count: from.length, which: which(from) }
      let to = called(place, from[0])
      // The top or the end of the list it is in.
      if (!to.length && how === "to" && /^(the )?(very )?(top|start|beginning|first|bottom|end|last)( of (the |its )?list)?$/i.test(place.trim())) {
        const it = item(from[0]), line = parted(holder(it)).filter(e => e === it || kin(e, it)), top = /top|start|begin|first/i.test(place)
        const end = line.at(top ? 0 : -1)
        if (line.length > 1) [to, how, place] = [[end === it ? line.at(top ? 1 : -2) : end], top ? "before" : "after", null]
      }
      const side = !to.length && how === "to" && /^(before|after|above|below|under|behind)\s+(.+)$/i.exec(place)
      if (side) [to, how, place] = [called(side[2], from[0]), { before: "before", above: "above", after: "after", behind: "after" }[side[1].toLowerCase()] || "below", side[2]]
      // Its number in the list it is in.
      const nth = !to.length && how === "to" && (/^(?:the |number |no\.? ?|position |place |#)*(\d+)(?:st|nd|rd|th|\.)?(?: place| position)?$/i.exec(place)?.[1] || ["", "", "second", "third", "fourth", "fifth", "sixth"].indexOf(clean(place).toLowerCase().replace(/^the | place$| position$/g, "")))
      if (nth > 0) {
        const it = item(from[0]), rest = parted(holder(it)).filter(e => kin(e, it))
        if (nth <= rest.length + 1) [to, how, place] = nth <= rest.length ? [[rest[nth - 1]], "before", null] : [[rest.at(-1)], "after", null]
      }
      if (to.length > 1 && how === "to") {
        const heads = to.filter(el => el.matches("h1, h2, h3, h4, h5, h6, [role=heading]"))
        const parts = to.filter(el => el.hasAttribute("aria-label") && !el.matches(CONTROLS) && clean(el.innerText) !== clean(place))
        if (parts.length === 1 || heads.length === 1) to = parts.length === 1 ? parts : heads
      }
      if (!to.length && called(place).length) return { error: "same" }
      const cross = !to.length && how === "to" && crossed(place, item(from[0]))
      if (cross) to = [cross.to]
      if (!to.length && later) {
        // Until then it is held over what the first of two names stands for, such as a folder that opens.
        const via = halves(clean(place)).map(([one]) => called(one, from[0])).find(hits => hits.length === 1)?.[0]
        const it = item(from[0])
        state.drag = { it, to: via || it, via, how, said: clean(it.innerText), name: name(from[0]), from: from[0], place, around: it.parentElement, zone: [it.parentElement, it.parentElement, 0], goal: { left: -1e6, top: -1e6 }, later: true, lines: window.__omarchy.lines() }
        return { item: state.drag.name, place, how, label: "", dragged: name(from[0]), there: false, later: true }
      }
      if (to.length !== 1) return { error: to.length ? "several" : "none", what: place, count: to.length, which: which(to) }
      if (how === "to") to = [blank(to[0])]
      if (from[0].ownerDocument !== to[0].ownerDocument) return { error: "apart", what: said, place }
      const it = item(from[0], to[0])
      if (within(to[0], it)) return { error: "same" }
      // A heading with nothing around it and its list stands for the list right behind it.
      const list = how === "to" && to[0].matches("h1, h2, h3, h4, h5, h6, [role=heading]") && part(to[0], it, how) === to[0] && to[0].nextElementSibling
      if (list && it.parentElement && kin(list, it.parentElement)) to = [list]
      // Beside another, on a page where each thing lies wherever it was put: anywhere else that is its turn in the list.
      if (SIDES[how]) {
        const other = item(to[0], it)
        if ([it, other].every(e => getComputedStyle(e).position === "absolute")) to = [other]
        else how = SIDES[how]
      }
      // The head of a column stands for the cell under it, in the line the thing is in.
      const head = how === "to" && to[0].closest("th, [role=columnheader]"), line = it.closest("tr, [role=row]")
      if (head && line && head.parentElement !== line && head.closest("table, [role=grid]") === line.closest("table, [role=grid]"))
        to = [line.children[[...head.parentElement.children].indexOf(head)] || to[0]]
      const drag = state.drag = { it, to: to[0], how, said: clean(it.innerText), name: typeof said === "string" && /[\p{L}\p{N}]/u.test(it.innerText || "") ? first(it) : name(from[0]), from: from[0], place: typeof place === "string" ? place : first(to[0]) }
      const zone = part(to[0], it, how)
      drag.around = it.parentElement
      while (!within(to[0], drag.around)) drag.around = drag.around.parentElement || drag.around.getRootNode().host
      drag.zone = [zone, holder(zone), [...holder(zone).children].indexOf(zone)]
      const beside = item(to[0], it), next = parted(holder(beside)).filter(e => e !== it && (e === beside || kin(e, beside)))
      drag.flat = next.length > 1 ? across(box(next[0]), box(next[1])) : next[0]?.parentElement === it.parentElement && across(box(next[0]), box(it))
      const goal = box(to[0])
      drag.goal = goal && { left: goal.left + scrollX, top: goal.top + scrollY }
      drag.turn = 0
      // Something put on a calendar or a plan by its place alone starts where it is let go: at the day over it, in the line
      // it is in, or at the hour beside it, on the same day.
      const lies = box(it), mark = goal && !cross && how === "to" && !kin(to[0], it) && getComputedStyle(it).position === "absolute" && [...to[0].parentElement.children].filter(e => kin(e, to[0]) && box(e))
      const day = mark && goal.top <= lies.top && mark.filter(e => across(box(e), goal)).length > 2, hour = mark && !day && goal.right <= lies.left + 4 && mark.filter(e => Math.abs(box(e).left - goal.left) < 3).length > 2
      drag.starts = getComputedStyle(it).position !== "absolute" ? null : cross ? { x: cross.col, y: cross.row } : day ? { x: to[0] } : hour ? { y: to[0] } : null
      // The lists as they are, to know a copy by, which some leave in place of the thing itself.
      drag.home = holder(it)
      drag.lists = [...new Set([holder(beside), zone, holder(zone)])].filter(e => e !== holder(it)).map(e => [e, [...e.children]])
      drag.over = how === "to" && window.__omarchy.landed().there === true && !within(it, zone)
      return { item: drag.name, place: drag.place, how, label: name(to[0]), dragged: name(from[0]), there: how === "to" && !drag.starts ? under(it, to[0]) : window.__omarchy.landed().there }
    },

    // Where to press to pick it up.
    grip: () => {
      const { it, from, starts } = state.drag
      state.drag.turn++
      state.drag.stirs = 0  // how much the page did since: whether it noticed that it is held
      state.drag.watch ||= new MutationObserver(all => { state.drag.stirs += all.length })
      state.drag.watch.observe(document, { subtree: true, childList: true, attributes: true, attributeFilter: ["class", "style", "aria-pressed", "aria-grabbed"] })
      getSelection().removeAllRanges()  // which the browser would drag in its place
      if (!it.isConnected || !box(it)) return { gone: true }
      const handles = [from, ...it.querySelectorAll("*")].filter(el => within(el, it) && box(el) && handle(el))
      const held = handles.find(el => el !== it) || (handles.length || grabs(it) ? it : from)
      if (!within(at(...Object.values(middle(box(held)))), it)) bring(held)
      const spots = held === it ? [middle(box(it)), ...[from, it].flatMap(el => { const r = box(el); return r ? [middle(r), { x: r.left + 6, y: r.top + 6 }] : [] })] : [middle(box(held))]
      const clear = spots.find(({ x, y }) => { const hit = at(x, y); return within(hit, it) && (held !== it || !hit.closest("input, select, textarea, button") || hit.closest("button") === it) }) || spots.find(({ x, y }) => within(at(x, y), it))
      const over = at(...Object.values(spots[0]))
      if (starts && held === it) {
        const r = box(it), near = { x: r.left + Math.min(14, r.width / 2), y: r.top + Math.min(14, r.height / 2) }
        if (within(at(near.x, near.y), it)) return state.drag.start = { ...near, native: !!at(near.x, near.y)?.closest("[draggable=true]") }
      }
      if (clear) return state.drag.start = { ...clear, native: !!at(clear.x, clear.y)?.closest("[draggable=true]") }
      return state.drag.start = { covered: over && !within(it, over) ? cover(over, it) : "" }
    },

    stirred: () => state.drag.stirs > 0,
    // Whether the page asks something, as it may about what was dropped.
    asks: () => [...document.querySelectorAll(`${DIALOG}`)].filter(box).length,

    // While it is held: whether the place shows by now, what else does, and where to hold it until then.
    seek: () => {
      const { it, place, how, via, lines, name: said } = state.drag
      let to = called(place, it)
      for (const [one, other] of to.length || !via ? [] : halves(clean(place))) {
        const under = called(one, it)
        if (under.length !== 1) continue
        // What opened below it, as far as the next one like it.
        const next = [...document.querySelectorAll(tag(under[0]))].filter(e => kin(e, under[0]) && box(e) && box(e).left <= box(under[0]).left + 4 && box(e).top > box(under[0]).top).map(e => box(e).top)
        to = called(other, it).filter(e => box(e).top >= box(under[0]).top && box(e).top < Math.min(...next, Infinity))
        if (to.length) break
      }
      if (to.length === 1) {
        const zone = part(to[0], it, how)
        Object.assign(state.drag, { to: to[0], later: false, zone: [zone, holder(zone), [...holder(zone).children].indexOf(zone)], lists: [], home: holder(it) })
        return { found: true }
      }
      const r = via && box(via)
      return { found: false, shows: window.__omarchy.lines().filter(line => !lines.includes(line) && line !== said).slice(0, 8), ...(r ? { x: r.left + Math.min(r.width / 2, 60), y: r.top + r.height / 2 } : {}) }
    },

    // Where to let go of it, as the page stands now, which moves its things about meanwhile.
    spot: () => {
      const { it, to, how, start, starts, turn } = state.drag
      if (!to.isConnected) return { gone: true }
      if (starts) {
        if (starts.y) bring(starts.y)
        const x = starts.x && box(starts.x), y = starts.y && box(starts.y)
        return { x: x ? x.left + Math.min(14, x.width / 2) : start.x, y: y ? y.top + Math.min(14, y.height - 1) : start.y, scrolled: false }
      }
      // Onto a line of its own list, where that did nothing: right below it and further in, which puts it under that one.
      const above = how === "to" && turn > 1 && [...it.parentElement?.children || []].find(e => e !== it && within(to, e) && kin(e, it))
      if (above && !across(box(above), box(it))) return { x: start.x + 44, y: box(above).bottom, scrolled: false }
      const seen = r => r && r.top + r.height / 2 > 0 && r.top + r.height / 2 < innerHeight && r.left + r.width / 2 > 0 && r.left + r.width / 2 < innerWidth
      if (SIDES[how]) {
        const own = box(it), put = by => ({ x: start.x - own.left + by.left, y: start.y - own.top + by.top, scrolled: false })
        if (!seen(box(to))) bring(to)
        const r = box(to)
        return state.drag.next ||= put({ left: how === "left" ? r.left - own.width - 2 : how === "right" ? r.right + 2 : r.left + 2, top: how === "above" ? r.top - own.height - 2 : how === "below" ? r.bottom + 2 : r.top + 2 })
      }
      // What a place is part of is as it was before: a page may lift the thing out of its list, or its list out of the page.
      const lie = how === "to" && state.drag.zone[0].isConnected ? state.drag.zone[0] : part(to, it, how), line = parted(it.parentElement || it)
      let el = to, where = [0.5, 0.5], room = null, straight = ""
      if (how === "to") {
        // One list of a board is dropped on behind what it holds. Its heading often is not part of what takes things.
        const held = [...lie.querySelectorAll("*")].filter(e => box(e) && (kin(e, it) || e.matches("[draggable=true]")) && !within(to, e))
        const list = held.length ? held[0].parentElement : [...lie.querySelectorAll("*")].find(e => kin(e, it.parentElement) && box(e)) || lie
        const heads = to.matches("h1, h2, h3, h4, h5, h6, [role=heading], header *") || held.length > 0 || kin(list, it.parentElement) || clean(lie.getAttribute("aria-label")) === state.drag.place
        if (heads && lie !== to) {
          const last = held.filter(e => e.parentElement === list).at(-1), r = box(list), b = last && box(last)
          el = last || list
          if (b && r.bottom - b.bottom > 16) room = { x: b.left + b.width / 2, y: b.bottom + Math.min(24, (r.bottom - b.bottom) / 2) }
          else if (b) where = [0.5, 0.8]
          else if (!within(to, list)) where = [0.5, 0.5]
          else room = { x: r.left + r.width / 2, y: Math.min(r.bottom - 4, (box(to)?.bottom ?? r.top) + 30) }
        }
      } else {
        let other = lie
        if (lie.parentElement !== it.parentElement) for (let up = to; up && up !== lie; up = up.parentElement) if (kin(up, it)) { other = up; break }
        if (other === lie) other = item(to, it)
        el = other
        const now = line.indexOf(it), then = line.indexOf(other), flat = state.drag.flat
        let late = how === "after"
        if (then >= 0 && now >= 0) {
          // What takes the place of another moves it up or down, by which side it comes from: so onto the one next to where
          // it goes that it reaches first.
          if (now < then && how === "before") { el = line[then - 1]; late = true }
          else if (now > then && how === "after") { el = line[then + 1]; late = false }
        }
        where = flat ? [late ? 0.8 : 0.2, 0.5] : [0.5, late ? 0.8 : 0.2]
        // Straight along the list, as a hand does: some lose what strays from its line.
        if (then >= 0 && now >= 0) straight = flat ? "y" : "x"
      }
      const scrolled = !seen(box(el))
      if (scrolled) { bring(el); room = null }
      const r = box(el)
      if (!seen(r)) return { gone: true }
      const spot = room || { x: r.left + r.width * where[0], y: r.top + r.height * where[1] }
      if (straight === "x" && start.x > r.left && start.x < r.right) spot.x = start.x
      if (straight === "y" && start.y > r.top && start.y < r.bottom) spot.y = start.y
      // Of one that is taller than what is shown of the page, the part that is.
      const shown = p => ({ x: Math.min(Math.max(p.x, 4), innerWidth - 4), y: Math.min(Math.max(p.y, 4), innerHeight - 4) })
      const aim = shown(spot)
      // Something may lie over it, such as an advertisement: then where it is free, if anywhere. What is carried may too, and that is as it should be.
      const free = p => document.elementsFromPoint(p.x, p.y).filter(e => !within(e, it)).slice(0, 1).every(e => within(e, lie) || within(lie, e))
      if (how !== "to" || to.ownerDocument !== document || free(aim)) return { ...aim, scrolled }
      const other = [[0.5, 0.5], [0.5, 0.2], [0.5, 0.8], [0.2, 0.5], [0.8, 0.5], [0.15, 0.15], [0.85, 0.85]].map(([x, y]) => shown({ x: r.left + r.width * x, y: r.top + r.height * y })).find(free)
      const over = other ? null : document.elementsFromPoint(aim.x, aim.y).find(e => !within(e, it))
      const fixed = over && (() => { for (let up = over; up && up !== document.body; up = up.parentElement) if (/fixed|absolute|sticky/.test(getComputedStyle(up).position)) return !within(lie, up) && !kin(up, it) })()
      return { ...(other || aim), scrolled, ...(fixed ? { covered: cover(over, lie) } : {}) }
    },

    // Whether a copy of it came to lie in the other list, and it is still where it was, as with what a form is built from.
    copied: () => {
      const { it, home, lists } = state.drag
      if (!lists || !it.isConnected || holder(it) !== home || !box(it)) return false
      for (const [list, was] of lists) {
        const now = [...list.children].filter(e => box(e) && !/fixed/.test(getComputedStyle(e).position)), came = now.filter(e => !was.includes(e))
        if (!list.isConnected || came.length !== 1 || now.length !== was.filter(box).length + 1) continue
        state.drag.it = came[0]
        state.drag.said = clean(came[0].innerText)
        return true
      }
      return false
    },

    // Where it came to lie, on a page that may have drawn it anew.
    landed: () => {
      const drag = state.drag
      if (drag.later) return { there: false, order: [], at: [], says: null }
      const says = drag.around.isConnected ? clean([drag.around, ...drag.around.shadowRoot?.children || []].map(e => e.innerText).join(" ")) : null, there = was => was.isConnected && box(was)
      const again = (was, said) => there(was) && clean(was.innerText) === said ? was : [...document.querySelectorAll(was.tagName)].find(e => box(e) && clean(e.innerText) === said) || (there(was) ? was : null)
      const it = again(drag.it, drag.said), to = drag.to.isConnected && box(drag.to) ? drag.to : called(drag.place, it)[0]
      if (!it || !to) return { there: null, order: [], at: [], says }
      drag.it = it
      drag.to = to
      const line = parted(holder(it)).filter(e => e === it || kin(e, it))
      const order = line.map(first), now = line.indexOf(it), other = line.findIndex(e => e !== it && within(to, e))
      const r = box(it), from = drag.around.isConnected ? drag.around.getBoundingClientRect() : { left: -scrollX, top: -scrollY }  // the page itself may shift, as when an advertisement comes
      const lies = { order, says, at: [Math.round(r.left - from.left), Math.round(r.top - from.top)] }
      if (SIDES[drag.how]) {
        const b = box(to), near = (p, q, by = 14) => Math.abs(p - q) < by
        const there = drag.how === "above" ? near(r.bottom, b.top, 30) && near(r.left, b.left) : drag.how === "below" ? near(r.top, b.bottom, 30) && near(r.left, b.left) : drag.how === "left" ? near(r.right, b.left, 30) && near(r.top, b.top) : near(r.left, b.right, 30) && near(r.top, b.top)
        return { there, ...lies, order: [] }
      }
      if (drag.how !== "to") return { there: other >= 0 && now === other + (drag.how === "before" ? -1 : 1), ...lies }
      const [zone, around, nth] = drag.zone, place = zone.isConnected ? zone : around.isConnected ? around.children[nth] : null
      // Some only draw it there, or have what lay there change places with it.
      const over = b => !!b && r.left + r.width / 2 > b.left && r.left + r.width / 2 < b.right && r.top + r.height / 2 > b.top && r.top + r.height / 2 < b.bottom
      const lying = !!place && over(box(place)), swapped = Math.abs(r.left + scrollX - drag.goal.left) + Math.abs(r.top + scrollY - drag.goal.top) < 6
      if (drag.starts) {
        const { x, y } = drag.starts, X = x && box(x), Y = y && box(y)
        return { there: (!X || Math.abs(r.left - X.left) < Math.min(X.width / 2, 20)) && (!Y || Math.abs(r.top - Y.top) < Math.max(Y.height / 2, 12)), ...lies }
      }
      const upper = drag.turn > 1 && other >= 0 && now === other + 1 && box(line[other])
      if (upper && r.left - upper.left >= 12) return { there: true, ...lies }
      return { there: place ? within(it, place) || lying && !drag.over || swapped : null, ...lies }
    },

    order: () => ({ site: location.host, shop: cut(clean(document.querySelector("meta[property='og:site_name']")?.content) || location.host), total: orderTotal() }),
    lines: () => window.__omarchy.text(200000).text.split("\n").map(clean).filter(Boolean),
    // A password made for the person is put in, and stays a secret whatever the page turns its field into.
    putSecret: (n, text) => {
      const el = element(n)
      if (!el) return false
      el.__omarchySecret = true
      el.style.setProperty("-webkit-text-security", "disc", "important")
      el.focus()
      el.select?.()
      return active() === el && el.ownerDocument.execCommand("insertText", false, text)
    },
    // Whether keys write where the focus is.
    typing: () => { const el = active(); return !!el && typed(el) },
    holds: (n, text) => element(n)?.value === text,
    commitment(n) {
      const el = element(n)
      if (!el) return null
      return commitment(el)
    },
    keyTarget(enter) {
      const focused = active()
      if (!focused) return { name: "", question: "", dialog: false, buttons: [], beside: [], url: location.href, title: document.title }
      let target = focused.closest(CONTROLS) || focused
      const form = focused.form || focused.closest("form")
      const dialog = focused.closest(DIALOG)
      const buttons = [], beside = []
      if (enter && typed(focused)) {
        // With no form around it, as in many a chat, a Send button right beside the field says what Enter does.
        if (!form && !dialog) {
          let near = focused
          for (let up = 0; up < 3 && near.parentElement && (!up || near.parentElement !== document.body); up++) near = near.parentElement
          beside.push(...controls(near).filter(el => role(el) === "button" && box(el)).map(name))
        }
        const submit = [...(form?.elements || [])].find(el => ["submit", "image"].includes(el.type) && !el.matches(":disabled"))
        if (submit) target = submit
        if (dialog) {
          for (const el of controls(dialog)) {
            if (role(el) === "button" && box(el) && !el.matches(":disabled, [aria-disabled=true]")) {
              buttons.push([number(el), name(el)])
            }
          }
        }
      }
      return { n: number(target), focused: number(focused), buttons, beside, ...commitment(target) }
    },
    page: () => ({ title: document.title, url: location.href }),

    top: () => state.top,
    after: n => { state.top = Math.max(state.top, n) },

    // The controls in view, or with all, find or role, the whole page's that match.
    // shown: false for a listing kept to compare against, which the agent is not shown.
    // check: true marks controls whose label changed since they were last shown to the agent.
    list: ({ all = false, find = "", role: only = "", limit = 150, shown = true, check = false } = {}) => {
      const wanted = find.toLowerCase(), whole = all || !!find || !!only
      let out = []
      let above = 0, below = 0, truncated = false
      const seen = new Set(), every = [], rest = []
      for (const el of controls(document)) {
        const r = box(stand(el))
        if (!r) continue
        // Off the page's start, where no scrolling reaches, and hidden from screen readers too: a field nobody is meant
        // to fill in, which has a form thrown away when it is.
        if ((r.right + scrollX <= 0 || r.bottom + scrollY <= 0) && el.closest("[aria-hidden=true]")) continue
        // The field that a drawn list or box keeps its choice in, kept from screen readers and the keyboard alike.
        if (el.tabIndex < 0 && el.getAttribute("aria-hidden") === "true" && el.matches("input, select")) continue
        const e = { role: role(el), name: name(el) }
        if (!e.name && e.role === "control") continue
        // A control inside one with the same name, such as a button inside a link, is listed once.
        const outer = el.parentElement?.closest(CONTROLS)
        if (outer && seen.has(outer) && name(outer) === e.name) continue
        seen.add(el)
        const inView = r.bottom > 0 && r.top < innerHeight && r.right > 0 && r.left < innerWidth
        if (!inView && !whole) {
          if (r.top >= innerHeight) below++
          else above++
          continue
        }
        if (only && e.role !== only) continue
        e.el = el
        every.push(e)
        if (wanted && !(e.name.toLowerCase().includes(wanted) || String(value(el) ?? "").toLowerCase().includes(wanted))) {
          rest.push([el, inView])
          continue
        }
        out.push([el, inView])
      }
      const rows = new Map()
      if (whole) {
        const alike = new Map()
        for (const e of every) alike.set(`${e.role}\n${e.name}`, [...(alike.get(`${e.role}\n${e.name}`) || []), e.el])
        const common = new Set([...alike].filter(([, twins]) => twins.length > 1).map(([said]) => said.split("\n")[1]))  // in every row
        for (const twins of alike.values())
          // Links to one place, as in a menu and again at the foot of the page, need no telling apart.
          if (twins.length > 1 && !twins.every(el => el.href && el.href === twins[0].href && el.href.split("#")[0] !== location.href.split("#")[0])) {
            // The lines of a table to fill in have nothing to tell them apart by but which they are.
            const lines = twins.map(el => typed(el) && el.closest("tr, [role=row]"))
            if (lines.every(line => line && line.children[0]?.querySelector("input, textarea")) && new Set(lines).size === twins.length) {
              twins.forEach((el, n) => rows.set(el, `line ${n + 1}`))
              continue
            }
            const beside = n => [twins[n - 1], twins[n + 1]].filter(Boolean), at = twins.map((el, n) => row(el, beside(n), common))
            // Two people of one name are told apart by what else their rows say.
            const again = said => at.indexOf(said) !== at.lastIndexOf(said)
            twins.forEach((el, n) => { if (at[n] && again(at[n])) rows.set(el, row(el, beside(n), common, 3)); else rows.set(el, at[n]) })
            if (at.every(said => !said)) {
              const led = twins.map(before)
              if (led.every(Boolean) && new Set(led).size === twins.length) twins.forEach((el, n) => rows.set(el, led[n]))
            }
          }
        // Found by the row it is in too, as the Delete beside what is looked for.
        for (const [el, said] of lying(every.filter(e => !typed(e.el) && carries(e.el)).map(e => e.el))) rows.set(el, said)
        if (wanted) out.push(...rest.filter(([el]) => rows.get(el)?.toLowerCase().includes(wanted)))
      }
      // Of a page too long to list, what it is about, and only the start of the menus around it: a shop's closed
      // ones hold hundreds of links, which would leave no room for what it sells.
      if (truncated = out.length > limit) {
        const around = ([el]) => /^(link|button)$/.test(role(el)) && !!el.closest("header, nav, footer, [role=banner], [role=navigation], [role=contentinfo]")
        const about = out.filter(e => !around(e)), menus = out.filter(around)
        const first = [...menus.filter(([el]) => role(el) === "button"), ...menus.filter(([el]) => role(el) === "link")]
        const kept = new Set([...about, ...first.slice(0, about.length ? Math.ceil(limit / 8) : limit)].slice(0, limit))
        out = out.filter(e => kept.has(e))
      }
      out = out.map(([el, inView]) => {
        const d = describe(el, shown)
        if (check && !shown && el.__omarchySaid && el.__omarchySaid !== `${d.role}\n${d.name}`) d.stale = true
        if (!inView) d.offscreen = true
        const to = all && d.role === "link" && el.closest("a[href]")
        if (to) d.to = to.href
        if (rows.get(el)) d.trail = [`row:${rows.get(el)}`]
        return d
      })
      return { ...window.__omarchy.page(), controls: out, above, below, truncated, ...(puzzle() ? { puzzle: true } : {}), ...(answered() ? { solved: true } : {}), ...(all && !out.some(e => e.states?.includes("draggable")) ? { drags: loose() || null } : {}) }
    },

    // All of a page at once, as it is told to a model.
    // Do what a control that is disabled may wait for: leave the field that was being filled in, which is often checked only
    // then, and bring whatever is scrolled by itself around it, or in its form, to its end, as terms are that must be read
    // before they can be accepted. Whether there was any of it to do.
    readOn: n => {
      const el = element(n), boxes = [...(el?.closest("form, dialog, [role=dialog], main, body") || document.body).querySelectorAll("*")].filter(e => e.scrollHeight > e.clientHeight + 20 && e.clientHeight > 40 && /auto|scroll/.test(getComputedStyle(e).overflowY) && box(e))
      for (const e of boxes) e.scrollTop = e.scrollHeight
      const field = active(), left = !!field && typed(field)
      if (left) field.blur()
      return left || boxes.length > 0
    },
    // The browser's own suggestions for a field that fit what is in it, or a few of them all where none does.
    offers: n => {
      const el = element(n), all = [...(el?.list?.options || [])].map(o => o.value).filter(Boolean)
      if (!all.length || all.includes(el.value)) return []
      const plain = text => text.normalize("NFD").replace(/\p{M}/gu, "").toLowerCase(), has = plain(el.value)
      const words = has.split(/[^\p{L}\p{N}]+/u).filter(Boolean), fits = all.filter(o => plain(o).includes(has))
      const near = fits.length ? fits : all.filter(o => words.some(word => word.length > 2 && plain(o).includes(word)))
      return (near.length ? near : all.length <= 12 ? all : []).slice(0, 12)
    },
    pulled: (...holders) => pulled(holders),
    look: limit => ({ ...window.__omarchy.list({ all: true, limit }), text: window.__omarchy.text(20000).text, bare: bare() }),

    describe: n => {
      const el = element(n)
      return el ? { ...describe(el), seen: !!el.__omarchySaid } : null
    },

    // Bring the control into view and say where to press it, or what covers it, or that it no longer
    // reads as it did when the agent saw it.
    aim: (n, scroll = true) => {
      const el = element(n)
      if (!el) return { gone: true }
      const now = describe(el)
      if (el.__omarchySaid && el.__omarchySaid !== `${now.role}\n${now.name}`) {
        const [role, name] = el.__omarchySaid.split("\n")
        return { changed: { was: { role, name }, now } }
      }
      const spot = stand(el)
      if (scroll) bring(spot)
      const whole = box(spot)
      if (!whole) return { hidden: true, control: describe(el) }
      // A link wrapped over two lines has a box whose middle is between them: aim at its first line.
      const lines = [...spot.getClientRects()].filter(q => q.width >= 1 && q.height >= 1)
      const r = lines.length > 1 ? lines[0] : whole
      const off = lines.length > 1 ? corner(spot.ownerDocument) : { x: 0, y: 0 }
      const x = off.x + r.left + r.width / 2, y = off.y + r.top + r.height / 2
      if (x < 0 || y < 0 || x >= innerWidth || y >= innerHeight) return { offscreen: true, control: describe(el) }
      const hit = at(x, y)
      if (!hit) return { offscreen: true, control: describe(el) }
      const inner = hit.closest(CONTROLS)
      // A control of its own inside it, unless it is the one listed in its place: a button inside a link of its name.
      if (within(hit, el) && inner && inner !== el && within(inner, el) && name(inner) !== name(el))
        return { covered: describe(inner), control: describe(el) }
      const drawn = el.matches("input[type=checkbox], input[type=radio]") && [...el.labels].some(label => within(hit, label)) && (!inner || inner === el)
      // The words of a component's button stand in the page, so they are around it and not in it.
      const worded = within(hit, el.getRootNode().host) && !!el.querySelector("slot")
      if (!within(hit, el) && !drawn && !worded) {
        // Something around it takes the press, as when it ignores the pointer or is clipped: never pressed.
        if (within(el, hit)) return { unpressable: true, control: describe(el) }
        let over = hit
        while (over && !over.matches(CONTROLS) && !pressable(over)) over = over.parentElement
        // A picture and its caption that are one link twice, the one laid over the other.
        if (over?.matches("a[href]") && over.href === el.href && name(over) === name(el)) return { x, y, control: describe(el) }
        // Or a form's button drawn twice.
        if (over?.form && over.form === el.form && over.type === "submit" && el.type === "submit" && name(over) === name(el) && ["name", "value", "formAction", "formNoValidate"].every(k => over[k] === el[k])) return { x, y, control: describe(el) }
        return { covered: over ? describe(over) : { role: role(hit), name: cut(clean(hit.innerText)) || tag(hit) }, aside: aside(hit), control: describe(el) }
      }
      return { x, y, control: describe(el) }
    },

    // Once a control has come to where the page is moving it.
    still: n => {
      const moving = []
      for (let up = element(n); up; up = up.parentElement || up.getRootNode().host) moving.push(...up.getAnimations().filter(a => a.playState === "running" && a.effect?.getComputedTiming().endTime < 1000))
      return Promise.race([Promise.allSettled(moving.map(a => a.finished)), new Promise(r => setTimeout(r, 1000))]).then(() => moving.length)
    },

    // Where a link goes, on this site, and how it opens one apart, as the browser would for a press.
    leads: n => {
      const el = element(n)?.closest("a[href]")
      const site = host => host.split(".").slice(-2).join(".")
      return el && /^https?:$/.test(el.protocol) && site(el.hostname) === site(location.hostname) && !el.hasAttribute("download")
        && !el.hasAttribute("onclick") && el.href.split("#")[0] !== location.href.split("#")[0] ? { to: el.href, apart: el.target === "_blank" && (el.relList.contains("noreferrer") ? "noreferrer" : el.relList.contains("opener") ? "popup=0" : "noopener") } : null
    },

    // Record the controls told of, leaving others at their last shown label.
    said: items => {
      for (const [n, role, name] of items) {
        const el = element(n)
        if (el) el.__omarchySaid = `${role}\n${name}`
      }
    },

    focus: n => {
      const el = element(n)
      if (!el) return false
      el.focus({ preventScroll: true })
      return el === active()
    },

    // A select is set by the text of one of its options; everything else is typed into.
    choose: (n, text, inspect = false, expected = null) => {
      const el = element(n)
      if (!el || tag(el) !== "select") return expected ? { changed: true } : null
      if (expected && (!box(stand(el)) || el.matches(":disabled, [aria-disabled=true]") || secret(el))) return { changed: true }
      const all = [...el.options], options = all.filter(o => !o.matches(":disabled"))  // a disabled group's too
      const wanted = text.toLowerCase(), said = o => clean(o.label).toLowerCase()
      const listed = options.map(o => clean(o.label)).slice(0, 30)
      // An exact name is that option or nothing: a disabled one is not swapped for a longer name that contains it.
      const exact = all.filter(o => said(o) === wanted)
      const near = exact.length ? exact.filter(o => options.includes(o)) : options.filter(o => said(o).includes(wanted))
      if (exact.length && !near.length) return { disabled: clean(exact[0].label), options: listed }
      if (near.length !== 1) return { options: listed }
      const choice = { control: name(el), label: clean(near[0].label), index: near[0].index, value: near[0].value }
      if (inspect) return { choice }
      if (expected && (expected.control !== choice.control || expected.index !== choice.index
          || expected.label !== choice.label || expected.value !== choice.value))
        return { changed: true }
      el.selectedIndex = near[0].index  // by index: two options can share a value
      el.dispatchEvent(new Event("input", { bubbles: true }))
      el.dispatchEvent(new Event("change", { bubbles: true }))
      return true
    },

    // Such a field, or a slider, is set at once: what is typed there goes to its parts. Says what it takes when it is not that.
    set: (n, text) => {
      const el = element(n)
      if (!el || tag(el) !== "input" || !(WRITTEN[el.type] || el.type === "range") || el.readOnly || el.matches(":disabled")) return null
      const was = el.value, put = value => Object.getOwnPropertyDescriptor(el.ownerDocument.defaultView.HTMLInputElement.prototype, "value").set.call(el, value)
      put(text)
      if (el.type === "range" ? Number(text) !== Number(el.value) || !clean(text) : text && !el.value) {
        const takes = el.type === "range" ? `a number from ${el.min || 0} to ${el.max || 100}${el.step > 1 ? ` in steps of ${el.step}` : ""}` : WRITTEN[el.type]
        put(was)
        return { takes }
      }
      const is = el.value  // what the page may yet put back
      el.focus({ preventScroll: true })
      el.dispatchEvent(new Event("input", { bubbles: true }))
      el.dispatchEvent(new Event("change", { bubbles: true }))
      return { is }
    },

    value: n => {
      const el = element(n)
      return el ? (secret(el) ? null : (["input", "textarea", "select"].includes(tag(el)) ? el.value : el.innerText)) : null
    },

    // A secret field, or a frame this cannot see into, which may hold one.
    secretFocused: () => {
      const el = active()
      return !!el && (secret(el) || ["iframe", "frame", "embed", "object"].includes(tag(el)))
    },

    // Whether a press there, or a key now, would answer for the person.
    checksPerson: (x, y) => personal().some(el => {
      const r = el.getBoundingClientRect()
      return x === undefined ? el.contains(document.activeElement) : x >= r.left && x <= r.right && y >= r.top && y <= r.bottom
    }),

    // Whether a page only signs in, and so sends nothing to confirm an address with.
    signsIn: n => {
      const el = element(n), said = [document.title, ...[...document.querySelectorAll("h1, h2, h3")].filter(box).map(e => e.innerText), ...[...(el?.form?.elements || [])].filter(e => e.type === "submit").map(name)].join("\n")
      return signs(said) && !joins(said)
    },
    // Whether a new password belongs here: not the one an account has already, a code or a card number.
    takesNewPassword: n => {
      const el = element(n)
      if (!el || tag(el) !== "input" || el.type !== "password") return false
      const fills = (el.getAttribute("autocomplete") || "").toLowerCase().split(/\s+/), about = el.form || el.closest(DIALOG) || document.body
      if (fills.includes("new-password")) return true
      if (fills.some(f => /^(one-time-code|cc-.*)$/.test(f)) || /\b(current|old|existing)\b/i.test(name(el)) || /\bforg[eo]t/i.test(about.innerText)) return false
      // What the form's own button says, and not a way over from signing up to signing in, or back, beside it.
      const buttons = [...(el.form?.querySelectorAll("button, input[type=submit]") || [])], submit = buttons.find(b => b.type === "submit") || buttons[0]
      const says = submit ? name(submit) : "", enters = signs(says)
      const docs = [document, el.ownerDocument], heads = [...docs.map(d => d.title), ...docs.flatMap(d => [...d.querySelectorAll("h1, h2, h3, legend")]).filter(box).map(e => e.innerText)], several = about.querySelectorAll("input[type=password]").length > 1
      // Some mark the only field of their sign-up so by mistake: where both the page and the form's own button say what it is.
      if (fills.includes("current-password")) return !!el.form && !several && joins(heads.join(". ")) && joins(says) && !enters
      // A sign-in may ask for no more than a password too, so the page has to say that it makes an account or a password.
      return !enters && (several ||
        /sign[- ]?up|regist|creat(?!iv|or)|join|get started|new password|(choose|pick|set)\b.{0,12}\bpassword|at least \d|\d\+? characters|opret|erstell|inscri|cr[e\u00e9]e[rz]|crear|criar/i
          .test([...heads, ...docs.map(d => d.location.pathname), says, name(el), el.placeholder, el.parentElement.innerText].join("\n")))
    },
    longest: n => element(n)?.maxLength ?? -1,
    // Where a code sent to the person goes: one field, or one for each of its letters.
    codeFields: () => {
      const shown = [...every(document)].filter(el => el.matches("input:not([type=hidden], [type=checkbox], [type=radio], [type=submit], [type=button], [type=password]), [role=textbox]") && box(el)), open = shown.filter(el => !el.matches(":disabled, [readonly]"))
      const marked = open.filter(el => /one-time-code/.test(el.getAttribute("autocomplete") || ""))
      if (marked.length === 1 && marked[0].maxLength !== 1 && marked[0].offsetWidth >= 90) return marked.map(number)
      // Some keep each box shut until the one before it is filled.
      const single = shown.filter(el => el.maxLength === 1), narrow = shown.filter(el => el.offsetWidth < 90 && !(el.value ?? el.textContent).trim())  // not all say that they take but one
      const each = single.length > 3 ? single : narrow
      if (each.length > 3 && each.length < 9 && open.includes(each[0])) return each.map(number)
      const says = el => [name(el), el.name, el.id, el.placeholder].join(" ").replace(/([a-z])([A-Z])/g, "$1 $2").replace(/[_-]+/g, " ")
      const named = open.filter(el => /\b(code|otp|pin)\b/i.test(says(el)) && !/zip|post|promo|coupon|discount|country|voucher|gift|referral|invit/i.test(says(el)))
      return (marked.length ? marked : named).slice(0, 1).map(number)
    },

    opens: n => !!element(n) && !element(n).matches(":disabled, [readonly]"),

    active,

    // Where a slider that the page draws itself stands, and between what.
    slider: n => {
      const el = element(n)
      if (!el || el.getAttribute("role") !== "slider" || !el.hasAttribute("aria-valuenow")) return null
      return { now: Number(el.getAttribute("aria-valuenow")), least: Number(el.getAttribute("aria-valuemin") || 0), most: Number(el.getAttribute("aria-valuemax") || 100) }
    },

    // On to the end of the page, where some load more. How far that is, or that a list on it which is scrolled by itself
    // went on by what it shows at once, as some hold no more than that.
    onward: () => {
      const lists = [...document.querySelectorAll("*")].filter(el => el.scrollHeight > el.clientHeight + 50 && el.clientHeight > 100 && el !== document.documentElement && el !== document.body
        && /auto|scroll/.test(getComputedStyle(el).overflowY) && el.scrollTop + el.clientHeight < el.scrollHeight - 2 && el.querySelectorAll(CONTROLS).length > 2)
      const list = lists.sort((a, b) => b.clientWidth * b.clientHeight - a.clientWidth * a.clientHeight)[0]
      if (list) {
        list.scrollTop += list.clientHeight * 0.9
        // It is told that it was scrolled as the page is next drawn.
        return new Promise(r => {
          const seen = () => setTimeout(() => r(true), 80)
          requestAnimationFrame(seen)
          setTimeout(seen, 1200)
        })
      }
      const end = document.documentElement.scrollHeight
      const down = () => {
        scrollTo({ top: end, behavior: "instant" })
        const last = [...controls(document)].filter(box).at(-1)
        last?.scrollIntoView({ block: "end", behavior: "instant" })
        return end
      }
      if (scrollY < 100) return down()
      // A page loads more only once it has seen that its end was out of sight, which it looks at as it is drawn: about once
      // a second where nobody sees it.
      if (scrollY + innerHeight > end - 1.5 * innerHeight) scrollBy({ top: -2 * innerHeight, behavior: "instant" })
      return new Promise(r => {
        const seen = () => r(down())
        requestAnimationFrame(() => setTimeout(seen, 0))
        setTimeout(seen, 1200)
      })
    },

    // The field that kept a form from being sent, and why, which the browser tells only in a bubble of its own.
    of: window.__omarchyOf,
    forms: () => {
      state.invalid = null
      const roots = [document, ...[...every(document)].map(el => el.shadowRoot || inside(el))]  // what is said in one is not heard outside it
      state.editing = false
      for (const root of roots) if (root) {
        root.addEventListener("keydown", acting, true)
        root.addEventListener("mousedown", acting, true)
        root.addEventListener("input", editing, true)
        root.addEventListener("invalid", invalid, true)
      }
    },
    refused: () => {
      const el = active()
      if (!el?.form || el.form !== state.invalid || el.validity?.valid !== false || secret(el)) return null
      return { name: name(el), why: clean([el.validationMessage, el.validity.patternMismatch && el.title].filter(Boolean).join(" ")) }
    },

    focused: n => {
      const el = element(n)
      return !!el && el === active()
    },

    text: limit => {
      const squash = s => s.replace(/\n{3,}/g, "\n\n").trim()
      const said = (el, root = el?.ownerDocument || document) => {
        let text = squash(el?.innerText || "")
        for (const field of root.querySelectorAll("[contenteditable]:not([contenteditable=false])")) {
          const held = squash(field.innerText || "")
          if (held && secret(field)) text = text.split(held).join("••••")
        }
        return text
      }
      let text = said(document.body)
      const framed = doc => [...doc.querySelectorAll("iframe, frame")].filter(el => inside(el) && box(el)).flatMap(el => [said(inside(el).body), ...framed(inside(el))])
      // innerText leaves out what the page's components draw by themselves.
      const drawn = []
      for (const el of every(document)) if (el.shadowRoot && box(el)) drawn.push(...[...el.shadowRoot.children].filter(e => !e.matches("style, script, template, slot") && box(e)).map(e => said(e, el.shadowRoot)))
      for (const more of [...drawn, ...framed(document)]) if (more) text += `\n\n${more}`
      // Count Unicode code points, keeping surrogate pairs together at the limit.
      let total = 0
      for (const _ of text) total++
      // Of a page too long to tell, what it is about comes first, not the menus above it.
      const about = total > limit ? said(document.querySelector("main, [role=main]")) : ""
      if (about) text = `${about}\n\n${text}`
      if (total > limit) {
        let end = 0
        for (const letter of text) {
          end += letter.length
          if (--limit === 0) break
        }
        text = text.slice(0, end)
      }
      return { ...window.__omarchy.page(), text, total }
    },

    // Once the page is written out, and with scripts, once those it came with have run and what it shows answers.
    written: (scripts = false) => new Promise(done => {
      const there = () => scripts ? document.readyState !== "loading" && (performance.getEntriesByType("navigation")[0]?.domContentLoadedEventEnd ?? 1) > 0
                                  : document.readyState !== "loading"
      const look = () => there() ? done(true) : setTimeout(look, 20)
      setTimeout(() => done(false), 4000)
      look()
    }),
    // Resolve once the page has gone a while without changing, or at the longest wait.
    settle: (quiet = 150, longest = 2000) => new Promise(done => {
      let timer
      // A page that says it is busy is still fetching or drawing what comes next, however quiet it is meanwhile.
      // So is one that keeps what it is about hidden until it is drawn, or shows where it is going to be.
      const busy = () => {
        if (document.querySelector("html[aria-busy=true], body[aria-busy=true], form[aria-busy=true]")) return true
        if (state.idle) return false
        const main = document.querySelector("main, [role=main]")
        if (main && clean(main.textContent).length > 40 && !clean(main.innerText)) return true
        return [...document.querySelectorAll("[aria-busy=true], [role=progressbar], [class*=skeleton i], [class*=spinner i], [class*=loading i]")]
          .slice(0, 50).some(el => { const r = box(el); return r && r.bottom > 0 && r.top < innerHeight })
      }
      const finish = () => { observer.disconnect(); clearTimeout(timer); clearTimeout(cap); done(true) }
      const quieted = () => { if (!busy()) finish() }
      // A clock may tick forever, but a style change can still move a button out from under a press.
      const turns = new Map()
      const news = change => change.type === "childList" || change.attributeName === "style" || turns.set(change.target, (turns.get(change.target) || 0) + 1).get(change.target) <= 6
      const observer = new MutationObserver(changes => { if (changes.filter(news).length) { clearTimeout(timer); timer = setTimeout(quieted, quiet) } })
      observer.observe(document, { subtree: true, childList: true, characterData: true,
        attributeFilter: ["class", "style", "hidden", "disabled", "open", "inert", "href", "aria-hidden", "aria-disabled", "aria-expanded", "aria-busy"] })
      timer = setTimeout(quieted, quiet)
      // One that still looks busy after that always does, and is not waited for again.
      const patience = performance.now() + Math.max(2 * longest, 1500)
      const over = () => {
        if (!busy()) return finish()
        if (performance.now() < patience) return cap = setTimeout(over, 60)
        state.idle = true
        finish()
      }
      let cap = setTimeout(over, longest)
    }),
  }
})()
