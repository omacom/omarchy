/* ES5 for the original HP TouchPad WebKit. All displayed HA text uses textContent. */
(function () {
  var controls = [
    ['Play','media_play',16384], ['Pause','media_pause',1], ['Stop','media_stop',4096],
    ['Previous','media_previous_track',16], ['Next','media_next_track',32],
    ['Volume −','volume_down',1028], ['Volume +','volume_up',1028], ['Mute','volume_mute',8],
    ['Power on','turn_on',128], ['Power off','turn_off',256]
  ];
  var players = [], selected = '', busy = false, pendingPoll, interruptPoll = null, visible = true;
  var pairing = window.houseRemotePairing;
  function el(id) { return document.getElementById(id); }
  function text(id, value) { el(id).textContent = value; }
  function clear(id) { while (el(id).firstChild) el(id).removeChild(el(id).firstChild); }
  function option(id, value, label) {
    var item = document.createElement('option');
    item.value = value; item.textContent = label; el(id).appendChild(item);
  }
  function button(id, label, handler) {
    var item = document.createElement('button');
    item.textContent = label; item.onclick = handler; el(id).appendChild(item);
  }
  function schedule() {
    clearTimeout(pendingPoll);
    if (visible) pendingPoll = setTimeout(refresh, 15000);
  }
  function disableControls(disabled) {
    var buttons = document.getElementsByTagName('button'), i;
    for (i = 0; i < buttons.length; i++) buttons[i].disabled = disabled;
    el('sources').disabled = disabled; el('players').disabled = disabled;
  }
  function api(data, done) {
    if (busy) return;
    if (!pairing || !/^https:\/\//i.test(pairing.url)) {
      text('message','Package this app with a trusted HTTPS bridge and device key.'); return;
    }
    busy = true;
    clearTimeout(pendingPoll);
    var xhr = new XMLHttpRequest(), finished = false, timer;
    if (data.action === 'status') {
      interruptPoll = function () {
        finished = true; busy = false; interruptPoll = null; clearTimeout(timer);
        xhr.onreadystatechange = null; xhr.abort();
      };
    } else {
      disableControls(true);
    }
    function finish(error, payload) {
      if (finished) return;
      finished = true; busy = false; interruptPoll = null; clearTimeout(timer);
      if (data.action !== 'status') disableControls(false);
      if (error) text('message', error); else done(payload);
      schedule();
    }
    timer = setTimeout(function () { finish('The bridge timed out. Check Wi-Fi and TLS trust.'); xhr.abort(); }, 19000);
    xhr.onreadystatechange = function () {
      if (xhr.readyState !== 4) return;
      try {
        var value = JSON.parse(xhr.responseText);
        finish(xhr.status === 200 ? '' : (value.error || 'Bridge declined request.'), value);
      } catch (error) { finish('Cannot reach the paired HTTPS bridge.'); }
    };
    try {
      xhr.open('POST', pairing.url, true);
      xhr.setRequestHeader('Content-Type','application/json');
      xhr.setRequestHeader('X-Remote-Key',pairing.key);
      xhr.send(JSON.stringify(data));
    } catch (error) { finish('Check your paired HTTPS address.'); }
  }
  function act(action, extra) {
    if (interruptPoll) interruptPoll();
    if (busy) return;
    var data = {action:action, player:selected};
    if (extra) { if (extra.source) data.source = extra.source; if (extra.button) data.button = extra.button; }
    text('message','Sending…');
    api(data, function () { refresh(); });
  }
  function render() {
    var p = null, i;
    for (i = 0; i < players.length; i++) if (players[i].id === selected) p = players[i];
    clear('transport'); clear('shortcuts'); clear('sources'); clear('pad');
    el('sourceSection').style.display = 'none'; el('padSection').style.display = 'none';
    if (!p) { text('playing','No configured player is available.'); return; }
    var summary = [p.source, p.title, p.state];
    if (typeof p.volume === 'number') summary.push('Volume ' + Math.round(p.volume * 100) + '%');
    text('playing', summary.filter(function (v) { return !!v; }).join(' · '));
    if (p.state === 'unknown' || p.state === 'unavailable') return;
    controls.forEach(function (c) {
      if (p.features & c[2]) button('transport', c[0], function () { act(c[1]); });
    });
    if (p.features & 2048 && p.sources.length) {
      el('sourceSection').style.display = 'block'; option('sources','','Choose an app or input…');
      p.sources.forEach(function (s) {
        option('sources',s,s);
        if (/^(netflix|hbo max|max|youtube|spotify.*|plex.*)$/i.test(s)) {
          button('shortcuts',s,function () { act('select_source',{source:s}); });
        }
      });
    }
    if (p.pad) {
      el('padSection').style.display = 'block';
      [['Home','HOME'],['↑','UP'],['Back','BACK'],['←','LEFT'],['OK','ENTER'],['→','RIGHT'],['↓','DOWN']].forEach(function (b) {
        button('pad',b[0],function () { act('button',{button:b[1]}); });
      });
    }
  }
  function refresh() {
    api({action:'status'},function (reply) {
      players = reply.players; clear('players');
      players.forEach(function (p) { option('players',p.id,p.name); });
      el('players').value = selected;
      if (el('players').selectedIndex < 0 && players.length) el('players').selectedIndex = 0;
      selected = el('players').value; text('message',''); render();
    });
  }
  el('players').onchange = function () { selected = this.value; render(); };
  el('sources').onchange = function () { if (this.value) act('select_source',{source:this.value}); };
  el('refresh').onclick = refresh;
  document.addEventListener('webkitvisibilitychange',function () {
    visible = !document.webkitHidden;
    if (visible) refresh(); else clearTimeout(pendingPoll);
  },false);
  render(); refresh();
}());
