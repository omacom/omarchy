package main

import (
	"cmp"
	"math"
	"os/signal"
	"time"
)

// A pointer driven over the Wayland wire with zwlr_virtual_pointer_v1: no uinput, no root, no daemon.

var pointerButtons = map[string]uint32{"left": 0x110, "right": 0x111, "middle": 0x112}

// mark shows the person where an action goes, over their apps.
var mark = func(action string, x, y, width, height int) {}

// takenBack is what a guard says once the person has taken the screen back.
func takenBack() error {
	return fail("The person took the screen back, so the pointer stopped")
}

type virtualPointer struct {
	*wayland
	id      uint32
	screens []*monitor
	layout  area
	guard   func() error // whether to go on, asked before everything that acts
	stopped stopSignals
}

func newPointer(guard func() error) (*virtualPointer, error) {
	screens, err := monitors()
	if err != nil {
		return nil, err
	}
	layout, err := layoutBox(screens)
	if err != nil {
		return nil, err
	}
	c, err := connectWayland()
	if err != nil {
		return nil, err
	}
	p := &virtualPointer{wayland: c, screens: screens, layout: layout, guard: guard}
	manager := c.bind("zwlr_virtual_pointer_manager_v1", 2, "virtual pointer")
	p.id = c.newID()
	c.send(manager, 0, 0, p.id) // no seat: the default one
	if err := c.sync(); err != nil {
		c.close()
		return nil, err
	}
	p.stopped = listenForStop() // which leaves no button held
	return p, nil
}

func (p *virtualPointer) close() error {
	defer p.wayland.close()
	defer signal.Stop(p.stopped)
	p.send(p.id, 8)
	return p.sync()
}

func (p *virtualPointer) frame() error {
	p.send(p.id, 4)
	return p.sync()
}

func (p *virtualPointer) check(to point) error {
	x, y, l := to.X-float64(p.layout.X), to.Y-float64(p.layout.Y), p.layout
	if x < 0 || y < 0 || x > float64(l.Width) || y > float64(l.Height) {
		return usage("%g,%g is outside the desktop (%d,%d %dx%d)", to.X, to.Y, l.X, l.Y, l.Width, l.Height)
	}
	return nil
}

func (p *virtualPointer) moveTo(to point) error {
	if err := p.check(to); err != nil {
		return err
	}
	const precision = 100 // motion is sent in hundredths of a desktop pixel, for fractional scales
	across := func(at float64, from int) uint32 { return uint32(math.RoundToEven((at - float64(from)) * precision)) }
	p.send(p.id, 1, waylandTime(), across(to.X, p.layout.X), across(to.Y, p.layout.Y), uint32(p.layout.Width*precision), uint32(p.layout.Height*precision))
	return p.frame()
}

func (p *virtualPointer) button(code uint32, down bool) error {
	state := uint32(0)
	if down {
		state = 1
	}
	p.send(p.id, 2, waylandTime(), code, state)
	return p.frame()
}

func (p *virtualPointer) notch(step int, horizontal bool) error {
	axis := uint32(0)
	if horizontal {
		axis = 1
	}
	p.send(p.id, 5, 0) // from a wheel
	p.send(p.id, 7, waylandTime(), axis, uint32(int32(step*15*256)), uint32(int32(step)))
	err := p.frame()
	time.Sleep(20 * time.Millisecond)
	return err
}

// position is where the pointer is, or nil on the agent's own desktop, where nobody else moves it.
func (p *virtualPointer) position() (*point, error) {
	if ownDesktop {
		return nil, nil
	}
	var at struct{ X, Y *float64 }
	if err := hyprland("cursorpos", &at); err != nil {
		return nil, err
	}
	if at.X == nil || at.Y == nil {
		return nil, fail("Could not check the pointer before acting")
	}
	return &point{*at.X, *at.Y}, nil
}

func near(a, b point) bool { return math.Abs(a.X-b.X) <= 1 && math.Abs(a.Y-b.Y) <= 1 }

// arrived is the pointer's position, which has to be where it was sent.
func (p *virtualPointer) arrived(at point) (*point, error) {
	now, err := p.position()
	if err == nil && now != nil && !near(*now, at) {
		err = fail("The pointer left the target. The action stopped")
	}
	return now, err
}

// clamped is the nearest point on a monitor: the pointer goes nowhere else.
func (p *virtualPointer) clamped(to point) point {
	nearest, least := to, math.Inf(1)
	for _, m := range p.screens {
		b := m.box()
		on := point{min(max(to.X, float64(b.X)), float64(b.X+b.Width-1)), min(max(to.Y, float64(b.Y)), float64(b.Y+b.Height-1))}
		if far := math.Hypot(on.X-to.X, on.Y-to.Y); far < least {
			nearest, least = on, far
		}
	}
	return nearest
}

// still is whether to go on: the guard says so, and the pointer is where it was left.
func (p *virtualPointer) still(left *point) error {
	if err := p.stopped.check(); err != nil {
		return err
	}
	if p.guard != nil {
		if err := p.guard(); err != nil {
			return err
		}
	}
	if left == nil {
		return nil
	}
	now, err := p.position()
	if err == nil && *now != *left {
		err = fail("The pointer moved. The action stopped")
	}
	return err
}

// begin shows where the action goes, then moves there.
func (p *virtualPointer) begin(action string, to point) (*point, error) {
	if err := p.still(nil); err != nil {
		return nil, err
	}
	if showActions {
		before, err := p.position()
		if err != nil {
			return nil, err
		}
		mark(action, int(to.X)-8, int(to.Y)-8, 16, 16)
		if err := p.still(before); err != nil {
			return nil, err
		}
	}
	// From a pixel aside: where there is no other mouse, a window is not told of a new pointer that begins where the last one stood.
	aside := point{to.X - 1, to.Y}
	if p.check(aside) != nil {
		aside.X = to.X + 1
	}
	if err := p.check(to); err != nil {
		return nil, err
	}
	if err := p.moveTo(aside); err != nil {
		return nil, err
	}
	if err := p.moveTo(to); err != nil {
		return nil, err
	}
	return p.arrived(to)
}

// withPointer does something with a pointer of its own.
func withPointer(guard func() error, do func(p *virtualPointer) error) error {
	p, err := newPointer(guard)
	if err != nil {
		return err
	}
	err = do(p)
	return first(err, p.close())
}

// pointerMove moves the pointer to a point.
func pointerMove(to point, guard func() error) (object, error) {
	err := withPointer(guard, func(p *virtualPointer) error {
		_, err := p.begin("Moving pointer", to)
		return err
	})
	if err != nil {
		return nil, err
	}
	return object{"moved": object{"x": to.X, "y": to.Y}}, nil
}

func buttonCode(name string) (uint32, error) {
	code, known := pointerButtons[name]
	if !known {
		return 0, usage("Unknown button %s: use left, right or middle", name)
	}
	return code, nil
}

// pointerClick clicks at a point, once or twice. guard is asked again right before each press.
func pointerClick(to point, button string, double bool, guard func() error) (object, error) {
	code, err := buttonCode(button)
	if err != nil {
		return nil, err
	}
	count := 1
	if double {
		count = 2
	}
	err = withPointer(guard, func(p *virtualPointer) error {
		at, err := p.begin("Clicking", to)
		if err != nil {
			return err
		}
		time.Sleep(30 * time.Millisecond) // let the window under the pointer see it arrive before the press
		for i := range count {
			if i > 0 {
				time.Sleep(60 * time.Millisecond)
			}
			if err := p.still(at); err != nil {
				return err
			}
			down := p.button(code, true)
			time.Sleep(20 * time.Millisecond)
			if err := first(down, p.button(code, false)); err != nil {
				return err
			}
		}
		return nil
	})
	if err != nil {
		return nil, err
	}
	return object{"clicked": object{"x": to.X, "y": to.Y, "button": button, "count": count}}, nil
}

// pointerScroll turns the wheel by notches, down or right where positive, over a point, or where the pointer is if at is nil.
func pointerScroll(notches int, at *point, horizontal bool, guard func() error) (object, error) {
	err := withPointer(guard, func(p *virtualPointer) error {
		var left *point
		var err error
		if at != nil {
			left, err = p.begin("Scrolling", *at)
			time.Sleep(30 * time.Millisecond) // as before a press
		} else if left, err = p.position(); err == nil && left != nil {
			mark("Scrolling", int(left.X)-8, int(left.Y)-8, 16, 16)
		}
		if err != nil {
			return err
		}
		step := cmp.Compare(notches, 0)
		for range notches * step {
			if err := p.still(left); err != nil {
				return err
			}
			if err := p.notch(step, horizontal); err != nil {
				return err
			}
		}
		return nil
	})
	if err != nil {
		return nil, err
	}
	told := object{"notches": notches, "horizontal": horizontal, "x": nil, "y": nil}
	if at != nil {
		told["x"], told["y"] = at.X, at.Y
	}
	return object{"scrolled": told}, nil
}

// dragPath is the points a drag passes through after its first, in order.
func dragPath(from, to point, steps int) (points []point) {
	steps = max(1, steps)
	for i := 1; i <= steps; i++ {
		part := float64(i)
		points = append(points, point{from.X + (to.X-from.X)*part/float64(steps), from.Y + (to.Y-from.Y)*part/float64(steps)})
	}
	return points
}

// pointerDrag drags from one point to another, in this many steps.
func pointerDrag(from, to point, button string, steps int, guard func() error) (object, error) {
	code, err := buttonCode(button)
	if err != nil {
		return nil, err
	}
	err = withPointer(guard, func(p *virtualPointer) error {
		// Checked before the button goes down, so a refused drag drops nothing anywhere.
		if err := p.check(to); err != nil {
			return err
		}
		if !ownDesktop && !near(p.clamped(to), to) {
			return usage("The drag must end on a monitor")
		}
		at, err := p.begin("Dragging", from)
		if err != nil {
			return err
		}
		time.Sleep(30 * time.Millisecond)
		if err := p.still(at); err != nil {
			return err
		}
		err = p.button(code, true)
		if err == nil {
			err = p.carry(at, dragPath(from, to, steps))
		}
		return first(err, p.button(code, false))
	})
	if err != nil {
		return nil, err
	}
	return object{"dragged": object{"from": from, "to": to, "button": button}}, nil
}

// carry moves the pressed pointer along these points.
func (p *virtualPointer) carry(at *point, points []point) error {
	for i, next := range points {
		time.Sleep(15 * time.Millisecond)
		if err := p.still(at); err != nil {
			return err
		}
		if err := p.moveTo(next); err != nil {
			return err
		}
		now, err := p.arrived(next)
		if err != nil && now != nil && i < len(points)-1 && near(*now, p.clamped(next)) {
			err = nil // on its way across a gap between monitors
		}
		if err != nil {
			return err
		}
		at = now
	}
	time.Sleep(30 * time.Millisecond)
	return p.still(at)
}
