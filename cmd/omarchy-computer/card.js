(() => {
  const KINDS = [["number", /cc-number|card.?(?:number|no\b)|\bccn(?:um)?\b/i], ["code", /cc-csc|\bcv[cv]2?\b|\bcsc\b|security.?code|verification.?(?:code|value)/i],
    ["month", /cc-exp-month|(?:exp\w*|card|cc).{0,6}month|^(?:month|mm)\b(?!\s*\/)/i], ["year", /cc-exp-year|(?:exp\w*|card|cc).{0,6}year|^(?:year\b|yy(?:yy)?$)/i],
    ["expiry", /cc-exp\b|expir|\bexp\b|mm\s*\/\s*yy/i], ["name", /cc-name|name.?on.?(?:the.?)?card|card.?holder/i]]
  const shown = el => {
    const r = el.getBoundingClientRect(), s = getComputedStyle(el)
    return r.width > 3 && r.height > 3 && s.visibility !== "hidden" && s.display !== "none" && Number(s.opacity) > 0
  }
  let found = []
  const walk = root => {
    for (const el of root.querySelectorAll("*")) {
      if (el.shadowRoot) walk(el.shadowRoot)
      if (!el.matches("input:not([type=hidden]):not([type=checkbox]):not([type=radio]):not([type=submit]):not([type=button]), select")) continue
      if (!shown(el)) continue
      const marks = (el.getAttribute("autocomplete") || "").split(/\s+/), mark = marks.find(w => w.startsWith("cc-"))
      if (marks.includes("one-time-code")) continue
      const words = mark ? [mark] : [[...(el.labels || [])].map(l => l.innerText).join(" "), el.getAttribute("aria-label"), el.name, el.id, el.placeholder]
      const said = words.filter(Boolean).map(w => w.replace(/([a-z])([A-Z])/g, "$1 $2").replace(/[_-]+/g, mark ? "-" : " "))
      if (!mark && said.some(w => /\b(gift|loyalty|rewards?)\b/i.test(w))) continue
      const kind = KINDS.find(([, pattern]) => said.some(w => pattern.test(w)))?.[0]
      if (kind) found.push({ el, kind })
    }
  }
  walk(document)
  // Another form beside the card's, as for an account, asks for something else.
  const forms = found.filter(f => f.kind === "number").map(f => f.el.form)
  if (forms.length) found = found.filter(({ el }) => forms.includes(el.form))
  window.__omarchyCard = found.map(f => f.el)
  return found.map(({ el, kind }, i) => ({ i, kind, form: forms.indexOf(el.form), select: el.tagName === "SELECT", empty: !el.matches(":disabled, [readonly]") && (el.tagName === "SELECT" || !el.value),
    long: /yyyy/i.test(el.placeholder || "") || (kind === "year" && el.maxLength === 4) }))
})()
