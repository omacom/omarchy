package main

import (
	"net/url"
	"slices"
	"strings"
	"time"
)

const mostNew = 40 // controls that a report prints

// watch tells what an action did to the tab.
type watch struct {
	*tab
	before *view
	mark   int
}

func (t *tab) watch() (*watch, error) {
	before, err := ask[*view](t, "("+on("forms")+", "+on("list", object{"shown": false})+")")
	if err != nil {
		return nil, err
	}
	_, err = t.do("Network.enable", nil, way{})
	return &watch{t, before, len(t.events)}, err
}

func (w *watch) restart() {
	w.pump(0, nil)
	w.mark = len(w.events)
}

func (w *watch) close() { w.set("Network.disable", nil) }

// ownSite is the last two parts of an address's host.
func ownSite(address string) string {
	u, err := url.Parse(address)
	if err != nil {
		return ""
	}
	parts := strings.Split(u.Hostname(), ".")
	return strings.Join(parts[max(0, len(parts)-2):], ".")
}

// fetching is whether the page still fetches something of its own site's that it asked for since the action, and whether
// it was answered any of it.
func (w *watch) fetching() (waiting, answered bool) {
	here, open := ownSite(w.before.URL), map[string]bool{}
	for _, e := range w.events[w.mark:] {
		if e.session != w.session {
			continue
		}
		switch e.method {
		case "Network.requestWillBeSent":
			if (e.Type == "Fetch" || e.Type == "XHR") && ownSite(e.Request.URL) == here {
				open[e.RequestID] = true
			}
		case "Network.loadingFinished", "Network.loadingFailed":
			answered = answered || open[e.RequestID]
			delete(open, e.RequestID)
		}
	}
	return len(open) > 0, answered
}

// held is whether the page put a control off since the action, or has one say that it is at it, as one does until it is done. A field that says "Search…" waits for the person.
func (w *watch) held(all []control) bool {
	was := map[int]control{}
	for _, c := range w.before.Controls {
		was[c.N] = c
	}
	return slices.ContainsFunc(all, func(c control) bool {
		return c.is("disabled") && !was[c.N].is("disabled") || !c.is("editable") && c.Name != was[c.N].Name && (strings.HasSuffix(c.Name, "…") || strings.HasSuffix(c.Name, "..."))
	})
}

// answered is whether the page shows something else since the action, and is done with that.
func (w *watch) answered() bool {
	now, err := ask[*view](w.tab, on("list", object{"shown": false}), way{wait: 2 * time.Second, acts: true})
	return err == nil && !w.scrolled && !same(shown(now), shown(w.before)) && !w.held(now.Controls)
}

// shown is a page's controls but for where the focus is, which a press itself moves.
func shown(v *view) (all []control) {
	for _, c := range v.Controls {
		c.States = append([]string{}, slices.DeleteFunc(slices.Clone(c.States), func(s string) bool { return s == "focused" })...)
		all = append(all, c)
	}
	return all
}

// waitFetching waits for what the page fetches. Many a page fetches what comes next and only then shows it. Once it was
// answered and shows it, what it goes on to fetch, such as recommendations, is not waited for.
func (w *watch) waitFetching(leaves func() bool) error {
	var last []control
	for longest := time.Now().Add(4 * time.Second); time.Now().Before(longest) && w.asking() == nil && !leaves(); {
		waiting, answered := w.fetching()
		if !waiting {
			return nil
		}
		pause := 50 * time.Millisecond
		if answered {
			pause *= 2
			now, err := ask[*view](w.tab, on("list", object{"shown": false}), way{wait: 2 * time.Second, acts: true})
			if err != nil {
				now = &view{Listing: &Listing{}}
			}
			if last != nil && now.Controls != nil && same(now.Controls, last) && !same(now.Controls, w.before.Controls) && !w.held(now.Controls) {
				return nil
			}
			last = now.Controls
		}
		if err := w.pump(pause, nil); err != nil {
			return err
		}
	}
	return nil
}

// waitRedrawn waits for a page that gave itself another address, and is about to show what is there.
func (w *watch) waitRedrawn() error {
	navigated := func() bool { return w.moved(w.mark, "Page.frameNavigated") }
	if err := w.waitFetching(navigated); err != nil {
		return err
	}
	for longest := time.Now().Add(time.Second); time.Now().Before(longest) && w.asking() == nil && !navigated(); {
		now, err := ask[*view](w.tab, on("list", object{"shown": false}), way{wait: 2 * time.Second, acts: true})
		if err == nil && !same(shown(now), shown(w.before)) {
			break
		}
		if err := w.pump(50*time.Millisecond, nil); err != nil {
			return err
		}
	}
	if w.asking() == nil {
		w.settle(150, 1200, 5*time.Second)
	}
	return nil
}

func (w *watch) report() (c *changes, err error) {
	defer w.close()
	if gone, err := w.gone(); gone || err != nil {
		return &changes{Closed: true}, err
	}
	err = w.drawing(func() error {
		c, err = w.changed()
		return err
	})
	if err != nil {
		if gone, _ := w.gone(); gone { // the action closed its own tab, as a sign-in popup does
			return &changes{Closed: true}, nil
		}
	}
	return c, err
}

func (w *watch) changed() (*changes, error) {
	// A page on its way out never hears back.
	away := append([]string{"Page.frameNavigated"}, leaving...)
	leaves := func() bool { return w.moved(w.mark, away...) }
	left := func() (*changes, error) {
		// A dialog first: while it is open the page answers nothing, whatever else the action started.
		if open := w.asking(); open != nil {
			return &changes{view: view{Dialog: open}}, nil
		}
		if !leaves() {
			return nil, nil
		}
		note := w.waitLoaded(w.mark, true)
		if !w.moved(w.mark, "Page.frameNavigated") {
			if err := w.waitRedrawn(); err != nil {
				return nil, err
			}
			if w.moved(w.mark, "Page.frameNavigated") {
				note = w.waitLoaded(w.mark, true)
			}
		}
		there, err := w.loaded(note)
		if err != nil {
			return nil, err
		}
		there.Navigated = there.Dialog == nil
		return &changes{view: *there}, nil
	}
	if !leaves() {
		w.pump(30*time.Millisecond, func(e event) bool { return w.its(e, away...) || e.dialogOf(w.session) })
	}
	if err := w.waitFetching(leaves); err != nil {
		return nil, err
	}
	if there, err := left(); there != nil || err != nil {
		return there, err
	}
	// One that shows its answer has only to stand still for a moment. One that does not is given time to.
	for _, quiet := range []int{50, 170} {
		w.settle(quiet, 1200, 5*time.Second)
		if there, err := left(); there != nil || err != nil {
			return there, err
		}
		if w.answered() {
			break
		}
	}
	// Compared with both the controls before and the labels last shown, and only what is printed counts as shown: so a button
	// renamed in silence is never approved behind the agent's back.
	after, err := ask[*view](w.tab, on("list", object{"shown": false, "check": true}))
	if err != nil {
		return nil, err
	}
	was, now := map[int]control{}, map[int]bool{}
	for _, c := range w.before.Controls {
		was[c.N] = c
	}
	d := &Difference{On: *after.Page, New: []control{}, Gone: []control{}}
	for _, c := range after.Controls {
		stale := c.Stale
		c.Stale, now[c.N] = false, true
		if stale || !same(was[c.N], c) {
			d.New = append(d.New, c)
		} else {
			d.Same++
		}
	}
	for _, c := range w.before.Controls {
		if !now[c.N] {
			d.Gone = append(d.Gone, c)
		}
	}
	if len(d.New) > 0 {
		if err := w.said(d.New[:min(len(d.New), mostNew)]); err != nil {
			return nil, err
		}
	}
	if d.Moved = after.URL != w.before.URL; !d.Moved {
		d.Refused, err = ask[*refusal](w.tab, on("refused"))
	}
	return &changes{Difference: d}, err
}

// also adds what else an action did: tabs it opened, a file its page asked for, which the browser holds rather than shows
// (the helper keeps the ask until a command looks, so a late one is told by the next), and without a change report, a
// dialog it left open.
func (t *tab) also(r *result, before map[string]bool, filled bool) (err error) {
	if r.Opened, err = t.opened(before, filled || r.Changes != nil && !r.Changes.Closed); err != nil {
		return err
	}
	raw, err := t.call("omarchy.asked", object{"sessionId": t.session}, way{})
	if err != nil {
		return err
	}
	if fields(raw)["asked"] == true {
		r.Asked = "The page asked for a file to upload, which is the person's to choose: ask them"
	}
	if r.Changes != nil {
		return nil
	}
	gone, err := t.gone()
	if gone {
		r.Closed = true
	} else if err == nil {
		r.Dialog = t.asking()
	}
	return err
}
