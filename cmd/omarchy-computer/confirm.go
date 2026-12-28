package main

import (
	"crypto/rand"
	"encoding/hex"
	"errors"
	"fmt"
	"os"
	"os/exec"
	"os/signal"
	"slices"
	"strings"
	"syscall"
	"time"

	"omarchy-computer/commitment"
	"omarchy-computer/dbus"
)

// confirmation puts what cannot be taken back to the person, where the agent asked for that with --confirm, and refuses it
// where it did not.
type confirmation struct {
	requested bool
	guarded   bool // whether keys are kept out of secret fields, as those the agent gives are
}

// request is what the person is asked: to press label, or in its own words action. question is what the page asks there,
// for a label such as OK that does not say what it does.
type request struct {
	label, action string
	question      func() string
	order         *order // what a page says of the order there, for a press that may place one
	about         string // what the agent says it buys
	wallet        *wallet
}

// order is what is bought, as the person is shown it before money is spent.
type order struct {
	Site, Shop, Total    string
	about, summary, card string
	hosts                []string // who is given the card, if one is
}

// of is a confirmation that asks only where that is called for.
func (c *confirmation) of(asks bool) *confirmation {
	if asks {
		return c
	}
	return &confirmation{}
}

// check returns whether the person was asked, so that callers look at the target again before they act.
func (c *confirmation) check(r request) (bool, error) {
	question, bare := "", commitment.Bare(r.label)
	if bare && r.question != nil {
		question = r.question()
	}
	loss := commitment.Consequence(r.label, func() string { return question })
	if loss == "" && !c.requested {
		return false, nil
	}
	label := r.action
	if label == "" {
		label = r.label
	}
	if label = cut(words(label), 180); label == "" {
		label = "this control"
	}
	if loss == "" {
		loss = "This may commit a change you cannot undo."
	}
	if !c.requested {
		err := fail(`"%s" needs your confirmation. %s Ask the person first, then use --confirm to show them the action on their desktop`, label, loss).
			with(object{"confirmation_required": true})
		if loss == commitment.Spends {
			err.with(object{"purchase": true})
		}
		return false, err
	}
	if asked := cut(words(question), 300); r.action == "" && asked != "" { // OK alone does not say to what
		if label = asked + " " + label; asked == r.label || strings.HasSuffix(asked, " "+words(r.label)) {
			label = asked
		}
	}
	var bought *order
	if r.order != nil && (r.about != "" || loss == commitment.Spends) {
		about := cut(words(r.about), 300)
		if about == "" {
			return false, fail(`Say what is being bought, as the page puts it, with --about "...": the person is shown it`).with(object{"purchase": true})
		}
		bought = &order{}
		*bought = *r.order
		bought.about = about
	}
	if r.wallet != nil {
		if err := r.wallet.ask(bought); err != nil {
			return false, err
		}
	}
	yes, err := confirmed(label, loss, bought, r.wallet)
	if r.wallet != nil && !yes {
		r.wallet.cancel()
	}
	if _, told := err.(*failure); err != nil && !told {
		err = fail("Could not show the confirmation on the person's desktop: %v", err)
	}
	if err == nil && !yes {
		err = declined("The person did not confirm the action or cancelled it")
	}
	return yes, err
}

// Someone who asked for an order may be away from the screen when it is ready. Within the ten minutes that an agent's
// command is commonly given.
const purchaseWait = 540 * time.Second

var escaped = strings.NewReplacer("&", "&amp;", "<", "&lt;", ">", "&gt;")

// described is the notification's heading, text and approving button.
func described(label, loss string, o *order, w *wallet) (heading, body, yes string) {
	if o == nil {
		return agent().name + " wants to continue", escaped.Replace(label) + "\n" + escaped.Replace(loss), "Continue"
	}
	// The shell shows two lines of the text until it is hovered: what is paid, and where, goes in the heading.
	var sums, lines []string
	for _, m := range sum.All(o.Total) {
		if said := strings.TrimSpace(m.Groups[0]); m.Groups[1]+m.Groups[2]+m.Groups[4] != "" && !slices.Contains(sums, said) {
			sums = append(sums, said)
		}
	}
	what, clear := "this purchase", len(sums) == 1
	if clear {
		what = sums[0]
	} else if o.Total != "" {
		lines = append(lines, o.Total)
	} else {
		lines = append(lines, "The page shows no single total: look at it before you approve")
	}
	what += " at " + o.Site
	if o.hosts != nil {
		paid := "With your card ending " + o.card
		if w != nil {
			paid = "With a card from " + w.name + " for this order only"
		}
		if others := slices.DeleteFunc(slices.Clone(o.hosts), func(h string) bool { return h == o.Site }); len(others) > 0 {
			paid += ", given to " + strings.Join(others, ", ")
		}
		lines = append(lines, paid)
	}
	lines = append(lines, agent().name+" is buying: "+o.about)
	if o.summary != "" {
		lines = append(lines, o.summary)
	}
	if clear {
		lines = append(lines, o.Total)
	}
	lines = append(lines, `With the button "`+label+`"`)
	body = escaped.Replace(strings.Join(lines, "\n"))
	switch {
	case w == nil:
		return "Approve " + what + "?", body, "Approve"
	case w.url == "":
		return "Approve " + what + " in " + w.name, body, ""
	}
	return "Approve " + what + " in " + w.name, body, "Open " + w.name
}

func interrupted(sig os.Signal) *failure {
	return &failure{message: "Command interrupted", code: 128 + int(sig.(syscall.Signal)), declined: true}
}

type stopSignals chan os.Signal

func listenForStop() stopSignals {
	stopped := make(stopSignals, 1)
	signal.Notify(stopped, syscall.SIGTERM, syscall.SIGHUP, os.Interrupt)
	return stopped
}

func (s stopSignals) check() error {
	select {
	case sig := <-s:
		return interrupted(sig)
	default:
		return nil
	}
}

// onEnd does something where the command is told to stop, until it is called itself.
func onEnd(then func()) (done func()) {
	ended := listenForStop()
	over := make(chan struct{})
	go func() {
		select {
		case sig := <-ended:
			then()
			os.Exit(interrupted(sig).code)
		case <-over:
		}
	}()
	return func() { signal.Stop(ended); close(over) }
}

const notifications = "org.freedesktop.Notifications"

// notice is the notification by which the person is asked.
type notice struct {
	bus             *dbus.Conn
	owner           string
	id              uint32
	proceed, cancel string
	body            string
}

func (n *notice) call(member string, body *dbus.Body) (*dbus.Message, error) {
	return n.bus.Call(notifications, "/org/freedesktop/Notifications", notifications, member, body)
}

func (n *notice) close(id uint32) { n.call("CloseNotification", new(dbus.Body).Uint32(id)) }

func (n *notice) show(heading, yes string, urgency byte, lasts time.Duration) error {
	actions := []string{n.cancel, "Cancel"}
	if yes != "" {
		actions = append([]string{n.proceed, yes}, actions...)
	}
	m, err := n.call("Notify", new(dbus.Body).String("omarchy-action").Uint32(n.id).String("").String(heading).String(n.body).Strings(actions...).
		Hints(dbus.Hint{Name: "urgency", Value: urgency}, dbus.Hint{Name: "resident", Value: true}, dbus.Hint{Name: "omarchy-glyph", Value: agent().glyph}).
		Int32(int32(lasts.Milliseconds())))
	if err != nil {
		return err
	}
	id := m.Body.Uint32()
	if n.id != 0 && id != n.id {
		n.close(id)
		return errors.New("The approval notification closed before the countdown could finish")
	}
	n.id = id
	return nil
}

// said is what a signal says of the notification: that it was closed, or the button pressed there.
func (n *notice) said(m *dbus.Message) (closed bool, action string) {
	if m.Sender != n.owner || m.Body.Uint32() != n.id {
		return false, ""
	}
	if m.Member == "ActionInvoked" {
		return false, m.Body.String()
	}
	return m.Member == "NotificationClosed", ""
}

// confirmed asks the person on their desktop. A purchase from a wallet they approve there, not here.
var confirmed = func(label, loss string, o *order, w *wallet) (accepted bool, err error) {
	heading, body, yes := described(label, loss, o, w)
	bus, err := dbus.Dial(os.Getenv("OMARCHY_AGENT_HOST_BUS"))
	if err != nil {
		return false, err
	}
	defer bus.Close()
	secret := make([]byte, 8)
	rand.Read(secret)
	nonce := hex.EncodeToString(secret)
	n := &notice{bus: bus, proceed: "continue-" + nonce, cancel: "cancel-" + nonce, body: body}
	if n.owner, err = bus.Listen(notifications, notifications); err != nil {
		return false, err
	}
	can, err := n.call("GetCapabilities", nil)
	if err != nil {
		return false, err
	}
	if !slices.Contains(can.Body.Strings(), "actions") {
		return false, errors.New("the desktop's notification server cannot accept a confirmation")
	}
	// An agent that stops waiting takes its notification away with it, so nobody approves what will not happen.
	stopped := listenForStop()
	defer func() {
		signal.Stop(stopped)
		if stop := stopped.check(); stop != nil {
			accepted, err = false, stop
		}
	}()
	wait, urgency := 20*time.Second, byte(1)
	if o != nil {
		wait, urgency = purchaseWait, 2 // a critical one stays until it is answered
	}
	if err := n.show(heading, yes, urgency, wait+2*time.Second); err != nil {
		return false, err
	}
	defer func() { n.close(n.id) }()
	expired := time.After(wait)
	answers, ask := make(chan error, 1), (<-chan time.Time)(nil)
	var approved *bool
	if w != nil {
		ask = time.After(2 * time.Second)
	}
	// withdrawn is whether the person pressed Cancel just before what would go ahead.
	withdrawn := func() bool {
		for {
			var m *dbus.Message
			if len(bus.Signals) > 0 {
				m, bus.Signals = bus.Signals[0], bus.Signals[1:]
			} else {
				select {
				case got, open := <-bus.Got():
					if !open {
						return true
					}
					m = got
				default:
					return false
				}
			}
			if closed, action := n.said(m); closed || action == n.cancel {
				return true
			}
		}
	}
	unanswered, left, tick := 0, 0, (<-chan time.Time)(nil) // left: the seconds of the countdown, once it runs
	for {
		var m *dbus.Message
		if len(bus.Signals) > 0 {
			m, bus.Signals = bus.Signals[0], bus.Signals[1:]
		} else {
			select {
			case got, open := <-bus.Got():
				if !open {
					return false, errors.New("the bus closed the connection")
				}
				m = got
			case sig := <-stopped:
				return false, interrupted(sig)
			case <-expired:
				return false, nil
			case <-ask:
				ask = nil
				go func() {
					var err error
					approved, err = w.approved()
					answers <- err
				}()
			case err := <-answers:
				if ask = time.After(2 * time.Second); err == nil {
					if unanswered = 0; approved != nil {
						return *approved && !withdrawn(), nil
					}
				} else if unanswered++; unanswered == 5 { // the network may be back for the next one
					return false, err
				}
			case <-tick:
				if left--; left == 0 {
					return !withdrawn(), nil
				}
				if err := n.count(left); err != nil {
					return false, err
				}
				tick = time.After(time.Second)
			}
		}
		if m == nil {
			continue
		}
		closed, action := n.said(m)
		switch {
		case closed || action == n.cancel:
			return false, nil
		case action != n.proceed || left > 0:
		case w != nil: // the request waits in the person's app as well
			open := exec.Command("xdg-open", w.url)
			open.SysProcAttr = &syscall.SysProcAttr{Setsid: true}
			if open.Start() == nil {
				go open.Wait()
			}
		default:
			expired, left = nil, 3
			if err := n.count(left); err != nil {
				return false, err
			}
			tick = time.After(time.Second)
		}
	}
}

func (n *notice) count(left int) error {
	return n.show(fmt.Sprintf("%s continues in %ds", agent().name, left), "", 1, 5*time.Second)
}
