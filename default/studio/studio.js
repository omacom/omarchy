  // The page side of every studio, included in the page's own closure: the API,
  // the agent and model pickers, and the chat deck. Before it, the page defines
  // BOOT and `studio`:
  //   kind                        what it makes, as in the server's startStudio
  //   find(slug)                  the item, for its undo state
  //   open(slug)                  open the item with its conversation
  //   showing()                   whether the deck is on screen
  //   update()                    redraw around the deck; ends in updateDeck()
  //   palette(colors)             the desktop's theme changed
  //   emptyChat(key)              what a chat says before its first prompt
  //   needsModel, newHint, editHint, sendLabel   its wording
  //   starting(), progress(n), focusStage(), reloadedButton   optional extras
  const TOKEN = (() => {
    if (BOOT.token) {
      try { sessionStorage.setItem('vibes-token', BOOT.token); } catch {}
      return BOOT.token;
    }
    try { return sessionStorage.getItem('vibes-token') || ''; } catch { return ''; }
  })();
  if (!TOKEN) return;
  let activeItem = null;            // the slug on the stage, or '__new__'
  let AGENTS = Array.isArray(BOOT.agents) ? BOOT.agents : [];
  let selectedAgent = (() => {
    if (BOOT.initialAgent && AGENTS.some(a => a.id === BOOT.initialAgent)) return BOOT.initialAgent;
    try {
      const saved = sessionStorage.getItem('vibes-agent');
      if (saved && AGENTS.some(a => a.id === saved)) return saved;
    } catch {}
    if (BOOT.agent && AGENTS.some(a => a.id === BOOT.agent)) return BOOT.agent;
    return AGENTS[0]?.id || '';
  })();

  const modelsByAgent = new Map();
  let selectedModel = '';
  let preferredModel = BOOT.initialModel
    ? { agent: BOOT.initialAgent || '', model: BOOT.initialModel }
    : null;

  function savedModelFor(agent) {
    try { return sessionStorage.getItem(`vibes-model:${agent}`) || ''; } catch { return ''; }
  }

  function renderModelSelect(agent, entry, loading = false) {
    const sel = $('model-select');
    if (loading) {
      sel.innerHTML = `<option value="">Loading…</option>`;
      sel.disabled = true;
      return;
    }
    const models = [...(entry?.models || [])];
    const override = preferredModel && (!preferredModel.agent || preferredModel.agent === agent)
      ? preferredModel.model
      : '';
    if (override) preferredModel = null;
    if (override && !models.some(m => m.id === override)) {
      models.unshift({ id: override, label: override });
    }
    const def = entry?.defaultModel || models[0]?.id || '';
    if (!models.length) {
      sel.innerHTML = `<option value="">—</option>`;
      selectedModel = '';
      sel.disabled = true;
      return;
    }
    sel.innerHTML = models.map(m => `<option value="${esc(m.id)}">${esc(m.label)}</option>`).join('');
    const want = override || savedModelFor(agent);
    selectedModel = models.some(m => m.id === want) ? want : def;
    sel.value = selectedModel;
    if (override) {
      try { sessionStorage.setItem(`vibes-model:${agent}`, selectedModel); } catch {}
    }
    const chat = activeItem ? chatOf(activeItem) : null;
    sel.disabled = !AGENTS.length || Boolean(chat?.running);
  }

  async function loadModelsForAgent(agent) {
    if (!agent) {
      selectedModel = '';
      renderModelSelect('', null);
      return;
    }
    const cached = modelsByAgent.get(agent);
    if (cached && agent !== 'local') {
      renderModelSelect(agent, cached);
      return;
    }
    if (cached) renderModelSelect(agent, cached);
    else renderModelSelect(agent, null, true);
    try {
      const data = await api('GET', `/api/models?agent=${encodeURIComponent(agent)}`);
      const entry = { models: Array.isArray(data.models) ? data.models : [], defaultModel: data.defaultModel || '' };
      if (entry.models.length) {
        modelsByAgent.set(agent, entry);
      } else if (agent === 'pi' && AGENTS.some(a => a.id === 'pi')) {
        // Configured Pi yielded no usable models (e.g. broken or expired auth); drop it
        // and any Pi-targeted model override before falling over to another agent.
        if (preferredModel && (!preferredModel.agent || preferredModel.agent === 'pi')) {
          preferredModel = null;
        }
        AGENTS = AGENTS.filter(a => a.id !== 'pi');
        populateAgentSelect();
        studio.update();
        renderChat();
        return;
      }
      if (selectedAgent === agent) renderModelSelect(agent, entry);
    } catch {
      if (selectedAgent === agent) renderModelSelect(agent, null);
    }
  }

  function applyRequestedTarget(agent, model) {
    if (agent && AGENTS.some(a => a.id === agent)) {
      preferredModel = model ? { agent, model } : null;
      selectedAgent = agent;
      try { sessionStorage.setItem('vibes-agent', selectedAgent); } catch {}
      populateAgentSelect();
    } else if (!agent && model && selectedAgent) {
      preferredModel = { agent: selectedAgent, model };
      loadModelsForAgent(selectedAgent);
    }
  }

  function populateAgentSelect() {
    const sel = $('agent-select');
    const modelSel = $('model-select');
    const badge = $('no-agent-badge');
    if (!AGENTS.length) {
      sel.classList.add('hidden');
      modelSel.classList.add('hidden');
      badge.classList.remove('hidden');
      selectedAgent = '';
      selectedModel = '';
      return;
    }
    sel.classList.remove('hidden');
    modelSel.classList.remove('hidden');
    badge.classList.add('hidden');
    if (!AGENTS.some(a => a.id === selectedAgent)) {
      selectedAgent = (BOOT.agent && AGENTS.some(a => a.id === BOOT.agent)) ? BOOT.agent : AGENTS[0].id;
    }
    sel.innerHTML = AGENTS.map(a =>
      `<option value="${esc(a.id)}">${esc(a.label)}</option>`
    ).join('');
    sel.value = selectedAgent;
    loadModelsForAgent(selectedAgent);
  }

  let refreshAgentsInFlight = null;
  let refreshSeq = 0;

  async function refreshAgents({ notifyIfEmpty = false } = {}) {
    if (!refreshAgentsInFlight) {
      const seq = ++refreshSeq;
      refreshAgentsInFlight = api('GET', '/api/agents')
        .then(data => {
          if (seq !== refreshSeq) return { ok: true };
          const hadAgent = AGENTS.length > 0;
          const next = Array.isArray(data.agents) ? data.agents : [];
          const changed = JSON.stringify(next) !== JSON.stringify(AGENTS);
          AGENTS = next;
          if (data.agent) BOOT.agent = data.agent;
          if (changed || !AGENTS.length) {
            modelsByAgent.clear();
            populateAgentSelect();
            studio.update();
            renderChat();
            if (!hadAgent && AGENTS.length && studio.showing()) setTimeout(() => $('prompt-input').focus(), 30);
          }
          return { ok: true };
        })
        .catch(() => ({ ok: false }))
        .finally(() => { refreshAgentsInFlight = null; });
    }
    const res = await refreshAgentsInFlight;
    if (notifyIfEmpty && res.ok && !AGENTS.length) {
      showToast('No models found yet');
    } else if (notifyIfEmpty && !res.ok) {
      showToast('Could not check models');
    }
  }

  const target = key => ({ [studio.kind]: key, [`new${studio.kind[0].toUpperCase()}${studio.kind.slice(1)}`]: key === '__new__' });

  // Per-item chat state: key -> { messages: [], queue: [], running: false, currentTurn: null }
  const chats = new Map();
  const chatOf = key => {
    if (!chats.has(key)) chats.set(key, { messages: [], queue: [], running: false, currentTurn: null });
    return chats.get(key);
  };

  // Carry the conversation across a reload in this tab only. The page consumes
  // the copy on startup. Leave unsent drafts and tool traces out of storage.
  window.addEventListener('pagehide', e => {
    if (e.persisted) return;
    try {
      const entries = [...chats].map(([key, { messages, queue, paused }]) => [
        key, messages.map(({ role, text, running, startedAt, durationMs, error }) => ({
          role, text, running, startedAt, durationMs, error: error ? 'Request failed' : undefined,
        })), queue, paused,
      ]);
      sessionStorage.setItem('vibes-reload', JSON.stringify({ item: activeItem, showing: studio.showing(), entries }));
    } catch {}
  });

  function restoreChats() {
    try {
      const saved = sessionStorage.getItem('vibes-reload');
      sessionStorage.removeItem('vibes-reload');
      if (BOOT.token || !saved || performance.getEntriesByType('navigation')[0]?.type !== 'reload') return;
      const { item, showing, entries } = JSON.parse(saved);
      for (const [key, messages, queue, paused] of entries) {
        if (key !== '__new__' && !studio.find(key)) continue;
        if (!Array.isArray(messages) || !Array.isArray(queue)) continue;
        const chat = chatOf(key);
        chat.messages = messages;
        chat.queue = queue;
        chat.paused = paused;
        const last = messages.at(-1);
        if (last?.running) {
          chat.running = true;
          chat.currentTurn = last;
          chat.startedAt = last.startedAt;
          last.trace = [];
        }
      }
      if (item === null || item === '__new__' || studio.find(item)) return { item, showing };
    } catch {}
  }

  const $ = id => document.getElementById(id);

  let toastTimer = null;
  function showToast(text) {
    $('toast-text').textContent = text;
    $('stage-toast').classList.add('show');
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => $('stage-toast').classList.remove('show'), 3200);
  }

  // ---- Authenticated API client -------------------------------------------
  async function api(method, endpoint, body) {
    const res = await fetch(endpoint, {
      method,
      headers: {
        'X-Vibes-Token': TOKEN,
        ...(body !== undefined ? { 'Content-Type': 'application/json' } : {}),
      },
      body: body !== undefined ? JSON.stringify(body) : undefined,
    });
    const data = await res.json().catch(() => ({}));
    if (!res.ok) throw new Error(data.error || `HTTP ${res.status}`);
    return data;
  }

  async function connectEvents() {
    while (true) {
      try {
        const res = await fetch('/api/events', { headers: { 'X-Vibes-Token': TOKEN } });
        if (!res.ok || !res.body) throw new Error('SSE unavailable');
        const reader = res.body.getReader();
        const dec = new TextDecoder();
        let buf = '';
        while (true) {
          const { done, value } = await reader.read();
          if (done) break;
          buf += dec.decode(value, { stream: true });
          let idx;
          while ((idx = buf.indexOf('\n\n')) !== -1) {
            const block = buf.slice(0, idx);
            buf = buf.slice(idx + 2);
            for (const line of block.split('\n')) {
              if (line.startsWith('data: ')) {
                try { handleEvent(JSON.parse(line.slice(6))); } catch {}
              }
            }
          }
        }
      } catch {}
      await new Promise(r => setTimeout(r, 1000));
    }
  }

  // ---- Chat Rendering & Agent Actions -------------------------------------
  const esc = s => String(s || '').replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
  const CODE_TOKEN_RE = /\/\/[^\n]*|\/\*[\s\S]*?\*\/|"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|`(?:\\.|[^`\\])*`|\b(?:const|let|var|function|return|if|else|for|while|switch|case|break|continue|new|class|extends|import|export|from|default|async|await|try|catch|throw|typeof|instanceof|in|of|true|false|null|undefined|this)\b|\b\d+(?:\.\d+)?\b|\b[A-Z][A-Za-z0-9_]*\b/g;
  function highlightCode(raw) {
    let out = '', last = 0;
    for (const m of raw.matchAll(CODE_TOKEN_RE)) {
      out += esc(raw.slice(last, m.index));
      const tok = m[0];
      const cls = tok.startsWith('//') || tok.startsWith('/*') ? 'hl-c'
        : tok[0] === '"' || tok[0] === "'" || tok[0] === '`' ? 'hl-s'
        : /^\d/.test(tok) ? 'hl-n'
        : /^[A-Z]/.test(tok) ? 'hl-t'
        : 'hl-k';
      out += `<span class="${cls}">${esc(tok)}</span>`;
      last = m.index + tok.length;
    }
    return out + esc(raw.slice(last));
  }
  function formatInline(raw) {
    return raw.split(/(`[^`\n]+`)/g).map((part, i) => {
      if (i % 2 === 1) return `<code>${esc(part.slice(1, -1))}</code>`;
      return esc(part)
        .replace(/\*\*([^*\n]+)\*\*/g, '<strong>$1</strong>')
        .replace(/(^|[\s(])\*([^*\n]+)\*(?=$|[\s).,!?:;])/g, '$1<em>$2</em>');
    }).join('');
  }
  const HEADING_RE = /^(?:#{1,4}\s+(.+)|\*\*([^*\n]{2,80})\*\*:?)$/;
  function formatMarkdown(text, { live = false } = {}) {
    const lines = String(text || '').replace(/\r\n?/g, '\n').split('\n');
    const out = [];
    for (let i = 0; i < lines.length; i++) {
      const fence = lines[i].match(/^\s*```([A-Za-z0-9_+-]*)\s*$/);
      if (fence) {
        const codeLines = [];
        for (i++; i < lines.length && !/^\s*```\s*$/.test(lines[i]); i++) codeLines.push(lines[i]);
        out.push(`<pre class="md-code">${fence[1] ? `<span class="md-lang">${esc(fence[1])}</span>` : ''}<code>${highlightCode(codeLines.join('\n'))}</code></pre>`);
        continue;
      }
      const line = lines[i], trimmed = line.trim();
      if (!trimmed) {
        if (out.length && out.at(-1) !== '<div class="md-gap"></div>') out.push('<div class="md-gap"></div>');
        continue;
      }
      const h = trimmed.match(HEADING_RE);
      if (h) { out.push(`<div class="md-h">${h[1] ? formatInline(h[1]) : esc(h[2])}</div>`); continue; }
      const ul = line.match(/^(\s*)[-*•]\s+(.+)$/);
      if (ul) { out.push(`<div class="md-li" style="--indent:${Math.min(3, Math.floor(ul[1].length / 2))}"><span class="md-bul">▸</span><span>${formatInline(ul[2])}</span></div>`); continue; }
      const ol = line.match(/^(\s*)(\d+)\.\s+(.+)$/);
      if (ol) { out.push(`<div class="md-li" style="--indent:${Math.min(3, Math.floor(ol[1].length / 2))}"><span class="md-num">${ol[2]}.</span><span>${formatInline(ol[3])}</span></div>`); continue; }
      out.push(`<div class="md-p">${formatInline(line)}</div>`);
    }
    while (out.at(-1) === '<div class="md-gap"></div>') out.pop();
    if (live && out.length) {
      out[out.length - 1] = out.at(-1).replace(/(<\/(?:code|pre|span|div)>)+$/, '<span class="stream-cursor"></span>$&');
    }
    return out.join('');
  }
  function formatClock(ms) {
    const s = Math.max(0, Math.floor(ms / 1000));
    return `${String(Math.floor(s / 60)).padStart(2, '0')}:${String(s % 60).padStart(2, '0')}`;
  }
  function formatDuration(ms) {
    const s = Math.max(1, Math.round(ms / 1000));
    return s < 60 ? `${s}s` : `${Math.floor(s / 60)}m ${s % 60}s`;
  }
  function extractThoughtHeadline(text) {
    let heading = '';
    for (const raw of String(text || '').split('\n')) {
      const m = raw.trim().match(HEADING_RE);
      if (m) {
        const clean = (m[1] || m[2]).replace(/[*`#:.\s]+$/, '').trim();
        if (clean.length >= 4 && clean.length <= 48) heading = clean;
      }
    }
    return heading;
  }
  function traceSummary(m) {
    const trace = m.trace || [];
    const steps = trace.filter(e => e.kind === 'step').length;
    const hasThought = trace.some(e => e.kind === 'thinking' && e.text.trim());
    const parts = [];
    if (hasThought) parts.push('Thought');
    if (steps) parts.push(`${steps} ${steps === 1 ? 'step' : 'steps'}`);
    if (!parts.length) parts.push('Activity');
    if (m.durationMs >= 1000) parts.push(formatDuration(m.durationMs));
    return parts.join(' · ');
  }
  const isTraceOpen = m => m.traceOpen ?? Boolean(m.running);
  function renderTraceEntries(m) {
    const trace = m.trace || [];
    const lastIdx = trace.length - 1;
    return trace.map((entry, idx) => {
      if (entry.kind === 'step') {
        const state = entry.state || 'running';
        const icon = state === 'done'
          ? '<span class="trace-icon ok">✓</span>'
          : state === 'error'
            ? '<span class="trace-icon err">✕</span>'
            : '<span class="trace-icon run">▸</span>';
        const detail = entry.detail || (state !== 'running' && entry.durationMs >= 1000 ? `${(entry.durationMs / 1000).toFixed(1)}s` : '');
        return `<div class="trace-step ${state}">${icon}<span class="trace-label">${esc(entry.label)}</span>${detail ? `<span class="trace-detail">${esc(detail)}</span>` : ''}</div>`;
      }
      const trimmed = String(entry.text || '').trim();
      if (!trimmed) return '';
      const live = m.running && idx === lastIdx;
      return `<div class="trace-thought">${formatMarkdown(trimmed, { live })}</div>`;
    }).join('');
  }
  function renderTurnInner(m, index, chat) {
    const trace = m.trace || [];
    const hasTrace = trace.length > 0;
    const traceOpen = isTraceOpen(m);
    const elapsed = m.running && (m.startedAt || chat.startedAt)
      ? formatClock(Date.now() - (m.startedAt || chat.startedAt))
      : '';
    let head = '';
    if (hasTrace) {
      const toggleLabel = m.running
        ? `<span class="dot busy"></span><span class="msg-status">${esc(m.status || 'Working…')}</span><span class="msg-elapsed">${elapsed}</span>`
        : `<span class="trace-summary">${esc(traceSummary(m))}</span>`;
      const body = traceOpen ? `<div class="msg-trace-body">${renderTraceEntries(m)}</div>` : '';
      head = `<div class="msg-trace${m.running ? ' running' : ''}${traceOpen ? ' open' : ''}">
        <button class="msg-trace-toggle" type="button" data-toggle-trace="${index}" aria-expanded="${traceOpen ? 'true' : 'false'}">
          <span class="trace-caret">${traceOpen ? '▾' : '▸'}</span>${toggleLabel}
        </button>${body}
      </div>`;
    } else if (m.running) {
      head = `<div class="msg-working"><span class="dot busy"></span> <span class="msg-status">${esc(m.status || 'Working…')}</span><span class="msg-elapsed">${elapsed ? ` · ${elapsed}` : ''}</span></div>`;
    }
    const reply = m.text ? `<div class="msg-reply">${formatMarkdown(m.text)}</div>` : '';
    const err = m.error ? `<div class="msg-error">${esc(m.error)}</div>` : '';
    const reloaded = m.reloaded
      ? `<div class="msg-reloaded"><span><span class="dot"></span> ${esc(m.reloaded)}</span>${studio.reloadedButton || ''}</div>`
      : '';
    return `${head}${reply}${err}${reloaded}`;
  }

  let livePatchRaf = 0;
  function scheduleLivePatch() {
    if (livePatchRaf) return;
    livePatchRaf = requestAnimationFrame(() => {
      livePatchRaf = 0;
      patchLiveTurn();
    });
  }

  function patchLiveTurn() {
    if (!activeItem) return;
    const chat = chats.get(activeItem);
    const turn = chat?.currentTurn;
    if (!turn) return;
    const log = $('chat-log');
    const turnEl = log.querySelector('.msg-turn.live');
    const idx = chat.messages.indexOf(turn);
    if (!turnEl || idx === -1) return renderChat();

    const logNearBottom = log.scrollHeight - log.scrollTop - log.clientHeight < 48;
    const existingTrace = turnEl.querySelector('.msg-trace');
    const traceOpen = isTraceOpen(turn);
    if (turn.trace?.length && existingTrace && existingTrace.classList.contains('open') === traceOpen) {
      const statusEl = existingTrace.querySelector('.msg-status');
      if (statusEl) statusEl.textContent = turn.status || 'Working…';
      const bodyEl = existingTrace.querySelector('.msg-trace-body');
      if (bodyEl && traceOpen) {
        const traceNearBottom = bodyEl.scrollHeight - bodyEl.scrollTop - bodyEl.clientHeight < 36;
        bodyEl.innerHTML = renderTraceEntries(turn);
        if (traceNearBottom) bodyEl.scrollTop = bodyEl.scrollHeight;
      }
      if (turn.text) {
        let replyEl = turnEl.querySelector('.msg-reply');
        if (!replyEl) {
          replyEl = document.createElement('div');
          replyEl.className = 'msg-reply';
          existingTrace.after(replyEl);
        }
        const nextReply = formatMarkdown(turn.text);
        if (replyEl.innerHTML !== nextReply) replyEl.innerHTML = nextReply;
      }
    } else {
      turnEl.innerHTML = renderTurnInner(turn, idx, chat);
      const nextBody = turnEl.querySelector('.msg-trace-body');
      if (nextBody) nextBody.scrollTop = nextBody.scrollHeight;
    }
    if (logNearBottom) log.scrollTop = log.scrollHeight;
  }

  function renderChat({ preserveScroll = false } = {}) {
    if (!activeItem) return;
    const chat = chatOf(activeItem);
    const log = $('chat-log');
    const prevScroll = log.scrollTop;
    const nearBottom = log.scrollHeight - log.scrollTop - log.clientHeight < 48;
    if (!chat.messages.length) {
      log.innerHTML = AGENTS.length ? studio.emptyChat(activeItem) : `
        <div class="chat-empty">
          <strong>Install a model first</strong>
          ${esc(studio.needsModel)}
          <div class="setup-actions">
            <button class="key candy" data-open-agents="1">Open Agents Panel</button>
            <button class="key" data-recheck-agents="1">↻ Check again</button>
          </div>
        </div>`;
      return;
    }

    log.innerHTML = chat.messages.map((m, i) => {
      if (m.role === 'user') {
        return `<div class="msg-user"><div class="who">You</div>${esc(m.text)}</div>`;
      }
      return `<div class="msg-turn${m.running ? ' live' : ''}" data-turn="${i}">${renderTurnInner(m, i, chat)}</div>`;
    }).join('');
    const liveBody = log.querySelector('.msg-turn.live .msg-trace-body');
    if (liveBody) liveBody.scrollTop = liveBody.scrollHeight;
    log.scrollTop = preserveScroll && !nearBottom ? prevScroll : log.scrollHeight;
  }

  setInterval(() => {
    if (!studio.showing() || !activeItem) return;
    const chat = chats.get(activeItem);
    if (!chat?.running || !chat.startedAt) return;
    const el = $('chat-log').querySelector('.msg-turn.live .msg-elapsed');
    if (!el) return;
    const clock = formatClock(Date.now() - chat.startedAt);
    el.textContent = el.closest('.msg-trace') ? clock : ` · ${clock}`;
  }, 1000);

  function renderQueue() {
    const el = $('queue-list');
    if (!el) return;
    const chat = activeItem ? chatOf(activeItem) : null;
    const queue = chat?.queue || [];
    el.classList.toggle('hidden', !queue.length);
    el.innerHTML = queue.map((item, i) => {
      const runBtn = !chat.running ? `<button class="run" data-run-queue="${i}" title="Send queued prompt">▶</button>` : '';
      return `<div class="queue-item"><span class="tag">Queued</span><span class="text">${esc(item.text)}</span>${runBtn}<button class="rm" data-unqueue="${i}" title="Remove queued prompt">×</button></div>`;
    }).join('');
  }

  async function dispatchPrompt(targetKey, { text, agent, model }) {
    const chat = chatOf(targetKey);
    const isNew = targetKey === '__new__';
    if (isNew) studio.starting?.();
    chat.running = true;
    if (targetKey === activeItem) studio.update();
    try {
      const count = chat.messages.length;
      const { startedAt } = await api('POST', '/api/vibe', { ...target(targetKey), prompt: text, agent, model });
      // The request can start before the event stream has reconnected.
      if (chat.running && chat.messages.length === count) {
        handleStudioEvent({ type: 'agent:start', [studio.kind]: targetKey, prompt: text, startedAt });
      }
    } catch (err) {
      chat.running = false;
      chat.messages.push({ role: 'user', text });
      chat.messages.push({ role: 'assistant', error: err.message });
      if (targetKey === activeItem) {
        studio.update();
        renderChat();
      }
    }
  }

  async function sendPrompt(explicitText) {
    if (!activeItem || !AGENTS.length) return;
    const input = $('prompt-input');
    const typed = (explicitText ?? input.value).trim();
    if (!typed) return;
    const text = studio.prompt?.(typed) ?? typed;
    if (!explicitText) {
      input.value = '';
      input.style.height = 'auto';
    }
    const chat = chatOf(activeItem);
    const entry = { text, agent: selectedAgent, model: selectedModel };
    if (chat.running) {
      chat.queue.push(entry);
      renderQueue();
      return;
    }
    await dispatchPrompt(activeItem, entry);
  }

  async function stopAgent() {
    if (!activeItem) return;
    await api('POST', '/api/vibe/stop', target(activeItem)).catch(() => {});
  }

  function adoptNewChat(created) {
    if (!created || !chats.has('__new__')) return;
    if (!chats.has(created)) chats.set(created, chats.get('__new__'));
    chats.delete('__new__');
  }

  // The deck's controls, for the item on the stage.
  function updateDeck() {
    const item = studio.find(activeItem);
    const chat = activeItem ? chatOf(activeItem) : null;
    const hasAgent = AGENTS.length > 0;
    const isNew = activeItem === '__new__';
    $('agent-select').disabled = !hasAgent || Boolean(chat?.running);
    if (hasAgent) $('agent-select').value = selectedAgent;
    const cachedEntry = modelsByAgent.get(selectedAgent);
    $('model-select').disabled = !hasAgent || !(cachedEntry?.models?.length) || Boolean(chat?.running);
    $('btn-stop').classList.toggle('hidden', !chat?.running);
    const undoDepth = item?.undoDepth || 0;
    $('btn-undo').disabled = !undoDepth || Boolean(chat?.running);
    $('btn-undo').textContent = undoDepth > 1 ? `↶ Undo (${undoDepth})` : '↶ Undo';
    $('btn-reset-chat').disabled = !hasAgent || Boolean(chat?.running);
    $('prompt-input').disabled = !hasAgent;
    $('prompt-input').placeholder = !hasAgent
      ? 'Install a local or cloud model to get started…'
      : (chat?.running
        ? 'Queue another prompt while the agent works…'
        : (isNew ? studio.newHint : studio.editHint));
    for (const chip of document.querySelectorAll('.idea-chip')) chip.disabled = !hasAgent;

    const sendBtn = $('send-btn');
    sendBtn.disabled = !hasAgent;
    sendBtn.textContent = chat?.running ? 'Queue ↵' : (isNew ? 'Create ↵' : studio.sendLabel);
    renderQueue();
  }

  // ---- Events every studio gets ---------------------------------------------
  function handleStudioEvent(ev) {
    if (ev.type === 'palette' && ev.palette) {
      studio.palette(ev.palette);
      return;
    }
    if (ev.type === 'models:changed' && ev.agent) {
      modelsByAgent.delete(ev.agent);
      if (selectedAgent === ev.agent) loadModelsForAgent(ev.agent);
      return;
    }
    if (ev.type === 'agent:start') {
      const chat = chatOf(ev[studio.kind]);
      if (chat.currentTurn?.startedAt === ev.startedAt) return;
      chat.running = true;
      chat.startedAt = ev.startedAt;
      chat.status = 'Thinking…';
      studio.progress?.(1);
      chat.messages.push({ role: 'user', text: ev.prompt });
      const turn = {
        role: 'assistant', text: '', status: 'Thinking…', running: true, reloaded: '', error: '',
        trace: [], traceOpen: null, startedAt: chat.startedAt, durationMs: 0,
      };
      chat.messages.push(turn);
      chat.currentTurn = turn;
      if (ev[studio.kind] === activeItem) { studio.update(); renderChat(); }
      return;
    }
    if (ev.type === 'agent:status') {
      const chat = chatOf(ev[studio.kind]);
      chat.status = ev.status || '';
      if (chat.currentTurn) chat.currentTurn.status = ev.status || '';
      studio.progress?.(0.5);
      if (ev[studio.kind] === activeItem) {
        const el = $('chat-log').querySelector('.msg-turn.live .msg-status');
        if (el) el.textContent = ev.status || 'Working…';
        else scheduleLivePatch();
      }
      return;
    }
    if (ev.type === 'agent:thinking') {
      const chat = chatOf(ev[studio.kind]);
      const turn = chat.currentTurn;
      if (turn && ev.text) {
        const last = turn.trace.at(-1);
        if (last && last.kind === 'thinking') last.text += ev.text;
        else turn.trace.push({ kind: 'thinking', text: ev.text });
        const status = extractThoughtHeadline(turn.trace.at(-1).text) || 'Thinking…';
        chat.status = status;
        turn.status = status;
      }
      studio.progress?.(0.35);
      if (ev[studio.kind] === activeItem) scheduleLivePatch();
      return;
    }
    if (ev.type === 'agent:activity') {
      const chat = chatOf(ev[studio.kind]);
      const turn = chat.currentTurn;
      if (turn && ev.label) {
        const existing = ev.id ? turn.trace.findLast(e => e.kind === 'step' && e.id === ev.id) : null;
        if (existing) {
          existing.label = ev.label;
          if (ev.detail !== undefined) existing.detail = ev.detail;
          if (ev.state) existing.state = ev.state;
          if (ev.durationMs) existing.durationMs = ev.durationMs;
        } else {
          turn.trace.push({
            kind: 'step',
            id: ev.id || '',
            label: ev.label,
            detail: ev.detail || '',
            state: ev.state || 'running',
            durationMs: ev.durationMs || 0,
          });
        }
        if (ev.state !== 'done' && ev.state !== 'error') {
          chat.status = ev.label;
          turn.status = ev.detail ? `${ev.label} · ${ev.detail}` : ev.label;
        }
      }
      studio.progress?.(0.65);
      if (ev[studio.kind] === activeItem) scheduleLivePatch();
      return;
    }
    if (ev.type === 'agent:delta') {
      const chat = chatOf(ev[studio.kind]);
      if (chat.currentTurn) {
        chat.currentTurn.text += ev.text;
        const hasRunningStep = (chat.currentTurn.trace || []).some(e => e.kind === 'step' && e.state === 'running');
        if (!hasRunningStep) {
          chat.status = 'Responding…';
          chat.currentTurn.status = 'Responding…';
        }
      }
      studio.progress?.(0.45);
      if (ev[studio.kind] === activeItem) scheduleLivePatch();
      return;
    }
    const finishTurn = (chat, stepState, durationMs) => {
      chat.running = false;
      chat.status = '';
      // An interrupted queue waits for ▶, even after a reload or another successful request.
      if (ev.type !== 'agent:done' || ev.stopped) chat.paused = Boolean(chat.queue.length);
      if (chat.currentTurn) {
        chat.currentTurn.running = false;
        chat.currentTurn.durationMs = durationMs || (Date.now() - (chat.currentTurn.startedAt || chat.startedAt || Date.now()));
        for (const e of chat.currentTurn.trace || []) if (e.kind === 'step' && e.state === 'running') e.state = stepState;
      }
    };
    if (ev.type === 'agent:state') {
      if (!ev.turns.length && ![...chats.values()].some(chat => chat.currentTurn)) return;
      if (ev.list) handleEvent(ev.list);
      const creating = chats.get('__new__')?.currentTurn;
      const made = creating && [...ev.turns, ev.lastCreation].find(t => t && t.key !== '__new__' && t.startedAt === creating.startedAt);
      if (made && studio.find(made.key)) {
        adoptNewChat(made.key);
        if (activeItem === '__new__') studio.open(made.key);
      }
      for (const [key, chat] of chats) {
        if (!chat.currentTurn || ev.turns.some(t => t.key === key && t.startedAt === chat.startedAt)) continue;
        finishTurn(chat, 'done');
        if (!chat.currentTurn.text) chat.currentTurn.text = '(Ended while disconnected)';
        chat.currentTurn = null;
      }
      for (const turn of ev.turns) {
        const chat = chatOf(turn.key);
        if (!chat.currentTurn) handleStudioEvent({ ...turn, type: 'agent:start', [studio.kind]: turn.key });
        chat.currentTurn.text = turn.text;
      }
      if (activeItem) { studio.update(); renderChat(); }
      return;
    }
    if (ev.type === 'agent:error') {
      if (ev.from === '__new__') adoptNewChat(ev[studio.kind]);
      const chat = chatOf(ev[studio.kind]);
      finishTurn(chat, 'error', 0);
      if (chat.currentTurn) chat.currentTurn.error = ev.message;
      else chat.messages.push({ role: 'assistant', error: ev.message });
      chat.currentTurn = null;
      if (ev[studio.kind] === activeItem || ev.from === activeItem) { studio.update(); renderChat(); }
      return;
    }
    if (ev.type === 'agent:done') {
      if (ev.from === '__new__') adoptNewChat(ev[studio.kind]);
      const chat = chatOf(ev[studio.kind]);
      finishTurn(chat, 'done', ev.durationMs);
      if (chat.currentTurn && ev.stopped && !chat.currentTurn.text) chat.currentTurn.text = '(Stopped)';
      chat.currentTurn = null;
      if (!ev.stopped && !chat.paused && chat.queue.length) {
        const next = chat.queue.shift();
        if (ev[studio.kind] === activeItem) { studio.update(); renderChat(); }
        dispatchPrompt(ev[studio.kind], next);
        return;
      }
      if (ev[studio.kind] === activeItem || ev.from === activeItem) { studio.update(); renderChat(); }
    }
  }

  // ---- Deck wiring -----------------------------------------------------------
  $('agent-select').addEventListener('change', e => {
    selectedAgent = e.target.value;
    try { sessionStorage.setItem('vibes-agent', selectedAgent); } catch {}
    loadModelsForAgent(selectedAgent);
  });
  $('model-select').addEventListener('change', e => {
    selectedModel = e.target.value;
    try { sessionStorage.setItem(`vibes-model:${selectedAgent}`, selectedModel); } catch {}
  });
  $('send-btn').addEventListener('click', () => sendPrompt());
  $('btn-undo').addEventListener('click', async () => {
    if (!activeItem || activeItem === '__new__') return;
    try {
      await api('POST', '/api/vibe/undo', target(activeItem));
      showToast('Restored previous version');
    } catch (err) {
      showToast(err.message);
    }
  });
  $('btn-stop').addEventListener('click', stopAgent);
  $('btn-reset-chat').addEventListener('click', async () => {
    if (!activeItem) return;
    await api('POST', '/api/vibe/reset', target(activeItem)).catch(() => {});
    chats.set(activeItem, { messages: [], queue: [], running: false, currentTurn: null });
    renderChat();
    renderQueue();
  });
  $('queue-list').addEventListener('click', e => {
    if (!activeItem) return;
    const run = e.target.closest('[data-run-queue]');
    if (run) {
      const chat = chatOf(activeItem);
      if (chat.running) return;
      chat.paused = false;
      const [entry] = chat.queue.splice(Number(run.dataset.runQueue), 1);
      renderQueue();
      if (entry) dispatchPrompt(activeItem, entry);
      return;
    }
    const rm = e.target.closest('[data-unqueue]');
    if (!rm) return;
    const chat = chatOf(activeItem);
    chat.queue.splice(Number(rm.dataset.unqueue), 1);
    if (!chat.queue.length) chat.paused = false;
    renderQueue();
  });

  $('studio-view').addEventListener('click', e => {
    if (e.target.closest('[data-open-agents]')) {
      api('POST', '/api/agents/open', {}).catch(() => {});
      return;
    }
    if (e.target.closest('[data-recheck-agents]')) {
      refreshAgents({ notifyIfEmpty: true });
    }
  });
  $('chat-log').addEventListener('click', e => {
    const toggle = e.target.closest('[data-toggle-trace]');
    if (toggle && activeItem) {
      const msg = chatOf(activeItem).messages[Number(toggle.dataset.toggleTrace)];
      if (msg) {
        msg.traceOpen = !isTraceOpen(msg);
        renderChat({ preserveScroll: true });
      }
      return;
    }
    const qp = e.target.closest('[data-quick]');
    if (qp) return sendPrompt(qp.dataset.quick);
    if (e.target.closest('[data-focus-stage]')) studio.focusStage?.();
  });
  window.addEventListener('focus', () => {
    if (!AGENTS.length) refreshAgents();
  });
  const promptInput = $('prompt-input');
  promptInput.addEventListener('input', () => {
    promptInput.style.height = 'auto';
    promptInput.style.height = Math.min(140, promptInput.scrollHeight) + 'px';
  });
  promptInput.addEventListener('keydown', e => {
    if (e.key === 'Enter' && !e.shiftKey) {
      e.preventDefault();
      sendPrompt();
    } else if (e.key === 'Escape') {
      e.preventDefault();
      e.stopPropagation();
      promptInput.blur();
      studio.focusStage?.();
    }
  });

  // Draggable splitter between the stage and the deck
  (() => {
    const splitter = $('splitter');
    let dragging = false;
    splitter.addEventListener('mousedown', e => {
      e.preventDefault();
      dragging = true;
      splitter.classList.add('dragging');
      $('stage').style.pointerEvents = 'none';
    });
    // Wide viewports split side by side; below 960px the deck stacks under the stage
    const stacked = matchMedia('(max-width: 959px)');
    window.addEventListener('mousemove', e => {
      if (!dragging) return;
      const box = $('studio-main').getBoundingClientRect();
      const root = document.documentElement;
      if (stacked.matches) {
        const pct = Math.min(72, Math.max(25, ((box.bottom - e.clientY) / box.height) * 100));
        root.style.setProperty('--sidebar-h', pct.toFixed(1) + '%');
      } else {
        const pct = Math.min(60, Math.max(24, ((box.right - e.clientX) / box.width) * 100));
        root.style.setProperty('--sidebar-w', pct.toFixed(1) + '%');
      }
    });
    window.addEventListener('mouseup', () => {
      if (!dragging) return;
      dragging = false;
      splitter.classList.remove('dragging');
      $('stage').style.pointerEvents = '';
    });
  })();
