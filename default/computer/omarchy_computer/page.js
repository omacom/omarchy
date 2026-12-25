// Runs in an isolated world of its own on each page, out of the page's reach: numbers the page's controls,
// lists them, and finds, aims at and fills them for `omarchy agent browser`. Numbers live on the elements, so a
// control keeps its number for as long as the page keeps it, and a new one gets the next.
(() => {
  // A page Back restores from the cache keeps its script, and carries on from the tab's latest number too.
  if (window.__omarchy) return window.__omarchy.after(window.__omarchyBase || 0)
  const state = { top: window.__omarchyBase || 0, elements: new Map() }
  const CONTROLS = [
    "a[href]", "button", "input:not([type=hidden])", "select", "textarea", "summary", "[contenteditable='']",
    "[contenteditable=true]", "[tabindex]:not([tabindex='-1'])",
    ...["button", "link", "checkbox", "radio", "tab", "menuitem", "menuitemcheckbox", "menuitemradio", "option",
        "switch", "combobox", "textbox", "searchbox", "slider", "spinbutton", "treeitem"].map(r => `[role=${r}]`),
  ].join(",")
  const INPUT_ROLES = { checkbox: "checkbox", radio: "radio", button: "button", submit: "button", reset: "button",
                        image: "button", range: "slider", number: "spinbutton", search: "searchbox", file: "file",
                        color: "color" }
  const SECRET_FILL = /(^|\s)(current-password|new-password|one-time-code|cc-number|cc-csc|cc-exp\S*)(\s|$)/
  // As omarchy computer tells a secret field by its label: the page's markup alone often does not say.
  const SECRET_WORDS = /pass(word|wd|phrase|code|key)|\bpin\b|secret|\botp\b|one.time|verification code|auth\w* code|card number|security code|\bcvc\b|\bcvv\b/i

  const clean = text => (text || "").replace(/\s+/g, " ").trim()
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

  // Takes typed text: not a checkbox, a slider, a file or a button, however it is styled.
  const NOT_TYPED = ["checkbox", "radio", "range", "color", "file", "submit", "button", "reset", "image", "hidden"]
  const typed = el => (tag(el) === "input" && !NOT_TYPED.includes((el.type || "text").toLowerCase())) ||
    tag(el) === "textarea" || el.isContentEditable || ["textbox", "searchbox", "spinbutton"].includes(el.getAttribute("role"))

  // Every word the page uses for a field, not only the one shown as its name, and ids split at their capitals.
  const secret = el => {
    if (!typed(el) && tag(el) !== "select") return false
    if (el.__omarchySecret || el.type === "password" || SECRET_FILL.test(el.getAttribute("autocomplete") || "")) return true
    const said = [el.getAttribute("aria-label"), labelledBy(el), el.labels && [...el.labels].map(labelText).join(" "),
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

  const name = el => {
    const tried = [
      () => el.getAttribute("aria-label"),
      () => labelledBy(el),
      () => el.labels && [...el.labels].map(labelText).join(" "),
      () => tag(el) === "input" && ["submit", "button", "reset"].includes(el.type) ? el.value : "",
      () => ["input", "textarea", "select"].includes(tag(el)) || el.isContentEditable ? "" : el.innerText,
      () => el.querySelector?.("img[alt]")?.alt,
      () => el.getAttribute("placeholder") || el.getAttribute("title") || el.getAttribute("alt") || el.getAttribute("name"),
    ]
    for (const get of tried) {
      const text = clean(get())
      if (text) return cut(text)
    }
    return cut(clean(unlabelled(el)))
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

  // Which row a control is of, where others have its name: the most of the page around it that holds none of them, by its
  // heading, its link or its first words. The twins before and after it in the page are the nearest.
  const row = (el, twins) => {
    let around = null
    for (let up = el.parentElement; up && up !== document.body && !twins.some(twin => up.contains(twin)); up = up.parentElement) around = up
    if (!around) return ""
    const own = name(el), first = [...around.querySelectorAll("h1, h2, h3, h4, h5, h6, [role=heading], th, a[href]")].map(e => clean(e.innerText))
    const said = [...first, ...(around.innerText || "").split("\n").map(clean)].find(text => text && text !== own && /[\p{L}\p{N}]/u.test(text))
    return said ? cut(said, 60).replace(/\|/g, "/") : ""
  }

  const value = el => {
    const t = tag(el)
    if (t === "select") return secret(el) ? (el.value ? "••••" : "") : cut(clean([...el.selectedOptions].map(o => o.label).join(", ")), 200)
    if (t === "input" && ["checkbox", "radio", "submit", "button", "reset", "image"].includes(el.type)) return undefined
    if (t === "input" || t === "textarea") return secret(el) ? (el.value ? "••••" : "") : cut(el.value, 200)
    if (el.isContentEditable) return secret(el) ? (clean(el.innerText) ? "••••" : "") : cut(clean(el.innerText), 200)
    const now = el.getAttribute("aria-valuenow")
    return now === null ? undefined : secret(el) ? "••••" : now
  }

  const active = () => {
    let a = document.activeElement
    while (a && a.shadowRoot && a.shadowRoot.activeElement) a = a.shadowRoot.activeElement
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
    if (secret(el)) s.push("secret")
    if (newsletter(el)) s.push("newsletter")
    return s
  }

  const box = el => {
    const r = el.getBoundingClientRect()
    if (r.width < 1 || r.height < 1) return null
    const style = getComputedStyle(el)
    if (style.visibility === "hidden" || style.display === "none") return null
    // A box to tick is often drawn by something else under it, and is itself see-through but there to press.
    if (Number(style.opacity) === 0 && !(r.width > 7 && r.height > 7 && el.matches("input[type=checkbox], input[type=radio]") && !el.labels.length)) return null
    return r
  }

  // What stands on the page for a control: itself, or the label drawn in place of a check box or radio button that is
  // kept invisible, as most styled ones are. Pressing the label presses it.
  const stand = el => {
    const r = box(el)
    if (!el.matches("input[type=checkbox], input[type=radio]") || r && r.width > 3 && r.height > 3) return el
    return [...el.labels].find(box) || el
  }

  function* controls(root) {
    for (const el of root.querySelectorAll("*")) {
      if (el.matches(CONTROLS)) yield el
      if (el.shadowRoot) yield* controls(el.shadowRoot)
    }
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
    return e
  }

  const element = n => {
    const el = state.elements.get(n)?.deref()
    return el && el.isConnected ? el : null
  }

  const at = (x, y) => {
    let hit = document.elementFromPoint(x, y)
    while (hit && hit.shadowRoot) {
      const inner = hit.shadowRoot.elementFromPoint(x, y)
      if (!inner || inner === hit) break
      hit = inner
    }
    return hit
  }

  const within = (node, el) => {
    for (let n = node; n; n = n.parentElement || n.getRootNode()?.host) if (n === el) return true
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
      const wider = clean(at.innerText)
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
      if (secret(field) || field.matches("input[type=hidden], input[type=file]")) continue
      if (field.matches("input[type=checkbox], input[type=radio]")) {
        values.push([number(field), field.value, field.checked])
      } else if (tag(field) === "select") {
        values.push([number(field), [...field.selectedOptions].map(o => o.value)])
      } else if (typed(field)) {
        values.push([number(field), field.value ?? field.getAttribute("aria-valuenow") ?? field.textContent])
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

  window.__omarchy = {
    order: () => ({ site: location.host, shop: cut(clean(document.querySelector("meta[property='og:site_name']")?.content) || location.host), total: orderTotal() }),
    lines: () => (document.body?.innerText || "").split("\n").map(clean).filter(Boolean),
    // Holds a password made for the person, whatever the page turns its field into.
    keepSecret: n => { const el = element(n); if (el) el.__omarchySecret = true },
    holds: (n, text) => element(n)?.value === text,
    commitment(n) {
      const el = element(n)
      if (!el) return null
      return commitment(el)
    },
    keyTarget(enter) {
      const focused = active()
      if (!focused) return { name: "", question: "", dialog: false, buttons: [], url: location.href, title: document.title }
      let target = focused.closest(CONTROLS) || focused
      const form = focused.form || focused.closest("form")
      const dialog = focused.closest(DIALOG)
      const buttons = []
      if (enter && typed(focused)) {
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
      return { n: number(target), focused: number(focused), buttons, ...commitment(target) }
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
        for (const twins of alike.values())
          if (twins.length > 1) twins.forEach((el, n) => rows.set(el, row(el, [twins[n - 1], twins[n + 1]].filter(Boolean))))
        // Found by the row it is in too, as the Delete beside what is looked for.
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
      return { ...window.__omarchy.page(), controls: out, above, below, truncated }
    },

    // All of a page at once, as it is told to a model.
    look: limit => ({ ...window.__omarchy.list({ all: true, limit }), text: window.__omarchy.text(20000).text }),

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
      if (scroll) spot.scrollIntoView({ block: "center", inline: "center", behavior: "instant" })
      const whole = box(spot)
      if (!whole) return { hidden: true, control: describe(el) }
      // A link wrapped over two lines has a box whose middle is between them: aim at its first line.
      const lines = [...spot.getClientRects()].filter(q => q.width >= 1 && q.height >= 1)
      const r = lines.length > 1 ? lines[0] : whole
      const x = r.left + r.width / 2, y = r.top + r.height / 2
      if (x < 0 || y < 0 || x >= innerWidth || y >= innerHeight) return { offscreen: true, control: describe(el) }
      const hit = at(x, y)
      if (!hit) return { offscreen: true, control: describe(el) }
      const inner = hit.closest(CONTROLS)
      // A control of its own inside it, unless it is the one listed in its place: a button inside a link of its name.
      if (within(hit, el) && inner && inner !== el && within(inner, el) && name(inner) !== name(el))
        return { covered: describe(inner), control: describe(el) }
      const drawn = el.matches("input[type=checkbox], input[type=radio]") && [...el.labels].some(label => within(hit, label)) && (!inner || inner === el)
      if (!within(hit, el) && !drawn) {
        // Something around it takes the press, as when it ignores the pointer or is clipped: never pressed.
        if (within(el, hit)) return { unpressable: true, control: describe(el) }
        const over = hit.closest(CONTROLS)
        // A picture and its caption that are one link twice, the one laid over the other.
        if (over?.matches("a[href]") && over.href === el.href && name(over) === name(el)) return { x, y, control: describe(el) }
        // Or a form's button drawn twice.
        if (over?.form && over.form === el.form && over.type === "submit" && el.type === "submit" && name(over) === name(el)) return { x, y, control: describe(el) }
        return { covered: over ? describe(over) : { role: role(hit), name: cut(clean(hit.innerText)) || tag(hit) }, control: describe(el) }
      }
      return { x, y, control: describe(el) }
    },

    // Where a link goes, on this site and in this tab.
    leads: n => {
      const el = element(n)?.closest("a[href]")
      const site = host => host.split(".").slice(-2).join(".")
      return el && /^https?:$/.test(el.protocol) && site(el.hostname) === site(location.hostname) && !el.hasAttribute("download")
        && !el.hasAttribute("onclick") && el.href.split("#")[0] !== location.href.split("#")[0] ? el.href : null
    },

    // Pressed by name: what the agent meant, so a change before the press is caught as for a listed one.
    mark: (n, role, name) => {
      const el = element(n)
      if (el) el.__omarchySaid = `${role}\n${name}`  // what was matched, so a swap since then is caught
    },

    // Record the controls actually printed in a change report, leaving unprinted ones at their last shown label.
    markAll: items => {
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

    value: n => {
      const el = element(n)
      return el ? (secret(el) ? null : (["input", "textarea", "select"].includes(tag(el)) ? el.value : el.innerText)) : null
    },

    // A secret field, or a frame this cannot see into, which may hold one.
    secretFocused: () => {
      const el = active()
      return !!el && (secret(el) || ["iframe", "frame", "embed", "object"].includes(tag(el)))
    },

    // Whether a new password belongs here: not the one an account has already, a code or a card number.
    takesNewPassword: n => {
      const el = element(n)
      return !!el && tag(el) === "input" && el.type === "password"
        && !/current-password|one-time-code|cc-/.test(el.getAttribute("autocomplete") || "")
    },

    focused: n => {
      const el = element(n)
      return !!el && el === active()
    },

    text: limit => {
      const squash = s => s.replace(/\n{3,}/g, "\n\n").trim()
      // innerText leaves out shadow roots, so only the document's own editable text needs masking.
      const said = el => {
        let text = squash(el?.innerText || "")
        for (const field of document.querySelectorAll("[contenteditable]:not([contenteditable=false])")) {
          const held = squash(field.innerText || "")
          if (held && secret(field)) text = text.split(held).join("••••")
        }
        return text
      }
      let text = said(document.body)
      const total = text.length
      // Of a page too long to tell, what it is about comes first, not the menus above it.
      const about = total > limit ? said(document.querySelector("main, [role=main]")) : ""
      if (about) text = `${about}\n\n${text}`
      return { ...window.__omarchy.page(), text: text.slice(0, limit), total }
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
      // What keeps changing in the same place is a clock or a banner that turns, and never ends.
      const turns = new Map()
      const news = change => change.type === "childList" || turns.set(change.target, (turns.get(change.target) || 0) + 1).get(change.target) <= 6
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
