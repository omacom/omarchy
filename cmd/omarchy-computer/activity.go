package main

import (
	"os/exec"
	"strconv"
	"time"
)

// showActivity outlines over the person's apps what is about to be acted on, without taking focus. It is never worth
// waiting for, or failing over.
func showActivity(action string, x, y, width, height int) {
	if !showActions || ownDesktop {
		return
	}
	all, _ := monitors()
	for _, m := range all {
		box := m.box()
		if !box.holds(float64(x)+float64(width)/2, float64(y)+float64(height)/2) {
			continue
		}
		c := exec.Command("omarchy-shell", "-q", "agent-action", "show", m.Name, action, strconv.Itoa(x-box.X), strconv.Itoa(y-box.Y),
			strconv.Itoa(width), strconv.Itoa(height), strconv.FormatInt(time.Now().UnixMilli(), 10))
		if c.Start() == nil {
			go c.Wait()
		}
		return
	}
}

func init() { mark = showActivity }
